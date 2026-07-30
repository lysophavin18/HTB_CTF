const express = require('express');
const bcrypt = require('bcrypt');
const { Passport } = require('passport');
const { MultiSamlStrategy } = require('@node-saml/passport-saml');
const { escapeHtml, htmlPage, casement, roleLabel, readCookie, setSessionCookie, verifySession } = require('../lib/http');
const { SP_ISSUER, IDP_ENTITY_ID, IDP_SSO_PATH, loadIdpCert } = require('../lib/saml');
const { THEME_CSS, THEME_JS, ART_EMBLEM } = require('../lib/theme');

function statusStamp(state) {
  const s = String(state || 'pending');
  return `<span class="status ${escapeHtml(s)}" data-status="${escapeHtml(s)}"><i></i><em>${escapeHtml(s)}</em></span>`;
}

const OPERATOR_EMAIL = 'warden@vaultrune.valyssar.local';
const LOCAL_DOMAIN = '@vaultrune.valyssar.local';
const OPERATOR_USERNAME = 'warden';
const IDP_CERT = loadIdpCert();

function canon(value) {
  return String(value).normalize('NFKC').toLowerCase();
}

function baseUrlFromReq(req) {
  const xfh = req.headers['x-forwarded-host'];
  const host = String(xfh ? String(xfh).split(',')[0] : (req.headers.host || 'localhost:8080')).trim();
  const proto = String(req.headers['x-forwarded-proto'] || 'http').split(',')[0].trim();
  return `${proto}://${host}`;
}

