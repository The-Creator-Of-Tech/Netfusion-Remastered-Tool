const test=require("node:test"),assert=require("node:assert/strict"),fs=require("node:fs"),vm=require("node:vm"),path=require("node:path");
test("setup preload bridge exposes only approved method and status callback, not ipcRenderer",async()=>{
 let api,listener,invocation;
 const ipcRenderer={on(name,fn){assert.equal(name,"setup:status");listener=fn;return this;},invoke(...args){invocation=args;return Promise.resolve({ok:true});}};
 vm.runInNewContext(fs.readFileSync(path.join(__dirname,"../preload.cjs"),"utf8"),{location:{protocol:"file:"},require:module=>{assert.equal(module,"electron");return{ipcRenderer,contextBridge:{exposeInMainWorld(name,exposed){assert.equal(name,"netfusionSetup");api=exposed;}}};}});
 let status;assert.equal(api.onStatus(s=>{status=s;}),undefined);
 listener({sender:"must-not-expose"},"Ready");assert.equal(status,"Ready");
 assert.equal((await api.start({mode:"local"})).ok,true);assert.deepEqual(invocation,["setup:start",{mode:"local"}]);
});
