import { NextRequest,NextResponse } from "next/server";
import { prisma } from "@/lib/prisma";
export const dynamic="force-dynamic";
export async function GET(req:NextRequest){
 if(!process.env.NETFUSION_DESKTOP_TOKEN||req.headers.get("x-netfusion-internal")!==process.env.NETFUSION_DESKTOP_TOKEN)return new NextResponse(null,{status:403});
 try{await prisma.$queryRaw`SELECT 1`;return NextResponse.json({ready:true});}catch{return NextResponse.json({ready:false},{status:503});}
}
