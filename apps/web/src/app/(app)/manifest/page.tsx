import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";

export default async function ManifestPage() {
  const supabase = createClient();
  const { data: { user } } = await supabase.auth.getUser();
  const { data: me } = await supabase.from("profiles").select("role").eq("id", user!.id).single();
  if (me?.role !== "staff") redirect("/home");
  const { data: rows } = await supabase.from("bookings").select("*").eq("status", "held").order("created_at");
  const { data: people } = await supabase.from("profiles").select("id, full_name");
  const { data: trips } = await supabase.from("trips").select("id, title");
  const names = new Map((people || []).map((p) => [p.id, p.full_name]));
  const titles = new Map((trips || []).map((t) => [t.id, t.title]));

  return (
    <div>
      <h1 className="font-serif text-4xl">Manifest</h1>
      <ul className="mt-8 divide-y divide-plv-sea/15">
        {(rows || []).map((r) => (
          <li key={r.id} className="flex justify-between py-4 text-sm">
            <span>{names.get(r.user_id)}</span>
            <span className="text-plv-ink/60">{titles.get(r.trip_id)} · {r.seats}</span>
          </li>
        ))}
      </ul>
    </div>
  );
}
