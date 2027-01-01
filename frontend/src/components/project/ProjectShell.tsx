import Brand from "@/components/Brand";
import { signOut } from "@/lib/auth";
import Link from "next/link";
import ProjectSidebar from "./ProjectSidebar";
import ProjectTopBar from "./ProjectTopBar";
import CopilotWrapper from "@/components/copilot/CopilotWrapper";
import { NetfusionContextProvider } from "@/components/copilot/NetfusionContextProvider";

interface Member {
  id: string;
  role: string;
  user: { id: string; name: string; email: string };
}

interface Props {
  project: { id: string; name: string; description: string | null };
  members: Member[];
  currentUser: { id: string; name: string; role: string; projectRole: string };
  stats: {
    riskScore: number;
    riskLevel: string;
    assetsCount: number;
    findingsCount: number;
    criticalFindingsCount: number;
    alertsCount: number;
    lastActivity: string;
  };
  children: React.ReactNode;
}

const globalRoleColors: Record<string, string> = {
  OWNER: "nf-status-owner",
  ANALYST: "nf-status-analyst",
  VIEWER: "",
};

export default function ProjectShell({ project, members, currentUser, stats, children }: Props) {
  const roleClass = globalRoleColors[currentUser.role] ?? globalRoleColors.ANALYST;

  return (
    <div className="flex flex-col h-dvh bg-background text-foreground overflow-hidden">
      {/* Global top nav */}
      <header className="nf-header px-4 sm:px-7 flex items-center justify-between shrink-0 z-20 gap-3">
        <Link
          href="/dashboard"
          className="flex items-center gap-2 hover:opacity-80 transition-opacity"
        >
          <Brand />
        </Link>

        <div className="flex items-center gap-3">
          <span className="text-xs text-muted hidden sm:block">{currentUser.name}</span>
          <span className={`nf-status ${roleClass}`}>
            {currentUser.role}
          </span>
          <form
            action={async () => {
              "use server";
              await signOut({ redirectTo: "/login" });
            }}
          >
            <button
              type="submit"
              className="nf-button"
            >
              Sign out
            </button>
          </form>
        </div>
      </header>

      {/* Project top bar (breadcrumb + members + share) */}
      <ProjectTopBar
        projectId={project.id}
        projectName={project.name}
        members={members}
        currentUserId={currentUser.id}
        stats={stats}
      />

      {/* Body: sidebar + content + copilot */}
      <div className="flex flex-1 overflow-hidden">
        <ProjectSidebar projectId={project.id} />

        <NetfusionContextProvider>
          {/* CopilotWrapper reads from NetfusionContextProvider */}
          <CopilotWrapper projectId={project.id}>
            <main className="flex-1 min-w-0 overflow-y-auto bg-background">
              {children}
            </main>
          </CopilotWrapper>
        </NetfusionContextProvider>
      </div>
    </div>
  );
}
