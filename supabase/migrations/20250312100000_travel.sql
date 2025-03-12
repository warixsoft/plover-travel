-- Plover: small trips and bookings.

create extension if not exists "pgcrypto";

create table public.profiles (
  id uuid primary key references auth.users on delete cascade,
  full_name text not null,
  email text,
  role text not null default 'guest' check (role in ('guest', 'staff')),
  created_at timestamptz not null default now()
);

create table public.trips (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  region text not null,
  nights integer not null,
  seats integer not null,
  price_cents integer not null,
  starts_on date not null
);

create table public.bookings (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  trip_id uuid not null references public.trips (id),
  seats integer not null default 1 check (seats > 0),
  status text not null default 'held' check (status in ('held', 'dropped')),
  created_at timestamptz not null default now()
);

create index bookings_user_idx on public.bookings (user_id);
create index bookings_trip_idx on public.bookings (trip_id);

alter table public.profiles enable row level security;
alter table public.trips enable row level security;
alter table public.bookings enable row level security;

create or replace function public.is_staff()
returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.profiles where id = auth.uid() and role = 'staff');
$$;

create policy "profiles self or staff" on public.profiles for select using (id = auth.uid() or public.is_staff());
create policy "profiles self update" on public.profiles for update using (id = auth.uid());
create policy "trips readable" on public.trips for select using (true);
create policy "bookings self or staff" on public.bookings for select
  using (user_id = auth.uid() or public.is_staff());
create policy "bookings insert self" on public.bookings for insert
  with check (user_id = auth.uid());

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, full_name, email, role)
  values (
    new.id,
    coalesce(new.raw_user_meta_data->>'full_name', split_part(new.email, '@', 1)),
    new.email,
    coalesce(new.raw_user_meta_data->>'role', 'guest')
  );
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
  for each row execute procedure public.handle_new_user();

create or replace function public.hold_trip(
  trip uuid,
  seats integer
) returns uuid language plpgsql security definer set search_path = public as $$
declare
  uid uuid := auth.uid();
  taken int;
  cap int;
  bid uuid;
begin
  if uid is null then raise exception 'Not signed in'; end if;
  if seats is null or seats < 1 then raise exception 'Need at least one seat'; end if;
  select t.seats into cap from public.trips t where t.id = trip;
  if cap is null then raise exception 'Unknown trip'; end if;
  select coalesce(sum(b.seats), 0) into taken from public.bookings b
    where b.trip_id = trip and b.status = 'held';
  if taken + seats > cap then raise exception 'That departure is full'; end if;
  insert into public.bookings (user_id, trip_id, seats)
  values (uid, trip, seats)
  returning id into bid;
  return bid;
end;
$$;

grant execute on function public.hold_trip(uuid, integer) to authenticated;
grant execute on function public.is_staff() to authenticated;
