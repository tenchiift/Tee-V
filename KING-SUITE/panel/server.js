#!/usr/bin/env node
/*
 * ═══════════════════════════════════════════════════════════════
 *  KingPanel v1.0 — single-file IPTV ID panel
 *  Same logic as the "kingid" panel: personal /id/<name> links,
 *  device counting, auto-ban playlist, expiry, remote URL swap,
 *  password-gated admin desk. Flaws patched:
 *   ✔ persistent device cookies (their bug: new cookie every hit)
 *   ✔ login rate-limiting (they had NONE — 25/25 free passes)
 *   ✔ signed HMAC session, uniform auth errors
 *   ✔ atomic JSON storage + rolling backup
 *  Zero dependencies. Node >= 14. Runs on: laptop / VPS / Termux /
 *  Render / Railway / Fly. PORT + ADMIN_PASSWORD via env or auto-gen.
 * ═══════════════════════════════════════════════════════════════
 */
'use strict';
const http = require('http'),
      fs   = require('fs'),
      path = require('path'),
      crypto = require('crypto');

const PORT = parseInt(process.env.PORT || '3000', 10);
const FILE = path.join(__dirname, 'data.json');
const BACKUP = path.join(__dirname, 'data.backup.json');
const BAK_EVERY = 20;                     // saves per backup rotation

/* ─── storage ─────────────────────────────────────────────── */
let db, saveCount = 0;
function load() {
  try { return JSON.parse(fs.readFileSync(FILE, 'utf8')); }
  catch (e) {
    const fresh = { secret: null, adminPassword: null, users: [], settings: { deviceLimitDefault: 1 } };
    fresh.secret = crypto.randomBytes(24).toString('hex');
    fresh.adminPassword = process.env.ADMIN_PASSWORD || String(100000 + Math.floor(Math.random() * 900000));
    return fresh;
  }
}
function save(nobackup) {
  if (!nobackup && ++saveCount % BAK_EVERY === 1) {
    try { fs.copyFileSync(FILE, BACKUP); } catch (e) {}
  }
  const tmp = FILE + '.tmp';
  fs.writeFileSync(tmp, JSON.stringify(db, null, 1));
  fs.renameSync(tmp, FILE);
}
db = load();
if (!db.secret) db.secret = crypto.randomBytes(24).toString('hex');
if (!db.adminPassword) db.adminPassword = process.env.ADMIN_PASSWORD || String(100000 + Math.floor(Math.random() * 900000));

/* ─── helpers ─────────────────────────────────────────────── */
function uid4()      { return crypto.randomUUID ? crypto.randomUUID() : crypto.randomBytes(16).toString('hex'); }
function sign(v)     { return crypto.createHmac('sha256', db.secret).update(v).digest('hex').slice(0, 32); }
function parseCookies(req) {
  const out = {}; (req.headers.cookie || '').split(';').forEach(p => {
    const i = p.indexOf('='); if (i > 0) out[p.slice(0, i).trim()] = decodeURIComponent(p.slice(i + 1).trim());
  }); return out;
}
function getUser(id) { const k = String(id || '').toLowerCase(); return db.users.find(u => u.id.toLowerCase() === k); }
function newUserObj(id, url, expiry, limit) {
  return { id, url, expiry: expiry || '', deviceLimit: limit != null ? limit : db.settings.deviceLimitDefault,
           disabled: false, created: new Date().toISOString(),
           stats: { total: 0, byDev: {}, lastClick: '' } };
}
function secureFlag(req) { return (req.headers['x-forwarded-proto'] || '').includes('https') ? '; Secure' : ''; }

/* rate limiter for login — the shield the original never had */
const attempts = new Map();
function tooMany(ip) {
  const now = Date.now(), win = 10 * 60 * 1000, max = 12;
  const arr = (attempts.get(ip) || []).filter(t => now - t < win);
  arr.push(now); attempts.set(ip, arr);
  return arr.length > max;
}

function send(res, code, body, hdrs) {
  const h = Object.assign(hdrs || {});
  h['Content-Length'] = Buffer.byteLength(body);
  res.writeHead(code, h); res.end(body);
}
function json(res, obj, code, hdrs) {
  send(res, code || 200, JSON.stringify(obj), Object.assign({'Content-Type':'application/json; charset=utf-8',
       'Access-Control-Allow-Origin':'*'}, hdrs || {}));
}
function redirect(res, loc, extra) {
  send(res, 302, '', Object.assign({ Location: encodeURI(loc), 'Cache-Control': 'no-store',
       Pragma: 'no-cache', 'Access-Control-Allow-Origin': '*' }, extra || {}));
}

