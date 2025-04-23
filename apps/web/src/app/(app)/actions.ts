"use server";

import { revalidatePath } from "next/cache";
import { createClient } from "@/lib/supabase/server";

export async function holdTrip(formData: FormData) {
  const supabase = createClient();
  const trip = String(formData.get("trip") || "");
  const seats = Number(formData.get("seats") || 1);
  if (!trip || !Number.isFinite(seats)) return;
  await supabase.rpc("hold_trip", { trip, seats });
  revalidatePath("/home");
  revalidatePath("/hold");
}

export async function signOut() {
  const supabase = createClient();
  await supabase.auth.signOut();
}
