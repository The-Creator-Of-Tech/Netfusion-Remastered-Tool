const {contextBridge,ipcRenderer}=require("electron");
if(location.protocol==="file:")contextBridge.exposeInMainWorld("netfusionSetup",{start:input=>ipcRenderer.invoke("setup:start",input),onStatus:cb=>ipcRenderer.on("setup:status",(_,text)=>cb(text))});
