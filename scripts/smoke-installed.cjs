"use strict";
const {_electron}=require("playwright"),path=require("node:path"),fs=require("node:fs");
const executable=process.argv[2],output=process.argv[3]||"installed-evidence";
const email="desktop-qa-"+Date.now()+"@example.test",password="FixtureOnly-Desktop-2027",project="QA local persistence "+Date.now();
const results=[];
function pass(name){results.push({name,status:"PASS"});console.log("PASS",name);}
async function launch(){return _electron.launch({executablePath:executable,timeout:60000});}
async function closeInstalled(instance){
 let timer;
 try{await Promise.race([instance.close(),new Promise((_,reject)=>{timer=setTimeout(()=>reject(new Error("Installed application did not shut down within 45 seconds")),45000);})]);}
 catch(error){const proc=instance.process();if(proc&&proc.exitCode===null)proc.kill();throw error;}
 finally{clearTimeout(timer);}
}
async function openDashboard(app){
 const win=await app.firstWindow();
 await win.waitForURL(/^http:\/\/127\.0\.0\.1:/,{waitUntil:"domcontentloaded",timeout:15*60_000});
 await win.waitForLoadState("load");
 const origin=new URL(win.url()).origin;
 await win.goto(origin+"/dashboard");
 if(win.url().includes("/login")){
  await win.locator("#email").fill(email);await win.locator("#password").fill(password);await win.locator('button[type="submit"]').click();
  await win.waitForURL(/\/dashboard/,{timeout:30000});
 }
 return win;
}
(async()=>{
 fs.mkdirSync(output,{recursive:true});let instance;
 try{
  instance=await launch();const win=await instance.firstWindow();
  await win.waitForURL(/^(file:|http:\/\/127\.0\.0\.1:)/,{timeout:60000});
  await win.waitForLoadState("domcontentloaded");pass("installed Electron executable launches");
  win.on("pageerror",error=>console.error("Renderer error:",error.message.slice(0,200)));
  if(win.url().startsWith("file:")){
   await win.getByRole("button",{name:"Start NetFusion"}).click();console.log("Clicked visible Start NetFusion control");
   await win.waitForFunction(()=>location.protocol==="http:"||document.querySelector("#status")?.textContent!=="Ready to configure.",null,{timeout:15000});
  }
  await win.waitForFunction(()=>location.protocol==="http:"||Boolean(document.querySelector("#status")?.textContent?.startsWith("Startup failed")),null,{timeout:15*60_000});
  if(!win.url().startsWith("http:"))throw new Error(await win.locator("#status").textContent());
  const origin=new URL(win.url()).origin;pass("local managed services, migrations and renderer ready");
  await win.goto(origin+"/register");await win.locator("#name").fill("Controlled Desktop QA");await win.locator("#email").fill(email);await win.locator("#password").fill(password);
  await win.locator('button[type="submit"]').click();await win.waitForURL(/\/login/,{timeout:30000});pass("real original account registration");
  await win.locator("#email").fill(email);await win.locator("#password").fill(password);await win.locator('button[type="submit"]').click();await win.waitForURL(/\/dashboard/,{timeout:30000});pass("real original login");
  await win.getByRole("button",{name:"New Project",exact:true}).click();
  await win.getByPlaceholder(/e\.g\.|project/i).first().fill(project);
  await win.getByRole("button",{name:"Create Project",exact:true}).click();
  await win.getByText(project,{exact:true}).first().waitFor({timeout:30000});
  pass("actual original project creation");
  if(!/\/dashboard\/projects\//.test(win.url()))await win.getByText(project,{exact:true}).first().click();
  await win.waitForURL(/\/dashboard\/projects\//,{timeout:30000});
  await win.getByRole("heading",{name:project,exact:true}).waitFor({timeout:30000});await win.getByRole("heading",{name:"Network Topology",exact:true}).waitFor({timeout:30000});await win.getByText("No observed endpoints yet.",{exact:true}).waitFor({timeout:30000});await win.getByText("No capture",{exact:true}).waitFor({timeout:30000});
  pass("actual original project workspace opens against migrated schema");
  await win.screenshot({path:path.join(output,"workspace.png")});
  await closeInstalled(instance);instance=null;
  instance=await launch();const restarted=await openDashboard(instance);const row = restarted.getByRole("row").filter({has:restarted.getByText(project,{exact:true})});await row.getByRole("link",{name:"Open",exact:true}).waitFor({timeout:30000});
  pass("original project survives complete desktop process restart");
  await row.getByRole("link",{name:"Open",exact:true}).click();await restarted.waitForURL(/\/dashboard\/projects\//,{timeout:30000});await restarted.getByRole("heading",{name:project,exact:true}).waitFor({timeout:30000});await restarted.getByRole("heading",{name:"Network Topology",exact:true}).waitFor({timeout:30000});await restarted.getByText("No observed endpoints yet.",{exact:true}).waitFor({timeout:30000});await restarted.getByText("No capture",{exact:true}).waitFor({timeout:30000});pass("original project workspace remains usable after restart");
  await restarted.screenshot({path:path.join(output,"restart.png")});
 }catch(e){results.push({name:"Installed acceptance",status:"FAIL",reason:String(e.message).slice(0,400)});console.error(e.message);process.exitCode=1;if(instance){try{const win=await instance.firstWindow();await win.screenshot({path:path.join(output,"failure.png"),fullPage:true});}catch{}}}
 finally{
  fs.writeFileSync(path.join(output,"results.json"),JSON.stringify(results,null,2));
  if(instance)try{await closeInstalled(instance);}catch(error){results.push({name:"Installed shutdown",status:"FAIL",reason:error.message});fs.writeFileSync(path.join(output,"results.json"),JSON.stringify(results,null,2));process.exitCode=1;}
 }
})();
