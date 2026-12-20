import type { Config } from "tailwindcss";

const config: Config = {
  content: [
    "./src/pages/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/components/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/app/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      colors: {
        brand: {
          50: "#fef7ee",
          100: "#fdedd3",
          200: "#f9d7a5",
          300: "#f6bc70",
          400: "#f19a37",
          500: "#ee811d",
          600: "#df6613",
          700: "#b94d12",
          800: "#933e16",
          900: "#773515",
        },
      },
    },
  },
  plugins: [],
};

export default config;
