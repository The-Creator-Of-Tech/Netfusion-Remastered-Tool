"use strict";
const fs=require("node:fs"),fsp=fs.promises,path=require("node:path"),net=require("node:net"),crypto=require("node:crypto");
const {spawn}=require("node:child_process");
const mysql=require("mysql2/promise"), {Client}=require("pg");
const {provisionDependency}=require("./dependencies.cjs");
const secret=()=>crypto.randomBytes(32).toString("hex");
async function port(){const s=net.createServer();await new Promise((r,j)=>{s.once("error",j);s.listen(0,"127.0.0.1",r)});const p=s.address().port;await new Promise(r=>s.close(r));return p;}
const sleep=ms=>new Promise(r=>setTimeout(r,ms));
async function waitFor(fn,label,timeout=120000){const end=Date.now()+timeout;while(Date.now()<end){try{if(await fn())return;}catch{}await sleep(500);}throw new Error(label+" did not become ready.");}
async function mkdir(dir){await fsp.mkdir(dir,{recursive:true});return dir;}
class Services{
 constructor(runtime,data,config,progress=()=>{}){this.runtime=runtime;this.data=data;this.config=config;this.progress=progress;this.children=[];this.token=secret();this.env={...process.env};this.cancel=new AbortController();this.stopping=false;}
 async run(exe,args,{cwd,env={},name,timeout=120000,background=false}={}){
  if(this.stopping&&name!=="postgres-stop")throw new Error("Startup cancelled");
  const log=fs.createWriteStream(path.join(await mkdir(path.join(this.data,"logs")),(name||"service")+".log"),{flags:"a"});
  const child=spawn(exe,args,{cwd,env:{...this.env,...env},windowsHide:true,stdio:["ignore","pipe","pipe"]});child.stdout.pipe(log,{end:false});child.stderr.pipe(log,{end:false});
  const exited=new Promise((resolve,reject)=>{child.once("error",reject);child.once("exit",(code)=>resolve(code));});exited.catch(()=>{});child.once("close",()=>log.end());
  if(background){this.children.push({child,exited,name});return child;}
  let timer;try{const code=await Promise.race([exited,new Promise((_,j)=>{timer=setTimeout(()=>{child.kill();j(new Error((name||"Setup")+" timed out"));},timeout);})]);if(code!==0)throw new Error((name||"Setup")+" failed (exit "+code+"). See local logs.");}finally{clearTimeout(timer);}
 }
 async start(publicOrigin){
  const cfg=this.config, root=this.runtime;
  const state=await mkdir(path.join(this.data,"state"));
  const mysqlPort=await port(), pgPort=await port();
  if(cfg.mode==="local"){
   this.progress("Preparing local database engines");
   const m=await provisionDependency("mysql",this.data,(n,phase)=>this.progress(phase==="extract"?"Extracting MariaDB engine: "+n+" files":"Downloading MariaDB: "+n+" MB"),AbortSignal.any([this.cancel.signal,AbortSignal.timeout(20*60_000)]));
   const p=await provisionDependency("postgres",this.data,(n,phase)=>this.progress(phase==="extract"?"Extracting PostgreSQL engine: "+n+" files":"Downloading PostgreSQL: "+n+" MB"),AbortSignal.any([this.cancel.signal,AbortSignal.timeout(20*60_000)]));
   const md=await mkdir(path.join(state,"mysql")),pd=await mkdir(path.join(state,"postgres"));
   const mb=path.join(m,"bin"),pb=path.join(p,"bin");
   this.pg={ctl:path.join(pb,"pg_ctl.exe"),data:pd};
   const ini=path.join(state,"mariadb.ini");
   await fsp.writeFile(ini,"[mysqld]\ndatadir="+md.replaceAll("\\","/")+"\nbind-address=127.0.0.1\nport="+mysqlPort+"\n");
   if(!fs.existsSync(path.join(md,"mysql"))){if((await fsp.readdir(md)).length)throw new Error("Existing MariaDB data requires recovery.");await this.run(path.join(mb,"mariadb-install-db.exe"),["--datadir="+md,"--password="+cfg.mysqlRoot,"--port="+mysqlPort],{name:"mysql-init"});}
   await this.run(path.join(mb,"mariadbd.exe"),["--defaults-file="+ini,"--console"],{name:"mysql",background:true});
   this.mysql={host:"127.0.0.1",port:mysqlPort,user:"root",password:cfg.mysqlRoot,connectTimeout:5000};
   await waitFor(async()=>{const c=await mysql.createConnection(this.mysql);try{await c.query("SELECT 1");return true;}finally{await c.end();}},"MariaDB");
   const c=await mysql.createConnection(this.mysql);
   try{await c.query("CREATE DATABASE IF NOT EXISTS netfusion CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci");await c.query("CREATE USER IF NOT EXISTS 'netfusion'@'127.0.0.1' IDENTIFIED BY ?",[cfg.mysqlPassword]);await c.query("GRANT ALL PRIVILEGES ON netfusion.* TO 'netfusion'@'127.0.0.1'");}finally{await c.end();}
   if(!fs.existsSync(path.join(pd,"PG_VERSION"))){if((await fsp.readdir(pd)).length)throw new Error("Existing PostgreSQL data requires recovery.");const pw=path.join(state,"pg-init-"+secret());await fsp.writeFile(pw,cfg.pgPassword+"\n",{flag:"wx",mode:0o600});try{await this.run(path.join(pb,"initdb.exe"),["-D",pd,"-U","netfusion","--pwfile="+pw,"--auth=scram-sha-256","--encoding=UTF8","--no-locale"],{name:"postgres-init"});}finally{await fsp.rm(pw,{force:true});}}
   await this.run(this.pg.ctl,["start","-D",pd,"-w","-l",path.join(this.data,"logs","postgres.log"),"-o","-h 127.0.0.1 -p "+pgPort],{name:"postgres-start"});
   this.pg.started=true;
   const pc=new Client({host:"127.0.0.1",port:pgPort,user:"netfusion",password:cfg.pgPassword,database:"postgres"});await pc.connect();try{const r=await pc.query("SELECT 1 FROM pg_database WHERE datname='netfusion'");if(!r.rowCount)await pc.query("CREATE DATABASE netfusion");}finally{await pc.end();}
   this.frontURL="mysql://netfusion:"+cfg.mysqlPassword+"@127.0.0.1:"+mysqlPort+"/netfusion";
   this.pgURL="postgresql://netfusion:"+cfg.pgPassword+"@127.0.0.1:"+pgPort+"/netfusion";
  }else{this.frontURL=cfg.mysqlURL;this.pgURL=cfg.postgresURL;}
  const front=path.join(root,"frontend"),back=path.join(root,"backend"),node=path.join(root,"node","node.exe"),python=path.join(root,"python","python.exe");
  const legacy="file:"+path.join(state,"legacy.db").replaceAll("\\","/");
  const ports={node:await port(),agent:await port(),front:await port()};
  const benv={DATABASE_URL:this.pgURL,LEGACY_DATABASE_URL:legacy,PORT:String(ports.node),NETFUSION_DESKTOP_TOKEN:this.token};
  const fenv={NETFUSION_DESKTOP_TOKEN:this.token,DATABASE_URL:this.frontURL,PORT:String(ports.front),HOSTNAME:"127.0.0.1",NEXTAUTH_URL:publicOrigin,NEXTAUTH_SECRET:cfg.authSecret,AUTH_SECRET:cfg.authSecret,AUTH_TRUST_HOST:"true",GROQ_API_KEY:cfg.groqKey||"",POSTHOG_KEY:"",NETFUSION_AGENT_URL:"http://127.0.0.1:"+ports.agent,NETFUSION_NODE_URL:"http://127.0.0.1:"+ports.node};
  this.progress("Applying original database schemas (no sample data)");
  let existingMySQL=false, existingPG=false;
  if(cfg.mode==="external"){
    const c=await mysql.createConnection(this.frontURL);
    try{const [rows]=await c.query("SELECT COUNT(*) AS n FROM information_schema.tables WHERE table_schema=DATABASE()");existingMySQL=Number(rows[0].n)>0;}finally{await c.end();}
    const c2=new Client({connectionString:this.pgURL});await c2.connect();
    try{const r=await c2.query("SELECT COUNT(*) AS n FROM information_schema.tables WHERE table_schema='public'");existingPG=Number(r.rows[0].n)>0;}finally{await c2.end();}
  }
  for(const [cwd,env,schema,existing] of [[back,benv,"desktop-postgres/schema.prisma",existingPG],[back,benv,"legacy-prisma/schema.prisma",false],[front,fenv,"desktop-mysql/schema.prisma",existingMySQL]]){
    const args=[path.join(cwd,"node_modules","prisma","build","index.js")];
    // Existing external data is never reset or migrated across an unverified
    // schema. A matching schema may be used without touching migration history.
    if(existing)args.push("migrate","diff","--from-schema-datasource",schema,"--to-schema-datamodel",schema,"--exit-code");
    else args.push("migrate","deploy","--schema",schema);
    await this.run(node,args,{cwd,env,name:"migrations"});
    if(!existing)await this.run(node,[path.join(cwd,"node_modules","prisma","build","index.js"),"migrate","diff","--from-schema-datasource",schema,"--to-schema-datamodel",schema,"--exit-code"],{cwd,env,name:"schema-parity"});
  }
  const headers={"x-netfusion-internal":this.token};const health=async(url)=>{const r=await fetch(url,{headers,signal:AbortSignal.timeout(2000)});return r.ok;};
  this.progress("Starting investigation persistence");
  await this.run(node,[path.join(back,"dist","index.js")],{cwd:back,env:benv,name:"persistence",background:true});
  this.nodeURL="http://127.0.0.1:"+ports.node;await waitFor(()=>health(this.nodeURL+"/__desktop/health"),"Persistence database");
  const agentEnv={...benv,PORT:String(ports.agent),PRISMA_API_BASE_URL:this.nodeURL,NETFUSION_BACKEND_URL:this.nodeURL,BACKEND_URL:this.nodeURL,NETFUSION_DATA_DIR:await mkdir(path.join(state,"agent")),GROQ_API_KEY:cfg.groqKey||"",ABUSEIPDB_API_KEY:cfg.abuseKey||"",NVD_API_KEY:cfg.nvdKey||"",PYTHONDONTWRITEBYTECODE:"1"};
  this.progress("Starting investigation agent");
  await this.run(python,[path.join(back,"desktop_entry.py")],{cwd:agentEnv.NETFUSION_DATA_DIR,env:agentEnv,name:"agent",background:true});
  this.agentURL="http://127.0.0.1:"+ports.agent;await waitFor(()=>health(this.agentURL+"/__desktop/health"),"Investigation agent");
  this.progress("Starting NetFusion desktop");
  await this.run(node,[path.join(front,"node_modules","next","dist","bin","next"),"start","-H","127.0.0.1","-p",String(ports.front)],{cwd:front,env:fenv,name:"frontend",background:true});
  this.frontURLRuntime="http://127.0.0.1:"+ports.front;await waitFor(()=>health(this.frontURLRuntime+"/api/desktop-internal/ready"),"NetFusion frontend");
  return {front:this.frontURLRuntime,agent:this.agentURL,token:this.token};
 }
 async stop(){
  if(this.stopPromise)return this.stopPromise;
  this.stopping=true;this.cancel.abort();
  this.stopPromise=this.stopOwned();
  return this.stopPromise;
 }
 async stopOwned(){
  const headers={"x-netfusion-internal":this.token};
  for(const url of [this.agentURL,this.nodeURL])if(url)try{await fetch(url+"/__desktop/shutdown",{method:"POST",headers,signal:AbortSignal.timeout(2000)});}catch{}
  await sleep(500);
  const stopChild=async({child,exited})=>{if(child.exitCode===null&&child.signalCode===null&&!child.killed){child.kill();await Promise.race([exited.catch(()=>{}),sleep(2000)]);}};
  for(const entry of [...this.children].reverse())if(entry.name!=="mysql")await stopChild(entry);
  if(this.mysql)try{const c=await mysql.createConnection(this.mysql);try{await c.query({sql:"SHUTDOWN",timeout:5000});}finally{c.destroy();}}catch{}
  if(this.pg)try{await this.run(this.pg.ctl,["stop","-D",this.pg.data,"-w","-m","fast","-t","10"],{name:"postgres-stop",timeout:15000});}catch{}
  for(const entry of this.children)if(entry.name==="mysql"){await Promise.race([entry.exited.catch(()=>{}),sleep(3000)]);await stopChild(entry);}
  this.children=[];
 }
}
module.exports={Services,port,waitFor,secret};