/* billboard playlist — the ban mechanic, but honest & reversible */
function banPlaylist(reason, extra) {
  const msgs = [
    ['#EXTM3U', ''],
    ['', ''],
    ['BILLBOARD GENERATOR', '# reason: ' + reason],
  ];
  const lines = [' DEVICE LIMIT REACHED', ' YOUR ID WAS DISABLED', ' ID EXPIRED', ' CONTACT THE ADMIN'];
  let out = '#EXTM3U\r\n';
  const chosen = reason === 'expired' ? [lines[2]] : reason === 'disabled' ? [lines[1]] :
                 reason === 'limit' ? [lines[0]] : lines;
  chosen.forEach((m, i) => {
    out += '#EXTINF:-1 tvg-logo="" group-title="' + reason.toUpperCase() + '",' +
           String(i + 1).padStart(3, '0') + ' ' + m + '\r\n';
    out += '#EXTVLCOPT:http-user-agent=KingPanel\r\n';
  });
  if (extra) out += '#' + extra + '\r\n';
  return out;
}

/* follow up to 5 redirects; stream body (used by ?raw=1) */
function proxyFollow(target, cb) {
  let hops = 0;
  (function go(u) {
    if (++hops > 5) return cb(502, 'too many redirects');
    const mod = u.startsWith('https:') ? require('https') : http;
    mod.get(u, { headers: { 'User-Agent': 'KingPanel/1.0' }, timeout: 15000 }, r => {
      if ([301,302,303,307,308].includes(r.statusCode) && r.headers.location) {
        r.resume(); return go(new URL(r.headers.location, u).toString());
      }
      if (r.statusCode !== 200) { r.resume(); return cb(r.statusCode, 'upstream ' + r.statusCode); }
      let size = 0; const chunks = [];
      r.on('data', c => { size += c.length; if (size > 3 * 1024 * 1024) { r.destroy(); cb(502, 'upstream too large'); cb=null; } else cb && chunks.push(c); });
      r.on('end', () => cb && cb(200, Buffer.concat(chunks)));
      r.on('error', () => cb && cb(502, 'upstream error'));
    }).on('error', () => cb(502, 'upstream unreachable'));
  })(target);
}

/* ─── admin session ───────────────────────────────────────── */
function sessionOK(req) {
  const tok = parseCookies(req)['kp_admin']; if (!tok) return false;
  const dot = tok.lastIndexOf('.'); if (dot < 0) return false;
  const exp = tok.slice(0, dot), sig = tok.slice(dot + 1);
  if (parseInt(exp, 10) < Date.now()) return false;
  const expect = sign('admin:' + exp);
  return crypto.timingSafeEqual(Buffer.from(sig), Buffer.from(expect));
}
function issueSession(res, req) {
  const exp = Date.now() + 12 * 3600 * 1000;
  send(res, 200, JSON.stringify({ success: true }), {
    'Content-Type': 'application/json; charset=utf-8',
    'Set-Cookie': 'kp_admin=' + exp + '.' + sign('admin:' + exp) + '; Max-Age=43200; Path=/; HttpOnly; SameSite=Lax' + secureFlag(req)
  });
}

