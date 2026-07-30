
function escapeHtml(value) {
  return String(value).replace(/[&<>"']/g, (ch) => ({
    "&": "&amp;",
    "<": "&lt;",
    ">": "&gt;",
    '"': "&quot;",
    "'": "&#39;"
  })[ch]);
}

function setText(selector, value) {
  document.querySelectorAll(selector).forEach((el) => {
    el.textContent = value;
  });
}

function renderFeed(items) {
  const feed = document.querySelector("[data-crew-feed]");
  if (!feed) return;
  feed.innerHTML = items.map(([name, value]) => (
    `<article class="feed-card"><strong>${escapeHtml(name)}</strong><span>${escapeHtml(value)}</span></article>`
  )).join("");
}

function parse(html) {
  return new DOMParser().parseFromString(html, "text/html");
}

const STATUS_TONE = {
  open: "#54a89d",
  reviewed: "#54a89d",
  posted: "#54a89d",
  pending: "#c99f52",
  sealed: "#bb4640",
  active: "#bb4640"
};

function bindNotices() {
  const desk = document.querySelector('[data-block="notices"] .desk-in');
  if (!desk) return;
  fetch("/notices", { credentials: "same-origin" })
    .then((r) => (r.ok ? r.text() : Promise.reject(r.status)))
    .then((html) => {
      const leaves = [...parse(html).querySelectorAll(".leaf")];
      if (!leaves.length) return;
      desk.innerHTML = leaves.map((leaf) => {
        const title = (leaf.querySelector(".ttl")?.textContent || "Notice").trim();
        const body = (leaf.querySelector(".lede")?.textContent || "").trim();
        const status = leaf.querySelector("[data-status]")?.getAttribute("data-status") || "pending";
        const tone = STATUS_TONE[status] || "#93a2ab";
        return `<div class="nrow"><i style="background:${tone}"></i><span><b>${escapeHtml(title)}</b>${escapeHtml(body)}</span></div>`;
      }).join("");
      const hint = document.querySelector('[data-block="notices"] .hint');
      if (hint) hint.textContent = leaves.length + " posted";
    })
    .catch(() => {});
}

function readFilings(doc) {
  return [...doc.querySelectorAll(".records li")].map((li) => {
    const name = li.querySelector(".name");
    return {
      id: (li.querySelector(".rid")?.textContent || "").replace(/^No\.\s*/, "").trim(),
      ref: (name?.childNodes[0]?.textContent || name?.textContent || "").trim(),
      status: li.querySelector("[data-status]")?.getAttribute("data-status") || "pending"
    };
  });
}

function paintFilings(items) {
  const list = document.querySelector("[data-route-list]");
  if (!list || !items || !items.length) return;
  list.innerHTML = items.map((f) => (
    `<div class="krow"><span>No. ${escapeHtml(f.id)}</span>` +
    `<strong style="font-family:var(--mono);font-size:11.5px">${escapeHtml(f.ref)}</strong>` +
    `<span>${escapeHtml(f.status)}</span></div>`
  )).join("");
}

function bindInspection(role) {
  const form = document.querySelector("[data-inspection-form]");
  if (!form) return;

  if (role === "scribe" || role === "keeper") {
    fetch("/appeals", { credentials: "same-origin" })
      .then((r) => (r.ok ? r.text() : Promise.reject(r.status)))
      .then((html) => paintFilings(readFilings(parse(html))))
      .catch(() => {});
  }

  form.addEventListener("submit", (event) => {
    event.preventDefault();
    const path = (form.querySelector("[name='path']")?.value || "").trim();
    const btn = form.querySelector("button[type='submit']");
    if (btn) btn.disabled = true;
    setText("[data-proctor-card]", "filing");
    setText("[data-proctor-state]", "sent to proctor");
    fetch("/appeals", {
      method: "POST",
      credentials: "same-origin",
      headers: { "Content-Type": "application/x-www-form-urlencoded" },
      body: "reference=" + encodeURIComponent(path)
    })
      .then((r) => r.text().then((text) => ({ ok: r.ok, text })))
      .then((res) => {
        const doc = parse(res.text);
        const err = doc.querySelector(".flash.err")?.textContent?.trim();
        if (err) {
          setText("[data-proctor-card]", "idle");
          setText("[data-proctor-state]", "refused");
          setText("[data-cache-card]", err);
          return;
        }
        setText("[data-proctor-card]", "in queue");
        setText("[data-proctor-state]", "filed for review");
        setText("[data-cache-card]", "held for the proctor");
        paintFilings(readFilings(doc));
        renderFeed([
          ["Route Review", "Reference filed for the proctor."],
          ["Proctor", "Queued for inspection."],
          ["Desk", "A copy is held on the review desk."]
        ]);
      })
      .catch(() => setText("[data-proctor-state]", "no answer"))
      .finally(() => { if (btn) btn.disabled = false; });
  });
}

