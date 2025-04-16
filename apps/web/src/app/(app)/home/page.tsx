import { format, parseISO } from "date-fns";
import { createClient } from "@/lib/supabase/server";
import { formatCents } from "@/lib/money";

export default async function HomePage() {
  const supabase = createClient();
  const { data: rows } = await supabase.from("trips").select("*").order("starts_on");

  return (
    <div>
      <h1 className="sr-only">Trips</h1>
      <ol>
        {(rows || []).map((r, i) => (
          <li key={r.id} className="flex gap-6 border-t border-plv-sea/15 py-8">
            <span className="font-serif text-2xl text-plv-coral">{String(i + 1).padStart(2, "0")}</span>
            <div>
              <p className="font-serif text-3xl">{r.title}</p>
              <p className="mt-1 text-sm text-plv-ink/60">
                {r.region} · {r.nights} nights · {format(parseISO(r.starts_on), "d MMM")} · {formatCents(r.price_cents)}
              </p>
            </div>
          </li>
        ))}
      </ol>
    </div>
  );
}