function createRegistryApp(db, signetDb) {
  const app = express();
  const passport = new Passport();

  const strategy = new MultiSamlStrategy(
    {
      getSamlOptions(req, done) {
        const base = baseUrlFromReq(req);
        done(null, {
          callbackUrl: `${base}/saml/acs`,
          entryPoint: `${base}${IDP_SSO_PATH}`,
          issuer: SP_ISSUER,
          idpIssuer: IDP_ENTITY_ID,
          idpCert: IDP_CERT,
          audience: SP_ISSUER,
          identifierFormat: 'urn:oasis:names:tc:SAML:2.0:nameid-format:unspecified',
          wantAssertionsSigned: true,
          wantAuthnResponseSigned: false,
          disableRequestedAuthnContext: true,
          acceptedClockSkewMs: 300000,
          validateInResponseTo: 'never',
          signatureAlgorithm: 'sha256',
          digestAlgorithm: 'sha256'
        });
      }
    },
    (profile, done) => {
      if (!profile?.nameID) return done(null, false, { message: 'SAML profile did not include a NameID.' });
      return done(null, {
        email: profile.nameID,
        issuer: profile.issuer,
        nameIDFormat: profile.nameIDFormat
      });
    },
    (profile, done) => done(null, profile || {})
  );

  app.disable('x-powered-by');
  app.use(express.urlencoded({ extended: false, limit: '256kb' }));
  app.use(express.json({ limit: '256kb' }));
  passport.use('saml', strategy);
  app.use(passport.initialize());

  app.get('/assets/bellworks.css', (req, res) => {
    res.type('text/css').set('Cache-Control', 'no-store').send(THEME_CSS);
  });
  app.get('/assets/bellworks.js', (req, res) => {
    res.type('application/javascript').set('Cache-Control', 'no-store').send(THEME_JS);
  });

  app.use('/assets/rpgui', express.static(process.env.RPGUI_DIR || '/app/assets/rpgui', {
    setHeaders: (res) => res.set('Cache-Control', 'no-store')
  }));

  app.get('/', (req, res) => {
    res.type('html').send(renderLanding(getRegistrySession(req)));
  });

  app.get('/signup', (req, res) => {
    res.type('html').send(renderSignup());
  });

  app.post('/signup', (req, res) => {
    const username = String(req.body.email || '').trim().toLowerCase();
    const displayName = String(req.body.displayName || 'Citizen').trim() || 'Citizen';
    const password = String(req.body.password || '');

    const error = validateSignup(username, password);
    if (error) {
      res.status(400).type('html').send(renderSignup(error, { email: username, displayName }));
      return;
    }

    try {
      signetDb.prepare(
        'INSERT INTO users(username, password, display_name) VALUES (?, ?, ?)'
      ).run(username, bcrypt.hashSync(password, 10), displayName);
    } catch (err) {
      res.status(409).type('html').send(
        renderSignup('That citizen mark is already recorded.', { email: username, displayName }));
      return;
    }

    res.redirect('/login');
  });

  app.get('/login', (req, res) => {
    req.query.RelayState = normalizeRelayState(req.query.RelayState);
    passport.authenticate('saml', { session: false })(req, res);
  });

  app.get('/saml/metadata', (req, res) => {
    strategy.generateServiceProviderMetadata(req, null, null, (err, metadata) => {
      if (err) {
        res.status(500).type('text/plain').send('metadata error');
        return;
      }
      res.type('application/samlmetadata+xml').send(metadata);
    });
  });

  app.post('/saml/acs', (req, res, next) => {
    passport.authenticate('saml', { session: false }, (err, principal, info) => {
      if (err || !principal?.email) {
        res.status(403).type('html').send(renderForbidden(
          err?.message || info?.message || 'The verification response was not accepted.', 'Verification refused'));
        return;
      }

      const email = String(principal.email).toLowerCase();
      db.prepare('INSERT OR IGNORE INTO registry_users(email, role) VALUES (?, ?)').run(email, 'petitioner');

      const role = canon(email).endsWith(LOCAL_DOMAIN) ? 'clerk' : 'petitioner';

      db.prepare(`
        UPDATE registry_users
        SET role = ?, last_login = CURRENT_TIMESTAMP
        WHERE email = ?
      `).run(role, email);

      setSessionCookie(res, 'registry_session', {
        email,
        role,
        exp: Date.now() + 3600_000
      });

      res.redirect(normalizeRelayState(req.body.RelayState));
    })(req, res, next);
  });

  app.get('/registry', (req, res) => {
    res.redirect('/');
  });

  app.get('/appeals', (req, res) => {
    const session = getRegistrySession(req);
    if (!session) { res.redirect('/login'); return; }
    if (!isClerk(session)) {
      res.status(403).type('html').send(renderForbidden('Only verified bell-scribes may file route references for inspection.', 'Sealed Office', session));
      return;
    }
    res.type('html').send(renderAppeals(session, listMyAppeals(db, session.email)));
  });

  app.post('/appeals', (req, res) => {
    const session = getRegistrySession(req);
    if (!session) { res.redirect('/login'); return; }
    if (!isClerk(session)) {
      res.status(403).type('html').send(renderForbidden('Only verified bell-scribes may file route references for inspection.', 'Sealed Office', session));
      return;
    }
    const reference = String(req.body.reference || '').trim();
    const error = validateReference(reference);
    if (error) {
      res.status(400).type('html').send(renderAppeals(session, listMyAppeals(db, session.email), error));
      return;
    }
    db.prepare('INSERT INTO review_queue(reference, submitted_by, status) VALUES (?, ?, ?)')
      .run(reference, session.email, 'pending');
    res.redirect('/appeals');
  });

  app.get('/admin/login', (req, res) => {
    res.type('html').send(renderAdminLogin());
  });

  app.post('/admin/login', (req, res) => {
    const username = String(req.body.username || '').trim().toLowerCase();
    const password = String(req.body.password || '');
    const op = db.prepare('SELECT username, display_name, password_hash, role FROM operators WHERE username = ?').get(username);
    if (!op || !bcrypt.compareSync(password, op.password_hash)) {
      res.status(401).type('html').send(renderAdminLogin('Those warden credentials were refused.'));
      return;
    }
    setSessionCookie(res, 'registry_session', {
      email: OPERATOR_EMAIL,
      username: op.username,
      role: op.role,
      exp: Date.now() + 3600_000
    });
    res.redirect('/admin');
  });

  app.get('/admin', (req, res) => {
    const session = getRegistrySession(req);
    if (!session || session.role !== 'admin') {
      res.redirect('/admin/login');
      return;
    }
    const pending = db.prepare("SELECT COUNT(*) AS n FROM review_queue WHERE status = 'pending'").get().n;
    res.type('html').send(renderAdminHub(session, pending));
  });

  app.get('/admin/queue', (req, res) => {
    const session = getRegistrySession(req);
    if (!session || session.role !== 'admin') {
      res.status(403).type('html').send(renderForbidden('The control room answers to the Keeper.', 'Sealed Office', session));
      return;
    }
    const items = db.prepare('SELECT id, reference, submitted_by, status, created_at FROM review_queue ORDER BY id DESC LIMIT 100').all();
    res.type('html').send(renderQueue(session, items));
  });

  app.get('/logout', (req, res) => {
    res.setHeader('Set-Cookie', 'registry_session=; HttpOnly; SameSite=Lax; Path=/; Max-Age=0');
    res.redirect('/');
  });

  app.get('/admin/account', (req, res) => {
    const session = getRegistrySession(req);
    if (!session || session.role !== 'admin') {
      res.status(403).type('html').send(renderForbidden('The Keeper account is sealed to the office.', 'Sealed Office', session));
      return;
    }
    const op = db.prepare('SELECT username, display_name, api_key FROM operators WHERE username = ?')
      .get(session.username || OPERATOR_USERNAME);
    if (!op) {
      res.status(404).type('html').send(renderForbidden('No warden record on file.', 'Sealed Office', session));
      return;
    }
    res.type('html').send(renderAccount(session, op));
  });

  app.post('/api/account/reset-password', (req, res) => {
    const apiKey = String((req.body && req.body.api_key) || '');
    const newPassword = String((req.body && req.body.new_password) || '');
    if (!apiKey) {
      res.status(400).json({ error: 'bad_request', message: 'api_key is required.' });
      return;
    }
    if (newPassword.length < 4) {
      res.status(400).json({ error: 'bad_request', message: 'new_password must be at least four characters.' });
      return;
    }
    const op = db.prepare('SELECT username FROM operators WHERE api_key = ?').get(apiKey);
    if (!op) {
      res.status(403).json({ error: 'forbidden', message: 'Unknown sealing key.' });
      return;
    }
    db.prepare('UPDATE operators SET password_hash = ? WHERE username = ?')
      .run(bcrypt.hashSync(newPassword, 10), op.username);
    res.json({ ok: true, message: `Sealing key accepted; passphrase reset for ${op.username}.` });
  });

  app.get('/internal/queue', (req, res) => {
    const session = getRegistrySession(req);
    if (!session || session.role !== 'admin') {
      res.status(403).json({ error: 'forbidden' });
      return;
    }
    const items = db.prepare("SELECT id, reference FROM review_queue WHERE status = 'pending' ORDER BY id ASC LIMIT 50").all();
    res.json({ items });
  });

  app.post('/internal/queue/done', (req, res) => {
    const session = getRegistrySession(req);
    if (!session || session.role !== 'admin') {
      res.status(403).json({ error: 'forbidden' });
      return;
    }
    const id = Number((req.body && req.body.id) || 0);
    if (id) db.prepare("UPDATE review_queue SET status = 'reviewed' WHERE id = ?").run(id);
    res.json({ ok: true });
  });

  app.get('/notices', (req, res) => {
    res.type('html').send(renderNotices(getRegistrySession(req)));
  });

  app.get('/api/standing', (req, res) => {
    const session = getRegistrySession(req);
    res.set('Cache-Control', 'no-store');
    if (!session) {
      res.json({ authed: false, role: 'guest', label: 'Viewer' });
      return;
    }
    const uiRole = session.role === 'admin' ? 'keeper'
      : session.role === 'clerk' ? 'scribe'
      : 'viewer';
    res.json({
      authed: true,
      role: uiRole,
      label: roleLabel(session.role),
      email: session.email || '',
      displayName: session.username || (session.email ? String(session.email).split('@')[0] : '')
    });
  });

  return app;
}

