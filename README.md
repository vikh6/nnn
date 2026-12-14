# November 2026 Chess Hours Submission

A one-page HTML form for the NNN high-school chess club. It verifies Chess.com and/or Lichess account ownership, totals November 2026 live-game time, and inserts one row into Supabase.

## Calculation notes

- Reporting period: `2026-11-01T00:00:00-04:00` through `2026-12-01T00:00:00-05:00`, end exclusive.
- Chess.com live games use PGN UTC start metadata. If reliable start metadata is unavailable, the game is omitted.
- Chess.com profile verification can remain cached for up to 12 hours.
- Lichess correspondence games and invalid timestamps are excluded.
