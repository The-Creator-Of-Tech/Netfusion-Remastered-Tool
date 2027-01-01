"use strict";
const http=require("node:http"),crypto=require("node:crypto");
function equal(a,b){return typeof a==="string"&&Buffer.byteLength(a)===Buffer.byteLength(b)&&crypto.timingSafeEqual(Buffer.from(a),Buffer.from(b));}
function deny(res,status,message){res.writeHead(status,{"Content-Type":"application/json","Cache-Control":"no-store"});res.end(JSON.stringify({error:message}));}
async function startGateway(){
 const browserToken=crypto.randomBytes(32).toString("hex");let targets;
 const server=http.createServer(async(req,res)=>{
  try{
   if(!equal(req.headers["x-netfusion-desktop"],browserToken)||req.headers.host!=="127.0.0.1:"+server.address().port)return deny(res,403,"Desktop access required");
   if(!targets)return deny(res,503,"Starting services");
   if(req.headers.origin&&req.headers.origin!==origin)return deny(res,403,"Unexpected origin");
   if(!req.url.startsWith("/")||req.url.startsWith("//")||/%2f|%5c|\\/i.test(req.url.split("?")[0]))return deny(res,403,"Unexpected path");
   const url=new URL(req.url,origin);
   if(url.origin!==origin)return deny(res,403,"Unexpected destination");
   let normalized;try{normalized=decodeURIComponent(url.pathname)}catch{return deny(res,400,"Invalid path");}
   if(/[%?#\\]/.test(normalized)||normalized.split("/").some(s=>s==="."||s===".."))return deny(res,403,"Unexpected path");
   const agent=normalized.startsWith("/__agent/");
   if(agent&&normalized.slice("/__agent".length).startsWith("//"))return deny(res,403,"Unexpected path");
   if(normalized==="/api/desktop-internal"||normalized.startsWith("/api/desktop-internal/")||normalized.startsWith("/api/__desktop/"))return deny(res,404,"Not found");
   const headers={...req.headers,"x-netfusion-internal":targets.token};delete headers["x-netfusion-desktop"];delete headers["x-netfusion-project"];
   let target;
   if(agent){
    const ref=new URL(req.headers.referer||origin);
    const match=ref.origin===origin&&ref.pathname.match(/^\/dashboard\/projects\/([a-zA-Z0-9_-]+)(?:\/|$)/);
    if(!match)return deny(res,403,"Open an authorized project first");
    const project=match[1];
    for(const k of ["project_id","projectId"])if(url.searchParams.has(k)&&url.searchParams.get(k)!==project)return deny(res,403,"Project mismatch");
    const auth=await fetch(targets.front+"/api/desktop-internal/session?projectId="+encodeURIComponent(project)+"&method="+encodeURIComponent(req.method),{headers:{cookie:req.headers.cookie||"","x-netfusion-internal":targets.token,host:req.headers.host},signal:AbortSignal.timeout(10000)});
    if(!auth.ok)return deny(res,auth.status===401?401:403,"Project access denied");
    const guardedPath=normalized.slice("/__agent".length);
    if(!guardedPath.startsWith("/")||guardedPath.startsWith("//"))return deny(res,403,"Unexpected path");
    if(guardedPath.startsWith("/__desktop")||guardedPath.startsWith("/debug")||guardedPath.startsWith("/docs")||guardedPath==="/openapi.json")return deny(res,404,"Not found");
    const embedded=guardedPath.match(/^\/projects\/([^/]+)\/|^\/capture\/session\/([^/]+)/);
    if(embedded&&(embedded[1]||embedded[2])!==project)return deny(res,403,"Project mismatch");
    headers["x-netfusion-project"]=project;
    if((req.headers["content-type"]||"").includes("multipart/form-data")){
      const length=Number(req.headers["content-length"]);
      if(!Number.isSafeInteger(length)||length<0||length>257*1024*1024||req.headers["transfer-encoding"])return deny(res,413,"Capture upload exceeds allowed bound");
    }
    if((req.headers["content-type"]||"").includes("application/json")){
     const chunks=[];let n=0;for await(const c of req){n+=c.length;if(n>4*1024*1024)return deny(res,413,"JSON too large");chunks.push(c);}
     const body=Buffer.concat(chunks);let parsed;try{parsed=body.length?JSON.parse(body):{};}catch{return deny(res,400,"Invalid JSON");}
     if(parsed&&typeof parsed==="object"&&["projectId","project_id"].some(k=>k in parsed&&parsed[k]!==project))return deny(res,403,"Project mismatch");
     target=new URL(guardedPath+url.search,targets.agent);return forward(target,targets.agent,headers,req,res,body);
    }
    target=new URL(guardedPath+url.search,targets.agent);
   }else{target=new URL(url.pathname+url.search,targets.front);headers["x-forwarded-host"]=req.headers.host;headers["x-forwarded-proto"]="http";}
   forward(target,agent?targets.agent:targets.front,headers,req,res);
  }catch{if(!res.headersSent)deny(res,502,"Local service unavailable");else res.destroy();}
 });
 await new Promise((r,j)=>{server.once("error",j);server.listen(0,"127.0.0.1",r);});const origin="http://127.0.0.1:"+server.address().port;
 return {origin,browserToken,setTargets(t){targets=t;},close(){server.close();server.closeAllConnections();}};
}
function forward(target,base,headers,req,res,body){
 if(target.protocol!=="http:"||target.hostname!=="127.0.0.1"||target.origin!==new URL(base).origin)return deny(res,403,"Unexpected local destination");
 const upstream=http.request(target,{method:req.method,headers},r=>{res.writeHead(r.statusCode,r.headers);r.pipe(res);});
 upstream.on("error",()=>{if(!res.headersSent)deny(res,502,"Local service unavailable");else res.destroy();});
 req.on("aborted",()=>upstream.destroy());res.on("close",()=>{if(!res.writableEnded)upstream.destroy();});
 if(body!==undefined)upstream.end(body);else req.pipe(upstream);
}
module.exports={startGateway};