function getRegistrySession(req) {
  return verifySession(readCookie(req, 'registry_session'));
}

function isClerk(session) {
  return session && (session.role === 'clerk' || session.role === 'admin');
}

function listMyAppeals(db, email) {
  return db.prepare('SELECT id, reference, status, created_at FROM review_queue WHERE submitted_by = ? ORDER BY id DESC LIMIT 25').all(email);
}

function validateSignup(username, password) {
  if (!username || username.length > 180) return 'Name a citizen mark (email).';
  if (!username.includes('@')) return 'A citizen mark is email-shaped.';
  if (/[<>]/.test(username)) return 'Angle brackets are not allowed in a citizen mark.';
  if (canon(username).endsWith(LOCAL_DOMAIN)) {
    return 'Marks in the vaultrune.valyssar.local register are issued by the Crown, not self-recorded.';
  }
  if (password.length < 4) return 'Use at least four characters for the passphrase.';
  return '';
}

function validateReference(reference) {
  if (!reference) return 'Name a reference path for the proctor to inspect.';
  if (reference.length > 400) return 'That reference is too long.';
  if (!reference.startsWith('/') || reference.startsWith('//')) return 'References must be a same-origin path beginning with a single "/".';
  if (reference.includes('\\')) return 'Backslashes are not permitted in references.';
  if (/[\s\x00-\x1f]/.test(reference)) return 'References may not contain whitespace or control characters.';
  return '';
}

