import Brand from "@/components/Brand";
import { signOut } from "@/lib/auth";
import Link from "next/link";

interface DashboardNavProps {
  userName?: string | null;
  userRole?: string;
}

const roleColors: Record<string, string> = {
  OWNER: "nf-status-owner",
  ANALYST: "nf-status-analyst",
  VIEWER: "",
};

export default function DashboardNav({ userName, userRole }: DashboardNavProps) {
  const role = userRole ?? "ANALYST";
  const roleClass = roleColors[role] ?? roleColors.ANALYST;

  return (
    <header className="nf-header px-4 sm:px-8 flex items-center justify-between sticky top-0 z-10 gap-3">
      <Link href="/dashboard" className="flex items-center gap-2 hover:opacity-80 transition-opacity">
        <Brand />
      </Link>

      <div className="flex items-center gap-4">
        <div className="flex items-center gap-2">
          <span className="text-sm text-muted hidden sm:block">{userName}</span>
          <span className={`nf-status ${roleClass}`}>
            {role}
          </span>
        </div>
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
  );
}
