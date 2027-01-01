"use client";

import Link from "next/link";
import ConsoleIcon from "@/components/ConsoleIcon";
import { usePathname } from "next/navigation";
import { useState } from "react";

interface Props {
  projectId: string;
}

const navSections = [
  {
    title: "CASE",
    items: [
      {
        label: "Investigation Workspace",
        href: "",
        icon: <ConsoleIcon name="folder" width={17} height={17} />,
      },
    ],
  },
  {
    title: "EVIDENCE",
    items: [
      {
        label: "Assets",
        href: "/assets",
        icon: <ConsoleIcon name="grid" width={17} height={17} />,
      },
      {
        label: "Findings",
        href: "/findings",
        icon: <ConsoleIcon name="evidence" width={17} height={17} />,
      },
      {
        label: "Timeline",
        href: "/timeline",
        icon: <ConsoleIcon name="clock" width={17} height={17} />,
      },
      {
        label: "Notes",
        href: "/notes",
        icon: <ConsoleIcon name="file" width={17} height={17} />,
      },
    ],
  },
  {
    title: "NETWORK",
    items: [
      {
        label: "Scans",
        href: "/scans",
        icon: <ConsoleIcon name="search" width={17} height={17} />,
      },
      {
        label: "Live Capture",
        href: "/capture",
        icon: <ConsoleIcon name="pulse" width={17} height={17} />,
      },
      {
        label: "PCAP Analysis",
        href: "/pcap",
        icon: <ConsoleIcon name="file" width={17} height={17} />,
      },
      {
        label: "Traffic Intelligence",
        href: "/traffic",
        icon: <ConsoleIcon name="wifi" width={17} height={17} />,
      },
    ],
  },
  {
    title: "INTELLIGENCE",
    items: [
      {
        label: "MITRE ATT&CK",
        href: "/knowledge/mitre",
        icon: <ConsoleIcon name="layers" width={17} height={17} />,
      },
      {
        label: "CVE Explorer",
        href: "/knowledge/cve",
        icon: <ConsoleIcon name="evidence" width={17} height={17} />,
      },
      {
        label: "IOC Explorer",
        href: "/knowledge/ioc",
        icon: <ConsoleIcon name="search" width={17} height={17} />,
      },
      {
        label: "Threat Actors",
        href: "/knowledge/threats",
        icon: <ConsoleIcon name="users" width={17} height={17} />,
      },
      {
        label: "Campaigns",
        href: "/knowledge/campaigns",
        icon: <ConsoleIcon name="folder" width={17} height={17} />,
      },
      {
        label: "Correlation Graph",
        href: "/knowledge/graph",
        icon: <ConsoleIcon name="layers" width={17} height={17} />,
      },
      {
        label: "Knowledge Search",
        href: "/knowledge/search",
        icon: <ConsoleIcon name="search" width={17} height={17} />,
      },
    ],
  },
  {
    title: "WORKFLOW",
    items: [
      {
        label: "Workflow Center",
        href: "/workflow",
        icon: <ConsoleIcon name="grid" width={17} height={17} />,
      },
      {
        label: "Playbooks",
        href: "/workflow/playbooks",
        icon: <ConsoleIcon name="file" width={17} height={17} />,
      },
      {
        label: "Rules",
        href: "/workflow/rules",
        icon: <ConsoleIcon name="layers" width={17} height={17} />,
      },
      {
        label: "Automation",
        href: "/workflow/automation",
        icon: <ConsoleIcon name="pulse" width={17} height={17} />,
      },
      {
        label: "Case Flow",
        href: "/workflow/cases",
        icon: <ConsoleIcon name="folder" width={17} height={17} />,
      },
      {
        label: "Executions",
        href: "/workflow/executions",
        icon: <ConsoleIcon name="clock" width={17} height={17} />,
      },
    ],
  },
  {
    title: "REPORTING",
    items: [
      {
        label: "Reports",
        href: "/reports",
        icon: <ConsoleIcon name="file" width={17} height={17} />,
      },
    ],
  },
];

const settingsItem = {
  label: "Settings",
  href: "/settings",
  icon: <ConsoleIcon name="lock" width={17} height={17} />,
};

