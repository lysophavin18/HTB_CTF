import { useEffect, useLayoutEffect, useRef, useState, useCallback } from 'react'
import anime from 'animejs/lib/anime.es.js'
import parse from 'html-react-parser'
import { MEMORY_DATA } from '../data/memory-data.js'
import { whoami, login, register, logout, registerVersion, runScan, deployVersion, discardVersion, getVersion, getModels, getModel, submitAppeal, getAppeals } from '../api/client.js'
import * as versions from '../lib/versions.js'
import { ago } from '../lib/format.js'
import '../memory-bank.css'
import { audio } from '../memory-audio.js'

const BLOCKED_APPEAL_ELEMENTS = new Set(['iframe', 'frame', 'frameset', 'object', 'embed', 'meta', 'base', 'link', 'script'])
const APPEAL_PARSE_OPTIONS = {
  replace(node) {
    if (BLOCKED_APPEAL_ELEMENTS.has(node.name)) return <></>
  },
}

const MOTES = [[6, 0, 15, 3], [15, 5, 19, 2], [24, 2, 16, 3], [33, 8, 21, 2], [42, 3, 17, 4], [51, 10, 20, 2], [59, 1, 15, 3], [68, 6, 22, 2], [76, 4, 18, 3], [84, 9, 16, 2], [91, 2, 20, 3], [12, 12, 23, 2], [38, 7, 14, 3], [63, 11, 24, 2], [80, 3, 17, 3], [48, 0, 19, 2]]

const STAGE_MAP = { pending_scan: ['Pending scan', '#c89a4a'], scanning: ['Scanning', '#c89a4a'], approved: ['Approved', '#7aa860'], deployed: ['Deployed', '#6f99b5'], live: ['Live', '#6f99b5'], rejected: ['Rejected', '#c4473d'], discarded: ['Discarded', '#8b8675'], passed: ['Passed', '#7aa860'], findings: ['Findings', '#c4473d'] }
const StageBadge = ({ stage }) => {
  const [label, c] = STAGE_MAP[stage] || [stage || 'unknown', '#8b8675']
  return <span style={{ display: 'inline-flex', alignItems: 'center', gap: 6, fontFamily: 'Cinzel, serif', fontSize: '9.5px', letterSpacing: 1, padding: '3px 9px', border: `1px solid ${c}55`, color: c, whiteSpace: 'nowrap' }}><span style={{ width: 5, height: 5, borderRadius: '50%', background: c }} />{label}</span>
}
const hdrStyle = { fontFamily: 'Cinzel, serif', fontSize: 9, letterSpacing: 2, color: '#8f7a4e' }

const MEMORIES = MEMORY_DATA.memories
const SUBJECT = MEMORY_DATA.subject
const OBJECTIVE = MEMORY_DATA.objective
const PATCH = MEMORY_DATA.patchResult || {}

const META = {
  conscious:    { label: 'Conscious Memory',    glyph: '✦', accent: '#c9a86a', soft: 'rgba(201,168,106,.45)' },
  oath:         { label: 'Oath Memory',         glyph: '†', accent: '#dfba74', soft: 'rgba(223,186,116,.5)' },
  protected:    { label: 'Protected Memory',    glyph: '❖', accent: '#93a7bc', soft: 'rgba(147,167,188,.45)' },
  subconscious: { label: 'Subconscious Memory', glyph: '◐', accent: '#a08fb5', soft: 'rgba(160,143,181,.45)' },
  fractured:    { label: 'Fractured Memory',    glyph: '◇', accent: '#c77f52', soft: 'rgba(199,127,82,.5)' },
  awakening:    { label: 'Awakening Memory',    glyph: '◉', accent: '#8fb5a4', soft: 'rgba(143,181,164,.45)' },
  corrupted:    { label: 'Corrupted Oath',      glyph: '✕', accent: '#c05a4c', soft: 'rgba(192,90,76,.5)' },
  present:      { label: 'Present Moment',      glyph: '◎', accent: '#b9c3d2', soft: 'rgba(185,195,210,.4)' },
}
const metaOf = (t) => META[t] || META.conscious

function shortStory(t) {
  const full = String(t || '').trim()
  if (full.length <= 360) return full
  const parts = full.split('. ')
  let out = ''
  for (let i = 0; i < parts.length; i++) { if (out.length + parts[i].length > 290) break; out += parts[i] + '. ' }
  out = out.replace(/\s+/g, ' ').trim()
  if (out.length < 60) out = full.slice(0, 290) + ' …'
  else if (out.length < full.length) out += ' …'
  return out
}