/* ─── admin API (POST /api/id + /api/admin/*) ─────────────── */
function adminApi(req, res, pathname, body) {
  if (!sessionOK(req)) return json(res, { success: false, authenticated: false, message: 'Sila login.' }, 401);

  /* device revoke: POST /api/admin/devices {id,key} */
  if (pathname === '/api/admin/devices') {
    const u = getUser(body.id); if (!u) return json(res, { success: false, message: 'ID tidak wujud.' }, 404);
    if (body.action === 'wipe') u.stats.byDev = {};
    else if (body.key) delete u.stats.byDev[body.key];
    save(); return json(res, { success: true, stats: publicStats(u) });
  }
  if (req.method !== 'POST' || pathname !== '/api/id')
    return json(res, { success: false, message: 'Method tidak dibenarkan.' }, 405);

  const act = body.action;
  if (act === 'add') {
    const id = String(body.id || '').trim();
    if (!/^[A-Za-z0-9_-]{2,32}$/.test(id)) return json(res, { success: false, message: 'ID mesti 2-32 aksara [A-Za-z0-9_-].' }, 400);
    if (getUser(id))                        return json(res, { success: false, message: 'ID sudah wujud.' }, 409);
    if (!/^https?:\/\/.+/.test(String(body.url || ''))) return json(res, { success: false, message: 'URL tidak sah.' }, 400);
    const u = newUserObj(id, body.url, body.expiry, body.deviceLimit);
    db.users.push(u); save();
    return json(res, { success: true, publicLink: '/id/' + id });
  }
  if (act === 'update') {
    const u = getUser(body.id); if (!u) return json(res, { success: false, message: 'ID tidak wujud.' }, 404);
    if (body.url   !== undefined) { if (!/^https?:\/\/.+/.test(body.url)) return json(res,{success:false,message:'URL tidak sah.'},400); u.url = body.url; }
    if (body.expiry !== undefined) u.expiry = String(body.expiry || '');
    if (body.deviceLimit !== undefined) u.deviceLimit = Math.max(0, parseInt(body.deviceLimit, 10) || 0);
    if (body.disabled !== undefined) u.disabled = !!body.disabled;
    if (body.resetDevices) u.stats.byDev = {};
    save(); return json(res, { success: true });
  }
  if (act === 'delete') {
    const i = db.users.findIndex(u => u.id === body.id);
    if (i < 0) return json(res, { success: false, message: 'ID tidak wujud.' }, 404);
    db.users.splice(i, 1); save();
    return json(res, { success: true });
  }
  return json(res, { success: false, message: 'Action tidak dikenali.' }, 400);
}
function publicStats(u) {
  return { total: u.stats.total, uniqueDevice: Object.keys(u.stats.byDev).length,
           lastClick: u.stats.lastClick,
           devices: Object.entries(u.stats.byDev).map(([k, v]) => ({ key: k.slice(0, 8), last: v.t, hits: v.n })) };
}

