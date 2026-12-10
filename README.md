# Poop Toss

A phone-friendly throwing game. Plain HTML, no build step: host this folder anywhere that serves static files.

## Files
- `index.html` – the whole game
- `config.js` – leaderboard settings (empty = scores stay on each phone)
- `supabase.sql` – one-time database setup for a shared leaderboard
- `manifest.webmanifest`, `sw.js`, `icons/` – let players install it to their home screen and play offline

## Shared leaderboard (optional, free)
1. Create a free project at supabase.com.
2. In the project: **SQL Editor → New query**, paste `supabase.sql`, press **Run**.
3. Optional: run `supabase-limit-10.sql` the same way to keep only each name's 10 best scores.
4. In **Project Settings → API**, copy the **Project URL** and the **anon public** key into `config.js`.

The anon key is designed to be public. The database rules only allow reading the board and adding new scores.
Players type a name; there are no logins, so scores are on the honor system.

## Updating
After changing any file, bump `VERSION` in `sw.js` so installed copies pick up the change.

## Installing on a phone
- iPhone: open the link in Safari → Share → **Add to Home Screen**.
- Android: open the link in Chrome → menu → **Install app** (or Add to Home screen).
