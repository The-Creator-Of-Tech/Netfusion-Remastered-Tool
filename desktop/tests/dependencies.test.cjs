const test=require("node:test"),assert=require("node:assert/strict"),fs=require("node:fs/promises"),os=require("node:os"),path=require("node:path"),{spawnSync}=require("node:child_process");
const {extractEngine,isWithin}=require("../dependencies.cjs");
async function fixture(entries,fn){
 const dir=await fs.mkdtemp(path.join(os.tmpdir(),"nf-archive-test-"));
 try{
  const zip=path.join(dir,"fixture.zip"),expanded=path.join(dir,"expanded");await fs.mkdir(expanded);
  const r=spawnSync(process.platform==="win32"?"python":"python3",["-c","import json,sys,zipfile; a=zipfile.ZipFile(sys.argv[1],'w'); [a.writestr(k,v) for k,v in json.loads(sys.argv[2]).items()]; a.close()",zip,JSON.stringify(entries)],{encoding:"utf8"});
  assert.equal(r.status,0,r.stderr);await fn(zip,expanded,dir);
 }finally{await fs.rm(dir,{recursive:true,force:true});}
}
test("extract only engine files and notices; leave unrelated vendor GUI out",async()=>{
 await fixture({"pgsql/bin/postgres.exe":"inert","pgsql/lib/modules.dll":"inert","pgsql/share/postgresql.conf.sample":"inert","pgsql/server_license.txt":"test notice","pgsql/pgAdmin 4/ui.txt":"unrelated"},async(zip,expanded)=>{
  const stages=[];const r=await extractEngine(zip,expanded,{archiveRoot:"pgsql"},(n,phase)=>stages.push([n,phase]));
  assert.equal(r.fileCount,4);assert.equal(await fs.readFile(path.join(expanded,"pgsql/bin/postgres.exe"),"utf8"),"inert");
  await assert.rejects(fs.stat(path.join(expanded,"pgsql/pgAdmin 4/ui.txt")));assert.deepEqual(stages[0],[0,"extract"]);assert.deepEqual(stages.at(-1),[4,"extract"]);
 });
});
test("reject traversal and cancellation before staging escape",async()=>{
 await fixture({"pgsql/bin/../../outside.txt":"inert"},async(zip,expanded,dir)=>{
  await assert.rejects(extractEngine(zip,expanded,{archiveRoot:"pgsql"}));await assert.rejects(fs.stat(path.join(dir,"outside.txt")));
 });
 await fixture({"pgsql/bin/p.exe":"inert"},async(zip,expanded)=>{
  const stop=new AbortController();stop.abort();
  await assert.rejects(extractEngine(zip,expanded,{archiveRoot:"pgsql"},()=>{},stop.signal));assert.equal(isWithin(expanded,path.join(expanded,"../outside.txt")),false);
 });
});
