import type { Metadata } from "next";
import { Inter } from "next/font/google";
import "./globals.css";

const inter = Inter({ subsets: ["latin"] });

export const metadata: Metadata = {
  title: "Catering ERP",
  description: "Multi-tenant catering ERP system for Indian businesses",
};

export default function RootLayout({
  children,
}: Readonly({
  children: React.ReactNode;
})): JSX.Element {
  return (
    &lt;html lang="en"&gt;
      &lt;body className={inter.className}&gt;{children}&lt;/body&gt;
    &lt;/html&gt;
  );
}
