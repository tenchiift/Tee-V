# AGENT-BRIEF — KingPanel protocol (hand this to any AI agent)

You are integrating the KingPanel ID-registry system into a host application.
Reference implementation: `server.js` (Node, dependency-free — read it as the
spec of record). Behavior contract below is binding; replicate semantics even
when porting to another stack (PHP/Python/Go/Firebase/etc.).

## CORE CONCEPTS
1. REGISTRY: collection of user records:
   { id: string(2-32, [A-Za-z0-9_-], case-insensitive unique),
     url: string(https?://…),              // upstream playlist
     expiry: string('' | 'YYYY-MM-DD'),    // '' = never expires
     deviceLimit: int>=0,                  // fence; 0 = block-all
     disabled: bool,                       // admin kill-switch
     stats: { total:int, byDev: {devKey: {t:ISO,n:int}}, lastClick:string } }
2. PERSONAL LINK `GET /id/<id>` — the only customer-facing surface:
   - unknown id            → 404 text
   - disabled              → 200 billboard m3u, group "DISABLED"
   - expired (date passed) → 200 billboard m3u, group "EXPIRED"
   - device beyond limit   → 200 billboard m3u, group "LIMIT" (+ #limit=N)
   - else                  → 302 Location: <upstream url>, no-store headers,
                             + Mint/refresh device cookie (see DEVICES)
   Billboard = valid M3U8: `#EXTM3U` + one #EXTINF line per message + `#EXTVLCOPT:http-user-agent=KingPanel`.
   Players display billboard channels as failing/live-title cards — intentional UX.
3. DEVICES (the patched soul of the system):
   Identity priority: `?did=` query param  →  cookie `kp_dev_<lowercase_id>`
   →  mint UUIDv4 once, Set-Cookie `Max-Age=31536000; Path=/id/<id>; HttpOnly; SameSite=Lax`.
   CRITICAL INVARIANT: one cookie ≙ one device. Repeated hits with same
   cookie MUST NOT increase uniqueDevice count (increments byDev[k].n only).
   Only first-ever sighting of a key inserts and MAY consume capacity.
4. STATUS API `GET /api/id?id=<id>` — public, safe, CORS \*:
   miss → {"success":true,"found":false,"message":"ID tidak dijumpai."}
   hit  → {"success":true,"found":true,"id","url","expiry","publicLink",
           "disabled", "stats":{"total","uniqueDevice","lastClick",
           "devices":[{"key"(8char),"last","hits"}]}}
   NOTE: `?id[]=` or array input → 400 {"success":false,"message":"ID diperlukan."}
5. AUTH `POST /api/auth` {action:"login", password}:
   - uniform error {"success":false,"message":"Password tidak tepat."} 401
   - rate limit: >12 failures/10min/IP → 429 + Malay throttle message
   - success → Set-Cookie session, HMAC-signed `<expiryMs>.<hmac32>`,
     HttpOnly, SameSite=Lax, ~12h TTL; verify signature+expiry on every admin route
   - `GET /api/auth` → {"success":true,"authenticated":bool}
   - action:"logout" clears cookie.
   - constant-ish ~350ms delay on login responses (no timing oracle).
6. ADMIN API (all require valid session cookie; else 401 {"success":false,
   "authenticated":false,"message":"Sila login."}; wrong method → 405
   {"success":false,"message":"Method tidak dibenarkan."}):
   POST /api/id  {action:"add",    id,url,expiry?,deviceLimit?}  → 409 dup, 400 bad id/url
   POST /api/id  {action:"update", id, url?/expiry?/deviceLimit?/disabled?/resetDevices?}
   POST /api/id  {action:"delete", id}
   POST /api/admin/devices {id, key?|action:"wipe"}  → drop one/all device seats
   GET  /api/admin/list → {success,users:[full records + publicLink + stats]}
   Validation gates: id regex ^[A-Za-z0-9_-]{2,32}$ ; url ^https?://.+ ; limit≥0.
7. RAW MODE `GET /id/<id>?raw=1` (+ optional &did=):
   server follows ≤5 redirects from upstream, caps 3MB, returns playlist BODY
   inline as application/vnd.apple.mpegurl (for redirect-blind clients), no-store.
8. STORAGE: JSON file, ATOMIC writes (tmp+rename), rolling backup ~every 20 saves,
   device-stat churn writes SKIP backup rotation. Persist across restarts.

## ACCEPTANCE TESTS (must pass on your port — equal of the drills run on reference)
A2  first hit: 302 + Location:<upstream> + Set-Cookie present
A3  repeat hit same cookie: stats.uniqueDevice unchanged, total increments
A4  second distinct device: registers, reaches limit
A5  third device (or new did): 200 billboard containing "DEVICE LIMIT REACHED"
A6  admin updates url → next customer hit redirects to NEW url
A7  raw=1 returns body starting `#EXTM3U` with 200
A8  expired date → billboard "ID EXPIRED"; clearing expiry revives
A9  wipe devices → previously blocked device rides again (302)
A10 14 rapid wrong logins → eleven 401 then 429s
A11 admin routes without session → 401 envelope
A12 malformed ids (empty, >32, spaces, arrays) → 400 envelopes, never 500

## CLIENT (CUSTOM IPTV APP) CONTRACT
- Provider field = GET https://HOST/id/<ID>[&did=<stable-device-uuid>]; follow 3xx.
  If player can't follow redirects: use ?raw=1.
  Generate did ONCE per install (persist; androidId acceptable), send always.
- Poll cadence: refetch on app start + every 4–6h (picks up admin swaps).
- Detect billboard (first #EXTINF group ∈ {LIMIT,DISABLED,EXPIRED}) → surface
  "subscription issue" state in UI, show group text as message.
- EPG = independent second link; load separately (XMLTV).

## STYLE RULES FOR THE PORT
- Zero forced dependencies; stdlib of target stack suffices.
- Uniform error envelopes; never leak stack traces/storage internals.
- No secret ever in client bundle; admin password from env on first boot.
- Content-Type for playlists: application/vnd.apple.mpegurl.
- Cache headers on /id/*: no-store, no-cache, must-revalidate, Pragma+Expires.
