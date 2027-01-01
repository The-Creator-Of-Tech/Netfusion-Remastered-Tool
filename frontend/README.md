# NetFusion Frontend

> **Unified Cyber Investigation & Threat Intelligence Console**

NetFusion Frontend is the official user interface for **NetFusion**, an enterprise-grade cybersecurity investigation and incident response platform. Built for SOC analysts, incident response (DFIR) teams, security engineers, and developers, it provides a high-performance console for real-time packet inspection, threat graph visualization, AI-assisted investigation, and executive reporting.

[![Next.js](https://img.shields.io/badge/Next.js-15.0-black?style=flat-square&logo=next.js)](https://nextjs.org/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.0-blue?style=flat-square&logo=typescript)](https://www.typescriptlang.org/)
[![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-3.4-38B2AC?style=flat-square&logo=tailwind-css)](https://tailwindcss.com/)
[![Prisma](https://img.shields.io/badge/Prisma-6.9-2D3748?style=flat-square&logo=prisma)](https://www.prisma.io/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=flat-square)](https://opensource.org/licenses/MIT)
[![Release](https://img.shields.io/badge/Release-v1.0.0--RC1-orange?style=flat-square)](https://github.com/The-Creator-Of-Tech/NetFusion-Frontend/releases)

---

## ✨ Features

- 🔍 **Real-Time Network Telemetry & PCAP Analysis**: Inspect live captured traffic, parse `.pcap` files, and analyze Ethernet, IPv4/v6, TCP/UDP, DNS, HTTP, and TLS sessions with deep protocol dissection.
- 🌐 **Interactive Attack Topology & Knowledge Graph**: Visualize relationships across network hosts, assets, pivot paths, blast radii, and choke points using an interactive ReactFlow canvas powered by the Universal Telemetry Knowledge Graph (UTKG).
- 🤖 **AI Investigation Copilot**: Leverage multi-provider AI reasoning (Groq & Anthropic) with streaming responses, automated threat summaries, and strict anti-hallucination guardrails.
- 🎯 **Asset Discovery & Threat Intelligence**: Correlate active Nmap scans and passive telemetry with live threat intelligence feeds including AbuseIPDB, VirusTotal, AlienVault OTX, NVD, and EPSS.
- 📋 **Stateful Case & Playbook Engine**: Track incident lifecycles (`OPEN`, `IN_PROGRESS`, `PENDING_REVIEW`, `RESOLVED`), orchestrate automated playbooks, and organize digital evidence in real time.
- 📄 **Rich Forensic & Executive Reporting**: Document investigations with a TipTap rich-text journal, export interactive attack diagrams, and generate audit-ready executive PDF reports.

---

## 🚀 Quick Start

### Prerequisites

Ensure you have the following installed on your machine:
- **Node.js**: v18.0.0 or higher
- **npm**: v9.0.0+ (or `pnpm` / `yarn`)
- **Database**: MySQL 8.0+ or PostgreSQL 15+

### Installation & Local Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/The-Creator-Of-Tech/NetFusion-Frontend.git
   cd NetFusion-Frontend
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Configure Environment Variables**
   Create a `.env` file in the project root:
   ```bash
   cp .env.example .env
   ```
   Configure your database credentials and backend service endpoints:
   ```env
   DATABASE_URL="mysql://root:password@localhost:3306/netfusion"
   NETFUSION_BACKEND_URL="http://localhost:8000"
   NEXTAUTH_SECRET="your-super-secret-key"
   ```

4. **Initialize Database**
   Run Prisma migrations and seed the initial dataset:
   ```bash
   npm run db:migrate
   npm run db:seed
   ```

5. **Start the Development Server**
   ```bash
   npm run dev
   ```
   Open [http://localhost:3000](http://localhost:3000) in your browser to access the console.

---

## 🛠 Tech Stack

| Category | Technology |
| :--- | :--- |
| **Framework & Core** | [Next.js 15 (App Router)](https://nextjs.org/), [React 18](https://react.dev/), [TypeScript 5](https://www.typescriptlang.org/) |
| **Styling & UI** | [Tailwind CSS 3.4](https://tailwindcss.com/), PostCSS, Lucide Icons |
| **Data & ORM** | [Prisma ORM 6.9](https://www.prisma.io/), MySQL / PostgreSQL |
| **Graph Visualization** | [ReactFlow 11](https://reactflow.dev/) |
| **Rich Text Editor** | [TipTap 3](https://tiptap.dev/) |
| **Document Export** | `@react-pdf/renderer` |
| **Authentication** | [NextAuth.js v5](https://next-auth.js.org/) |
| **Testing** | [Vitest](https://vitest.dev/) |

---

## 📡 Backend Integration

The frontend connects seamlessly with the **NetFusion Core Agent Backend** via REST APIs and WebSocket data streams:

```
┌──────────────────────────────────┐        REST / WebSockets        ┌──────────────────────────────────┐
│        NetFusion Frontend        │ ──────────────────────────────> │      NetFusion Core Agent        │
│   (Next.js 15 / React / Canvas)  │ <────────────────────────────── │ (FastAPI / TShark / Nmap / AI)   │
└──────────────────────────────────┘                                 └──────────────────────────────────┘
```

- **Telemetry & PCAP Ingestion**: Fetches parsed packet logs, network flows, and stream dissections.
- **Scanner & Playbook Triggers**: Dispatches active host scan commands and automated remediation actions.
- **AI Copilot Streaming**: Connects to backend LLM orchestrators (Groq & Anthropic SDKs) for real-time investigation guidance.
- **Knowledge Graph Synchronization**: Queries canonical hosts, network flows, and indicator threat scores to render the UTKG map.

---

## 📚 Documentation & Links

- 🔗 **Backend Repository**: [NetFusion Core Agent](https://github.com/The-Creator-Of-Tech/NetFusion-Backend)

---

## 🤝 Contributing

Contributions from the cybersecurity and developer communities are welcome! To contribute:

1. **Fork** the repository.
2. **Create a feature branch**: `git checkout -b feature/amazing-feature`
3. **Commit your changes**: `git commit -m 'feat: add amazing feature'`
4. **Push to the branch**: `git push origin feature/amazing-feature`
5. **Open a Pull Request**.

Please ensure your code passes TypeScript checks (`npm run check:ts`), linting (`npm run lint`), and tests (`npm run test`) before submitting.

---

## 📄 License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

**Status**: `v1.0.0 RC1` — Active Enterprise Development. Designed for high-reliability SOC operation environments.
