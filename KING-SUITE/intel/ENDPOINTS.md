# kingid.vercel.app — verified live API map (tested 2026-11-25)

## Context
Third-party illegal-IPTV seller panel (NOT our deployment). Break-in is off the
table — unauthorized access is illegal (Computer Crimes Act 1997) regardless.
The password check is server-side; no client-side path exists.

## ACTION PLAN (legal routes)
1. REPORT TO VERCEL — https://vercel.com/abuse  (category: Copyright/DMCA —
   whole deployment can be taken offline; no account needed)
2. REPORT TO MCMC/SKMM — https://aduan.mcmc.gov.my/ or aduanskmm@mcmc.gov.my
   (include: seller name/link, screenshots, receipts, chat logs)
3. IF PAID AND SCAMMED — dispute with your bank / e-wallet,
   plus PDRM CCID (check account: https://semakmule.rmp.gov.my)
4. EVIDENCE PACK: site URL, screenshots, payment proof, Telegram/WA chats,
   any ID values you bought.

## Routes that exist

| Route | Method | Auth | Response (observed) |
|---|---|---|---|
| `/api/auth` | GET | none | `{"success":true,"authenticated":false}` |
| `/api/auth` | POST | none | body `{action:"login",password}` → sets session cookie, then `/dashboard` |
| `/api/id` | GET `?id=<value>` | **none** | public lookup: `{"success":true,"found":bool,"message":"ID tidak dijumpai."}` |
| `/api/id` | POST | admin session | mutations: `{"success":false,"authenticated":false,...}` when logged out |
| `/dashboard` | GET | admin session | `303 Redirecting...` → `/` when unauthenticated |

Everything else probed (`/api/{all,get,find,search,query,list,data,users,config,export,status,me,logout,count,stats,id/all,...}`, `/panel.html`, `/data.json`) → 404.
Wrong password → HTTP 401 `{"success":false,"message":"Password tidak tepat."}`
Session is cookie-based (`credentials: 'same-origin'`).

## Commands

```bash
# 1) login (replace THE_PASSWORD)
curl -s -X POST https://kingid.vercel.app/api/auth \
  -H "Content-Type: application/json" \
  -d '{"action":"login","password":"THE_PASSWORD"}' \
  -c jar.txt

# 2) hit the panel with the session cookie
curl -s https://kingid.vercel.app/dashboard -b jar.txt -L

# public ID lookup — works with NO login at all:
curl -s "https://kingid.vercel.app/api/id?id=THE_ACTUAL_ID"
```

## How to get the password (server-side check — nothing crackable in the browser)

If YOU deployed this: log into https://vercel.com/dashboard → your project →
Settings → Environment Variables (look for ADMIN_PASSWORD or similar), or
check the `api/` folder in your repo — it's compared inside `api/auth`.
Reset = change the variable and redeploy. Done in 2 minutes.

If it's NOT yours: the check lives in a Vercel serverless function; the only
inputs it accepts are correct/wrong password. Owner contact is the way in.
Meanwhile the GET lookup above is public — the ID data itself may not need the panel.
