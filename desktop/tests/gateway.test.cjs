const test=require("node:test"),assert=require("node:assert/strict"),http=require("node:http");
const {startGateway}=require("../gateway.cjs");
test("Reject missing desktop credential; protect internal routes; reject other origin",async()=>{
 const g=await startGateway();try{
 let r=await fetch(g.origin);assert.equal(r.status,403);
 g.setTargets({front:"http://127.0.0.1:1",agent:"http://127.0.0.1:1",token:"private"});
 const h={"x-netfusion-desktop":g.browserToken};
 r=await fetch(g.origin+"/api/__desktop/ready",{headers:h});assert.equal(r.status,404);
 r=await fetch(g.origin+"/api/desktop-internal/ready",{headers:h});assert.equal(r.status,404);
 r=await fetch(g.origin+"/api/desktop-internal/session",{headers:h});assert.equal(r.status,404);
 r=await fetch(g.origin+"/",{headers:{...h,origin:"https://example.com"}});assert.equal(r.status,403);
 r=await fetch(g.origin+"/__agent/capture/interfaces",{headers:h});assert.equal(r.status,403);
 }finally{g.close();}
});
test("reject protocol-relative, encoded separator and alternate origin destinations before reaching any upstream",async()=>{
 let calls=0;const upstream=http.createServer((req,res)=>{calls++;res.end("unexpected");});
 await new Promise(r=>upstream.listen(0,"127.0.0.1",r));
 const g=await startGateway(), target="http://127.0.0.1:"+upstream.address().port;
 g.setTargets({front:target,agent:target,token:"test-only"});
 const send=path=>new Promise((resolve,reject)=>{const req=http.request(g.origin,{path,headers:{"x-netfusion-desktop":g.browserToken,referer:g.origin+"/dashboard/projects/fixture"}},res=>{res.resume();res.on("end",()=>resolve(res.statusCode));});req.on("error",reject);req.end();});
 try{for(const p of ["/__agent//127.0.0.1:9/","/__agent/%2f127.0.0.1:9/","/__agent/%5c127.0.0.1:9/","//127.0.0.1:9/"])assert.equal(await send(p),403,p);assert.equal(calls,0);}
 finally{g.close();await new Promise(r=>upstream.close(r));}
});
test("reject encoded internal route aliases with authorized project fixture",async()=>{
 let agentCalls=0;const front=http.createServer((q,s)=>{s.end('{"authorized":true}');});
 const agent=http.createServer((q,s)=>{agentCalls++;s.end("unexpected");});
 await Promise.all([front,agent].map(s=>new Promise(r=>s.listen(0,"127.0.0.1",r))));
 const g=await startGateway();g.setTargets({front:"http://127.0.0.1:"+front.address().port,agent:"http://127.0.0.1:"+agent.address().port,token:"test-only"});
 try{for(const p of ["%5f%5fdesktop/shutdown","%64ebug/synthetic","__desktop/shutdown","debug/synthetic"]){const r=await fetch(g.origin+"/__agent/"+p,{headers:{"x-netfusion-desktop":g.browserToken,referer:g.origin+"/dashboard/projects/fixture"}});assert.equal(r.status,404,p);}assert.equal(agentCalls,0);}
 finally{g.close();await Promise.all([front,agent].map(s=>new Promise(r=>s.close(r))));}
});