function normalizeRelayState(value) {
  const relayState = String(value || '/');
  if (!relayState.startsWith('/') || relayState.startsWith('//') || relayState.includes('\\')) return '/';
  return relayState;
}

function renderSignup(error = '', values = {}) {
  const body = `
      <span class="kicker">Crownspire Citizen Register</span>
      <p class="lede illuminated">A citizen mark is the only proof the Bellworks accepts. No bell answers until the
      register has spoken for you. Record a citizen mark to stand before the Bell-Signal Control.</p>
      ${error ? `<p class="flash err">${escapeHtml(error)}</p>` : ''}
      <form method="post" action="/signup">
        <label for="email">Citizen mark (email)</label>
        <input id="email" name="email" autocomplete="username" placeholder="citizen@house.example" value="${escapeHtml(values.email || '')}">

        <label for="displayName">Name for the rolls</label>
        <input id="displayName" name="displayName" placeholder="how you would be recorded" value="${escapeHtml(values.displayName || '')}">

        <label for="password">Passphrase</label>
        <input id="password" name="password" type="password" autocomplete="new-password">

        <div class="actions"><button class="btn" type="submit"><p>Record citizen</p></button><span class="spacer"></span>
          <a href="/login">Already recorded. Present your mark</a></div>
      </form>`;
  return htmlPage('Record a Citizen', casement('New Citizen Record', body, { meta: 'form c-2' }),
    { narrow: true, brand: 'signet', active: 'signup' });
}

function renderLanding(session) {
  const cta = session
    ? `<a class="btn" href="/registry"><p>Enter the Bellworks</p></a>
       <a class="btn ghost" href="/notices"><p>Notices</p></a>`
    : `<a class="btn" href="/signup"><p>Record a citizen</p></a>
       <a class="btn ghost" href="/login"><p>Present your mark</p></a>`;
  return htmlPage('Crownspire Bellworks', `
    <section class="frontispiece">
      <div class="entry">
        <img class="crest" src="${ART_EMBLEM}" alt="The emblem of the Crownspire Bellworks">
        <h1>Crownspire</h1>
        <p class="sub">Bellworks &middot; Bell-Signal Control</p>
        <p class="lede illuminated">Every civic signal in Crownspire rides the great bell: curfews, musters, gate
        changes, and the emergency ring. The Bellworks answers only to verified citizens. Present a citizen mark to
        read the public notices, or record a new one. Signal routes and the ring answer to the Keeper.</p>
        <div class="actions">${cta}</div>
        <p class="entry-foot">By bell and witness.</p>
      </div>
    </section>
    <div class="tiles">
      <div class="tile"><span class="t">The Bell Network</span><span class="d">Curfew cadences, muster rolls, gate signals and the emergency ring, kept under the Keeper's hand.</span></div>
      <div class="tile"><span class="t">Citizen Verification</span><span class="d">Standing rests on a verified citizen mark. No bell answers before the register has spoken for you.</span></div>
      <div class="tile"><span class="t">The Keeper</span><span class="d">Signal routes, dispatch, and the emergency ring answer to the Keeper. Citizens file; the proctor reviews.</span></div>
    </div>
  `, { session, active: 'home', bare: true });
}

