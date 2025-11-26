## FitBuddy Coach–Client MVP

A small full‑stack system for tracking client progress and enabling communication between coach and client, built for easy deployment on Vercel.

### Tech Stack

- **Frontend**: React + Vite (TypeScript), React Router.
- **Backend**: Vercel serverless functions in `/api` (Node + TypeScript).
- **Database & Storage**: Supabase (Postgres + Storage bucket for photos).

### Core Features

- **Coach creates client plans**
  - Add clients with basic information.
  - Create weekly workout + nutrition plans per client.
- **Client progress logging**
  - Clients log workouts, measurements, daily compliance, and notes.
  - Optional photo uploads stored in Supabase Storage.
- **Coach dashboard**
  - Compliance % over the last 7 days.
  - Simple trends for weight change and compliance per client.
  - List of pending check‑ins that need coach review.

### Project Structure

- `src/`
  - `App.tsx` – routing and main layout.
  - `pages/CoachDashboard.tsx` – overview metrics and pending check‑ins.
  - `pages/ClientsPage.tsx` – client list and create form.
  - `pages/ClientDetailPage.tsx` – per‑client plans, recent logs, pending check‑ins.
  - `pages/ClientPortalPage.tsx` – daily check‑in portal for a client.
  - `services/` – API calling helpers (clients, plans, logs, dashboard).
  - `lib/supabaseClient.ts` – browser Supabase client (optional future use).
  - `types.ts` – shared TypeScript types for core tables.
- `api/`
  - `_supabaseServer.ts` – server‑side Supabase client using service role key.
  - `clients.ts`, `clientById.ts` – list/create/update clients.
  - `plans.ts` – create/list weekly plans.
  - `logs-workouts.ts` – log/get workout logs.
  - `logs-measurements.ts` – log/get measurements.
  - `checkins.ts` – create/list/update check‑ins (including pending flag).
  - `uploads-photo.ts` – upload base64 images to Supabase Storage and record URLs.
  - `dashboard-summary.ts` – aggregates compliance, trends, and pending check‑ins.
- `supabase.schema.sql` – schema you can paste into Supabase SQL editor.
- `vercel.json` – Vercel build + functions configuration.

### Supabase Setup

1. **Create a Supabase project** in the Supabase dashboard.
2. Open the **SQL Editor**, paste the contents of `supabase.schema.sql`, and run it.
3. In **Storage**, create a bucket named `progress-photos` (or your own name) and allow public access for demo purposes.
4. Copy the following values from your Supabase project settings:
   - `SUPABASE_URL`
   - `SUPABASE_ANON_KEY`
   - `SUPABASE_SERVICE_ROLE_KEY`

### Environment Variables

Set these environment variables:

- For **Vite frontend** (used at build/runtime in the browser):
  - `VITE_SUPABASE_URL` = your Supabase URL
  - `VITE_SUPABASE_ANON_KEY` = your Supabase anon key
- For **Vercel serverless functions**:
  - `SUPABASE_URL` = your Supabase URL
  - `SUPABASE_SERVICE_ROLE_KEY` = Supabase service role key
  - `SUPABASE_PHOTO_BUCKET` = `progress-photos` (or your bucket name)

On Vercel, you configure these in **Project Settings → Environment Variables**.

### Running Locally

1. Install dependencies:

```bash
npm install
```

2. Create a `.env` file (optional for local dev) with the variables above, or export them in your shell.

3. Start the dev server:

```bash
npm run dev
```

4. Open the app in your browser (Vite will show you the local URL, usually `http://localhost:5173`).

### Deploying to Vercel

1. Push this project to a GitHub/GitLab/Bitbucket repository.
2. In Vercel:
   - Create a new project from that repository.
   - Vercel should auto‑detect **Vite** and use `npm run build` with `dist` as output.
   - Ensure `vercel.json` is committed so `/api/*.ts` are treated as Node functions.
3. In **Project Settings → Environment Variables**, add all the Supabase variables described above.
4. Trigger a deploy. After it completes, Vercel will give you a live URL.

### How to Demo to Your Manager

- **Coach dashboard**: Visit `/coach/dashboard` on the deployed URL to see:
  - Total clients, average 7‑day compliance %, active plans, and pending check‑ins.
- **Manage clients & plans**:
  - Go to `/coach/clients`.
  - Add a few demo clients and create weekly workout + nutrition plans for them.
- **Client daily logging**:
  - For any client ID, open `/client/{client_id}` (you can copy the ID from the URL of the client detail page).
  - Use the form to log workouts, measurements, daily compliance, notes, and an optional photo.
- **Review check‑ins**:
  - Pending check‑ins appear on the dashboard and the client detail page.

This is intentionally unauthenticated for the MVP (anyone with the URL can act as coach or client), which keeps the implementation simple for demo and Vercel deployment. You can later add real authentication and more detailed analytics on top of this base. 


