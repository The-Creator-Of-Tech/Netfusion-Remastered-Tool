"use strict";
const path = require("node:path");
const fs = require("node:fs");
const fsp = fs.promises;
const { pipeline } = require("node:stream/promises");
const { Readable, Transform } = require("node:stream");
const { createHash, randomBytes } = require("node:crypto");
const yauzl = require("yauzl");

const DEPENDENCIES = Object.freeze({
  mysql: {
    version: "11.4.10",
    url: "https://dlm.mariadb.com/MariaDB/mariadb-11.4.10/winx64-packages/mariadb-11.4.10-winx64.zip",
    sha256: "fb7c76f0804321ee373daa49145f2056d2d88f321b614130adeb05a1644ea003",
    archiveRoot: "mariadb-11.4.10-winx64",
    executables: ["bin/mariadbd.exe", "bin/mariadb-install-db.exe", "bin/mariadb-admin.exe"],
    maxBytes: 160_000_000
  },
  postgres: {
    version: "16.16-4",
    url: "https://get.enterprisedb.com/postgresql/postgresql-16.16-4-windows-x64-binaries.zip",
    sha256: "0e826c1a89861d42ebd2cbbb39a98a6ee500e5a4777851b28649351813a9dd96",
    archiveRoot: "pgsql",
    executables: ["bin/initdb.exe", "bin/pg_ctl.exe", "bin/postgres.exe"],
    maxBytes: 500_000_000
  }
});

function isWithin(root, child) {
  const rel = path.relative(path.resolve(root), path.resolve(child));
  return rel !== "" && !rel.startsWith(".." + path.sep) && rel !== ".." && !path.isAbsolute(rel);
}
async function verifyPackage(file, expected) {
  const hash = createHash("sha256");
  await pipeline(fs.createReadStream(file), new Transform({transform(chunk,_,cb){hash.update(chunk);cb();}}));
  if (hash.digest("hex") !== expected) throw new Error("Vendor archive failed SHA-256 verification");
}
async function download(dependency, filename, progress, signal) {
  const response = await fetch(dependency.url, { redirect: "follow", signal });
  if (!response.ok || !response.body || !response.url.startsWith("https://")) {
    throw new Error("Vendor dependency download unavailable");
  }
  const hash = createHash("sha256"); let bytes = 0;
  const monitor = new Transform({
    transform(chunk, encoding, callback) {
      bytes += chunk.length; hash.update(chunk);
      if (bytes > dependency.maxBytes) return callback(new Error("Vendor download exceeded verified size bound"));
      if (bytes % (4 * 1024 * 1024) < chunk.length) progress(bytes);
      callback(null, chunk);
    }
  });
  await pipeline(Readable.fromWeb(response.body), monitor, fs.createWriteStream(filename,{flags:"wx"}), {signal});
  if (hash.digest("hex") !== dependency.sha256) throw new Error("Vendor dependency digest mismatched the locked release");
}

// The Windows database vendor bundles also include GUI clients, headers and
// docs. Extract only the verified engine runtime and its license notices.
// The PostgreSQL archive has ~22,000 entries, most unrelated pgAdmin files.
async function extractEngine(file, expanded, dep, progress=()=>{}, signal){
 const zip=await new Promise((resolve,reject)=>yauzl.open(file,{lazyEntries:true,autoClose:true,decodeStrings:true,validateEntrySizes:true,strictFileNames:true},(error,z)=>error?reject(error):resolve(z)));
 let fileCount=0,bytes=0,settled=false;
 const seen=new Set(),allowed=new Set(["bin","lib","share"]);
 return await new Promise((resolve,reject)=>{
  const fail=error=>{if(settled)return;settled=true;try{zip.close();}catch{}reject(error);};
  zip.on("error",fail);
  zip.on("end",()=>{if(!settled){settled=true;progress(fileCount,"extract");resolve({fileCount,bytes});}});
  zip.on("entry",entry=>{Promise.resolve().then(async()=>{
    if(signal?.aborted)throw new Error("Dependency extraction cancelled");
    const filename=entry.fileName;
    const isDirectory=filename.endsWith("/");
    const parts=filename.replace(/\/$/,"").split("/");
    if(parts.some(p=>!p||p==="."||p===".."||/[\\:\x00]/.test(p))||parts[0]!==dep.archiveRoot)throw new Error("Invalid vendor archive path");
    const included=allowed.has(parts[1])||(parts.length===2&&/(?:license|copying|credits|readme|thirdparty|3rd_party)/i.test(parts[1]||""));
    if(!included){zip.readEntry();return;}
    const dest=path.join(expanded,...parts);
    if(!isWithin(expanded,dest))throw new Error("Vendor archive path outside staging");
    const mode=(entry.externalFileAttributes>>>16)&0o170000;
    if(mode===0o120000)throw new Error("Vendor archive contains a symlink");
    if(isDirectory){await fsp.mkdir(dest,{recursive:true});zip.readEntry();return;}
    const collision=dest.toLowerCase();if(seen.has(collision))throw new Error("Duplicate vendor archive entry");seen.add(collision);
    fileCount++;bytes+=entry.uncompressedSize;
    if(fileCount>5000||bytes>1024*1024*1024)throw new Error("Vendor engine extraction exceeded verified bounds");
    await fsp.mkdir(path.dirname(dest),{recursive:true});
    const stream=await new Promise((resolve,reject)=>zip.openReadStream(entry,(err,stream)=>err?reject(err):resolve(stream)));
    await pipeline(stream,fs.createWriteStream(dest,{flags:"wx"}),signal?{signal}:{});
    if(fileCount%100===0)progress(fileCount,"extract");
    zip.readEntry();
  }).catch(fail);});
  progress(0,"extract");zip.readEntry();
 });
}

