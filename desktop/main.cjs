"use strict";
const {app,BrowserWindow,ipcMain,safeStorage,shell,session}=require("electron");
const fs=require("node:fs"),fsp=fs.promises,path=require("node:path");
const {Services,secret}=require("./services.cjs"),{startGateway}=require("./gateway.cjs");
let win,gateway,services,starting=false,quitting=false;
const runtime=app.isPackaged?path.join(process.resourcesPath,"netfusion-runtime"):path.join(__dirname,"../stage");
const configPath=()=>path.join(app.getPath("userData"),"configuration.bin");
const status=text=>{if(win&&!win.isDestroyed())win.webContents.send("setup:status",text)};
async function loadConfig(){if(!fs.existsSync(configPath()))return null;if(!safeStorage.isEncryptionAvailable())throw new Error("Windows protected storage unavailable.");return JSON.parse(safeStorage.decryptString(await fsp.readFile(configPath())));}
async function saveConfig(input){
 if(!safeStorage.isEncryptionAvailable())throw new Error("Windows protected storage unavailable.");
 const config={mode:input.mode,authSecret:secret(),mysqlRoot:secret(),mysqlPassword:secret(),pgPassword:secret(),groqKey:typeof input.groqKey==="string"?input.groqKey:"",abuseKey:typeof input.abuseKey==="string"?input.abuseKey:"",nvdKey:typeof input.nvdKey==="string"?input.nvdKey:""};
 if(input.mode==="external"){
  for(const [name,protocol] of [["mysqlURL","mysql:"],["postgresURL","postgresql:"]]){const u=new URL(input[name]);if(u.protocol!==protocol||!u.hostname||!u.pathname.slice(1))throw new Error("Use valid database URLs.");config[name]=input[name];}
  if(!input.acceptMigrations)throw new Error("Confirm migration permission for dedicated databases first.");
 }else if(input.mode!=="local")throw new Error("Choose a database mode.");
 await fsp.mkdir(path.dirname(configPath()),{recursive:true});
 await fsp.writeFile(configPath(),safeStorage.encryptString(JSON.stringify(config)),{flag:"wx",mode:0o600});return config;
}
async function start(config){
 if(starting)return;starting=true;
 try{
  gateway=await startGateway();services=new Services(runtime,app.getPath("userData"),config,status);
  const targets=await services.start(gateway.origin);gateway.setTargets(targets);
  const filter={urls:[gateway.origin+"/*"]};
  session.defaultSession.webRequest.onBeforeSendHeaders(filter,(details,callback)=>{const headers={...details.requestHeaders};if(details.webContentsId===win.webContents.id||details.initiator===gateway.origin)headers["X-NetFusion-Desktop"]=gateway.browserToken;callback({requestHeaders:headers});});
  // The managed services are healthy at this point. A renderer's own
  // navigation may supersede the initial home-page load (ERR_ABORTED).
  // Such a navigation must not tear down the databases and HTTP services.
  try { await win.loadURL(gateway.origin); }
  catch (e) {
   const aborted=e?.code==="ERR_ABORTED"||e?.errno===-3||String(e?.message).includes("ERR_ABORTED");
   if(!aborted||win.isDestroyed()||new URL(win.webContents.getURL()).origin!==gateway.origin)throw e;
   await fsp.appendFile(path.join(app.getPath("userData"),"logs","desktop-lifecycle.log"),"Initial renderer navigation superseded; healthy services retained.\n").catch(()=>{});
  }
 }catch(e){
  const message=String(e.message).replace(/(?:mysql|postgresql):\/\/[^\s]+/g,"[database URL]");
  status("Startup failed. "+message);
  await fsp.mkdir(path.join(app.getPath("userData"),"logs"),{recursive:true}).catch(()=>{});
  await fsp.appendFile(path.join(app.getPath("userData"),"logs","desktop-lifecycle.log"),"Startup failed: "+message.slice(0,500)+"\n").catch(()=>{});
  await services?.stop();gateway?.close();
 }
 finally{starting=false;}
}
function allowNavigation(webContents){webContents.on("will-navigate",(e,url)=>{try{if(gateway&&new URL(url).origin===gateway.origin)return;if(new URL(url).protocol==="file:"&&!gateway)return;e.preventDefault();if(/^https?:\/\//.test(url)&&!url.startsWith("http://127.0.0.1:"))shell.openExternal(url);}catch{e.preventDefault();}});
 webContents.setWindowOpenHandler(({url})=>{if(url==="about:blank"||(gateway&&url.startsWith(gateway.origin+"/")))return {action:"allow",overrideBrowserWindowOptions:{webPreferences:{sandbox:true,nodeIntegration:false,contextIsolation:true}}};if(/^https?:\/\//.test(url))shell.openExternal(url);return {action:"deny"};});}
app.on("web-contents-created",(_,wc)=>{allowNavigation(wc);});
app.setName("NetFusion Remastered");
if(!app.requestSingleInstanceLock())app.quit();else{
 app.on("second-instance",()=>{if(win){if(win.isMinimized())win.restore();win.focus();}});
 app.whenReady().then(async()=>{
  win=new BrowserWindow({width:1440,height:900,minWidth:900,minHeight:650,backgroundColor:"#0d1422",title:"NetFusion Remastered",icon:path.join(__dirname,"../assets/icon.ico"),webPreferences:{preload:path.join(__dirname,"preload.cjs"),nodeIntegration:false,contextIsolation:true,sandbox:true}});
  session.defaultSession.setPermissionRequestHandler((_,__,cb)=>cb(false));win.setMenuBarVisibility(false);
  ipcMain.handle("setup:start",async(event,input)=>{if(!event.senderFrame.url.startsWith("file:")||event.sender!==win.webContents)throw new Error("Setup access denied");try{const config=await loadConfig()||await saveConfig(input);start(config);return {ok:true};}catch(e){return {ok:false,error:e.message};}});
  await win.loadFile(path.join(__dirname,"setup.html"));
  try{const cfg=await loadConfig();if(cfg)start(cfg);}catch(e){status(e.message);}
 });
 app.on("window-all-closed",()=>app.quit());
 app.on("before-quit",e=>{if(quitting)return;e.preventDefault();quitting=true;Promise.resolve(services?.stop()).finally(()=>{gateway?.close();app.quit();});});
}
