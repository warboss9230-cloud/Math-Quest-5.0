# Math Quest 5.0

A mobile-first learning game starter project for Nursery through Class 10.

## Features
- Class selection: Nursery, LKG, UKG and Classes 1–10
- Study Book library with beginner lessons and browser text-to-speech
- Quiz, Math Race and Boss Battle modes
- XP, coins, trophies, pet and daily treasure
- Local progress saved in browser storage
- Optional Supabase email authentication and progress sync

## Run locally
Because this project uses JavaScript modules, open it through a local web server (for example VS Code Live Server), not by double-clicking `index.html`.

## GitHub Pages
Upload the contents of this folder to the root of a GitHub repository. In repository Settings → Pages, select Deploy from a branch, choose `main` and `/ (root)`.

## Supabase setup
1. Create a Supabase project.
2. Open SQL Editor → New query.
3. Paste and run `supabase/schema.sql`.
4. Open Project Settings → API (or API Keys).
5. Copy the Project URL and publishable/anon key into `js/supabase/config.js`.
6. In Authentication → URL Configuration, add your GitHub Pages URL to the allowed redirect URLs.
7. Test signup and sign-in from the Profile screen.

## Important security notes
- Never place a Supabase `service_role` or secret key in frontend code.
- The included SQL is a starter schema and intentionally does not grant admin write access.
- Client-side XP/coin values are not cheat-proof. For a public leaderboard, move score validation and reward updates into trusted server-side functions (RPC/Edge Functions).
- Parent-child linking, admin panel and secure leaderboard moderation need additional policies and server-side implementation before production use.

## Project structure
- `css/` stylesheets
- `js/core/` app state and navigation
- `js/features/` game, study book, levels and rewards
- `js/supabase/` connection and auth
- `data/` learning data
- `supabase/` database SQL
- `assets/` media assets (add your own licensed images and audio)
