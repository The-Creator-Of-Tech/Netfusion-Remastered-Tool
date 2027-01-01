# Frontend preservation and theme migration evidence

## Source baselines

- Original frontend: `541059fa4f78ecf9c94c4ee861aaf4c8ac2bd38e` (NetFusion-Frontend)
- Visual reference: `36495e6a3eb6901eb2d85abeb8c54a90d3e1df1e` (NETFUSION_2.0)
- All 249 tracked original source paths were retained. No original tracked files were removed.
- All 31 original page modules and 67 route handler modules remain.
- Byte-for-byte unchanged at the theme-only handoff: 68 files under src/app/api, 15 under src/api, 31 hooks, 10 lib files, 16 store files, and 10 Prisma files. Desktop transport/security adaptations are tracked separately in the integrated repository.
- All 24 original project sidebar label/href pairs and their ordering remain unchanged. Navigation predicates, click handlers, server sign-out, login/register behavior, project metrics and Copilot wrapper remain unchanged.
- Reference-only visual implementation applies the approved light indigo palette, 232px sidebar, presentation icon/brand/illustration components, local Manrope and IBM Plex Mono fonts (license files included), responsive headers, form typography, light surfaces and readable status colors. No 2.0 functional code or routes were imported.
- Existing source's report PDF template is unchanged. Some original display fallback counts appear literal (e.g. risk ranking and conversation count); these are pre-existing defects, not evidence of captured data.
- Original package-lock was inconsistent under npm ci (missing optional peer dependencies). npm install repaired the lock; direct package.json dependencies unchanged. This is packaging compatibility work.

## Test results

| Check | Baseline | Theme-only migrated |
|---|---|---|
| TypeScript type check (npm run check:ts) | PASS | PASS |
| Vitest suite (npm test) | 7 files / 921 tests PASS | 7 files / 921 tests PASS (25.77 s) |
| Original frontend paths retained | Baseline | PASS |
| Original API paths and route source unchanged | Baseline | PASS |
| Original navigation label/href pairs and order | Baseline | 24/24 exact |

These are code-level, existing automated component and integration tests, not evidence that real scanning, capture, driver installation, remote AI, SMTP, cloud knowledge providers, or full Windows packaged workflows have been independently accepted. Such checks require the actual integrated backend and suitable authorized environment.

## Inventory: pages

- `src/app/dashboard/page.tsx`
- `src/app/dashboard/projects/[id]/assets/page.tsx`
- `src/app/dashboard/projects/[id]/capture/page.tsx`
- `src/app/dashboard/projects/[id]/findings/page.tsx`
- `src/app/dashboard/projects/[id]/hosts/[ip]/page.tsx`
- `src/app/dashboard/projects/[id]/knowledge/campaigns/page.tsx`
- `src/app/dashboard/projects/[id]/knowledge/cve/page.tsx`
- `src/app/dashboard/projects/[id]/knowledge/graph/page.tsx`
- `src/app/dashboard/projects/[id]/knowledge/ioc/page.tsx`
- `src/app/dashboard/projects/[id]/knowledge/mitre/page.tsx`
- `src/app/dashboard/projects/[id]/knowledge/search/page.tsx`
- `src/app/dashboard/projects/[id]/knowledge/threats/page.tsx`
- `src/app/dashboard/projects/[id]/notes/page.tsx`
- `src/app/dashboard/projects/[id]/page.tsx`
- `src/app/dashboard/projects/[id]/pcap/page.tsx`
- `src/app/dashboard/projects/[id]/reports/page.tsx`
- `src/app/dashboard/projects/[id]/scans/page.tsx`
- `src/app/dashboard/projects/[id]/settings/page.tsx`
- `src/app/dashboard/projects/[id]/timeline/page.tsx`
- `src/app/dashboard/projects/[id]/traffic/page.tsx`
- `src/app/dashboard/projects/[id]/workflow/automation/page.tsx`
- `src/app/dashboard/projects/[id]/workflow/cases/page.tsx`
- `src/app/dashboard/projects/[id]/workflow/executions/[playbookId]/page.tsx`
- `src/app/dashboard/projects/[id]/workflow/executions/page.tsx`
- `src/app/dashboard/projects/[id]/workflow/page.tsx`
- `src/app/dashboard/projects/[id]/workflow/playbooks/page.tsx`
- `src/app/dashboard/projects/[id]/workflow/rules/page.tsx`
- `src/app/invite/[token]/page.tsx`
- `src/app/login/page.tsx`
- `src/app/page.tsx`
- `src/app/register/page.tsx`

## Inventory: API route modules