export default function ProjectSidebar({ projectId }: Props) {
  const pathname = usePathname();
  const base = `/dashboard/projects/${projectId}`;
  const [mobileOpen, setMobileOpen] = useState(false);

  function isActive(href: string) {
    const full = `${base}${href}`;
    if (href === "") return pathname === base;
    return pathname.startsWith(full);
  }

  return (
    <>
      {/* Mobile backdrop */}
      {mobileOpen && (
        <div
          className="fixed inset-0 z-40 bg-black/50 lg:hidden"
          onClick={() => setMobileOpen(false)}
        />
      )}

      {/* Mobile hamburger button — shown when sidebar is closed */}
      <button
        className="fixed top-[86px] left-3 z-50 lg:hidden w-8 h-8 flex items-center justify-center bg-surface border border-border rounded-lg text-muted hover:text-foreground transition-colors"
        onClick={() => setMobileOpen(true)}
        aria-label="Open navigation"
        style={{ display: mobileOpen ? "none" : undefined }}
      >
        <svg width="14" height="14" viewBox="0 0 16 16" fill="currentColor">
          <path d="M1 2.75A.75.75 0 0 1 1.75 2h12.5a.75.75 0 0 1 0 1.5H1.75A.75.75 0 0 1 1 2.75Zm0 5A.75.75 0 0 1 1.75 7h12.5a.75.75 0 0 1 0 1.5H1.75A.75.75 0 0 1 1 7.75Zm0 5a.75.75 0 0 1 .75-.75h12.5a.75.75 0 0 1 0 1.5H1.75a.75.75 0 0 1-.75-.75Z" />
        </svg>
      </button>

      {/* Sidebar */}
      <aside
        className={`
          w-[232px] shrink-0 nf-rail flex flex-col h-full
          fixed inset-y-0 left-0 z-50 transition-transform duration-300
          lg:relative lg:translate-x-0 lg:z-auto
          ${mobileOpen ? "translate-x-0" : "-translate-x-full lg:translate-x-0"}
        `}
      >
        {/* Mobile close button inside sidebar */}
        <button
          className="lg:hidden absolute top-3 right-3 text-muted hover:text-foreground transition-colors p-1 rounded"
          onClick={() => setMobileOpen(false)}
          aria-label="Close navigation"
        >
          <svg width="14" height="14" viewBox="0 0 16 16" fill="currentColor">
            <path d="M3.72 3.72a.75.75 0 0 1 1.06 0L8 6.94l3.22-3.22a.749.749 0 0 1 1.275.326.749.749 0 0 1-.215.734L9.06 8l3.22 3.22a.749.749 0 0 1-.326 1.275.749.749 0 0 1-.734-.215L8 9.06l-3.22 3.22a.751.751 0 0 1-1.042-.018.751.751 0 0 1-.018-1.042L6.94 8 3.72 4.78a.75.75 0 0 1 0-1.06Z" />
          </svg>
        </button>

        <nav className="flex-1 py-4 px-3 space-y-2.5 overflow-y-auto">
          {navSections.map((section, idx) => (
            <div key={idx} className="space-y-1">
              {idx > 0 && <div className="h-px bg-border/60 my-3 mx-2" />}
              {section.title && (
                <div className="px-3 pt-1 pb-1 text-[10px] font-bold text-muted uppercase tracking-widest">
                  {section.title}
                </div>
              )}
              {section.items.map((item) => {
                const active = isActive(item.href);
                return (
                  <Link
                    key={item.label}
                    href={`${base}${item.href}`}
                    onClick={() => setMobileOpen(false)}
                    aria-current={active ? "page" : undefined}
                    className={`nf-nav-link relative group ${
                      active
                        ? "bg-surface-2/60 text-accent"
                        : "text-muted hover:text-foreground hover:bg-surface-hover"
                    }`}
                  >
                    {active && <span className="absolute left-0 top-2 bottom-2 w-0.5 bg-accent rounded-r" />}
                    <span className={`shrink-0 transition-colors ${active ? "text-accent" : "text-muted group-hover:text-foreground"}`}>
                      {item.icon}
                    </span>
                    {item.label}
                  </Link>
                );
              })}
            </div>
          ))}
        </nav>

        <div className="px-2 pb-4 border-t border-border pt-3">
          {(() => {
            const active = isActive(settingsItem.href);
            return (
              <Link
                href={`${base}${settingsItem.href}`}
                onClick={() => setMobileOpen(false)}
                aria-current={active ? "page" : undefined}
                className={`nf-nav-link ${
                  active
                    ? "bg-accent/10 text-accent font-medium"
                    : "text-muted hover:text-foreground hover:bg-surface-2"
                }`}
              >
                <span className={active ? "text-accent" : "text-muted"}>{settingsItem.icon}</span>
                {settingsItem.label}
              </Link>
            );
          })()}
        </div>
      </aside>
    </>
  );
}
