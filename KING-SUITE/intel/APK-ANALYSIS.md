# APK FORENSICS — "OTT Navigator v1.7.5.1 Premium MOD King Legacy.apk"
Analysed 2026-11-26 · SHA-256 72b54f3e5ab01f28deca5a86a75e25f6c527543e8425e31a5014d2e766c528ac

## STRUCTURE
- Stock OTT Navigator build, pkg unchanged: studio.scillarium.ottnavigator
- label "OTT Navigator", versionName 1.7.5.1, 4 dex (≈18 MB), ffmpeg/rtmp/zstd natives
- Build chain stamps: 2026-04-15; assets = HMS/applovin cert bundles, dexopt, fonts
- Root "src/" = protobuf .proto artifacts; root "v1.7.5.1" = empty zip dir entry

## WHO MADE IT
- Signer: SELF-SIGNED, C=IN only, serial 0x45ebf97a, valid 2020→2045 —
  generic repack-mill identity. NOT Google Play, NOT any King Legacy entity.
- Ownership verdict: King Legacy DID NOT BUILD this. They renamed an existing
  community crack and redistributed it. Third occurrence of the same M.O.:
  borrowed assets wearing their sticker (Drive files, community EPG, now APK).

## HOW "PREMIUM" IS UNLOCKED
- com.android.vending / IInAppBillingService: 0 occurrences across ALL dex
- ⇒ Play Billing removed STATICALLY at build time; entitlement never phones home.
  Pure offline crack. No license server, no key exchange, nothing dynamic.

## URL INVENTORY (124 unique, classified)
- Official OTT Navigator ops: app.ott-nav.com (+/service/addprovider?device=,
  remote provisioning), companion.ott-nav.com/api.php with MIRRORS
  gavanapp.net/api.php + app.appnovatica.com/api.php
- Built-in portal protocols: api.strah.ws/check.php (Ott-Play/CTPAX HD,
  pl.piktv.top, pl.korona-tv.top), myott.tv, epg.one, epgshare01…
- Player/reference content: TMDB, opensubtitles, exoplayer/DASH test streams
- Ad SDK telemetry: huawei hicloud, applovin, unity3d, gatewayprotocol
- SELLER INFRASTRUCTURE IN BINARY: **ZERO**
  (kingid / vercel / workers.dev / tinyurl / drive / srlegacy = absent.
   10 case-insensitive greps tripped ONLY on "TRACKING_ID" substring overlaps.)

## STRATEGIC READ
- Contains: no panel password, no sheet ID, no worker keys, no hidden config.
- Its only asset = free premium playback features. Perfect vessel for the
  FREE-legit playlist doctrine (SETUP-SUCCESS.md); pairs with iptv-org + RTM Klik.
- Any claim that "the seller's app unlocks their system" is myth — the coupling
  lives solely in the URL they email you, which our dossier already dominates.
