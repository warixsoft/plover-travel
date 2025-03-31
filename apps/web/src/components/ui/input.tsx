import { InputHTMLAttributes, forwardRef } from "react";
import { cn } from "@/lib/utils";

export const Input = forwardRef<HTMLInputElement, InputHTMLAttributes<HTMLInputElement>>(
  ({ className, ...props }, ref) => (
    <input ref={ref} className={cn("h-10 w-full rounded-full border border-plv-ink/15 bg-white px-4 text-sm focus:border-plv-sea focus:outline-none", className)} {...props} />
  )
);
Input.displayName = "Input";