async function installed(root, dep) {
  try {
    const receipt = JSON.parse(await fsp.readFile(path.join(root, ".netfusion-dependency.json"), "utf8"));
    if (receipt.archiveSha256 !== dep.sha256 || receipt.version !== dep.version) return false;
    for (const entry of dep.executables) {
      const full = path.join(root, entry);
      if (!isWithin(root, full) || !(await fsp.stat(full)).isFile()) return false;
    }
    return true;
  } catch { return false; }
}

async function provisionDependency(name, dataRoot, progress = () => {}, signal = AbortSignal.timeout(20 * 60_000)) {
  if (process.platform !== "win32") throw new Error("Automatic desktop database provisioning requires Windows x64.");
  const dep = DEPENDENCIES[name]; if (!dep) throw new Error("Unknown dependency");
  const parent = path.resolve(dataRoot, "runtime");
  const dest = path.join(parent, name + "-" + dep.version);
  const existing = await installed(dest, dep);
  if (existing) return dest;
  // A failed or unrecognized install is not overwritten automatically.
  if (fs.existsSync(dest)) throw new Error("Database runtime exists but its verification receipt is missing. Use the Recovery guide.");
  await fsp.mkdir(parent, {recursive:true});
  // Single-instance supervisor owns only these named temporary folders.
  // A cancelled first run may leave one; never delete database state/runtime.
  for(const old of await fsp.readdir(parent,{withFileTypes:true})){
    if(old.isDirectory()&&!old.isSymbolicLink()&&new RegExp("^"+name+"\\.incoming-[0-9a-f]{16}$").test(old.name)){
      const stale=path.join(parent,old.name);if(isWithin(parent,stale))await fsp.rm(stale,{recursive:true,force:true});
    }
  }
  const work = path.join(parent, name + ".incoming-" + randomBytes(8).toString("hex"));
  try {
    await fsp.mkdir(work);
    const zip = path.join(work,"vendor.zip");
    await download(dep, zip, (n)=>progress(Math.round(n/1024/1024),"download"), signal);
    // The exact vendor digest is mandatory before any selective extraction.
    const expanded = path.join(work, "expanded");
    await fsp.mkdir(expanded);
    await extractEngine(zip, expanded, dep, progress, signal);
    const actual = path.join(expanded, dep.archiveRoot);
    for (const rel of dep.executables) {
      if (!(await fsp.stat(path.join(actual, rel))).isFile()) throw new Error("Vendor runtime layout differs from locked release.");
    }
    await fsp.writeFile(path.join(actual, ".netfusion-dependency.json"), JSON.stringify({archiveSha256:dep.sha256, version:dep.version}),{flag:"wx"});
    await fsp.rename(actual, dest);
    return dest;
  } finally {
    if (isWithin(parent, work) && work.includes(".incoming-")) await fsp.rm(work,{recursive:true,force:true});
  }
}
module.exports = {DEPENDENCIES, provisionDependency, verifyPackage, isWithin, extractEngine};