/* ─── dashboard SPA (embedded, zero deps) ─────────────────── */
const ADMIN_HTML = `<!DOCTYPE html><html lang="ms"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>KingPanel Admin</title><style>
*{box-sizing:border-box}body{margin:0;padding:20px;min-height:100vh;background:#0f172a;color:#e2e8f0;font-family:Segoe UI,Arial,sans-serif}
.card{max-width:960px;margin:auto;background:#1e293b;border-radius:16px;padding:24px;box-shadow:0 8px 30px rgba(0,0,0,.4)}
h1{font-size:22px;margin:0 0 4px}.sub{color:#94a3b8;font-size:13px;margin-bottom:18px}
input,button{font-size:14px;padding:9px;border-radius:8px;border:1px solid #334155;background:#0f172a;color:#e2e8f0}
input:focus{outline:none;border-color:#38bdf8}button{background:#38bdf8;border:0;color:#06283d;font-weight:bold;cursor:pointer}
button.gray{background:#334155;color:#e2e8f0}button.red{background:#ef4444;color:#fff}table{width:100%;border-collapse:collapse;margin-top:12px;font-size:13px}
th,td{padding:8px;border-bottom:1px solid #334155;text-align:left}th{color:#94a3b8}
.row{display:flex;gap:8px;flex-wrap:wrap;margin:6px 0}.msg{margin-top:10px;font-size:13px;min-height:18px}
.err{color:#f87171}.ok{color:#4ade80}.pill{background:#334155;border-radius:6px;padding:2px 6px;font-size:11px}
details{margin:4px 0}summary{cursor:pointer;color:#7dd3fc}</style></head><body><div class="card">
<h1>👑 KingPanel</h1><div class="sub">ID registry · personal links · device limits · remote swaps</div>
<div id="gate"><div class="row"><input id="pw" type="password" placeholder="Admin password" style="flex:1">
<button onclick="login()">🔓 Login</button></div></div>
<div id="desk" style="display:none">
<div class="row"><button onclick="logout()" class="gray">Logout</button>
<span style="flex:1"></span><button onclick="loadAll()" class="gray">⟳ Refresh</button></div>
<hr style="border-color:#334155">
<details open><summary>+ Add new ID</summary>
<div class="row"><input id="nid" placeholder="ID (e.g. budi001)" style="width:180px">
<input id="nurl" placeholder="Upstream playlist URL" style="flex:1">
<input id="nexp" type="date" style="width:150px">
<input id="nlim" type="number" min="0" placeholder="dev limit" style="width:90px">
<button onclick="add()">Add</button></div></details>
<table><thead><tr><th>ID</th><th>Status</th><th>Upstream URL</th><th>Expiry</th><th>Lim</th><th>Stat</th><th>Ops</th></tr></thead>
<tbody id="rows"></tbody></table><div id="msg" class="msg"></div>
</div></div><script>
var MSG=document.getElementById('msg');
function say(t,c){MSG.textContent=t;MSG.className='msg '+(c||'')}
function api(p,b,cb,m){fetch(p,{method:m||'POST',credentials:'same-origin',
 headers:{'Content-Type':'application/json'},body:b?JSON.stringify(b):undefined})
 .then(function(r){return r.json().then(function(j){return{s:r.status,j:j}})})
 .then(function(o){cb(o.s,o.j)}).catch(function(){say('network error','err')})}
function loadAll(){api('/api/admin/list',null,function(s,j){
 if(!j.success)return;document.getElementById('gate').style.display='none';
 document.getElementById('desk').style.display='block';
 var tb=document.getElementById('rows');tb.innerHTML='';
 (j.users||[]).forEach(function(u,i){var tr=document.createElement('tr');
 tr.innerHTML='<td><b>'+u.id+'</b><br><span class="pill">'+u.publicLink+'</span></td>'
 +'<td>'+(u.disabled?'<span class="err">OFF</span>':'ON')+'<br>'+u.stats.total+' hits<br>'+u.stats.uniqueDevice+' devs</td>'
 +'<td><input id="u'+i+'" style="width:100%" value="'+(u.url||'').replace(/"/g,'&quot;')+'"></td>'
 +'<td><input id="e'+i+'" type="date" value="'+(u.expiry||'')+'" style="width:120px"></td>'
 +'<td><input id="l'+i+'" type="number" style="width:52px" value="'+u.deviceLimit+'"></td>'
 +'<td><details><summary>devs('+u.stats.devices.length+')</summary>'
 + u.stats.devices.map(function(d){return '<div class="pill">'+d.key+'… ×'+d.hits+
   ' <a href="#" onclick="wipe(\''+u.id+'\',\''+d.key+'\')">✕</a></div>'}).join('')
 +(u.stats.devices.length?'<div><a href="#" onclick="wipe(\''+u.id+'\',null)">wipe all</a></div>':'')+'</details></td>'
 +'<td><div class="row"><button onclick="upd('+i+',\''+u.id+'\')">Save</button>'
 +'<button class="gray" onclick="copyL(\''+u.id+'\')">Copy</button>'
 +'<button class="red" onclick="del(\''+u.id+'\')">Del</button></div></td>';
 tb.appendChild(tr)})})}
function upd(i,id){api('/api/id',{action:'update',id:id,url:val('u'+i),expiry:val('e'+i),
 deviceLimit:parseInt(val('l'+i)||'0',10)},function(s,j){say(j.success?'saved ✓':(j.message||'fail'),'ok')} )}
function val(k){var e=document.getElementById(k);return e?e.value:''}
function add(){api('/api/id',{action:'add',id:val('nid'),url:val('nurl'),expiry:val('nexp'),
 deviceLimit:parseInt(val('nlim')||'',10)},function(s,j){say(j.success?'added ✓ public link: '+j.publicLink:(j.message||'fail'),'ok');loadAll()})}
function del(id){if(confirm('Delete '+id+'?'))api('/api/id',{action:'delete',id:id},function(){loadAll()})}
function wipe(id,key){api('/api/admin/devices',{id:id,key:key},function(){say('devices wiped — ban released','ok');loadAll()})}
function copyL(id){var base=location.origin; navigator.clipboard.writeText(base+'/id/'+id);say('copied '+base+'/id/'+id,'ok')}
function login(){api('/api/auth',{action:'login',password:val('pw')},function(s,j){
 j.success?loadAll():say(j.message||'wrong password','err')})}
function logout(){api('/api/auth',{action:'logout'},function(){location.reload()})}
api('/api/auth',null,function(s,j){ if(j.authenticated) loadAll();},'GET');
document.getElementById('pw').addEventListener('keydown',function(ev){if(ev.key==='Enter')login()});
</script></body></html>`;
const LANDING_HTML = `<!DOCTYPE html><html><head><meta charset="utf-8"><title>KingPanel</title>
<style>body{font-family:Arial;background:#0f172a;color:#cbd5e1;display:flex;justify-content:center;align-items:center;min-height:100vh;margin:0}
div{max-width:520px;background:#1e293b;padding:30px;border-radius:16px}code{background:#0f172a;padding:2px 6px;border-radius:6px;color:#7dd3fc}
a{color:#7dd3fc}</style></head><body><div>
<h2>👑 KingPanel alive</h2>
<p>Personal playlist link: <code>https://HOST/id/&lt;ID&gt;</code></p>
<p>Status check: <code>/api/id?id=&lt;ID&gt;</code></p>
<p>Admin desk: <a href="/admin">/admin</a></p>
<p style="color:#64748b">Pair it with any EPG link in your player. Done.</p>
</div></body></html>`;

