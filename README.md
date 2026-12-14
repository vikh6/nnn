# November 2026 Chess Hours Submission

A one-page HTML form for the NNN high-school chess club. It verifies Chess.com and/or Lichess account ownership, totals November 2026 live-game time, and inserts one row into Supabase.

## Supabase setup

1. Create a Supabase project.
2. Open the Supabase SQL Editor and run `supabase.sql`.
3. In Project Settings > API, copy:
   - Project URL
   - `anon` / public key
4. In `index.html`, replace the empty `SUPABASE_URL` and `SUPABASE_ANON_KEY` values.

The SQL enables row-level security and grants only anonymous inserts. Do not add the service-role key to this website.

## GitHub Pages deployment

1. Create a GitHub repository and upload `index.html`, `README.md`, and `supabase.sql`.
2. Open repository Settings > Pages.
3. Set Source to `Deploy from a branch`, select the repository's default branch, and use the root folder.
4. Open the generated GitHub Pages URL.

No build or dependency installation is required.

## Local test

From this folder, run:

```powershell
python -m http.server 8000
```

Then open `http://localhost:8000`.

## Calculation notes

- Reporting period: `2026-11-01T00:00:00-04:00` through `2026-12-01T00:00:00-05:00`, end exclusive.
- Chess.com live games use PGN UTC start metadata. If reliable start metadata is unavailable, the game is omitted.
- Chess.com profile verification can remain cached for up to 12 hours.
- Lichess correspondence games and invalid timestamps are excluded.