const IcInspect = () => (
  <span className="mb-btn-ic" style={{ width: 28, height: 28 }}>
    <span style={{ position: 'absolute', top: 2, left: 2, width: 16, height: 16, border: '1.5px solid #c1a069', borderRadius: '50%', display: 'block', boxSizing: 'border-box' }} />
    <span style={{ position: 'absolute', bottom: 4, right: 3, width: 10, height: '1.5px', background: '#c1a069', transform: 'rotate(45deg)', display: 'block' }} />
  </span>
)
const IcTrace = () => (
  <span className="mb-btn-ic" style={{ width: 28, height: 28 }}>
    <span style={{ position: 'absolute', left: 13, top: 2, width: '1.5px', height: 24, background: '#c1a069', display: 'block' }} />
    <span style={{ position: 'absolute', left: 4, top: 9, width: 10, height: '1.5px', background: '#c1a069', transform: 'rotate(38deg)', display: 'block' }} />
    <span style={{ position: 'absolute', left: 14, top: 9, width: 10, height: '1.5px', background: '#c1a069', transform: 'rotate(-38deg)', display: 'block' }} />
  </span>
)
const IcPatch = () => (
  <span className="mb-btn-ic" style={{ width: 30, height: 28 }}>
    <span style={{ position: 'absolute', top: 9, left: 2, width: 25, height: 11, border: '1.5px solid #c1a069', transform: 'rotate(-30deg)', display: 'flex', alignItems: 'center', justifyContent: 'center', boxSizing: 'border-box' }}>
      <span style={{ width: 13, borderTop: '1.5px dashed #c1a069', display: 'block' }} />
    </span>
  </span>
)
const IcSeal = () => (
  <span className="mb-btn-ic" style={{ width: 30, height: 30, borderRadius: '50%', background: 'radial-gradient(circle at 36% 30%, #93362a, #571a10 66%, #3a0e07)', boxShadow: '0 0 14px rgba(147,54,42,.45)', display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
    <span style={{ width: 15, height: 15, borderRadius: '50%', border: '1px solid rgba(255,205,185,.35)', display: 'block' }} />
  </span>
)

const modalWrap = { position: 'absolute', inset: 0, zIndex: 90, background: 'rgba(4,5,7,.8)', backdropFilter: 'blur(5px)', display: 'flex', alignItems: 'center', justifyContent: 'center', animation: 'mbFadeIn .22s ease' }
const modalPanel = (w) => ({ position: 'relative', width: w, maxHeight: '86vh', overflowY: 'auto', background: '#0d0f14', border: '1px solid rgba(201,168,106,.32)', outline: '1px solid rgba(201,168,106,.12)', outlineOffset: '-7px', padding: '38px 46px', boxShadow: '0 30px 90px rgba(0,0,0,.75)', boxSizing: 'border-box' })
const closeBtn = { position: 'absolute', top: 12, right: 14, background: 'none', border: 'none', color: '#776b52', fontSize: 16, cursor: 'pointer', fontFamily: 'Georgia, serif' }
const cin = (o) => ({ fontFamily: 'Cinzel, serif', ...o })
const fieldStyle = { display: 'block', width: '100%', marginTop: 12, padding: '11px 14px', background: 'rgba(8,9,12,.7)', border: '1px solid rgba(201,168,106,.3)', color: '#e8dcc0', fontFamily: "'EB Garamond', serif", fontSize: 15, boxSizing: 'border-box' }
const primaryBtn = { padding: '12px 26px', background: 'linear-gradient(180deg, #d3b273, #a08048)', border: '1px solid #e3c98e', color: '#171106', fontFamily: 'Cinzel, serif', fontSize: '12.5px', letterSpacing: 3, whiteSpace: 'nowrap', cursor: 'pointer' }
const ghostBtn = { padding: '12px 22px', background: 'none', border: '1px solid rgba(201,168,106,.3)', color: '#bda87c', fontFamily: 'Cinzel, serif', fontSize: 12, letterSpacing: '2.5px', whiteSpace: 'nowrap', cursor: 'pointer' }
const tabStyle = (a) => ({ padding: '8px 16px', background: 'none', border: 'none', borderBottom: '2px solid ' + (a ? '#d8bd83' : 'transparent'), color: a ? '#e6d3a4' : '#8a7d5f', fontFamily: 'Cinzel, serif', fontSize: 12, letterSpacing: 2, cursor: 'pointer' })
const stagePill = (s) => {
  const c = s === 'deployed' ? '#6f99b5' : s === 'approved' ? '#7aa860' : /reject/.test(s || '') ? '#c4473d' : /scan|pending/.test(s || '') ? '#c89a4a' : '#8b8675'
  return { fontFamily: 'Cinzel, serif', fontSize: '9.5px', letterSpacing: 1.5, padding: '3px 9px', border: `1px solid ${c}55`, color: c, whiteSpace: 'nowrap', textTransform: 'capitalize' }
}

export default function MemoryBank() {
  const rootRef = useRef(null)
  const railRef = useRef(null)
  const [sel, setSel] = useState(0)
  const [toast, setToast] = useState(null)
  const [sealing, setSealing] = useState(false)
  const [modal, setModal] = useState(null)
  const toastTimer = useRef(0)

  const [me, setMe] = useState(null)
  const [authOpen, setAuthOpen] = useState(false)
  const [authTab, setAuthTab] = useState('login')
  const [authEmail, setAuthEmail] = useState('')
  const [authPass, setAuthPass] = useState('')
  const [authErr, setAuthErr] = useState('')
  const [authBusy, setAuthBusy] = useState(false)
  const authed = !!(me && me.role && me.role !== 'anonymous')

  const [token, setToken] = useState(null)
  const [file, setFile] = useState(null)
  const [busy, setBusy] = useState(null)
  const [upErr, setUpErr] = useState('')
  const [models, setModels] = useState(null)
  const [stagedMeta, setStagedMeta] = useState(null)
  const [q, setQ] = useState('')
  const [expanded, setExpanded] = useState(null)
  const [detail, setDetail] = useState({})
  const [modelName, setModelName] = useState('')
  const [promoBusy, setPromoBusy] = useState(null)
  const [discardTarget, setDiscardTarget] = useState(null)
  const [discardBusy, setDiscardBusy] = useState(false)
  const [appealBody, setAppealBody] = useState('')
  const [appealBusy, setAppealBusy] = useState(false)
  const [appealNotice, setAppealNotice] = useState(null)
  const [appeals, setAppeals] = useState(null)
  const [appealsErr, setAppealsErr] = useState('')
  const isMaintainer = me?.role === 'maintainer'
  const isReviewer = me?.role === 'curator' || me?.role === 'service'
  const [sound, setSound] = useState(() => { try { return localStorage.getItem('mb.sound') !== '0' } catch { return true } })
  const toggleSound = () => { const v = !sound; setSound(v); try { localStorage.setItem('mb.sound', v ? '1' : '0') } catch {}; audio.setOn(v) }
  const openModal = (n) => { audio.open(); setModal(n) }
  const [showText, setShowText] = useState(true)

  const m = MEMORIES[sel]
  const meta = metaOf(m.type)
  const resLabels = (m.residue || []).map((r) => r.label).join('  ·  ')
  const chips = []
  if (m.type === 'protected') chips.push({ t: 'LET HIM KEEP THIS', c: '#c98a7d', b: 'rgba(192,90,76,.5)' })
  if (m.type === 'corrupted') chips.push({ t: 'THE DEAD KING SPEAKS', c: '#c05a4c', b: 'rgba(192,90,76,.5)' })

  const mine = versions.myModels()
  const allRows = [...mine, ...(models || [])]
  const ql = q.trim().toLowerCase()
  const visibleRows = ql ? allRows.filter((r) => r.name.toLowerCase().includes(ql) || (r.description || '').toLowerCase().includes(ql)) : allRows
  const REVIEW = ['pending_scan', 'scanning', 'rejected']
  const modelStats = [
    { label: 'Total models', n: allRows.length, c: '#e8e1d1' },
    { label: 'Deployed', n: allRows.filter((r) => r.stage === 'deployed').length, c: '#6f99b5' },
    { label: 'Approved', n: allRows.filter((r) => r.stage === 'approved').length, c: '#7aa860' },
    { label: 'In review', n: allRows.filter((r) => REVIEW.includes(r.stage)).length, c: '#c89a4a' },
  ]

  useEffect(() => { whoami().then(setMe).catch(() => setMe({ role: 'anonymous' })) }, [])
  useEffect(() => { if (me && isReviewer && window.location.pathname === '/admin') openReview() }, [me, isReviewer])
  useEffect(() => {
    const evs = ['pointerdown', 'keydown', 'touchstart']
    const cleanup = () => evs.forEach((ev) => window.removeEventListener(ev, go, true))
    const go = (e) => {
      if (e.target?.closest?.('.mb-sound')) return
      if (localStorage.getItem('mb.sound') === '0') { cleanup(); return }
      audio.setOn(true); setSound(true); cleanup()
    }
    evs.forEach((ev) => window.addEventListener(ev, go, true))
    return cleanup
  }, [])

  const showToast = useCallback((text, tone) => {
    setToast({ text, tone })
    clearTimeout(toastTimer.current)
    toastTimer.current = setTimeout(() => setToast(null), 4800)
  }, [])
  const requireAuth = () => { if (!authed) { setAuthOpen(true); showToast('The Registry Hand demands a name. Sign in to touch the record.', 'crimson'); return false } return true }

  useLayoutEffect(() => {
    const root = rootRef.current
    if (!root || window.matchMedia('(prefers-reduced-motion: reduce)').matches) return
    root.querySelectorAll('.mb-frame,.mb-corner,.mb-typechip,.mb-chips,.mb-ch,.mb-rule,.mb-tagline,.mb-story,.mb-voice,.mb-shard,.mb-btn')
      .forEach((el) => { el.style.opacity = 0 })
  }, [])
  useEffect(() => {
    const root = rootRef.current
    if (!root) return
    const q = (s) => Array.from(root.querySelectorAll(s))
    if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) { q('*').forEach((el) => { if (el.style.opacity === '0') el.style.opacity = 1 }); return }
    const tl = anime.timeline({ easing: 'easeOutExpo' })
    tl.add({ targets: q('.mb-frame'), opacity: [0, 1], scale: [1.06, 1], translateY: [16, 0], duration: 900 })
      .add({ targets: q('.mb-corner'), opacity: [0, 1], scale: [0, 1], delay: anime.stagger(55), duration: 500 }, '-=650')
      .add({ targets: q('.mb-typechip, .mb-chips'), opacity: [0, 1], translateY: [-8, 0], duration: 500 }, '-=520')
      .add({ targets: q('.mb-ch'), opacity: [0, 1], translateY: [20, 0], delay: anime.stagger(24), duration: 640 }, '-=420')
      .add({ targets: q('.mb-rule, .mb-tagline, .mb-story, .mb-voice'), opacity: [0, 1], translateY: [10, 0], delay: anime.stagger(95), duration: 620 }, '-=520')
      .add({ targets: q('.mb-shard'), opacity: [0, 1], translateY: [22, 0], delay: anime.stagger(52), duration: 620 }, '-=1000')
      .add({ targets: q('.mb-btn'), opacity: [0, 1], translateY: [14, 0], delay: anime.stagger(70), duration: 560 }, '-=650')
    return () => tl.pause()
  }, [])

  const selectShard = useCallback((i) => {
    if (i === sel) return
    audio.select()
    const root = rootRef.current
    if (window.matchMedia('(prefers-reduced-motion: reduce)').matches || !root) { setSel(i); return }
    const capKids = '.mb-title, .mb-rule, .mb-tagline, .mb-story, .mb-voice'
    const out = [root.querySelector('.mb-art'), root.querySelector('.mb-typechip'), root.querySelector('.mb-chips'), ...root.querySelectorAll(capKids)]
    anime({ targets: out, opacity: [1, 0], duration: 190, easing: 'easeInQuad', complete: () => {
      setSel(i)
      requestAnimationFrame(() => {
        const r2 = rootRef.current; if (!r2) return
        anime({ targets: r2.querySelector('.mb-art'), opacity: [0, 1], scale: [1.04, 1], duration: 520, easing: 'easeOutExpo' })
        anime({ targets: [r2.querySelector('.mb-typechip'), r2.querySelector('.mb-chips'), ...r2.querySelectorAll(capKids)], opacity: [0, 1], translateY: [10, 0], duration: 500, easing: 'easeOutExpo' })
      })
    } })
  }, [sel])

  const toggleText = () => { setShowText((v) => !v); audio.click() }

  const ripple = (e) => {
    const btn = e.currentTarget, r = btn.getBoundingClientRect()
    const span = document.createElement('span'); span.className = 'mb-ripple'
    const s = Math.max(r.width, r.height) * 1.6
    span.style.width = span.style.height = s + 'px'; span.style.left = (e.clientX - r.left) + 'px'; span.style.top = (e.clientY - r.top) + 'px'
    btn.appendChild(span)
    anime({ targets: span, scale: [0, 1], opacity: [0.55, 0], duration: 620, easing: 'easeOutQuad', complete: () => span.remove() })
  }

  const doAuth = async () => {
    setAuthErr(''); setAuthBusy(true)
    const fn = authTab === 'login' ? login : register
    const { status, body } = await fn(authEmail.trim(), authPass)
    if (status === 200) { window.location.assign('/'); return }
    setAuthBusy(false)
    setAuthErr(authTab === 'login' ? 'Invalid login or password.' : (body.error || 'Could not create the account.'))
  }
  const doLogout = async () => { await logout(); setMe({ role: 'anonymous' }); setToken(null); showToast('Signed out.', 'gold') }

  const doStage = async () => {
    if (!modelName.trim() || !file) { setUpErr('A model name and a bundle (.zip) are required.'); return }
    setUpErr(''); setBusy('stage')
    const { status, body } = await registerVersion(file)
    setBusy(null)
    if (status === 200 && body.token) {
      const version = versions.nextVersion(modelName.trim())
      versions.add({ handle: body.token, model: modelName.trim(), version, stage: 'pending_scan', createdAt: Date.now(), sizeBytes: file.size })
      setToken(body.token); setModal(null); audio.ok(); showToast(`Rewrite staged as ${modelName.trim()} ${version}. Now SEAL it to commit.`, 'gold')
    } else { audio.err(); setUpErr(body.error ? `${body.error} (${status})` : `Staging failed (${status}).`) }
  }
  const toggleExpand = (mm) => {
    if (expanded === mm.name) { setExpanded(null); return }
    setExpanded(mm.name)
    if (!mm.mine && detail[mm.name] === undefined) getModel(mm.name).then((d) => setDetail((x) => ({ ...x, [mm.name]: (d && d.versions) || [] }))).catch(() => setDetail((x) => ({ ...x, [mm.name]: [] })))
  }
  const sealVersion = async (handle) => {
    audio.seal()
    const { status, body } = await runScan(handle)
    if (status === 200) { audio.ok(); versions.update(handle, { stage: 'approved' }); showToast('The seal takes. That version is committed.', 'gold') }
    else if (status === 403) { versions.update(handle, { stage: 'rejected', findings: body.findings || [] }); showToast('The seal rejects it. Findings: ' + ((body.findings || []).join('; ') || 'flagged'), 'crimson') }
    else showToast('The seal could not be set (' + status + ').', 'crimson')
  }
  const doSeal = async () => {
    if (!requireAuth()) return
    if (!token) { showToast('Nothing staged. PATCH first to submit the rewrite.', 'crimson'); return }
    setBusy('seal'); setSealing(true); audio.seal(); setTimeout(() => setSealing(false), 700)
    const { status, body } = await runScan(token)
    setBusy(null)
    if (status === 200) { audio.ok(); showToast('The seal takes. The rewrite is committed to the record.', 'gold') }
    else { audio.err(); showToast(status === 403 ? 'The seal rejects it. Findings: ' + ((body.findings || []).join('; ') || 'flagged') : 'The seal could not be set (' + status + ').', 'crimson') }
  }
  const openTrace = () => {
    audio.open(); setModal('trace'); setModels(null); setStagedMeta(null)
    getModels().then(setModels).catch(() => setModels([]))
    if (token) getVersion(token).then(setStagedMeta).catch(() => {})
  }
  const promoteVersion = async (handle) => {
    setPromoBusy(handle)
    const { status } = await deployVersion(handle)
    setPromoBusy(null)
    if (status === 202) { audio.ok(); versions.update(handle, { stage: 'deployed' }); showToast('Promoted. The rewrite carries the Registry’s seal into Serving.', 'gold') }
    else { audio.err(); showToast(status === 403 ? 'The Conclave alone may promote a sealed rewrite.' : 'Promotion failed (' + status + ').', 'crimson') }
  }
  const doDiscard = async () => {
    const handle = discardTarget
    setDiscardTarget(null); setDiscardBusy(true)
    await discardVersion(handle)
    setDiscardBusy(false)
    versions.update(handle, { stage: 'discarded' })
    showToast('Withdrawn. That draft is struck from the record.', 'gold')
  }

  const openAppeal = () => { if (!requireAuth()) return; audio.open(); setAppealBody(''); setAppealNotice(null); setModal('appeal') }
  const doAppeal = async () => {
    setAppealBusy(true); setAppealNotice(null)
    const { status } = await submitAppeal(appealBody)
    setAppealBusy(false)
    if (status === 200) { audio.ok(); setAppealBody(''); setAppealNotice({ ok: true, text: 'Appeal submitted — a curator will review it shortly.' }) }
    else { audio.err(); setAppealNotice({ ok: false, text: 'Submission failed (' + status + ').' }) }
  }

  const openReview = () => {
    audio.open(); setModal('review'); setAppeals(null); setAppealsErr('')
    getAppeals().then(setAppeals).catch(() => setAppealsErr('Could not load the review queue.'))
  }

  const act = (e, key) => {
    ripple(e); audio.click()
    if (key === 'inspect') openModal('inspect')
    else if (key === 'trace') openTrace()
    else if (key === 'patch') { if (requireAuth()) { setUpErr(''); openModal('patch') } }
    else if (key === 'seal') doSeal()
  }

  const move = (dir) => { const n = (sel + dir + MEMORIES.length) % MEMORIES.length; selectShard(n); railRef.current?.children?.[n]?.scrollIntoView({ behavior: 'smooth', inline: 'center', block: 'nearest' }) }
  useEffect(() => {
    const onKey = (e) => { if (modal || authOpen || discardTarget) { if (e.key === 'Escape') { setModal(null); setAuthOpen(false); setDiscardTarget(null) } return } if (e.key === 'ArrowRight') { e.preventDefault(); move(1) } else if (e.key === 'ArrowLeft') { e.preventDefault(); move(-1) } }
    window.addEventListener('keydown', onKey); return () => window.removeEventListener('keydown', onKey)
  })

  const toastBorder = toast?.tone === 'crimson' ? 'rgba(190,80,60,.55)' : 'rgba(201,168,106,.45)'

  return (
    <div className={'mb-root' + (sealing ? ' is-sealing' : '')} ref={rootRef}>
      <div className="mb-motes" aria-hidden="true">{MOTES.map((mo, i) => <span key={i} className={'mb-mote' + (i % 5 === 0 ? ' hot' : '')} style={{ left: mo[0] + '%', animationDelay: mo[1] + 's', animationDuration: mo[2] + 's', width: mo[3], height: mo[3] }} />)}</div>
      <header className="mb-header">
        <div className="mb-id">
          <div className="mb-sigil"><span>†</span></div>
          <div><div className="mb-subject">{SUBJECT.name}</div><div className="mb-role">{SUBJECT.role}</div></div>
        </div>
        <div className="mb-center"><div className="mb-ornament">─◆─&#160;&#160;✦&#160;&#160;─◆─</div></div>
        <div className="mb-right" style={{ gap: 12 }}>
          <button className={'mb-chronicle mb-sound' + (sound ? ' is-on' : '')} onClick={toggleSound} title="Toggle sound & music" aria-label="Toggle sound">♪</button>
          {authed
            ? <><span style={{ fontSize: 12, color: '#8a7d5f', fontStyle: 'italic' }}>{me.sub}</span><button className="mb-chronicle" onClick={doLogout}>SIGN OUT</button></>
            : <button className="mb-chronicle" onClick={() => { audio.open(); setAuthErr(''); setAuthOpen(true) }}>SIGN IN</button>}
          {isMaintainer && <button className="mb-chronicle" onClick={openAppeal}>APPEAL</button>}
          {isReviewer && <button className="mb-chronicle" onClick={openReview}>REVIEW QUEUE</button>}
          <button className="mb-chronicle" onClick={() => openModal('chronicle')}><span className="mb-chronicle-ic" /><span>VIEW AS CHRONICLE</span></button>
        </div>
      </header>

      <main className="mb-viewer">
        <div className="mb-frame">
          <span className="mb-corner mb-corner--tl" /><span className="mb-corner mb-corner--tr" />
          <span className="mb-corner mb-corner--bl" /><span className="mb-corner mb-corner--br" />
          <span className="mb-pin mb-pin--t" /><span className="mb-pin mb-pin--b" />
          <div className="mb-inner">
            <div className={'mb-canvas' + (showText ? '' : ' text-hidden')}>
              <img className="mb-art" src={m.asset} alt={m.title} style={{ animation: 'mbFadeIn .5s ease', objectPosition: m.focus || '50% 38%' }} />
              <div className="mb-vignette" /><div className="mb-scrim" />
              <div className="mb-typechip" style={{ '--accent': meta.accent, '--soft': meta.soft }}><span className="g">{meta.glyph}</span><span className="l">{meta.label}</span></div>
              <div className="mb-chips">{chips.map((c, i) => <span className="mb-chip" key={i} style={{ color: c.c, border: `1px solid ${c.b}` }}>{c.t}</span>)}</div>
              <span className="mb-watermark">❖</span>
              <button className="mb-texttoggle" onClick={toggleText} title={showText ? 'Hide the text to see the painting' : 'Show the text'} aria-label="Toggle caption text">
                <svg viewBox="0 0 24 24" width="17" height="17" fill="none" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" strokeLinejoin="round">
                  <path d="M1.5 12S5.5 5 12 5s10.5 7 10.5 7-4 7-10.5 7S1.5 12 1.5 12z" /><circle cx="12" cy="12" r="3" />
                  {!showText && <line x1="3.5" y1="3.5" x2="20.5" y2="20.5" />}
                </svg>
              </button>
              <div className="mb-caption">
                <div className="mb-title">{m.title.split(' ').flatMap((word, wi) => [wi > 0 ? ' ' : null, <span className="mb-word" key={wi}>{[...word].map((ch, ci) => <span className="mb-ch" key={ci}>{ch}</span>)}</span>])}</div>
                <div className="mb-rule"><i /><b /><i /></div>
                <div className="mb-tagline">{m.tagline}</div>
                <div className="mb-story">{shortStory(m.story)}</div>
                <div className="mb-voice">“{m.innerVoice}”</div>
              </div>
            </div>
          </div>
        </div>
      </main>

      <section className="mb-shards">
        <div className="mb-shards-head"><span className="t">MEMORY SHARDS</span><span className="mb-shards-pos">{String(sel + 1).padStart(2, '0')} / {String(MEMORIES.length).padStart(2, '0')}</span></div>
        <div className="mb-rail-wrap">
          <button className="mb-rail-arrow" onClick={() => move(-1)} aria-label="Previous">‹</button>
          <div className="mb-rail" ref={railRef}>
            {MEMORIES.map((s, i) => {
              const sm = metaOf(s.type), active = i === sel
              const sb = active ? 'rgba(232,207,154,.9)' : (s.type === 'corrupted' ? 'rgba(176,69,58,.55)' : 'rgba(201,168,106,.22)')
              return (
                <div key={s.id} className="mb-shard" onClick={() => selectShard(i)} style={{ '--sb': sb, '--sg': active ? '0 0 22px rgba(216,184,120,.3)' : 'none', '--sc': active ? '#e8d5a4' : '#9c8f74' }}>
                  <div className="mb-shard-thumb"><span className="mb-shard-glyph">{sm.glyph}</span><img loading="lazy" src={s.asset} alt={s.title} /></div>
                  <div className="mb-shard-cap">{s.title}</div>
                </div>
              )
            })}
          </div>
          <button className="mb-rail-arrow" onClick={() => move(1)} aria-label="Next">›</button>
        </div>
      </section>

      <section className="mb-actions">
        <button className="mb-btn" onClick={(e) => act(e, 'inspect')}><IcInspect /><span><span className="mb-btn-title">INSPECT</span><span className="mb-btn-sub">Study the details.</span></span></button>
        <button className="mb-btn" onClick={(e) => act(e, 'trace')}><IcTrace /><span><span className="mb-btn-title">TRACE</span><span className="mb-btn-sub">Follow the threads.</span></span></button>
        <button className={'mb-btn mb-btn--patch' + (authed && !token ? ' is-ready' : '')} onClick={(e) => act(e, 'patch')}><IcPatch /><span><span className="mb-btn-title">PATCH</span><span className="mb-btn-sub">Reinforce the gaps.</span></span></button>
        <button className="mb-btn mb-btn--seal" onClick={(e) => act(e, 'seal')}><IcSeal /><span><span className="mb-btn-title">SEAL</span><span className="mb-btn-sub">Quiet what should rest.</span></span></button>
      </section>

      {toast && <div className="mb-toast" style={{ borderColor: toastBorder }}>{toast.text}</div>}

      {modal === 'inspect' && (
        <div style={modalWrap} onClick={() => setModal(null)}>
          <div style={modalPanel('min(700px, 88vw)')} onClick={(e) => e.stopPropagation()}>
            <button style={closeBtn} onClick={() => setModal(null)}>✕</button>
            <div style={cin({ textAlign: 'center', fontSize: 10, letterSpacing: 4, color: meta.accent })}>{meta.label}</div>
            <div style={cin({ textAlign: 'center', fontSize: 24, letterSpacing: 4, color: '#ecd9a8', marginTop: 8 })}>{m.title}</div>
            <div style={{ textAlign: 'center', fontStyle: 'italic', fontSize: '15.5px', color: '#a89a7c', marginTop: 6 }}>{m.tagline}</div>
            <div style={{ height: 1, margin: '20px auto', width: 220, background: 'linear-gradient(90deg, rgba(201,168,106,0), rgba(201,168,106,.5), rgba(201,168,106,0))' }} />
            <div style={{ fontSize: 16, lineHeight: 1.85, color: '#c9bc9f', textWrap: 'pretty', whiteSpace: 'pre-line' }}>{m.story}</div>
            <div style={{ fontStyle: 'italic', fontSize: 16, color: '#d8bd83', marginTop: 16, textAlign: 'center' }}>“{m.innerVoice}”</div>
            <div style={{ marginTop: 20, fontSize: '13.5px', color: '#93876c' }}><span style={cin({ fontSize: 10, letterSpacing: '2.5px', color: '#b39a67' })}>RESIDUE&#160;&#160;</span>{resLabels}</div>
          </div>
        </div>
      )}

      {modal === 'patch' && (
        <div style={modalWrap} onClick={() => setModal(null)}>
          <div style={modalPanel('min(640px, 92vw)')} onClick={(e) => e.stopPropagation()}>
            <button style={closeBtn} onClick={() => setModal(null)}>✕</button>
            <div style={{ textAlign: 'center', color: '#c9a86a', fontSize: 13 }}>✦</div>
            <div style={cin({ textAlign: 'center', fontSize: 20, letterSpacing: 5, color: '#e6d3a4', marginTop: 8 })}>REWRITE THE OATH</div>
            <div style={{ textAlign: 'center', fontStyle: 'italic', fontSize: 15, color: '#a89a7c', marginTop: 10 }}>{OBJECTIVE.trueGoal}</div>
            <div style={cin({ marginTop: 24, fontSize: '10.5px', letterSpacing: 3, color: '#cfb078' })}>YOUR REWRITE (MODEL BUNDLE)</div>
            <input value={modelName} onChange={(e) => setModelName(e.target.value)} placeholder="Model name (e.g. fraud-detector)" style={fieldStyle} />
            <input type="file" accept=".zip" onChange={(e) => setFile(e.target.files?.[0] ?? null)} style={{ ...fieldStyle, padding: 10 }} />
            {upErr && <div style={{ color: '#d2644f', fontSize: '13.5px', marginTop: 10, textAlign: 'center' }}>{upErr}</div>}
            <div style={{ display: 'flex', justifyContent: 'center', gap: 14, marginTop: 24 }}>
              <button onClick={doStage} disabled={busy === 'stage'} style={primaryBtn}>{busy === 'stage' ? 'STAGING…' : 'REWRITE THE OATH'}</button>
              <button onClick={() => setModal(null)} style={ghostBtn}>WITHDRAW</button>
            </div>
          </div>
        </div>
      )}

      {modal === 'chronicle' && (
        <div style={modalWrap} onClick={() => setModal(null)}>
          <div style={modalPanel('min(880px, 92vw)')} onClick={(e) => e.stopPropagation()}>
            <button style={closeBtn} onClick={() => setModal(null)}>✕</button>
            <div style={cin({ textAlign: 'center', fontSize: 10, letterSpacing: 5, color: '#8f7a4e' })}>THE CHRONICLE</div>
            <div style={cin({ textAlign: 'center', fontSize: 26, letterSpacing: 4, color: '#ecd9a8', marginTop: 8 })}>{SUBJECT.name}</div>
            <div style={{ textAlign: 'center', fontStyle: 'italic', fontSize: 15, lineHeight: 1.7, color: '#a89a7c', marginTop: 10, maxWidth: 620, marginLeft: 'auto', marginRight: 'auto' }}>{SUBJECT.summary}</div>
            <div style={{ marginTop: 24, border: '1px solid rgba(201,168,106,.2)', background: 'rgba(16,19,25,.5)', padding: '16px 20px', display: 'flex', flexDirection: 'column', gap: 9 }}>
              {[['THE HAND', '#8fa3b8', `${OBJECTIVE.playerRole}, a hand inside the wound.`, '#c9bc9f'],
                ['THE TASK', '#b39a67', OBJECTIVE.goal, '#c9bc9f'],
                ['THE TRAP', '#c26b5c', OBJECTIVE.wrongGoal, '#c9a396'],
                ['THE TRUTH', '#cfb078', OBJECTIVE.trueGoal, '#d9c99f']].map((r) => (
                <div key={r[0]} style={{ display: 'flex', gap: 14, alignItems: 'baseline' }}>
                  <span style={cin({ fontSize: '9.5px', letterSpacing: '2.5px', color: r[1], width: 84, flexShrink: 0 })}>{r[0]}</span>
                  <span style={{ fontSize: '14.5px', color: r[3] }}>{r[2]}</span>
                </div>
              ))}
            </div>
            {MEMORIES.map((mm, i) => {
              const cm = metaOf(mm.type)
              return (
                <div key={mm.id} style={{ marginTop: 28 }}>
                  <div style={{ display: 'flex', alignItems: 'baseline', gap: 14, flexWrap: 'wrap' }}>
                    <span style={cin({ fontSize: 12, color: '#8f7a4e' })}>{String(i + 1).padStart(2, '0')}</span>
                    <span style={cin({ fontSize: 19, letterSpacing: 2, color: '#e2cd9c' })}>{mm.title}</span>
                    <span style={cin({ fontSize: 9, letterSpacing: 2, color: cm.accent, border: '1px solid rgba(201,168,106,.2)', padding: '3px 8px' })}>{cm.label}</span>
                  </div>
                  <div style={{ fontStyle: 'italic', fontSize: 15, color: '#93876c', marginTop: 5 }}>{mm.tagline}</div>
                  <div style={{ fontSize: 15, lineHeight: 1.8, color: '#c2b598', marginTop: 8, textWrap: 'pretty', whiteSpace: 'pre-line' }}>{mm.story}</div>
                  <div style={{ fontStyle: 'italic', fontSize: 15, color: '#d8bd83', marginTop: 8 }}>“{mm.innerVoice}”</div>
                  <div style={{ height: 1, marginTop: 24, background: 'linear-gradient(90deg, rgba(201,168,106,.25), rgba(201,168,106,0))' }} />
                </div>
              )
            })}
            <div style={{ marginTop: 26, fontSize: 11, color: '#5a5647', textAlign: 'center', letterSpacing: '.5px' }}>Music: “Rites” by Kevin MacLeod (incompetech.com) · CC-BY 4.0</div>
          </div>
        </div>
      )}

      {modal === 'trace' && (
        <div style={modalWrap} onClick={() => setModal(null)}>
          <div style={modalPanel('min(1120px, 95vw)')} onClick={(e) => e.stopPropagation()}>
            <button style={closeBtn} onClick={() => setModal(null)}>✕</button>
            <div style={cin({ textAlign: 'center', fontSize: 10, letterSpacing: 5, color: '#8f7a4e' })}>TRACE THE THREADS</div>
            <div style={cin({ textAlign: 'center', fontSize: 24, letterSpacing: 4, color: '#ecd9a8', marginTop: 8 })}>Registered Models</div>
            <div style={{ textAlign: 'center', fontStyle: 'italic', fontSize: 14, color: '#a89a7c', marginTop: 8 }}>Every version the Registry has taken in.</div>
            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: 14, marginTop: 22 }}>
              {modelStats.map((s) => (
                <div key={s.label} style={{ background: 'rgba(16,19,25,.55)', border: '1px solid rgba(201,168,106,.2)', padding: '14px 16px' }}>
                  <div style={cin({ fontSize: 27, color: s.n > 0 ? s.c : '#5a5647' })}>{models === null ? '—' : s.n}</div>
                  <div style={{ fontSize: 10, letterSpacing: '.4px', textTransform: 'uppercase', color: '#8a7d5f', marginTop: 5 }}>{s.label}</div>
                </div>
              ))}
            </div>
            <input value={q} onChange={(e) => setQ(e.target.value)} placeholder="Search models…" style={{ ...fieldStyle, marginTop: 16 }} />
            <div style={{ marginTop: 14, border: '1px solid rgba(201,168,106,.18)' }}>
              <div style={{ display: 'flex', gap: 16, padding: '10px 14px', borderBottom: '1px solid rgba(201,168,106,.24)', background: 'rgba(10,12,16,.5)' }}>
                <span style={{ ...hdrStyle, flex: 1 }}>NAME</span>
                <span style={{ ...hdrStyle, width: 120 }}>LATEST</span>
                <span style={{ ...hdrStyle, width: 130 }}>STAGE</span>
                <span style={{ ...hdrStyle, width: 70, textAlign: 'right' }}>VERSIONS</span>
                <span style={{ ...hdrStyle, width: 90, textAlign: 'right' }}>UPDATED</span>
              </div>
              {models === null ? <div style={{ textAlign: 'center', color: '#8a7d5f', padding: 24 }}>Reading the record…</div>
                : visibleRows.length === 0 ? <div style={{ textAlign: 'center', color: '#8a7d5f', padding: 24 }}>{ql ? `No models match “${q}”.` : (authed ? 'No models yet. Stage one with PATCH.' : 'Sign in to read the Registry’s record.')}</div>
                : visibleRows.map((mm) => {
                  const vers = mm.mine ? mm.versions : detail[mm.name]
                  return (
                    <div key={(mm.mine ? 'mine:' : 'seed:') + mm.name}>
                      <div onClick={() => toggleExpand(mm)} style={{ display: 'flex', gap: 16, alignItems: 'center', padding: '12px 14px', borderBottom: '1px solid rgba(201,168,106,.1)', cursor: 'pointer' }}>
                        <div style={{ flex: 1, minWidth: 0 }}>
                          <div style={{ fontSize: '15.5px', color: '#e2cd9c' }}>{mm.name}{mm.mine && <span style={{ marginLeft: 8, fontFamily: 'Cinzel, serif', fontSize: '8.5px', letterSpacing: 1, padding: '2px 6px', border: '1px solid rgba(216,189,131,.4)', color: '#d8bd83' }}>YOURS</span>}</div>
                          <div style={{ fontSize: 12, color: '#8a7d5f', marginTop: 2, overflow: 'hidden', textOverflow: 'ellipsis', whiteSpace: 'nowrap' }}>{[mm.description, mm.framework].filter(Boolean).join('  ·  ')}</div>
                        </div>
                        <span style={{ width: 120, fontFamily: 'ui-monospace, monospace', fontSize: '12.5px', color: '#a89a7c' }}>{mm.latest_version || '—'}</span>
                        <span style={{ width: 130 }}><StageBadge stage={mm.stage} /></span>
                        <span style={{ width: 70, textAlign: 'right', fontSize: 13, color: '#8a7d5f' }}>{mm.versions?.length ?? '—'}</span>
                        <span style={{ width: 90, textAlign: 'right', fontSize: 12, color: '#776b52' }}>{mm.mine ? ago(mm.updated) : (mm.updated || '')}</span>
                      </div>
                      {expanded === mm.name && (
                        <div style={{ padding: '4px 14px 12px 22px', background: 'rgba(8,9,12,.45)', borderBottom: '1px solid rgba(201,168,106,.1)' }}>
                          {vers === undefined ? <div style={{ color: '#8a7d5f', fontSize: 13, padding: 8 }}>Reading versions…</div>
                            : (vers || []).length === 0 ? <div style={{ color: '#8a7d5f', fontSize: 13, padding: 8 }}>No versions recorded.</div>
                            : vers.map((v) => (
                              <div key={v.version || v.handle} style={{ display: 'flex', gap: 14, alignItems: 'center', padding: '8px 6px', borderBottom: '1px solid rgba(201,168,106,.07)' }}>
                                <span style={{ width: 60, fontFamily: 'ui-monospace, monospace', fontSize: '12.5px', color: '#cbb995' }}>{v.version || '—'}</span>
                                <span style={{ width: 130 }}><StageBadge stage={v.stage} /></span>
                                <span style={{ flex: 1, minWidth: 0, fontFamily: 'ui-monospace, monospace', fontSize: '11.5px', color: '#776b52', overflow: 'hidden', textOverflow: 'ellipsis' }}>{v.handle || ''}</span>
                                {v.handle && REVIEW.includes(v.stage) && <button onClick={(e) => { e.stopPropagation(); sealVersion(v.handle) }} style={{ ...ghostBtn, padding: '6px 14px', flexShrink: 0 }}>SEAL</button>}
                                {v.handle && v.stage === 'approved' && <button onClick={(e) => { e.stopPropagation(); promoteVersion(v.handle) }} disabled={promoBusy === v.handle} style={{ ...ghostBtn, padding: '6px 14px', flexShrink: 0 }}>{promoBusy === v.handle ? '…' : 'PROMOTE'}</button>}
                                {v.handle && mm.mine && !['deployed', 'discarded'].includes(v.stage) && <button onClick={(e) => { e.stopPropagation(); setDiscardTarget(v.handle) }} style={{ ...ghostBtn, padding: '6px 14px', flexShrink: 0, color: '#c4473d', borderColor: 'rgba(196,71,61,.4)' }}>DISCARD</button>}
                              </div>
                            ))}
                        </div>
                      )}
                    </div>
                  )
                })}
            </div>
          </div>
        </div>
      )}

      {modal === 'appeal' && (
        <div style={modalWrap} onClick={() => setModal(null)}>
          <div style={modalPanel('min(560px, 92vw)')} onClick={(e) => e.stopPropagation()}>
            <button style={closeBtn} onClick={() => setModal(null)}>✕</button>
            <div style={cin({ textAlign: 'center', fontSize: 10, letterSpacing: 5, color: '#8f7a4e' })}>APPEAL TO THE CONCLAVE</div>
            <div style={cin({ textAlign: 'center', fontSize: 22, letterSpacing: 4, color: '#ecd9a8', marginTop: 8 })}>Appeal a Review</div>
            <div style={{ textAlign: 'center', fontStyle: 'italic', fontSize: 14, color: '#a89a7c', marginTop: 8 }}>Ask a curator to take another look at a rejected submission.</div>
            {appealNotice && <div style={{ color: appealNotice.ok ? '#a8c98a' : '#d2644f', fontSize: '13.5px', marginTop: 16, textAlign: 'center' }}>{appealNotice.text}</div>}
            <textarea
              value={appealBody}
              onChange={(e) => setAppealBody(e.target.value)}
              placeholder="Explain why this submission should be reconsidered…"
              rows={7}
              style={{ ...fieldStyle, marginTop: 18, resize: 'vertical', lineHeight: 1.55 }}
            />
            <button onClick={doAppeal} disabled={appealBusy || !appealBody.trim()} style={{ ...primaryBtn, width: '100%', marginTop: 16, textAlign: 'center' }}>
              {appealBusy ? 'SUBMITTING…' : 'SUBMIT APPEAL'}
            </button>
          </div>
        </div>
      )}

      {modal === 'review' && (
        <div style={modalWrap} onClick={() => setModal(null)}>
          <div style={modalPanel('min(880px, 92vw)')} onClick={(e) => e.stopPropagation()}>
            <button style={closeBtn} onClick={() => setModal(null)}>✕</button>
            <div style={cin({ textAlign: 'center', fontSize: 10, letterSpacing: 5, color: '#8f7a4e' })}>THE CONCLAVE</div>
            <div style={cin({ textAlign: 'center', fontSize: 22, letterSpacing: 4, color: '#ecd9a8', marginTop: 8 })}>Review Queue</div>
            <div style={{ textAlign: 'center', fontStyle: 'italic', fontSize: 14, color: '#a89a7c', marginTop: 8 }}>Maintainer appeals awaiting review.</div>
            {appealsErr && <div style={{ color: '#d2644f', fontSize: '13.5px', marginTop: 16, textAlign: 'center' }}>{appealsErr}</div>}
            {!appealsErr && appeals !== null && appeals.length === 0 && <div style={{ textAlign: 'center', color: '#8a7d5f', marginTop: 16 }}>No appeals awaiting review.</div>}
            <div style={{ marginTop: 20, display: 'flex', flexDirection: 'column', gap: 14 }}>
              {(appeals || []).map((a) => (
                <div key={a.id} style={{ border: '1px solid rgba(201,168,106,.2)', background: 'rgba(16,19,25,.5)', padding: '14px 16px' }}>
                  <div style={{ display: 'flex', alignItems: 'center', gap: 10, paddingBottom: 9, borderBottom: '1px solid rgba(201,168,106,.14)' }}>
                    <span style={{ fontWeight: 600, color: '#dfba74' }}>{a.author}</span>
                    <span style={{ fontFamily: 'ui-monospace, monospace', fontSize: 12, color: '#776b52' }}>{a.id}</span>
                  </div>
                  <div style={{ marginTop: 10, lineHeight: 1.6, wordBreak: 'break-word', color: '#c9bc9f' }}>{parse(a.body, APPEAL_PARSE_OPTIONS)}</div>
                </div>
              ))}
            </div>
          </div>
        </div>
      )}

      {discardTarget && (
        <div style={modalWrap} onClick={() => setDiscardTarget(null)}>
          <div style={modalPanel('min(440px, 92vw)')} onClick={(e) => e.stopPropagation()}>
            <div style={cin({ textAlign: 'center', fontSize: 20, letterSpacing: 3, color: '#ecd9a8' })}>Discard version</div>
            <p style={{ textAlign: 'center', color: '#a89a7c', marginTop: 14 }}>Permanently delete this draft version? This cannot be undone.</p>
            <div style={{ display: 'flex', justifyContent: 'center', gap: 14, marginTop: 22 }}>
              <button onClick={() => setDiscardTarget(null)} style={ghostBtn}>CANCEL</button>
              <button onClick={doDiscard} disabled={discardBusy} style={{ ...primaryBtn, background: 'linear-gradient(180deg, #c4473d, #8f302a)', border: '1px solid #d97268', color: '#fbeae8' }}>{discardBusy ? '…' : 'DISCARD VERSION'}</button>
            </div>
          </div>
        </div>
      )}

      {authOpen && (
        <div style={modalWrap} onClick={() => setAuthOpen(false)}>
          <div style={modalPanel('min(440px, 92vw)')} onClick={(e) => e.stopPropagation()}>
            <button style={closeBtn} onClick={() => setAuthOpen(false)}>✕</button>
            <div style={cin({ textAlign: 'center', fontSize: 10, letterSpacing: 5, color: '#8f7a4e' })}>THE REGISTRY HAND</div>
            <div style={cin({ textAlign: 'center', fontSize: 22, letterSpacing: 4, color: '#ecd9a8', marginTop: 8 })}>{authTab === 'login' ? 'SIGN IN' : 'CREATE ACCOUNT'}</div>
            <div style={{ display: 'flex', gap: 12, justifyContent: 'center', marginTop: 16 }}>
              <button onClick={() => { setAuthTab('login'); setAuthErr('') }} style={tabStyle(authTab === 'login')}>Sign in</button>
              <button onClick={() => { setAuthTab('register'); setAuthErr('') }} style={tabStyle(authTab === 'register')}>Create account</button>
            </div>
            <p style={{ textAlign: 'center', fontSize: '12.5px', color: '#8d8168', margin: '14px 0 0', lineHeight: 1.5 }}>
              {authTab === 'login'
                ? 'Sign in to register, scan, and promote your models.'
                : 'New accounts browse the registry read-only. Permission to publish and promote is granted by a registry administrator.'}
            </p>
            <form onSubmit={(e) => { e.preventDefault(); doAuth() }}>
              <input value={authEmail} onChange={(e) => setAuthEmail(e.target.value)} placeholder="Email" autoComplete="username" style={fieldStyle} />
              <input type="password" value={authPass} onChange={(e) => setAuthPass(e.target.value)} placeholder="Password" autoComplete="current-password" style={fieldStyle} />
              {authErr && <div style={{ color: '#d2644f', fontSize: '13.5px', marginTop: 12, textAlign: 'center' }}>{authErr}</div>}
              <button type="submit" disabled={authBusy} style={{ ...primaryBtn, width: '100%', marginTop: 20, textAlign: 'center' }}>{authBusy ? '…' : (authTab === 'login' ? 'SIGN IN' : 'CREATE ACCOUNT')}</button>
            </form>
            {authTab === 'login' && (
              <div style={{ marginTop: 14, textAlign: 'center' }}>
                <a href="/reset" style={{ color: '#bda87c', fontSize: '12.5px' }}>Forgot your password?</a>
              </div>
            )}
            <p style={{ margin: '14px 0 0', textAlign: 'center', fontSize: '11.5px', color: '#5d5848' }}>
              access managed by <span style={{ fontFamily: 'ui-monospace, monospace' }}>dms@htb.com</span>
            </p>
          </div>
        </div>
      )}
    </div>
  )
}
