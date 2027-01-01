# Evidence-based desktop candidate acceptance

Source truth: original Frontend 541059fa4f78ecf9c94c4ee861aaf4c8ac2bd38e and Backend 9e9cf65db858e09fc7a5f0e766b30b1c0d4fe137. NETFUSION_2.0 visual reference only. Independent route inventory in FRONTEND-PARITY.md.

## Verified results (isolated environment)

| Check | Observed result |
|---|---|
| Original theme frontend regression, then integrated frontend regression | 921 / 921 tests, seven files; TypeScript check passed. |
| Source route parity | All 31 original pages and 67 API routes retained; 31 hooks, 168 backend Node source files and 26 v2 API router files retained. |
| Original FastAPI startup | Six missing typing imports repaired; 557 routes loaded, real HTTP authenticated health 200, unauthenticated 401, graceful shutdown. |
| Original legacy SQLite migrations | 4 / 4 applied to a brand-new DB; Prisma schema diff reported no difference. |
| Original MySQL frontend migration history | Verified source discrepancy: seven original migrations omit current Playbook and CaptureSession lifecycle/intelligence fields. A separate initial desktop migration was generated from the exact unchanged authoritative Prisma model; original history retained. Native migration/schema-diff and real project workspace acceptance required in exact Windows run. |
| Original PostgreSQL migration chain | Reproduced a fatal missing timeline_events.executionId DROP after 9 migrations. New desktop-only exact-model baseline applied to actual PostgreSQL 16.11, Prisma schema diff reported no difference. Original migration history and schema preserved. |
| Real private persistence API | Actual PostgreSQL and SQLite health both ready, no-token 401, authenticated project mirror succeeds. Original SQLite JSON/String bug reproduced and fixed; structured capture metadata persisted and was read back after process restart. |
| Real inert offline capture HTTP end-to-end | Actual FastAPI multipart upload → TShark 4.4.19 decode → Node/Prisma SQLite storage of valid analysis → raw packet 3 details contain observed DHCP qa-device. Actual agent shutdown and restart retained source and raw details. Unrelated fixture project did not receive first project's capture. |
| Offline traffic accounting | Three synthetic frames (60 + 60 + 297 bytes), 3 packets, 417 bytes, UDP 2 / DHCP 1. Correct device label on observed source MAC 02:00:00:00:00:01, destination 02:00:00:00:00:02 unknown, broadcast excluded. |
| Desktop gateway, safe preload, archive extraction | 6 / 6 tests passed, including private routes, scoped origin, bridge return contract, archive traversal rejection and cancellation. |
| Source capture/identity | 4 / 4 new Python tests passed. Independently verified actual decoder behavior and retained source after restart. |
| Audited original backend offline tests | 45 / 45 after repairing four missing type imports that prevented seven original test files collecting. Socket connections disabled; no external scanning or provider requests. Reproduce with scripts/backend-regression.py and pytest. |
| Tiny controlled decoder performance | Single cloud fixture test: 1.5939 seconds wall, Python peak RSS 33,668 KiB, TShark child peak RSS 147,924 KiB. This is not a large-capture or native Windows benchmark. |
| Windows source stage | GitHub Actions run 53081875116: actual Windows dependency installs, original frontend test/build, generated Prisma clients and backend TypeScript compilation passed. NSIS built an executable but wrapper failed because its default CI publication requested a missing GitHub Personal Access Token. Build now explicitly uses --publish never and uploads CI artifacts instead. |
| Actual installed Windows application, prior exact 9ba59a8 | CI 53083158172: native per-user install, executable launch PASS, setup-to-ready timed out at 15 min, native uninstall/data-preservation check PASS. Artifact 18378488847. Exact prior installer SHA256 2bbe73a70d39d8383b68c39d872e21ebb497c54afd887c4ae2f6c18e86585619. |
| Focused prior exact installer retest | CI 53085824218: artifact downloaded and SHA verified; genuine Start click, MariaDB download 88 MB and PostgreSQL download approximately 360 MiB reached within seconds. Setup stalled before service logs/DB initialization during full vendor provision/extract, timed out after 10 min. Native uninstall PASS. |
| Actual vendor Windows archives | Both files independently downloaded, SHA-256 and expected executable layout verified. PostgreSQL ZIP: 21,980 entries / ~932 MiB full extraction, most pgAdmin unrelated to runtime. Corrected engine-only extraction in cloud: 1,642 files / 130,438,431 bytes in 7.51 s. MariaDB: 170 files / 297,735,598 bytes in 6.843 s. Both expected executable sets present, pgAdmin excluded. These are actual archive extraction measurements, not native Windows service startup results. |
| Corrected installed Windows candidate | Exact final CI must install, provision bounded engine files, launch and connect real PostgreSQL/MariaDB, register/login/create project/restart/uninstall. No success is presumed until that run completes. |

The inert, synthetic fixture `fixtures/inert-fixture.pcap` SHA-256 `8cace99c26c9443532415ba9e0f5f6732cf2e676a86831a45c85ea99826ce6d2` contains no personal or captured network traffic. It was assembled solely as deterministic QA input. The real TShark test ran read-only extraction with name resolution disabled. No live scans or live traffic capture were performed.

## Remaining verification

- Cloud Linux denied MariaDB's Unix socket creation even after verified vendor download and successful initial database file creation. Windows portable engine startup must be established in actual installed application tests.
- No live packet collection, network scan, third-party intelligence provider, Groq inference or email sending tested. Local standalone project invitations use loopback URLs and do not establish cross-machine collaboration; original invitation APIs remain in source but remote invitation/reachability requires an independently authorized shared deployment. Npcap and Wireshark/Nmap are separately installed vendor prerequisites; no capture driver was silently installed or redistributed.
- All original modules remain as source. Existing inherited logic (including some provider/AI confidence defaults, workflow transaction placeholders, inference heuristics, and custom repository constraints) is not proof of production reliability or security. No claim that arbitrary original outputs are independently verified evidence.
- The renderer has scoped private loopback authentication and project capture isolation. Complete cross-project authorization of every inherited API, all external providers, and every live workflow require further independent acceptance.
- CI build is unsigned. Source and installer artifact checksums must correspond to the same commit. Never treat an installer file or passing tests alone as 100% functional parity.
- Recoverable existing data: desktop app preserves its per-user state on uninstall. External database use requires dedicated database URLs and compatible schemas. Existing source repo runtime captures, logs, reports, session snapshots and databases were deliberately not copied.