function renderDashboard(session) {
  const records = [
    { ref: 'BR-2204', title: 'Lower-gate signal, route three', type: 'Signal Route', filed: '2026-05-12', custody: 'complete' },
    { ref: 'BR-2231', title: 'Orchard Row muster cadence', type: 'Muster Roll', filed: '2026-05-28', custody: 'pending' },
    { ref: 'BR-2240', title: 'Gatehouse watch, summer cadence', type: 'Cadence', filed: '2026-06-02', custody: 'complete' },
    { ref: 'BR-2249', title: 'Wellspring curfew appeal', type: 'Curfew Notice', filed: '2026-06-09', custody: 'pending' },
    { ref: 'BR-2256', title: 'Inner ward emergency ring', type: 'Ring Order', filed: '2026-06-15', custody: 'sealed' }
  ];
  const rows = records.map((r) => `
        <li><span class="rid">${escapeHtml(r.ref)}</span>
          <span class="name">${escapeHtml(r.title)}<span class="kind">${escapeHtml(`${r.type} · filed ${r.filed}`)}</span></span>
          ${statusStamp(r.custody)}</li>`).join('');
  const records_body = `
      <dl class="meta"><dt>Citizen</dt><dd>${escapeHtml(session.email)}</dd><dt>Standing</dt><dd>${escapeHtml(roleLabel(session.role))}</dd></dl>
      <hr class="divider">
      <ul class="records">${rows}
      </ul>`;
  const deskTiles = isClerk(session)
    ? `<a class="tile" href="/appeals"><span class="t">File a Route Reference</span><span class="d">Lay a signal-route reference before the proctor for inspection.</span></a>
        <span class="tile locked"><span class="t">Sealed Rings</span><span class="d">Held in the inner ward. Reserved to the Keeper.</span></span>`
    : `<span class="tile locked"><span class="t">File a Route Reference</span><span class="d">Verified bell-scribe standing required.</span></span>
        <span class="tile locked"><span class="t">Sealed Rings</span><span class="d">Held in the inner ward. Reserved to the Keeper.</span></span>`;
  const desk_body = `
      <p class="lede" style="margin:0 0 14px">${isClerk(session)
        ? 'A bell-scribe may lay route references before the proctor; the Keeper&#39;s proctor fetches and inspects each one.'
        : 'These desks are kept for verified bell-scribe standing. A viewer may only read the notices.'}</p>
      <div class="tiles">${deskTiles}</div>`;
  return htmlPage('The Bellworks',
    casement('Bell-Signal Control', records_body, { meta: `${escapeHtml(roleLabel(session.role))} standing` }) +
    casement('Route Inspection', desk_body, { meta: isClerk(session) ? 'open' : 'sealed' }),
    { session, active: 'registry' });
}

function renderAppeals(session, mine, error = '') {
  const rows = (mine || []).map((a) => `
        <li><span class="rid">No. ${escapeHtml(String(a.id))}</span>
          <span class="name">${escapeHtml(a.reference)}<span class="kind">${escapeHtml(`filed ${a.created_at}`)}</span></span>
          ${statusStamp(a.status === 'reviewed' ? 'reviewed' : 'pending')}</li>`).join('');
  const form_body = `
      <p class="lede illuminated">Lay a signal-route reference before the proctor. It must be a same-origin
      path beginning with <strong>/</strong> (for instance <code>/records/BR-2231</code>). The Keeper's proctor
      fetches and inspects each filed reference in turn.</p>
      ${error ? `<p class="flash err">${escapeHtml(error)}</p>` : ''}
      <form method="post" action="/appeals">
        <label for="reference">Route reference (path)</label>
        <input id="reference" name="reference" placeholder="/records/BR-2231" autocomplete="off">
        <div class="actions"><button class="btn" type="submit"><p>File for inspection</p></button><span class="spacer"></span>
          <a href="/registry">Back to the Bellworks</a></div>
      </form>`;
  const list_body = rows
    ? `<ul class="records">${rows}\n      </ul>`
    : '<p class="lede" style="margin:0">Nothing filed for inspection.</p>';
  return htmlPage('Route Inspection',
    casement('File a Route Reference', form_body, { meta: 'to the proctor' }) +
    casement('Your Filings', list_body, { meta: 'most recent first' }),
    { narrow: true, session, active: 'appeals' });
}

