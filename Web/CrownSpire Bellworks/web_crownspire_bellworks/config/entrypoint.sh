#!/bin/sh
set -e

export SESSION_SECRET="$(head -c 48 /dev/urandom | od -An -tx1 | tr -d ' \n')"

export ADMIN_PASSWORD="$(openssl rand -hex 24)"

if [ ! -f /app/data/idp.key ]; then
  mkdir -p /app/data
  openssl req -x509 -newkey rsa:3072 -nodes -days 3650 \
    -keyout /app/data/idp.key -out /app/data/idp.crt \
    -subj "/CN=Vaultrune Signet SSO" >/dev/null 2>&1
fi
chmod 640 /app/data/idp.key /app/data/idp.crt 2>/dev/null || true

if [ ! -f /app/data/signet-secrets.ini ]; then
  printf 'secretsalt = "%s"\nadminpassword = "%s"\n' \
    "$(openssl rand -hex 48)" "$(openssl rand -hex 32)" > /app/data/signet-secrets.ini
fi
chmod 640 /app/data/signet-secrets.ini 2>/dev/null || true

for d in /tmp/ssp-log /tmp/ssp-tmp /tmp/ssp-data /tmp/ssp-sessions; do
  mkdir -p "$d"
done
chown -R signet:signet /tmp/ssp-log /tmp/ssp-tmp /tmp/ssp-data /tmp/ssp-sessions
chmod 700 /tmp/ssp-log /tmp/ssp-tmp /tmp/ssp-data /tmp/ssp-sessions

if [ ! -f /var/lib/signet/users.sqlite ]; then
  mkdir -p /var/lib/signet
  cd /app && SIGNET_HS_PW="$(openssl rand -hex 32)" node -e '
    const Database = require("better-sqlite3");
    const bcrypt = require("bcrypt");
    const db = new Database("/var/lib/signet/users.sqlite");
    db.exec(`CREATE TABLE IF NOT EXISTS users (
      username     TEXT PRIMARY KEY,
      password     TEXT NOT NULL,
      display_name TEXT
    );`);
    db.prepare("INSERT OR IGNORE INTO users(username,password,display_name) VALUES (?,?,?)")
      .run("warrant-clerk@vaultrune.valyssar.local", bcrypt.hashSync(process.env.SIGNET_HS_PW, 10), "Vaultrune Warrant-Clerk");
    db.close();
  '
fi
chown -R signet:signet /var/lib/signet

cd /app && HS_API_KEY="$(openssl rand -hex 24)" node -e '
  const { initRegistryDb } = require("/app/src/lib/db");
  const bcrypt = require("bcrypt");
  const db = initRegistryDb(process.env.REGISTRY_DB_PATH || "/app/data/registry.db");
  const hash = bcrypt.hashSync(process.env.ADMIN_PASSWORD, 10);
  db.prepare(`INSERT INTO operators(username, display_name, password_hash, api_key, role)
              VALUES (?, ?, ?, ?, ?)
              ON CONFLICT(username) DO UPDATE SET
                password_hash = excluded.password_hash,
                api_key       = excluded.api_key`)
    .run("warden", "Warden Corvane Draik", hash, process.env.HS_API_KEY, "admin");
  db.close();
'

PGBIN=/usr/lib/postgresql/17/bin
PGDATA=/var/lib/postgresql/data
if [ ! -s "$PGDATA/PG_VERSION" ]; then
  mkdir -p "$PGDATA"
  chown -R postgres:postgres "$PGDATA"
  gosu postgres "$PGBIN/initdb" -D "$PGDATA" -A trust >/dev/null
  echo "listen_addresses='127.0.0.1'" >> "$PGDATA/postgresql.conf"
  cat > "$PGDATA/pg_hba.conf" <<'HBA'
local   all     all                       peer
host    ctfdb   ctf_user  127.0.0.1/32    trust
host    all     all       127.0.0.1/32    reject
host    all     all       ::1/128         reject
HBA
  chown postgres:postgres "$PGDATA/pg_hba.conf"
  chmod 600 "$PGDATA/pg_hba.conf"
  gosu postgres "$PGBIN/pg_ctl" -D "$PGDATA" -w start >/dev/null
  gosu postgres "$PGBIN/createdb" ctfdb
  gosu postgres "$PGBIN/psql" -d ctfdb -v ON_ERROR_STOP=1 -f /app/db/init.sql >/dev/null
  gosu postgres "$PGBIN/pg_ctl" -D "$PGDATA" -w stop >/dev/null
fi

chown -R signet:signet /app/data

exec /usr/bin/supervisord -c /etc/supervisor/conf.d/supervisord.conf
