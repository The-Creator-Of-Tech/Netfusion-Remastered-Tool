# Evidence-based desktop candidate acceptance

Source truth: original Frontend 541059fa4f78ecf9c94c4ee861aaf4c8ac2bd38e and Backend 9e9cf65db858e09fc7a5f0e766b30b1c0d4fe137. NETFUSION_2.0 visual reference only. Independent route inventory in FRONTEND-PARITY.md.

## Verified results (isolated environment)

| Check | Observed result |
|---|---|
| Original theme frontend regression, then integrated frontend regression | 921 / 921 tests, seven files; TypeScript check passed. |
| Source route parity | All 31 original pages and 67 API routes retained; 31 hooks, 168 backend Node source files and 26 v2 API router files retained. |
| Original FastAPI startup | Six missing typing imports repaired; 557 routes loaded, real HTTP authenticated health 200, unauthenticated 401, graceful shutdown. |
| Original legacy SQLite migrations | 4 / 4 applied to a brand-new DB; Prisma schema diff reported no difference. |
| Original PostgreSQL migration chain | Reproduced a fatal missing timeline_events.executionId DROP after 9 migrations. New desktop-only exact-model baseline applied to actual PostgreSQL 16.11, Prisma schema diff reported no difference. Original migration history and schema preserved. |
| Real private persistence API | Actual PostgreSQL and SQLite health both ready, no-token 401, authenticated project mirror succeeds. Original SQLite JSON/String bug reproduced and fixed; structured capture metadata persisted and was read back after process restart. |
| Real inert offline capture HTTP end-to-end | Actual FastAPI multipart upload → TShark 4.4.19 decode → Node/Prisma SQLite storage of valid analysis → raw packet 3 details contain observed DHCP qa-device. Actual agent shutdown and restart retained source and raw details. Unrelated fixture project did not receive first project's capture. |
| Offline traffic accounting | Three synthetic frames (60 + 60 + 297 bytes), 3 packets, 417 bytes, UDP 2 / DHCP 1. Correct device label on observed source MAC 02:00:00:00:00:01, destination 02:00:00:00:00:02 unknown, broadcast excluded. |
| Desktop gateway | 3 / 3 tests passed, including unexpected origin/invalid token/encoded private paths. |
| Source capture/identity | 4 / 4 new Python tests passed. Independently verified actual decoder behavior and retained source after restart. |
| Windows source stage | GitHub Actions run 53081875116: actual Windows dependency installs, original frontend test/build, generated Prisma clients and backend TypeScript compilation passed. NSIS built an executable but wrapper failed because its default CI publication requested a missing GitHub Personal Access Token. Build now explicitly uses --publish never and uploads CI artifacts instead. |
| Actual installed Windows application | Separate workflow runs installer, actual original registration/login/project creation, restart verification and uninstaller. Results must be read from the exact commit's CI run; no install success presumed. |

The inert, synthetic fixture `fixtures/inert-fixture.pcap` SHA-256 `8cace99c26c9443532415ba9e0f5f6732cf2e676a86831a45c85ea99826ce6d2` contains no personal or captured network traffic. It was assembled solely as deterministic QA input. The real TShark test ran read-only extraction with name resolution disabled. No live scans or live traffic capture were performed.

## Remaining verification

- Cloud Linux denied MariaDB's Unix socket creation even after verified vendor download and successful initial database file creation. Windows portable engine startup must be established in actual installed application tests.
- No live packet collection, network scan, third-party intelligence provider, Groq inference or email sending tested. Npcap and Wireshark/Nmap are separately installed vendor prerequisites; no capture driver was silently installed or redistributed.
- All original modules remain as source. Existing inherited logic (including some provider/AI confidence defaults, workflow transaction placeholders, inference heuristics, and custom repository constraints) is not proof of production reliability or security. No claim that arbitrary original outputs are independently verified evidence.
- The renderer has scoped private loopback authentication and project capture isolation. Complete cross-project authorization of every inherited API, all external providers, and every live workflow require further independent acceptance.
- CI build is unsigned. Source and installer artifact checksums must correspond to the same commit. Never treat an installer file or passing tests alone as 100% functional parity.
- Recoverable existing data: desktop app preserves its per-user state on uninstall. External database use requires dedicated database URLs and compatible schemas. Existing source repo runtime captures, logs, reports, session snapshots and databases were deliberately not copied.
