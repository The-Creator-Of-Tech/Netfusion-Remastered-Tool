"use client";

import Brand from "@/components/Brand";
import EvidenceIllustration from "@/components/EvidenceIllustration";
import ConsoleIcon from "@/components/ConsoleIcon";
import { useState } from "react";
import { signIn } from "next-auth/react";
import { useRouter, useSearchParams } from "next/navigation";
import Link from "next/link";
import { Suspense } from "react";

function LoginForm() {
  const router = useRouter();
  const searchParams = useSearchParams();
  const registered = searchParams.get("registered");
  const invited    = searchParams.get("invited");
  const next       = searchParams.get("next");

  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(false);

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    setError("");
    setLoading(true);

    const result = await signIn("credentials", {
      email,
      password,
      redirect: false,
    });

    setLoading(false);

    if (result?.error) {
      setError("Invalid email or password");
    } else {
      router.push(next ?? "/dashboard");
      router.refresh();
    }
  }

  return (
    <div className="nf-login-shell">
      <section className="nf-login-story">
        <Brand subtitle inverse />
        <div className="relative z-10 py-7">
          <div className="inline-flex px-3 py-1.5 rounded-full border border-[#a39ada] text-[#e4e0ff] font-bold text-xs">NETWORK INVESTIGATION</div>
          <h2 className="text-[clamp(34px,4vw,58px)] font-extrabold tracking-[-.05em] leading-[1.12] mt-6">See the evidence.<br/>Know what changed.</h2>
          <p className="mt-5 text-[16px] max-w-[410px] leading-relaxed">A purposeful workspace for network investigations and defensible reporting.</p>
          <EvidenceIllustration className="w-full max-w-[360px] h-auto mt-4 mx-auto"/>
        </div>
        <div className="flex items-center gap-2 text-[#dedcf6] text-xs font-medium"><ConsoleIcon name="lock" width={16} height={16}/> Authorized network investigations only.</div>
      </section>
      <main className="nf-login-form">
       <section>
        {/* Header */}
        <div className="mb-8">
          <div className="lg:hidden mb-7">
            <Brand subtitle />
          </div>
          <h1 className="text-[38px] tracking-[-.05em] font-extrabold leading-tight">Welcome back</h1>
          <p className="text-muted text-sm mt-1">Sign in to your workspace</p>
        </div>

        {/* Card */}
        <div className="">
          {registered && (
            <div className="mb-4 text-sm text-success bg-success/10 border border-success/20 rounded-lg px-4 py-3">
              Account created — you can sign in now.
            </div>
          )}
          {invited && (
            <div className="mb-4 text-sm text-accent bg-accent/10 border border-accent/20 rounded-lg px-4 py-3">
              Invitation accepted — sign in to access the project.
            </div>
          )}

          <form onSubmit={handleSubmit} className="space-y-4">
            <div>
              <label className="block text-sm font-medium text-foreground mb-1.5" htmlFor="email">
                Email
              </label>
              <input
                id="email"
                type="email"
                required
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                className="nf-input !min-h-[46px]"
                placeholder="you@example.com"
              />
            </div>

            <div>
              <label className="block text-sm font-medium text-foreground mb-1.5" htmlFor="password">
                Password
              </label>
              <input
                id="password"
                type="password"
                required
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                className="nf-input !min-h-[46px]"
                placeholder="••••••••"
              />
            </div>

            {error && (
              <div className="text-danger text-sm bg-danger-dim border border-danger/20 rounded-lg px-4 py-3">
                {error}
              </div>
            )}

            <button
              type="submit"
              disabled={loading}
              className="nf-primary w-full !min-h-[46px] mt-4"
            >
              {loading ? "Signing in..." : "Sign In"}
            </button>
          </form>
        </div>

        <p className="mt-6 text-sm text-muted border-t border-border pt-4">
          Don&apos;t have an account?{" "}
          <Link href="/register" className="text-accent hover:underline font-medium">
            Register
          </Link>
        </p>
       </section>
      </main>
    </div>
  );
}

export default function LoginPage() {
  return (
    <Suspense>
      <LoginForm />
    </Suspense>
  );
}
