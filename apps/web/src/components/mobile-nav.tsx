"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { cn } from "@/lib/utils";

const items = [
  { href: "/home", label: "Trips" },
  { href: "/hold", label: "Hold" },
  { href: "/settings", label: "You" },
];

export function MobileNav() {
  const pathname = usePathname();
  return (
    <nav className="fixed bottom-0 left-0 right-0 z-20 flex bg-plv-sea md:hidden">
      {items.map((item) => (
        <Link key={item.href} href={item.href} className={cn("flex-1 py-3 text-center text-xs text-plv-sand", pathname === item.href ? "text-plv-coral" : "text-plv-sand/50")}>
          {item.label}
        </Link>
      ))}
    </nav>
  );
}