function renderAdminLogin(error = '') {
  const body = `
      <p class="lede illuminated">The Keeper's credentials are kept apart from the citizen register. Signal routes,
      dispatch, and the emergency ring answer to this office alone.</p>
      ${error ? `<p class="flash err">${escapeHtml(error)}</p>` : ''}
      <form method="post" action="/admin/login">
        <label for="username">Keeper</label>
        <input id="username" name="username" autocomplete="username" placeholder="warden">

        <label for="password">Passphrase</label>
        <input id="password" name="password" type="password" autocomplete="current-password">

        <div class="actions"><button class="btn" type="submit"><p>Open the control room</p></button></div>
      </form>`;
  return htmlPage('Keeper Sign-in', casement('The Keeper', body, { meta: 'keeper sign-in' }),
    { narrow: true, active: 'login' });
}

function renderAccount(session, op) {
  const display = op.display_name || op.username;
  const account_body = `
      <p class="flash ok">Keeper session confirmed. The control room is in your keeping.</p>
      <dl class="meta">
        <dt>Keeper</dt><dd>${escapeHtml(display)} (${escapeHtml(op.username)})</dd>
        <dt>Standing</dt><dd>${escapeHtml(roleLabel(session.role))}</dd>
        <dt>Sealing key</dt><dd class="api-key" data-api-key="${escapeHtml(op.api_key)}">${escapeHtml(op.api_key)}</dd>
      </dl>
      <div class="actions" style="margin-top:14px">
        <button class="btn ghost" type="button" id="copy-key"><p>Copy sealing key</p></button>
      </div>
      <hr class="divider">
      <p class="lede" style="margin:0">The sealing key authorises every signal route and emergency ring committed
      under the Keeper&#39;s hand. It is not a passphrase and answers to no other gate. Guard it as the Keeper&#39;s own name.</p>`;
  const reset_body = `
      <p class="lede">Rotate the Keeper's passphrase by presenting the sealing key:
      <code>POST /api/account/reset-password</code> with <code>{ "api_key", "new_password" }</code>.</p>
      <div id="reset-flash"></div>
      <label for="new_password">New passphrase</label>
      <input id="new_password" type="password" autocomplete="new-password" placeholder="at least four characters">
      <div class="actions"><button class="btn" type="button" id="do-reset"><p>Reset passphrase</p></button></div>`;
  return htmlPage("The Keeper",
    casement("The Keeper", account_body, { meta: 'the sealing key' }) +
    casement('Reset the Passphrase', reset_body, { meta: 'registry api' }) + `
    <script>
    (function(){
      var keyEl=document.querySelector('[data-api-key]');
      var apiKey=keyEl?keyEl.getAttribute('data-api-key'):'';
      var copy=document.getElementById('copy-key');
      if(copy)copy.addEventListener('click',function(){
        navigator.clipboard&&navigator.clipboard.writeText(apiKey).then(function(){
          copy.querySelector('p').textContent='Copied';
          setTimeout(function(){copy.querySelector('p').textContent='Copy sealing key';},1400);
        });
      });
      var flash=document.getElementById('reset-flash');
      function show(cls,msg){flash.innerHTML='<p class="flash '+cls+'">'+msg.replace(/[&<>]/g,function(c){return{'&':'&amp;','<':'&lt;','>':'&gt;'}[c];})+'</p>';}
      var btn=document.getElementById('do-reset');
      if(btn)btn.addEventListener('click',function(){
        var pw=document.getElementById('new_password').value;
        btn.disabled=true;
        fetch('/api/account/reset-password',{method:'POST',headers:{'Content-Type':'application/json'},
          body:JSON.stringify({api_key:apiKey,new_password:pw})})
        .then(function(r){return r.json().then(function(j){return{ok:r.ok,j:j};});})
        .then(function(res){show(res.ok?'ok':'err',res.j.message||(res.ok?'Passphrase reset.':'Reset refused.'));})
        .catch(function(){show('err','The Registry did not answer.');})
        .finally(function(){btn.disabled=false;});
      });
    })();
    </script>
  `, { narrow: true, session, active: 'admin' });
}

