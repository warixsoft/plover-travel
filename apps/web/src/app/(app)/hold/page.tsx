import { holdTrip } from "../actions";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { createClient } from "@/lib/supabase/server";
import { formatCents } from "@/lib/money";

export default async function HoldPage() {
  const supabase = createClient();
  const { data: { user } } = await supabase.auth.getUser();
  const { data: trips } = await supabase.from("trips").select("*").order("starts_on");
  const { data: mine } = await supabase.from("bookings").select("*").eq("user_id", user!.id).eq("status", "held");

  return (
    <div className="max-w-md">
      <h1 className="font-serif text-4xl">Hold a seat</h1>
      <p className="mt-2 text-sm text-plv-ink/60">A hold is not a ticket. We email the rest.</p>
      <form action={holdTrip} className="mt-8 space-y-4">
        <label className="block text-sm">
          Trip
          <select name="trip" className="mt-1 h-10 w-full rounded-full border border-plv-ink/15 bg-white px-4 text-sm" required>
            {(trips || []).map((d) => (
              <option key={d.id} value={d.id}>{d.title} · {formatCents(d.price_cents)}</option>
            ))}
          </select>
        </label>
        <label className="block text-sm">Seats<Input name="seats" type="number" min={1} defaultValue={1} required className="mt-1" /></label>
        <Button type="submit">Hold</Button>
      </form>
      <ul className="mt-10 space-y-2 text-sm text-plv-ink/60">
        {(mine || []).map((m) => (
          <li key={m.id}>{m.seats} seat(s) held</li>
        ))}
      </ul>
    </div>
  );
}
