# Jhotpot Live

Responsive sports match centre with Supabase private admin, public match listings, authorized HLS playback, and an optional automatic Sportmonks football score feed.

## Included
- Public match centre with Cricket / Football / Other filters and search
- Private admin authenticated through Supabase Auth and protected by Row Level Security
- Manual match creation, editing, deletion, status and score updates
- Optional automatic football live scores and today/tomorrow fixtures via a Supabase Edge Function
- Provider token and Supabase service-role key remain server-side
- HLS player for authorized HTTPS streams

## Important data coverage
The Sportmonks free football plan is limited to selected competitions (currently two fixed leagues plus two rotating top leagues) and 180 requests/hour. It is not a full worldwide free feed. Cricket data is a separate paid product; no free forever cricket plan is advertised. Confirm plan coverage and rights before relying on any provider.

## Deploy
See `SETUP-BN.txt` for the one-time deployment checklist. The existing Supabase project needs `upgrade-live-data.sql`, the Edge Function in `supabase/functions/sports-data`, and the `SPORTMONKS_API_TOKEN` server secret.

Never put a provider token or Supabase service-role key in `config.js` or GitHub. Only the Supabase project URL and publishable key belong in the browser config.
