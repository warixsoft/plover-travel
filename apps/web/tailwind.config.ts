import type { Config } from "tailwindcss";

const config: Config = {
  content: ["./src/**/*.{js,ts,jsx,tsx,mdx}"],
  theme: {
    extend: {
      colors: {
        plv: { sea: "#0E4D5C", sand: "#EDE4D4", coral: "#E07A5F", ink: "#16323A" },
      },
      fontFamily: { sans: ["var(--font-sans)"], serif: ["var(--font-serif)"] },
    },
  },
  plugins: [],
};
export default config;
