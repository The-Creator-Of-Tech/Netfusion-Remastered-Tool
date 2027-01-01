"use strict";
(()=>{
const form=document.querySelector("#setup"),status=document.querySelector("#status"),button=document.querySelector("#start");
const api=window.netfusionSetup;
function show(text){status.textContent=String(text);}
form.addEventListener("change",()=>{document.querySelector("#externalFields").hidden=new FormData(form).get("mode")!=="external";});
form.addEventListener("submit",async e=>{
 e.preventDefault();
 if(!api){show("Startup failed. Desktop setup bridge is unavailable.");return;}
 button.disabled=true;show("Preparing workspace…");
 try{
  const r=await api.start({mode:new FormData(form).get("mode"),mysqlURL:document.querySelector("#mysqlURL").value,postgresURL:document.querySelector("#postgresURL").value,groqKey:document.querySelector("#groqKey").value,abuseKey:document.querySelector("#abuseKey").value,nvdKey:document.querySelector("#nvdKey").value,acceptMigrations:document.querySelector("#acceptMigrations").checked});
  for(const id of ["groqKey","abuseKey","nvdKey","mysqlURL","postgresURL"])document.querySelector("#"+id).value="";
  if(!r.ok){show("Startup failed. "+r.error);button.disabled=false;}
 }catch(e){show("Startup failed. Local desktop setup could not be invoked.");button.disabled=false;}
});
try{
 if(!api||typeof api.onStatus!=="function")throw new Error("Desktop setup bridge unavailable");
 api.onStatus(text=>{show(text);button.disabled=!String(text).startsWith("Startup failed");});
}catch{show("Startup failed. Desktop setup bridge is unavailable.");button.disabled=true;}
})();
