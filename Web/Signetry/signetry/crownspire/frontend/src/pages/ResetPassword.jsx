import { useState } from 'react'
import { Link } from 'react-router-dom'
import { recoverPassword, resetPassword } from '../api/client.js'
import '../fonts.css'

export default function ResetPassword() {
  const token = new URLSearchParams(window.location.search).get('token') || ''
  return token ? <SetNewPassword token={token} /> : <RequestReset />
}

const page = {
  minHeight: '100vh', display: 'flex', alignItems: 'center', justifyContent: 'center', padding: 24,
  boxSizing: 'border-box', fontFamily: "'EB Garamond', Georgia, serif", color: '#d9cdb4',
  background: 'url(/assets/textures/mottle.png) repeat,'
    + 'radial-gradient(1100px 520px at 50% -8%, rgba(24,28,36,.9) 0%, rgba(24,28,36,0) 60%),'
    + 'radial-gradient(900px 460px at 50% 112%, rgba(18,21,28,.8) 0%, rgba(18,21,28,0) 55%), #0a0b0e',
}
const panel = {
  position: 'relative', width: 440, maxWidth: '92vw', background: '#0d0f14',
  border: '1px solid rgba(201,168,106,.32)', outline: '1px solid rgba(201,168,106,.12)', outlineOffset: -7,
  padding: '38px 46px', boxShadow: '0 30px 90px rgba(0,0,0,.75)', boxSizing: 'border-box',
}
const cin = (o) => ({ fontFamily: 'Cinzel, serif', ...o })
const fieldLabel = { display: 'block', fontSize: 13, color: '#bda87c', marginBottom: 6 }
const fieldStyle = {
  display: 'block', width: '100%', padding: '11px 14px', background: 'rgba(8,9,12,.7)',
  border: '1px solid rgba(201,168,106,.3)', color: '#e8dcc0', fontFamily: "'EB Garamond', serif",
  fontSize: 15, boxSizing: 'border-box',
}
const primaryBtn = {
  padding: '12px 26px', width: '100%', marginTop: 20, background: 'linear-gradient(180deg, #d3b273, #a08048)',
  border: '1px solid #e3c98e', color: '#171106', fontFamily: 'Cinzel, serif', fontSize: '12.5px',
  letterSpacing: 3, textAlign: 'center', cursor: 'pointer',
}

function Frame({ eyebrow, title, subtitle, children, notice }) {
  return (
    <div style={page}>
      <div style={panel}>
        <div style={cin({ textAlign: 'center', fontSize: 10, letterSpacing: 5, color: '#8f7a4e' })}>{eyebrow}</div>
        <div style={cin({ textAlign: 'center', fontSize: 22, letterSpacing: 4, color: '#ecd9a8', marginTop: 8 })}>{title}</div>
        <p style={{ textAlign: 'center', fontSize: '13px', color: '#8d8168', margin: '14px 0 0', lineHeight: 1.5 }}>{subtitle}</p>
        {children}
        {notice}
        <p style={{ margin: '18px 0 0', textAlign: 'center', fontSize: '13px' }}>
          <Link to="/" style={{ color: '#bda87c' }}>Back to sign in</Link>
        </p>
      </div>
    </div>
  )
}

function RequestReset() {
  const [email, setEmail] = useState('')
  const [notice, setNotice] = useState('')
  const [busy, setBusy] = useState(false)

  const submit = async (e) => {
    e.preventDefault()
    setBusy(true)
    const { body } = await recoverPassword(email.trim())
    setBusy(false)
    setNotice(body.error || 'If an account exists for that address, a reset link is on its way.')
  }

  return (
    <Frame
      eyebrow="THE REGISTRY HAND"
      title="FORGOT YOUR PASSWORD?"
      subtitle="Enter your account email and we'll send you a link to reset your password."
      notice={notice && <div style={{ color: '#d2b877', fontSize: '13.5px', marginTop: 16, textAlign: 'center' }}>{notice}</div>}
    >
      <form onSubmit={submit} style={{ marginTop: 22 }}>
        <label style={fieldLabel}>Email</label>
        <input value={email} onChange={(e) => setEmail(e.target.value)} placeholder="you@htb.com" autoFocus autoComplete="username" style={fieldStyle} />
        <button type="submit" disabled={busy} style={primaryBtn}>{busy ? '…' : 'SEND RESET LINK'}</button>
      </form>
    </Frame>
  )
}

function SetNewPassword({ token }) {
  const [password, setPassword] = useState('')
  const [msg, setMsg] = useState(null)
  const [busy, setBusy] = useState(false)

  const submit = async (e) => {
    e.preventDefault()
    setMsg(null)
    setBusy(true)
    const { status, body } = await resetPassword(token, password)
    setBusy(false)
    if (status === 200) {
      setMsg({ ok: true, text: 'Password updated. You can now sign in.' })
    } else {
      setMsg({ ok: false, text: body.error || 'This reset link is invalid or has expired.' })
    }
  }

  return (
    <Frame
      eyebrow="THE REGISTRY HAND"
      title="SET A NEW PASSWORD"
      subtitle="Choose a new password for your account."
      notice={msg && <div style={{ color: msg.ok ? '#a8c98a' : '#d2644f', fontSize: '13.5px', marginTop: 16, textAlign: 'center' }}>{msg.text}</div>}
    >
      <form onSubmit={submit} style={{ marginTop: 22 }}>
        <label style={fieldLabel}>New password</label>
        <input type="password" value={password} onChange={(e) => setPassword(e.target.value)} autoFocus autoComplete="new-password" style={fieldStyle} />
        <button type="submit" disabled={busy} style={primaryBtn}>{busy ? '…' : 'UPDATE PASSWORD'}</button>
      </form>
    </Frame>
  )
}
