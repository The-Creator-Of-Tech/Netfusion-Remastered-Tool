import type { Metadata } from "next";
import localFont from "next/font/local";
import "./globals.css";
import { Toaster } from "react-hot-toast";
import { validateEnv } from "@/lib/env";

// Bundled variable fonts keep the console reproducible without a remote font fetch.
const inter = localFont({ src: "./fonts/Manrope.woff2", weight: "200 800", variable: "--font-inter", display: "swap" });
const jetbrainsMono = localFont({ src: "./fonts/IBMPlexMono.woff2", variable: "--font-jetbrains-mono", display: "swap" });

export const metadata: Metadata = {
  title: "NetFusion — Enterprise Cybersecurity Platform",
  description:
    "NetFusion brings network discovery, traffic analysis, threat reasoning, evidence management, and SOC collaboration into a unified enterprise platform.",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  validateEnv();

  return (
    <html lang="en" className="light">
      <body
        className={`${inter.variable} ${jetbrainsMono.variable} font-sans antialiased bg-background text-foreground selection:bg-accent/20 selection:text-foreground`}
      >
        {children}
        <Toaster
          position="bottom-right"
          gutter={8}
          containerStyle={{ bottom: 80 }}
          toastOptions={{
            duration: 3500,
            style: {
              background: "#fff",
              color: "#192135",
              border: "1px solid #dce2eb",
              borderRadius: "12px",
              fontSize: "13px",
              padding: "10px 14px",
              boxShadow: "0 10px 25px -5px rgba(20, 31, 58, 0.10)",
            },
            success: {
              iconTheme: { primary: "#18774e", secondary: "#fff" },
            },
            error: {
              iconTheme: { primary: "#a6233b", secondary: "#fff" },
            },
          }}
        />
      </body>
    </html>
  );
}