function renderAdminHub(session, pending) {
  const display = session.username || 'warden';
  const body = `
      <p class="lede illuminated">The Keeper <strong>${escapeHtml(display)}</strong> presides. The sealing key, the
      service runner, and the queue of filed route references are kept from this office.</p>
      <div class="tiles">
        <a class="tile" href="/admin/account"><span class="t">Sealing Key</span><span class="d">The Keeper's record and sealing key; rotate the passphrase.</span></a>
        <a class="tile" href="/admin/courier"><span class="t">Service Runner</span><span class="d">Run a scheduled dispatch to an outside bell-post with headers and a parcel; read its reply.</span></a>
        <a class="tile" href="/admin/queue"><span class="t">Route Inspection</span>${pending ? `<span class="badge">${pending} pending</span>` : ''}<span class="d">Route references filed by bell-scribes, awaiting the Keeper.</span></a>
      </div>`;
  return htmlPage('The Keeper', casement("The Keeper's Control Room", body, { meta: 'keeper' }),
    { session, active: 'admin' });
}

function renderQueue(session, items) {
  const rows = (items || []).map((a) => `
        <li><span class="rid">No. ${escapeHtml(String(a.id))}</span>
          <span class="name">${escapeHtml(a.reference)}<span class="kind">${escapeHtml(`filed by ${a.submitted_by} · ${a.created_at}`)}</span></span>
          ${statusStamp(a.status === 'reviewed' ? 'reviewed' : 'pending')}</li>`).join('');
  const body = `
      <p class="lede">Route references laid before the proctor by bell-scribes. The Keeper's proctor fetches each one
      for inspection. This leaf is a read-only ledger of what is filed and what has been inspected.</p>
      ${rows ? `<ul class="records">${rows}\n      </ul>` : '<p class="lede" style="margin:0">Nothing awaits inspection.</p>'}`;
  return htmlPage('Route Inspection', casement('Route Inspection Queue', body, { meta: 'read-only ledger' }),
    { session, active: 'admin' });
}

function renderNotices(session) {
  const notices = [
    { office: 'Cadence Office', status: 'pending', ref: 'NB-118', posted: '2026-06-18',
      text: 'Curfew cadences for the Lower and Outer Wards remain under review. Revised ring schedules follow the next Crown session.' },
    { office: 'Route Office', status: 'open', ref: 'NB-121', posted: '2026-06-20',
      text: 'Route references against standing signal orders are open for filing. Present a verified citizen mark at the gate; filings arriving without it are returned unread.' },
    { office: 'Ring Office', status: 'sealed', ref: 'NB-109', posted: '2026-06-11',
      text: 'Emergency ring orders for the inner ward are held under the Keeper\'s custody and are not posted to the public board.' }
  ];
  const cards = notices.map((n) => casement(
    escapeHtml(n.office),
    `<p class="lede" style="margin:0 0 14px">${escapeHtml(n.text)}</p>${statusStamp(n.status)}`,
    { meta: `${escapeHtml(n.ref)} &middot; posted ${escapeHtml(n.posted)}` }
  )).join('');
  return htmlPage('Public Notices', cards, { session, active: 'notices' });
}

function renderForbidden(message, heading = 'Sealed Office', session = null) {
  const body = `<p class="flash err">${escapeHtml(message)}</p>
      <div class="actions"><a class="btn" href="/registry"><p>Return to the Bellworks</p></a></div>`;
  return htmlPage('Sealed', casement(escapeHtml(heading), body, { meta: 'no admittance' }),
    { narrow: true, session });
}

module.exports = {
  createRegistryApp
};