function bindKeeper(role) {
  const keyEl = document.querySelector("[data-keeper-key]");
  const keyInput = document.querySelector("[data-keeper-form] [name='keeperKey']");

  if (role === "keeper") {
    fetch("/admin/account", { credentials: "same-origin" })
      .then((r) => (r.ok ? r.text() : Promise.reject(r.status)))
      .then((html) => {
        const key = parse(html).querySelector("[data-api-key]")?.getAttribute("data-api-key") || "";
        if (!key) return;
        if (keyEl) keyEl.textContent = key;
        if (keyInput) keyInput.value = key;
      })
      .catch(() => { if (keyEl) keyEl.textContent = "keeper sign-in required"; });
  } else if (keyEl) {
    keyEl.textContent = "keeper sign-in required";
  }

  const copy = document.querySelector("[data-copy-key]");
  if (copy) {
    copy.addEventListener("click", async () => {
      const key = keyEl?.textContent || "";
      try {
        await navigator.clipboard.writeText(key);
        copy.textContent = "Copied";
      } catch {
        copy.textContent = "Use the key shown";
      }
      setTimeout(() => { copy.textContent = "Copy key"; }, 1200);
    });
  }

  const form = document.querySelector("[data-keeper-form]");
  if (form) {
    form.addEventListener("submit", (event) => {
      event.preventDefault();
      const apiKey = (form.querySelector("[name='keeperKey']")?.value || "").trim();
      const newPassword = form.querySelector("[name='passphrase']")?.value || "";
      const btn = form.querySelector("button[type='submit']");
      if (btn) btn.disabled = true;
      fetch("/api/account/reset-password", {
        method: "POST",
        credentials: "same-origin",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ api_key: apiKey, new_password: newPassword })
      })
        .then((r) => r.json().then((j) => ({ ok: r.ok, j })))
        .then((res) => {
          renderFeed([
            ["Keeper Access", res.ok ? "Passphrase reset with the sealing key." : (res.j.message || "Reset refused.")],
            ["Sealing Key", res.ok ? "Accepted." : "Rejected."],
            ["Control Room", res.ok ? "Open to the Keeper." : "Still sealed."]
          ]);
        })
        .catch(() => renderFeed([["Keeper Access", "The Registry did not answer."]]))
        .finally(() => { if (btn) btn.disabled = false; });
    });
  }
}

function bindRunner() {
  const form = document.querySelector("[data-runner-form]");
  if (!form) return;
  const reply = document.querySelector("[data-runner-reply]");
  form.addEventListener("submit", (event) => {
    event.preventDefault();
    const address = form.querySelector("[name='destination']")?.value || "";
    const headerName = (form.querySelector("[name='headerName']")?.value || "").trim();
    const headerValue = form.querySelector("[name='headerValue']")?.value || "";
    const parcel = form.querySelector("[name='parcel']")?.value || "";
    const payload = { address, headers: {} };
    if (headerName) payload.headers[headerName] = headerValue;
    if (parcel) payload.body = parcel;
    const btn = form.querySelector("button[type='submit']");
    if (btn) btn.disabled = true;
    if (reply) reply.textContent = "dispatching...";
    fetch("/admin/courier", {
      method: "POST",
      credentials: "same-origin",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(payload)
    })
      .then((r) => r.text().then((text) => ({ status: r.status, text })))
      .then((res) => {
        if (reply) reply.textContent = res.text || "(" + res.status + ") no reply body";
        setText("[data-breath-route]", "reply held");
        setText("[data-ring-route]", "dispatch complete");
        setText("[data-ash-route]", "upstream answered");
        renderFeed([
          ["Service Runner", "The runner rode to the bell-post and returned."],
          ["Reply", "Upstream answer held on the desk."],
          ["Route", "Primary route open."]
        ]);
      })
      .catch(() => { if (reply) reply.textContent = "The runner did not return."; })
      .finally(() => { if (btn) btn.disabled = false; });
  });
}

function bindRing() {
  const commit = document.querySelector("[data-commit-ring]");
  const banner = document.querySelector("[data-result-banner]");
  if (!commit) return;
  commit.addEventListener("click", () => {
    setText("[data-command-queued]", "scheduled");
    setText("[data-counter-queued]", "scheduled");
    if (banner) {
      banner.classList.add("success");
      banner.textContent = "Broadcast scheduled. The relief cadence is queued on the emergency channel.";
    }
  });
}

function boot(role) {
  bindNotices();
  bindInspection(role);
  bindKeeper(role);
  bindRunner();
  bindRing();
}

fetch("/api/standing", { credentials: "same-origin", headers: { Accept: "application/json" } })
  .then((r) => (r.ok ? r.json() : null))
  .then((d) => boot((d && d.role) || "guest"))
  .catch(() => boot("guest"));
