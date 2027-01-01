import { NextRequest,NextResponse } from "next/server";
import { desktopProjectGuard } from "@/lib/desktop-agent";
export const dynamic="force-dynamic";
export async function GET(req:NextRequest){
 if(!process.env.NETFUSION_DESKTOP_TOKEN||req.headers.get("x-netfusion-internal")!==process.env.NETFUSION_DESKTOP_TOKEN)return new NextResponse(null,{status:403});
 const projectId=req.nextUrl.searchParams.get("projectId");if(!projectId)return new NextResponse(null,{status:400});
 const status=await desktopProjectGuard(projectId,req.nextUrl.searchParams.get("method")||"GET");return NextResponse.json({authorized:status===200},{status});
}