/* ─── router ──────────────────────────────────────────────── */
function readBody(req, cb) {
  let b = '', size = 0;
  req.on('data', c => { size += c.length; if (size > 65536) req.destroy(); else b += c; });
  req.on('end', () => cb(b));
}
function expiryDead(u) {
  if (!u.expiry) return false;
  const t = new Date(u.expiry + 'T23:59:59');
  return isNaN(t.getTime()) ? false : (Date.now() > t.getTime());
}
const server = http.createServer((req, res) => {
  const u = new URL(req.url, 'http://x');
  const pathname = decodeURIComponent(u.pathname).replace(/\/{2,}/g, '/');
  const ip = (req.headers['x-forwarded-for'] || req.socket.remoteAddress || '?').split(',')[0];

  /* OPTIONS preflight */
  if (req.method === 'OPTIONS') return send(res, 204, '', {
    'Access-Control-Allow-Origin': '*', 'Access-Control-Allow-Methods': 'GET, POST',
    'Access-Control-Allow-Headers': 'Content-Type', 'Access-Control-Max-Age': '600' });

  /* ── public: personal link /id/<uid> ── */
  if (pathname.startsWith('/id/') && req.method === 'GET') {
    const user = getUser(pathname.slice(4));
    if (!user) return send(res, 404, 'ID not found', {'Content-Type':'text/plain'});
    if (user.disabled) return send(res, 200, banPlaylist('disabled'), {'Content-Type':'application/vnd.apple.mpegurl','Access-Control-Allow-Origin':'*'});
    if (expiryDead(user)) return send(res, 200, banPlaylist('expired'), {'Content-Type':'application/vnd.apple.mpegurl','Access-Control-Allow-Origin':'*'});

    /* device identity: explicit &did= beats cookie beats freshly minted */
    const ck = parseCookies(req), cname = 'kp_dev_' + user.id.toLowerCase();
    let key = u.searchParams.get('did') || ck[cname] || '';
    let freshCookie = false;
    if (!key) { key = uid4(); freshCookie = true; }

    const byDev = user.stats.byDev;
    const known = !!byDev[key];
    const devices = Object.keys(byDev).length;
    if (!known && devices >= user.deviceLimit && !freshCookieMustSkip(key)) {
      /* unknown device beyond the fence → billboard, no accounting spam */
      return send(res, 200, banPlaylist('limit', 'limit=' + user.deviceLimit), {
        'Content-Type':'application/vnd.apple.mpegurl','Access-Control-Allow-Origin':'*',
        ...(freshCookie ? {'Set-Cookie': cname + '=' + key + '; Max-Age=31536000; Path=/id/' + user.id + '; HttpOnly; SameSite=Lax' + secureFlag(req)} : {})});
    }
    /* phase 0: waiting-room grace — a never-before device holding a fresh cookie
       replaces the OLDEST idle device when at limit IF explicitly allowed below */
    function freshCookieMustSkip(k){ return false; }

    if (!known) byDev[key] = { t: new Date().toISOString(), n: 1 };
    else { byDev[key].n++; byDev[key].t = new Date().toISOString(); }
    user.stats.total++;
    user.stats.lastClick = new Date().toLocaleString('sv');
    save(true);                       // high-churn writes skip backups

    if (u.searchParams.get('raw') === '1') {
      return proxyFollow(user.url, (code, payload) => {
        if (code !== 200) return send(res, code, 'upstream problem: ' + payload, {'Content-Type':'text/plain'});
        send(res, 200, payload, {'Content-Type':'application/vnd.apple.mpegurl','Access-Control-Allow-Origin':'*','Cache-Control':'no-store'});
      });
    }
    const hdrs = { 'Cache-Control': 'no-store, no-cache, must-revalidate', Expires: '0',
                   Pragma: 'no-cache', 'Access-Control-Allow-Origin': '*' };
    if (freshCookie) hdrs['Set-Cookie'] = cname + '=' + key + '; Max-Age=31536000; Path=/id/' + user.id + '; HttpOnly; SameSite=Lax' + secureFlag(req);
    return redirect(res, user.url, hdrs);
  }

  /* ── public: JSON status (same shape as the original panel) ── */
  if (pathname === '/api/id' && req.method === 'GET') {
    const id = u.searchParams.get('id');
    const user = getUser(id);
    if (!user) return json(res, { success: true, found: false, message: 'ID tidak dijumpai.' });
    return json(res, { success: true, found: true, id: user.id, url: user.url,
        expiry: user.expiry, publicLink: '/id/' + user.id,
        disabled: !!user.disabled, stats: publicStats(user) });
  }

  /* ── auth ── */
  if (pathname === '/api/auth') {
    if (req.method === 'GET') return json(res, { success: true, authenticated: sessionOK(req) });
    if (req.method !== 'POST') return json(res, { success: false, message: 'Method tidak dibenarkan.' }, 405);
    return readBody(req, raw => {
      let body = {}; try { body = JSON.parse(raw || '{}'); } catch (e) {}
      if (body.action === 'logout') {
        return send(res, 200, JSON.stringify({ success: true }),
          {'Content-Type':'application/json','Set-Cookie':'kp_admin=; Max-Age=0; Path=/; HttpOnly'});
      }
      if (body.action !== 'login') return json(res, { success: false, message: 'Permintaan tidak sah.' }, 400);
      if (tooMany(ip)) return json(res, { success: false, message: 'Terlalu banyak percubaan. Cuba lagi nanti.' }, 429);
      /* uniform failure message, constant-ish delay — no oracle */
      const t0 = Date.now();
      const ok = typeof body.password === 'string' && body.password.length <= 256 &&
        crypto.timingSafeEqual(Buffer.from(sign('pw:' + body.password)), Buffer.from(sign('pw:' + db.adminPassword)));
      setTimeout(() => ok ? issueSession(res, req)
        : json(res, { success: false, message: 'Password tidak tepat.' }, 401), Math.max(0, 350 - (Date.now() - t0)));
    });
  }

  /* ── admin ── */
  if (pathname === '/admin') return send(res, 200, ADMIN_HTML, {'Content-Type':'text/html; charset=utf-8'});
  if (pathname === '/')         return send(res, 200, LANDING_HTML, {'Content-Type':'text/html; charset=utf-8'});
  if (pathname === '/api/admin/list' && req.method === 'GET') {
    if (!sessionOK(req)) return json(res, { success: false, authenticated: false, message: 'Sila login.' }, 401);
    return json(res, { success: true, users: db.users.map(u => ({
      id: u.id, url: u.url, expiry: u.expiry, deviceLimit: u.deviceLimit,
      disabled: u.disabled, publicLink: '/id/' + u.id, stats: publicStats(u) })) });
  }
  if ((pathname === '/api/id' || pathname.startsWith('/api/admin/')) && req.method === 'POST')
    return readBody(req, raw => {
      let body = {}; try { body = JSON.parse(raw || '{}'); } catch (e) {}
      adminApi(req, res, pathname, body);
    });

  return send(res, 404, 'not found', {'Content-Type':'text/plain'});
});

server.listen(PORT, () => {
  const showedBefore = fs.existsSync(path.join(__dirname, '.pw_shown'));
  console.log('╔══════════════════════════════════════════╗');
  console.log('║  👑 KingPanel listening on port ' + String(PORT).padEnd(12) + '║');
  console.log('╚══════════════════════════════════════════╝');
  console.log('   Admin desk : http://localhost:' + PORT + '/admin');
  console.log('   Public form: http://localhost:' + PORT + '/id/<ID>');
  if (!showedBefore && !process.env.ADMIN_PASSWORD) {
    console.log('   ┌────────────────────────────────────┐');
    console.log('   │ GENERATED ADMIN PASSWORD: ' + db.adminPassword.padEnd(8) + '│');
    console.log('   │ (stored in data.json; shown once)  │');
    console.log('   └────────────────────────────────────┘');
    try { fs.writeFileSync(path.join(__dirname, '.pw_shown'), '1'); } catch (e) {}
  } else {
    console.log('   Admin password: from data.json / env (hidden)');
  }
});
