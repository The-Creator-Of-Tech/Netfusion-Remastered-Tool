import { NextRequest,NextResponse } from "next/server";
import { prisma } from "@/lib/prisma";
export const dynamic="force-dynamic";
export async function GET(req:NextRequest){
 if(!process.env.NETFUSION_DESKTOP_TOKEN||req.headers.get("x-netfusion-internal")!==process.env.NETFUSION_DESKTOP_TOKEN)return new NextResponse(null,{status:403});
 try{
  await prisma.$queryRaw`SELECT 1`;
  await Promise.all([prisma.user.findFirst({select:{id:true}}),prisma.project.findFirst({select:{id:true}}),
    prisma.captureSession.findFirst({select:{id:true,trafficIntelligence:true,findings:true,captureStatus:true,captureComplete:true,captureStartedAt:true,captureStoppedAt:true}}),
    prisma.playbook.findFirst({select:{id:true,steps:true,tags:true}}),
    prisma.timelineEntry.findFirst({select:{id:true,source:true,title:true,severity:true,executionId:true,investigationId:true}})]);
  return NextResponse.json({ready:true});
 }catch{return NextResponse.json({ready:false},{status:503});}
}
