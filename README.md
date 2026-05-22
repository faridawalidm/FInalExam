# Student Course Registration System — Deployment Guide

A complete web-based course registration system for the AUC Onsi Sawiris
School of Business. Built with **React** (frontend) and **Supabase**
(backend database + REST API).

> The app works **immediately on first open** using a built-in local
> fallback backend (localStorage). To satisfy the "online database"
> requirement, follow Part B to connect the real Supabase backend.

---

## What's included

| File | Purpose |
|---|---|
| `index.html` | The entire app — frontend + API layer, single file, zero build step |
| `supabase-setup.sql` | Creates the backend database table |
| `README.md` | This guide |

The single-file design means deployment is **drag-and-drop** — no `npm install`,
no build, no server config.

---

## Marking criteria coverage

**1. Frontend (HTML/CSS/JS/React)** — React app with a professional editorial
theme, responsive grid layout, and every required form element: text fields,
dropdowns (`<select>`), checkboxes, radio buttons, textarea, and submit button.
Live client-side validation on every field.

**2. Backend logic** — A clean `API` layer with two endpoints
(`getRegistrations`, `createRegistration`). Supabase auto-generates a REST API
over the `registrations` table; the SQL script defines the schema and access
policies. Form submissions are processed, validated, and stored.

**3. Integration & hosting** — The frontend calls Supabase via the official
JS client. Deploy the static file to Netlify/Vercel/GitHub Pages for one
public link.

---

## Part A — Deploy the frontend (pick ONE)

### Option 1 · Netlify Drop (fastest, ~30 seconds)
1. Go to <https://app.netlify.com/drop>
2. Drag the **`course-reg` folder** onto the page.
3. Netlify gives you a public link instantly — that's your submission link.

### Option 2 · Vercel
1. Push the folder to a GitHub repo.
2. Go to <https://vercel.com> → New Project → import the repo.
3. Framework preset: **Other**. Deploy. Done.

### Option 3 · GitHub Pages
1. Create a GitHub repo, upload `index.html`.
2. Repo → Settings → Pages → Source: `main` branch, `/root`.
3. Your link: `https://<username>.github.io/<repo>/`

---

## Part B — Connect the live Supabase backend

The app runs without this, but for full marks connect the real database:

1. Create a free project at <https://supabase.com>.
2. Open **SQL Editor** → paste the contents of `supabase-setup.sql` → **Run**.
3. Open **Project Settings → API** and copy two values:
   - Project URL
   - `anon` `public` key
4. In `index.html`, find the **CONFIG** block near the top of the script:
   ```js
   const SUPABASE_URL = "https://YOUR-PROJECT.supabase.co";
   const SUPABASE_KEY = "YOUR-ANON-PUBLIC-KEY";
   ```
   Replace both with your values.
5. Re-deploy (drag the folder to Netlify again, or push to GitHub).

The app auto-detects the keys: once set, it switches from the local
fallback to the live Supabase database. The "Records" tab will then read
real rows from the cloud.

---

## How it works

- **Catalog tab** — browse 8 seeded courses, search/filter by department,
  see live seat availability, add courses to a cart.
- **Register tab** — a full enrollment form. Validates the 9-digit AUC ID,
  email format, required fields, and enforces the 18-credit maximum.
  On submit, the record is written to the backend.
- **Records tab** — reads all submitted registrations back from the
  database and shows them in a table.

The `anon` key is safe to expose in frontend code — that is its intended
use. Row Level Security policies (in the SQL script) control what it can do.
