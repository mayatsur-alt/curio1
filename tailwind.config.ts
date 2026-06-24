import type { Config } from "tailwindcss";

const config: Config = {
  content: ["./src/**/*.{ts,tsx}"],
  theme: {
    extend: {
      colors: {
        cream: {
          DEFAULT: "#F6F2ED",
          50: "#FBF8F3",
          100: "#F6F2ED",
          200: "#EEE9E3",
        },
        forest: {
          DEFAULT: "#2D5A4A",
          900: "#234638",
          800: "#2D5A4A",
          700: "#3E6E5E",
          600: "#56826F",
        },
        coral: { DEFAULT: "#E8A598" },
        mustard: { DEFAULT: "#D9B36C" },
        sage: { DEFAULT: "#A8B5AD" },
        ink: {
          DEFAULT: "#2A2A24",
          muted: "#A8B5AD",
          subtle: "#C9C2B6",
        },
      },
      fontFamily: {
        serif: ["var(--font-serif)", "Georgia", "serif"],
        sans: ["var(--font-sans)", "system-ui", "sans-serif"],
      },
      boxShadow: {
        soft: "0 1px 2px rgba(44, 74, 61, 0.04), 0 4px 16px rgba(44, 74, 61, 0.04)",
        lift: "0 2px 4px rgba(44, 74, 61, 0.06), 0 12px 32px rgba(44, 74, 61, 0.06)",
      },
    },
  },
  plugins: [],
};

export default config;
