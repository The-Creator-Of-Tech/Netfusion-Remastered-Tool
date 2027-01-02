# NetFusion Remastered — Windows desktop migration candidate

## ⬇️ Download for Windows

**[Download NetFusion Remastered — Windows x64 Setup.exe (358 MB)](https://github.com/The-Creator-Of-Tech/Netfusion-Remastered-Tool/releases/download/v1.0.0-windows-candidate.20270101/NetFusion-Remastered-1.0.0-Windows-x64-Setup.exe)**

Windows 10/11 x64 • Direct installer • No GitHub sign-in required or Actions artifact expiry.

[Release notes and SHA-256](https://github.com/The-Creator-Of-Tech/Netfusion-Remastered-Tool/releases/tag/v1.0.0-windows-candidate.20270101) · [SHA256.txt](https://github.com/The-Creator-Of-Tech/Netfusion-Remastered-Tool/releases/download/v1.0.0-windows-candidate.20270101/SHA256.txt)

Verify the checksum before running the installer. This is the exact unsigned Windows candidate from the [successful build](https://github.com/The-Creator-Of-Tech/Netfusion-Remastered-Tool/actions/runs/53100650787), published as a prerelease rather than a signed stable release.

This repository packages **the original NetFusion frontend and backend**, not NetFusion 2.0's business logic. The original APIs, Prisma models and page routes are retained, with a desktop lifecycle and the requested visual theme. See `qa/FRONTEND-PARITY.md`.

## Installation
Windows 10/11 x64, standard user, internet and at least 4 GB free space. Download the Windows candidate installer from GitHub Releases above, verify it, run the installer and launch NetFusion. The unsigned build can display a Windows publisher warning; verify the build's SHA-256 before installing. Select local databases and allow the initial vendor downloads. The alternative is an existing dedicated MySQL and PostgreSQL database; use backups and explicitly authorize the original migrations. Existing nonempty external databases are schema-checked and used only if they match; they are never reset or migrated blindly. Error recovery: keep the per-user state directory backed up before configuration changes. No default credentials or sample database are created. Register through the original NetFusion sign-up page.

Local database and capture files persist in the Windows per-user application data directory. Uninstall preserves the user's data. Do not delete that directory without a backup. The original external integrations need the user's own permitted provider access. First-run settings optionally accept Groq, AbuseIPDB and NVD keys in Windows-protected storage. An unconfigured or unreachable provider is not reported as healthy. Standalone local project invitation URLs are loopback-only, so sharing with remote teammates requires an independently authorized shared deployment; this is not verified here. TShark/Nmap and Npcap are separate legitimate vendor prerequisites; installation of capture drivers is not silently performed. Only capture traffic you are authorized to inspect. Missing APIs or prerequisites are not deemed working.

## Source and build
Pinned originals:
- Frontend 541059fa4f78ecf9c94c4ee861aaf4c8ac2bd38e
- Backend 9e9cf65db858e09fc7a5f0e766b30b1c0d4fe137
- Visual reference 36495e6a3eb6901eb2d85abeb8c54a90d3e1df1e (theme only)

GitHub Actions checks out the candidate, tests its desktop transport and frontend, builds the original application and packages the Windows runtime and installer. Normal operation does not require terminal commands. Installer packaging does not establish real Windows operational parity; status remains a candidate until native installation, application APIs, persistence, live prerequisites and uninstall are independently verified.

Original runtime captures, committed session snapshots, report output and local databases were not copied. No original seed scripts are executed. Existing web application's underlying defects and integration limitations are tracked in QA; testing is on controlled data only.
