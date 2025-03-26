import Link from "next/link";

const trips = [
  { n: "01", title: "Skye on foot", when: "May · 5 nights" },
  { n: "02", title: "Slow trains to Porto", when: "June · 6 nights" },
  { n: "03", title: "Night ferries, Aegean", when: "July · 8 nights" },
];

export default function LandingPage() {
  return (
    <main className="min-h-screen bg-plv-sea text-plv-sand">
      <header className="flex items-end justify-between px-8 py-8">
        <div>
          <p className="text-[10px] tracking-[0.4em] uppercase">Small groups</p>
          <h1 className="font-serif text-5xl">Plover</h1>
        </div>
        <Link href="/login" className="text-sm text-plv-coral">
          Sign in
        </Link>
      </header>
      <ol className="mx-auto max-w-3xl px-8 pb-24">
        {trips.map((t) => (
          <li key={t.n} className="flex items-baseline gap-6 border-t border-plv-sand/20 py-8">
            <span className="font-serif text-3xl text-plv-coral">{t.n}</span>
            <div>
              <p className="font-serif text-3xl">{t.title}</p>
              <p className="mt-1 text-sm text-plv-sand/60">{t.when}</p>
            </div>
          </li>
        ))}
        <li className="border-t border-plv-sand/20 pt-8">
          <Link href="/signup" className="text-sm underline decoration-plv-coral">
            Hold a seat
          </Link>
        </li>
      </ol>
    </main>
  );
}
