const crypto = require('node:crypto');
const { ART_EMBLEM, ASSET_V } = require('./theme');

const SESSION_SECRET = process.env.SESSION_SECRET || crypto.randomBytes(48).toString('hex');

const FAVICON = ART_EMBLEM;

function roleLabel(role) {
  if (role === 'admin') return 'Keeper';
  if (role === 'clerk') return 'Bell-scribe';
  return 'Viewer';
}

function navLink(href, label, active, cls) {
  const classes = [cls, active ? 'active' : ''].filter(Boolean).join(' ');
  return `<a href="${href}"${classes ? ` class="${classes}"` : ''}>${label}</a>`;
}

function renderNav(session, brand, active) {
  if (brand === 'signet') {
    return `<nav class="topnav"><div class="bar-in">
      <a class="brand" href="/login"><img src="${ART_EMBLEM}" alt=""><span class="wm">Crownspire<small>Citizen Verification</small></span></a>
      <span class="nav-spacer"></span>
      <div class="navlinks">
        ${navLink('/signup', 'Record a citizen', active === 'signup')}
        ${navLink('/login', 'Present citizen mark', active === 'login', 'cta')}
      </div>
    </div></nav>`;
  }
  const isClerk = session && (session.role === 'clerk' || session.role === 'admin');
  const isAdmin = session && session.role === 'admin';
  const links = [
    navLink('/registry', 'Bellworks', active === 'registry'),
    navLink('/notices', 'Notices', active === 'notices')
  ];
  if (isClerk) links.push(navLink('/appeals', 'Route Inspection', active === 'appeals'));
  if (isAdmin) links.push(navLink('/admin', 'Keeper', active === 'admin'));
  let tail;
  if (session) {
    tail = `<span class="standing">${escapeHtml(roleLabel(session.role))}</span>${navLink('/logout', 'Withdraw', false, 'logout')}`;
  } else {
    tail = `${navLink('/login', 'Present mark', active === 'login')}${navLink('/signup', 'Record', active === 'signup', 'cta')}`;
  }
  return `<nav class="topnav"><div class="bar-in">
    <a class="brand" href="/"><img src="${ART_EMBLEM}" alt=""><span class="wm">Crownspire Bellworks<small>Bell-Signal Control</small></span></a>
    <span class="nav-spacer"></span>
    <div class="navlinks">
      ${links.join('\n      ')}
      ${tail}
    </div>
  </div></nav>`;
}

function renderRealmbar(brand) {
  if (brand === 'signet') {
    return `<div class="realmbar"><div class="bar-in">
      <span class="rb">By the <b>Crownspire Citizen Register</b></span><span class="rb-sep">&middot;</span>
      <span class="rb accent">no bell answers an unverified mark</span></div></div>`;
  }
  return `<div class="realmbar"><div class="bar-in">
    <span class="rb"><b>Standing cadence XVII</b></span><span class="rb-sep">&middot;</span>
    <span class="rb">dusk curfew in the lower wards</span><span class="rb-sep">&middot;</span>
    <span class="rb">emergency ring reserved to the Keeper</span><span class="rb-sep">&middot;</span>
    <span class="rb accent">movement by verified mark</span></div></div>`;
}

function casement(name, body, opts = {}) {
  const folio = opts.meta ? `<span class="folio">${opts.meta}</span>` : '';
  return `<section class="leaf">
      <header class="leaf-hd"><span class="ttl">${name}</span>${folio}</header>
      <div class="leaf-bd">${body}</div>
    </section>`;
}

function htmlPage(title, body, opts = {}) {
  const signet = opts.brand === 'signet';
  const brandName = signet ? 'Citizen Verification' : 'Crownspire Bellworks';
  const brandCls = signet ? 'brand-portal' : 'brand-bellworks';
  const mainClass = opts.narrow ? 'gate narrow' : 'gate';
  const nav = renderNav(opts.session || null, opts.brand, opts.active);
  const realmbar = opts.bare ? '' : renderRealmbar(opts.brand);
  return `<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>${escapeHtml(title)} &middot; ${brandName}</title>
  <link rel="icon" href="${FAVICON}">
  <link rel="stylesheet" href="/assets/bellworks.css?v=${ASSET_V}">
</head>
<body class="${brandCls}">
  <canvas id="embers"></canvas>
  <header class="topbar">
    ${nav}
    ${realmbar}
  </header>
  <div class="shell">
    <main class="${mainClass}">
${body}
    </main>
    <footer>CROWNSPIRE BELLWORKS &middot; BELL-SIGNAL CONTROL &middot; BY BELL AND WITNESS</footer>
  </div>
  <script src="/assets/bellworks.js?v=${ASSET_V}" defer></script>
</body>
</html>`;
}

function escapeHtml(value) {
  return String(value)
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&#39;');
}

function readCookie(req, name) {
  const header = req.headers.cookie || '';
  for (const part of header.split(';')) {
    const [rawKey, ...rawValue] = part.trim().split('=');
    if (rawKey === name) return decodeURIComponent(rawValue.join('='));
  }
  return '';
}

function signSession(payload) {
  const encoded = Buffer.from(JSON.stringify(payload)).toString('base64url');
  const sig = crypto.createHmac('sha256', SESSION_SECRET).update(encoded).digest('base64url');
  return `${encoded}.${sig}`;
}

function verifySession(cookieValue) {
  if (!cookieValue || !cookieValue.includes('.')) return null;

  const [encoded, sig] = cookieValue.split('.', 2);
  const expected = crypto.createHmac('sha256', SESSION_SECRET).update(encoded).digest('base64url');
  if (Buffer.byteLength(sig) !== Buffer.byteLength(expected)) return null;
  if (!crypto.timingSafeEqual(Buffer.from(sig), Buffer.from(expected))) return null;

  try {
    const payload = JSON.parse(Buffer.from(encoded, 'base64url').toString('utf8'));
    if (!payload.exp || payload.exp < Date.now()) return null;
    return payload;
  } catch {
    return null;
  }
}

function setSessionCookie(res, name, payload) {
  const value = signSession(payload);
  res.setHeader('Set-Cookie', `${name}=${encodeURIComponent(value)}; HttpOnly; SameSite=Lax; Path=/; Max-Age=3600`);
}

module.exports = {
  escapeHtml,
  htmlPage,
  casement,
  roleLabel,
  readCookie,
  setSessionCookie,
  verifySession
};
