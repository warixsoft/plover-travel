insert into public.trips (id, title, region, nights, seats, price_cents, starts_on) values
  ('aaaa1111-1111-4111-8111-111111111111', 'Skye on foot', 'Hebrides', 5, 12, 89000, '2025-05-12'),
  ('bbbb2222-2222-4222-8222-222222222222', 'Slow trains to Porto', 'Portugal', 6, 10, 112000, '2025-06-03'),
  ('cccc3333-3333-4333-8333-333333333333', 'Night ferries, Aegean', 'Greece', 8, 8, 145000, '2025-07-18'),
  ('dddd4444-4444-4444-8444-444444444444', 'Lakes without a car', 'Cumbria', 3, 14, 42000, '2025-04-25');

insert into auth.users (
  instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token
) values
(
  '00000000-0000-0000-0000-000000000000',
  '77777777-7777-4777-8777-777777777777',
  'authenticated', 'authenticated', 'iris@plover.test',
  crypt('plover-iris', gen_salt('bf')),
  '2025-03-18 09:00:00+00',
  '{"provider":"email","providers":["email"]}',
  '{"full_name":"Iris Chen"}',
  '2025-03-18 09:00:00+00', '2025-03-18 09:00:00+00', '', ''
),
(
  '00000000-0000-0000-0000-000000000000',
  '88888888-8888-4888-8888-888888888888',
  'authenticated', 'authenticated', 'desk@plover.test',
  crypt('plover-desk', gen_salt('bf')),
  '2025-03-18 09:02:00+00',
  '{"provider":"email","providers":["email"]}',
  '{"full_name":"Desk","role":"staff"}',
  '2025-03-18 09:02:00+00', '2025-03-18 09:02:00+00', '', ''
)
on conflict (id) do nothing;
