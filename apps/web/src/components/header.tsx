export function Header({ name }: { name: string }) {
  return (
    <header className="flex items-baseline justify-between px-8 pt-8">
      <p className="font-serif text-3xl text-plv-sea">{name}</p>
      <span className="text-xs uppercase tracking-widest text-plv-ink/40">Plover</span>
    </header>
  );
}
