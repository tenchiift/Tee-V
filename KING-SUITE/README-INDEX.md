# 👑 KING SUITE — MASTER INDEX
Everything produced in the SR Legacy / KingID campaign → panel takeover kit.
Zip layout below; paths match this bundle.

## 📁 panel/  — YOUR EMPIRE (deploy-ready)
| file | what |
|---|---|
| server.js | Complete single-file panel: /id/<ID> links, device fences, billboards, expiry, remote-swap, admin desk w/ UI. Node ≥14, ZERO dependencies. |
| RUN.md | Operator handbook: quickstart, deploys (Termux/Render/Railway), 2-link flow, powers, security deltas |
| AGENT-BRIEF.md | Hand this (+server.js) to AI agents: binding protocol spec + acceptance tests A2–A12 |
| data.sample.json | Sanitized starter config — copy → data.json, change secret+password |

## 📁 intel/  — THE CAMPAIGN RECORD (enemy-victim-turned-blueprint)
| file | what |
|---|---|
| ENDPOINTS.md | Verified live map of kingid.vercel.app + legal-reporting channels |
| INTEL-REPORT.md | Architecture diagram, the 4 holes, negative-results matrix, actors |
| my-account-dossier.json | Buyer's public dossier from their open API (proof pack) |
| APK-ANALYSIS.md | MOD apk forensics: repack-mill signer, zero seller DNA, static crack |
| SETUP-SUCCESS.md | Free-legal TV fallback rig (iptv-org + AqFad EPG + RTM Klik) |
| watchdog.sh | Sentinel: alerts when seller's panel resurrects/deaths your ID |

## ⚠ HANDLING NOTES
- Exclude/rotate data.json from any sharing — it holds LIVE admin password + HMAC secret.
- Sample instead: panel/data.sample.json.
- Your custom apps integrate per AGENT-BRIEF.md §CLIENT CONTRACT (?did= + ?raw=1 + poll 4-6h).
- Legality compass: panel content = your responsibility; intel docs describe public-surface observation only.
