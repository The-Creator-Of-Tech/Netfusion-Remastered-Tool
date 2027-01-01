import { agentFetch, desktopAgent } from "@/lib/desktop-agent";
import { NextResponse } from "next/server";
import { auth } from "@/lib/auth";
import { prisma } from "@/lib/prisma";

export async function GET() {
  const session = await auth();

  if (!session?.user?.id) {
    return NextResponse.json({ error: "Unauthorized", code: "UNAUTHORIZED" }, { status: 401 });
  }

  const desktop=Boolean(process.env.NETFUSION_DESKTOP_TOKEN);
  const health: Record<string, "healthy" | "unhealthy" | "unknown"> = {
    database: "unhealthy",
    backend: desktop?"unhealthy":"healthy",
    captureAgent: "unhealthy",
    aiProviders: "unhealthy",
    repositoryServer: "unhealthy",
  };

  // 1. Database & Repository Server Checks
  try {
    await prisma.$queryRaw`SELECT 1`;
    health.database = "healthy";
    if(!desktop)health.repositoryServer = "healthy";
  } catch (error) {
    console.error("Database health check failed:", error);
  }

  // 2. Capture Agent Check
  try {
    const agentUrl = desktopAgent();
    const res = await agentFetch(agentUrl+(desktop?"/__desktop/health":""), { signal: AbortSignal.timeout(3000) });
    if (res.ok) {
      health.captureAgent = "healthy";
    }
  } catch (error) {
    console.error("Capture Agent health check failed:", error);
  }

  if(desktop){
    try{
      const res=await agentFetch(process.env.NETFUSION_NODE_URL+"/__desktop/health",{signal:AbortSignal.timeout(3000)});
      if(res.ok){health.backend="healthy";health.repositoryServer="healthy";}
    }catch{}
  }
  // A configured key does not establish an available external inference service.
  if (process.env.GROQ_API_KEY) health.aiProviders = desktop?"unknown":"healthy";

  return NextResponse.json(health);
}
