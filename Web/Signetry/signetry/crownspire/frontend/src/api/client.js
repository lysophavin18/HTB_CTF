async function j(res) {
  try {
    return await res.json()
  } catch {
    return {}
  }
}

export async function registerVersion(file) {
  const res = await fetch('/stage', {
    method: 'POST',
    headers: { 'Content-Type': 'application/zip' },
    body: file,
  })
  return { status: res.status, body: await j(res) }
}

export async function runScan(handle) {
  const res = await fetch('/seal', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ token: handle }),
  })
  return { status: res.status, body: await j(res) }
}

export async function discardVersion(handle) {
  const res = await fetch('/withdraw', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ token: handle }),
  })
  return { status: res.status, body: await j(res) }
}

export async function deployVersion(handle) {
  const res = await fetch('/finalize', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ token: handle }),
  })
  return { status: res.status, body: await j(res) }
}

export async function submitAppeal(body) {
  const res = await fetch('/api/appeals', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ body }),
  })
  return { status: res.status, body: await j(res) }
}

export async function getAppeals() {
  const res = await fetch('/api/appeals')
  return (await j(res)).appeals || []
}

export async function reissueCredential(uid, newPassword) {
  const res = await fetch('/admin/credential/reset', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ uid, new_password: newPassword }),
  })
  return { status: res.status, body: await j(res) }
}

export async function getModels() {
  const res = await fetch('/api/models')
  return (await j(res)).models || []
}

export async function getModel(name) {
  const res = await fetch('/api/models/' + encodeURIComponent(name))
  return res.ok ? j(res) : null
}

export async function getVersion(handle) {
  const res = await fetch('/api/versions/' + encodeURIComponent(handle))
  return j(res)
}

export async function whoami() {
  const res = await fetch('/api/whoami')
  return j(res)
}

export async function login(email, password) {
  const res = await fetch('/api/login', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ login: email, password }),
  })
  return { status: res.status, body: await j(res) }
}

export async function register(email, password) {
  const res = await fetch('/api/register', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ login: email, password }),
  })
  return { status: res.status, body: await j(res) }
}

export async function logout() {
  await fetch('/api/logout', { method: 'POST' })
}

export async function recoverPassword(email) {
  const res = await fetch('/auth/password/recover', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ email }),
  })
  return { status: res.status, body: await j(res) }
}

export async function resetPassword(token, newPassword) {
  const res = await fetch('/auth/password/update', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ reset_password_token: token, new_password: newPassword }),
  })
  return { status: res.status, body: await j(res) }
}
