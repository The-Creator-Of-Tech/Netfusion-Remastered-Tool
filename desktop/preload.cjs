const {contextBridge,ipcRenderer}=require("electron");
if(location.protocol==="file:"){
 contextBridge.exposeInMainWorld("netfusionSetup",{
  start:input=>ipcRenderer.invoke("setup:start",input),
  // Never return or expose the EventEmitter/ipcRenderer object through the
  // context bridge. Only pass the sanitized status string to the callback.
  onStatus:cb=>{if(typeof cb==="function")ipcRenderer.on("setup:status",(_,text)=>cb(String(text)));}
 });
}
