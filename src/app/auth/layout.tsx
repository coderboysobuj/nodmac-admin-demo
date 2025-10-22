import type { Metadata } from "next";


export const metadata: Metadata = {
  title: "Nodmac Admin Login",
  description: "Admin pannel for Nodmac",
};

export default function AuthLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <main>
        {children}
    </main>
  );
}
