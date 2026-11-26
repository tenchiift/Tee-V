# 👑 KingPanel — RUN BOOK

## WHAT YOU NOW OWN
The identical logic to the panel we spent days dissecting:
`/id/<ID>` personal links → registry → device-fenced redirects → billboards →
instant remote swaps → password admin desk. All in ONE file, zero dependencies,
flaws of the original patched (persistent device cookie, login rate-limit,
uniform errors, HMAC sessions, atomic storage + backups).

## QUICKSTART (any machine with Node)
    node server.js                    → generated password prints ONCE
    PORT=8080 ADMIN_PASSWORD=mysecret node server.js
Desk: http://localhost:3000/admin   Public link form: http://localhost:3000/id/<ID>

## DEPLOY RECIPES
- Termux (Android becomes the host): pkg install nodejs → node server.js
- Render/Railway/Fly: push repo, start cmd `node server.js`,
  set env PORT + ADMIN_PASSWORD. Health check `/api/auth`.
- Behind HTTPS proxy: fine automatically (Secure cookies flip via x-forwarded-proto).

## THE 2-LINK EXPERIENCE (identical to the original seller flow)
LINK 1 (playlist):  https://YOUR-HOST/id/budi001
LINK 2 (EPG):       any XMLTV url (theirs used tinyurl; use anything)
Customer pastes both into OTT Navigator → identical behavior to kingid.

## POWERS (from /admin desk)
- ADD ID         → instant personal link, world-ready
- UPDATE URL     → every customer's player follows on NEXT REFRESH (the real magic)
- DEVICE LIMIT   → per-ID; overflow device receives billboard m3u "LIMIT REACHED"
- WIPE DEVICES   → release ban / seat change without touching the player
- EXPIRY         → date field; empty = immortal (their expiry bug, preserved as feature)
- STATS          → total hits, unique devices, per-device hit counts, last click

## FOR YOUR CUSTOM IPTV APP (client integration rules)
1. Provider field: GET `https://HOST/id/<ID>` — follow 3xx redirects (standard).
   If your player/webview cannot follow redirects: append `&raw=1` → the server
   FETCHES the upstream and returns the playlist BODY inline (tested, 200 #EXTM3U).
2. Identify devices deterministically: append `&did=<persistent-uuid>` from your
   app (androidId/build.serial is fine). Cookie-less players then behave perfectly.
3. Poll schedule: re-fetch provider URL on app start + every 4-6h → picks up
   remote swaps automatically. Treat billboard body (starts `#EXTINF...LIMIT`)
   as "banned/limited" state in your UI.
4. EPG field: second link, load as usual (user-provided EPG source).

## FILES
- server.js        the whole kingdom
- data.json        registry (created on first boot; delete to reset)
- data.backup.json rolling backup every ~20 writes

## SECURITY DELTAS vs the original
✔ login rate-limit (12/10min → 429)      [original: unlimited]
✔ persistent device cookies               [original: minted fresh per request → false bans]
✔ HMAC-signed expiring sessions           [original: opaque-but-unauditable]
✔ uniform delayed auth errors             [original: instant oracle]
✔ atomic writes + backups                 [original: Google Sheet race roulette]
NOTE: playlist CONTENT legality is the operator's business — keep your sources clean.
