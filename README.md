# Plover

Small group trips. A hold is a hold, not a ticket. We still send the packing list by email.

![Landing](docs/landing.png)

The list:

![Trips](docs/trips.png)

On the phone:

![Phone](docs/mobile.png)

## Run

```
cp .env.example apps/web/.env.local
cd apps/web && npm install && npm run dev
```

```
cd apps/mobile
flutter pub get
flutter run --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...
```

- `iris@plover.test` / `plover-iris` — guest
- `desk@plover.test` / `plover-desk` — staff