- `src/app/api/auth/[...nextauth]/route.ts`
- `src/app/api/auth/register/route.ts`
- `src/app/api/health/route.ts`
- `src/app/api/invite/[token]/route.ts`
- `src/app/api/projects/[id]/assets/[assetId]/route.ts`
- `src/app/api/projects/[id]/assets/import/route.ts`
- `src/app/api/projects/[id]/assets/route.ts`
- `src/app/api/projects/[id]/capture-session/route.ts`
- `src/app/api/projects/[id]/copilot/route.ts`
- `src/app/api/projects/[id]/findings/[findingId]/route.ts`
- `src/app/api/projects/[id]/findings/route.ts`
- `src/app/api/projects/[id]/knowledge/campaigns/route.ts`
- `src/app/api/projects/[id]/knowledge/cve/[cveId]/route.ts`
- `src/app/api/projects/[id]/knowledge/cve/route.ts`
- `src/app/api/projects/[id]/knowledge/graph/route.ts`
- `src/app/api/projects/[id]/knowledge/ioc/route.ts`
- `src/app/api/projects/[id]/knowledge/mitre/[techniqueId]/route.ts`
- `src/app/api/projects/[id]/knowledge/mitre/route.ts`
- `src/app/api/projects/[id]/knowledge/search/route.ts`
- `src/app/api/projects/[id]/knowledge/threats/route.ts`
- `src/app/api/projects/[id]/members/[memberId]/route.ts`
- `src/app/api/projects/[id]/members/invites/[inviteId]/route.ts`
- `src/app/api/projects/[id]/members/route.ts`
- `src/app/api/projects/[id]/notes/route.ts`
- `src/app/api/projects/[id]/reports/generate/route.ts`
- `src/app/api/projects/[id]/reports/route.ts`
- `src/app/api/projects/[id]/route.ts`
- `src/app/api/projects/[id]/scans/route.ts`
- `src/app/api/projects/[id]/search/route.ts`
- `src/app/api/projects/[id]/timeline/route.ts`
- `src/app/api/projects/[id]/workflow/automations/[automationId]/cancel/route.ts`
- `src/app/api/projects/[id]/workflow/automations/[automationId]/logs/route.ts`
- `src/app/api/projects/[id]/workflow/automations/[automationId]/resume/route.ts`
- `src/app/api/projects/[id]/workflow/automations/[automationId]/retry/route.ts`
- `src/app/api/projects/[id]/workflow/automations/[automationId]/route.ts`
- `src/app/api/projects/[id]/workflow/automations/[automationId]/stop/route.ts`
- `src/app/api/projects/[id]/workflow/automations/route.ts`
- `src/app/api/projects/[id]/workflow/cases/[caseId]/close/route.ts`
- `src/app/api/projects/[id]/workflow/cases/[caseId]/notes/[noteId]/route.ts`
- `src/app/api/projects/[id]/workflow/cases/[caseId]/notes/route.ts`
- `src/app/api/projects/[id]/workflow/cases/[caseId]/reopen/route.ts`
- `src/app/api/projects/[id]/workflow/cases/[caseId]/route.ts`
- `src/app/api/projects/[id]/workflow/cases/[caseId]/tasks/[taskId]/route.ts`
- `src/app/api/projects/[id]/workflow/cases/[caseId]/tasks/route.ts`
- `src/app/api/projects/[id]/workflow/cases/route.ts`
- `src/app/api/projects/[id]/workflow/executions/[executionId]/artifacts/[artifactId]/download/route.ts`
- `src/app/api/projects/[id]/workflow/executions/[executionId]/artifacts/[artifactId]/open-wireshark/route.ts`
- `src/app/api/projects/[id]/workflow/executions/[executionId]/artifacts/[artifactId]/view/route.ts`
- `src/app/api/projects/[id]/workflow/executions/[executionId]/artifacts/route.ts`
- `src/app/api/projects/[id]/workflow/executions/[executionId]/logs/route.ts`
- `src/app/api/projects/[id]/workflow/executions/[executionId]/route.ts`
- `src/app/api/projects/[id]/workflow/executions/route.ts`
- `src/app/api/projects/[id]/workflow/playbooks/[playbookId]/archive/route.ts`
- `src/app/api/projects/[id]/workflow/playbooks/[playbookId]/disable/route.ts`
- `src/app/api/projects/[id]/workflow/playbooks/[playbookId]/duplicate/route.ts`
- `src/app/api/projects/[id]/workflow/playbooks/[playbookId]/enable/route.ts`
- `src/app/api/projects/[id]/workflow/playbooks/[playbookId]/execute/route.ts`
- `src/app/api/projects/[id]/workflow/playbooks/[playbookId]/executions/route.ts`
- `src/app/api/projects/[id]/workflow/playbooks/[playbookId]/route.ts`
- `src/app/api/projects/[id]/workflow/playbooks/route.ts`
- `src/app/api/projects/[id]/workflow/playbooks/statistics/route.ts`
- `src/app/api/projects/[id]/workflow/rules/[ruleId]/disable/route.ts`
- `src/app/api/projects/[id]/workflow/rules/[ruleId]/enable/route.ts`
- `src/app/api/projects/[id]/workflow/rules/[ruleId]/route.ts`
- `src/app/api/projects/[id]/workflow/rules/route.ts`
- `src/app/api/projects/[id]/workflow/statistics/route.ts`
- `src/app/api/projects/route.ts`
