import type { Config } from "tailwindcss";

const config: Config = {
  content: [
    "./src/pages/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/components/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/app/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      fontFamily: {
        sans: ["var(--font-inter)", "system-ui", "-apple-system", "sans-serif"],
        mono: ["var(--font-jetbrains-mono)", "ui-monospace", "monospace"],
      },
      colors: {
        background: "rgb(246 247 250 / <alpha-value>)",
        surface: "rgb(255 255 255 / <alpha-value>)",
        "surface-2": "rgb(240 242 247 / <alpha-value>)",
        "surface-hover": "rgb(233 237 246 / <alpha-value>)",
        border: "rgb(220 225 235 / <alpha-value>)",
        foreground: "rgb(23 33 56 / <alpha-value>)",
        "text-secondary": "rgb(75 89 112 / <alpha-value>)",
        muted: "rgb(89 103 126 / <alpha-value>)",
        accent: "rgb(68 59 180 / <alpha-value>)",
        "accent-hover": "rgb(54 43 151 / <alpha-value>)",
        "accent-dim": "var(--accent-dim)",
        primary: "rgb(68 59 180 / <alpha-value>)",
        "primary-hover": "rgb(54 43 151 / <alpha-value>)",
        danger: "rgb(166 35 59 / <alpha-value>)",
        "danger-dim": "var(--danger-dim)",
        warning: "rgb(149 97 10 / <alpha-value>)",
        success: "rgb(24 119 78 / <alpha-value>)",
      },
      boxShadow: {
        sm: "var(--elevation-1)",
        md: "var(--elevation-2)",
        lg: "var(--elevation-3)",
        glow: "var(--elevation-glow)",
      },
      borderRadius: {
        xs: "var(--radius-xs)",
        sm: "var(--radius-sm)",
        md: "var(--radius-md)",
        lg: "var(--radius-lg)",
        xl: "var(--radius-xl)",
        "2xl": "var(--radius-2xl)",
      },
      transitionTimingFunction: {
        enterprise: "var(--ease-enterprise)",
      },
      width: {
        rail: "240px",
        "rail-collapsed": "64px",
      },
      spacing: {
        1: "4px",
        2: "8px",
        3: "12px",
        4: "16px",
        6: "24px",
        8: "32px",
        10: "40px",
        12: "48px",
        16: "64px",
      },
    },
  },
  plugins: [],
};
export default config;
