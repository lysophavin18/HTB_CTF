const KEY = 'crownspire.versions'

export function all() {
  try {
    return JSON.parse(localStorage.getItem(KEY)) || []
  } catch {
    return []
  }
}

function save(list) {
  localStorage.setItem(KEY, JSON.stringify(list))
}

export function add(v) {
  const list = all()
  list.unshift(v)
  save(list)
  return v
}

export function update(handle, patch) {
  const list = all().map((x) => (x.handle === handle ? { ...x, ...patch } : x))
  save(list)
  return list.find((x) => x.handle === handle)
}

export function get(handle) {
  return all().find((x) => x.handle === handle)
}

export function nextVersion(model) {
  return 'v' + (all().filter((x) => x.model === model).length + 1)
}

export function myModels() {
  const groups = {}
  for (const v of all()) (groups[v.model] ??= []).push(v)
  return Object.entries(groups).map(([name, versions]) => ({
    name,
    framework: 'DL4J',
    description: 'Registered by you.',
    latest_version: versions[0]?.version,
    stage: versions[0]?.stage,
    updated: versions[0]?.createdAt,
    versions,
    mine: true,
  }))
}
