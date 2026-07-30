const MUSIC_URL = '/assets/audio/theme.mp3'
let ctx, sfxBus, sfxVerb, on = false, el, fadeTimer

function makeVerb(dest) {
  const d = ctx.createDelay(1.0); d.delayTime.value = 0.26
  const fb = ctx.createGain(); fb.gain.value = 0.4
  const tn = ctx.createBiquadFilter(); tn.type = 'lowpass'; tn.frequency.value = 2400
  d.connect(tn); tn.connect(fb); fb.connect(d)
  const send = ctx.createGain(); send.gain.value = 0.35; d.connect(send); send.connect(dest)
  return d
}
function ensureSfx() {
  if (ctx) return true
  const AC = window.AudioContext || window.webkitAudioContext
  if (!AC) return false
  ctx = new AC()
  sfxBus = ctx.createGain(); sfxBus.gain.value = 0.85; sfxBus.connect(ctx.destination)
  sfxVerb = makeVerb(sfxBus)
  return true
}
const T = () => ctx.currentTime
function getMusic() { if (!el) { el = new Audio(MUSIC_URL); el.loop = true; el.preload = 'auto'; el.volume = 0 } return el }
function fadeMusic(to, ms, done) {
  clearInterval(fadeTimer)
  const m = getMusic(), from = m.volume, steps = Math.max(1, (ms / 40) | 0), dv = (to - from) / steps
  let i = 0
  fadeTimer = setInterval(() => { i++; m.volume = Math.max(0, Math.min(1, from + dv * i)); if (i >= steps) { clearInterval(fadeTimer); if (done) done() } }, 40)
}

function tone({ f = 440, type = 'triangle', dur = 0.08, g = 0.18, to = 0, verb = false }) {
  if (!ctx || !on) return
  const o = ctx.createOscillator(); o.type = type; o.frequency.value = f
  const gn = ctx.createGain(); const t = T()
  gn.gain.setValueAtTime(0.0001, t); gn.gain.exponentialRampToValueAtTime(g, t + 0.006); gn.gain.exponentialRampToValueAtTime(0.0005, t + dur)
  if (to) o.frequency.exponentialRampToValueAtTime(to, t + dur)
  o.connect(gn); gn.connect(sfxBus); if (verb) gn.connect(sfxVerb)
  o.start(t); o.stop(t + dur + 0.03)
}
function noise({ dur = 0.06, g = 0.12, f = 1800, q = 0.8 }) {
  if (!ctx || !on) return
  const b = ctx.createBuffer(1, Math.max(1, (ctx.sampleRate * dur) | 0), ctx.sampleRate); const d = b.getChannelData(0)
  for (let i = 0; i < d.length; i++) d[i] = Math.random() * 2 - 1
  const s = ctx.createBufferSource(); s.buffer = b
  const bp = ctx.createBiquadFilter(); bp.type = 'bandpass'; bp.frequency.value = f; bp.Q.value = q
  const gn = ctx.createGain(); const t = T(); gn.gain.setValueAtTime(g, t); gn.gain.exponentialRampToValueAtTime(0.0005, t + dur)
  s.connect(bp); bp.connect(gn); gn.connect(sfxBus); s.start(t); s.stop(t + dur)
}

function setOn(v) {
  on = v
  if (v) {
    if (ensureSfx() && ctx.state === 'suspended') ctx.resume()
    const m = getMusic(); const p = m.play(); if (p && p.catch) p.catch(() => {})
    fadeMusic(0.5, 1000)
    setTimeout(() => { if (on) tone({ f: 523.25, type: 'sine', dur: 0.6, g: 0.13, verb: true }) }, 60)
  } else if (el) fadeMusic(0, 500, () => el.pause())
}

export const audio = {
  isOn: () => on,
  setOn,
  toggle() { setOn(!on); return on },
  click() { tone({ f: 300, type: 'triangle', dur: 0.05, g: 0.09 }); noise({ dur: 0.03, g: 0.05, f: 2600 }) },
  hover() { tone({ f: 1000, type: 'sine', dur: 0.025, g: 0.022 }) },
  select() { tone({ f: 523.25, type: 'sine', dur: 0.5, g: 0.1, verb: true }); tone({ f: 784, type: 'sine', dur: 0.4, g: 0.05, verb: true }) },
  open() { tone({ f: 180, type: 'sine', dur: 0.28, g: 0.08, to: 520 }); noise({ dur: 0.18, g: 0.04, f: 1200 }) },
  close() { tone({ f: 520, type: 'sine', dur: 0.2, g: 0.06, to: 170 }) },
  seal() { tone({ f: 95, type: 'sine', dur: 0.6, g: 0.32, to: 42, verb: true }); noise({ dur: 0.12, g: 0.2, f: 500, q: 0.5 }); tone({ f: 660, type: 'sine', dur: 0.7, g: 0.05, verb: true }) },
  ok() { tone({ f: 523, dur: 0.12, g: 0.1, type: 'sine' }); setTimeout(() => tone({ f: 784, dur: 0.5, g: 0.1, type: 'sine', verb: true }), 90) },
  err() { tone({ f: 150, type: 'sawtooth', dur: 0.3, g: 0.12, to: 90 }) },
}
