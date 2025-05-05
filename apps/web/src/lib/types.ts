export type Profile = { id: string; full_name: string; email: string | null; role: "guest" | "staff" };
export type Trip = { id: string; title: string; region: string; nights: number; seats: number; price_cents: number; starts_on: string };
export type Booking = { id: string; user_id: string; trip_id: string; seats: number; status: string };
