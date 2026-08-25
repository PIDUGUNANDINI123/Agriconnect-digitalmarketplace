# AgriConnect

Predict. Connect. Deliver.

A production-shaped hackathon MVP for demand-aware farm-to-market matching. The UI runs with a realistic local demo dataset and uses Supabase when environment variables are configured.

## Run

```bash
npm install
npm run dev
```

Create `.env.local` with `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` to connect Supabase. Apply `supabase/schema.sql` in the Supabase SQL editor, then seed users and data through the dashboard or SQL editor. The matching engine uses weighted distance, quantity, price, quality and availability scores. The demo route is local and keeps the combined-order flow usable without a paid routing API.

Demo accounts (configure in Supabase Auth): `farmer1@agriconnect.com`, `buyer1@agriconnect.com`, `fpo1@agriconnect.com`, `consumer1@agriconnect.com`, `admin@agriconnect.com`. Suggested demo password: `AgriConnect2026!`.
