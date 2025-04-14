"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { cn } from "@/lib/utils";

export function Sidebar({ staff }: { staff: boolean }) {
  const pathname = usePathname();
  const items = [
    { href: "/home", label: "Trips" },
    { href: "/hold", label: "Hold" },
    { href: "/settings", label: "You" },
  ];
  return (
    <aside className="hidden w-16 shrink-0 flex-col items-center bg-plv-sea py-8 text-plv-sand md:flex">
      <Link href="/home" className="mb-12 font-serif text-lg">P</Link>
      <nav className="flex flex-col gap-8 text-[10px] uppercase tracking-widest">
        {items.map((item) => (
          <Link key={item.href} href={item.href} className={cn("rotate-0 writing-vertical", pathname === item.href ? "text-plv-coral" : "text-plv-sand/50")} style={{ writingMode: "vertical-rl" }}>
            {item.label}
          </Link>
        ))}
        {staff ? (
          <Link href="/manifest" className={cn(pathname === "/manifest" ? "text-plv-coral" : "text-plv-sand/50")} style={{ writingMode: "vertical-rl" }}>
            Manifest
          </Link>
        ) : null}
      </nav>
    </aside>
  );
}
