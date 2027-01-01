import { prisma } from "@/lib/prisma";
import { auth } from "@/lib/auth";
export const desktopAgent = () => process.env.NETFUSION_AGENT_URL || process.env.NEXT_PUBLIC_AGENT_URL || "http://localhost:8000";
export async function agentFetch(input: string, init: RequestInit = {}) {
 const headers = new Headers(init.headers);
 if (process.env.NETFUSION_DESKTOP_TOKEN) headers.set("x-netfusion-internal", process.env.NETFUSION_DESKTOP_TOKEN);
 return fetch(input,{...init,headers});
}
export async function desktopProjectGuard(projectId:string, method:string){
 const session=await auth();if(!session?.user?.id)return 401;
 const project=await prisma.project.findUnique({where:{id:projectId},include:{members:{where:{userId:session.user.id}},owner:{select:{id:true,email:true,name:true}}}});
 if(!project)return 403;
 const owner=project.ownerId===session.user.id;
 const membership=project.members[0];if(!owner&&!membership)return 403;
 if(!owner&&!["GET","HEAD","OPTIONS"].includes(method)&&membership?.role==="VIEWER")return 403;
 // Original stores use two distinct schemas. Mirror the authenticated actual
 // project identity, never a fabricated seed, before agent persistence.
 if(process.env.NETFUSION_DESKTOP_TOKEN){
  const upstream=await fetch(process.env.NETFUSION_NODE_URL+"/__desktop/project",{method:"POST",headers:{"Content-Type":"application/json","x-netfusion-internal":process.env.NETFUSION_DESKTOP_TOKEN},body:JSON.stringify({id:project.id,name:project.name,description:project.description,owner:project.owner}),signal:AbortSignal.timeout(10000)});
  if(!upstream.ok)return 503;
 }
 return 200;
}
