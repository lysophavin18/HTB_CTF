const fs = require('node:fs');
const path = require('node:path');
const Database = require('better-sqlite3');

function open(dbPath, { wal = true } = {}) {
  fs.mkdirSync(path.dirname(dbPath), { recursive: true });
  const db = new Database(dbPath);
  if (wal) db.pragma('journal_mode = WAL');
  db.pragma('busy_timeout = 5000');
  db.pragma('foreign_keys = ON');
  return db;
}

function createRegistryTables(db) {
  db.exec(`
    CREATE TABLE IF NOT EXISTS registry_users (
      email TEXT PRIMARY KEY,
      role TEXT NOT NULL,
      created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
      last_login TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
    );

    -- Local operator accounts.
    CREATE TABLE IF NOT EXISTS operators (
      username      TEXT PRIMARY KEY,
      display_name  TEXT,
      password_hash TEXT NOT NULL,
      api_key       TEXT NOT NULL,
      role          TEXT NOT NULL DEFAULT 'admin'
    );

    -- Clerk-filed record references awaiting Warden review.
    CREATE TABLE IF NOT EXISTS review_queue (
      id           INTEGER PRIMARY KEY AUTOINCREMENT,
      reference    TEXT NOT NULL,
      submitted_by TEXT NOT NULL,
      status       TEXT NOT NULL DEFAULT 'pending',
      created_at   TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
    );
  `);
}

function initRegistryDb(dbPath) {
  const db = open(dbPath);
  createRegistryTables(db);
  return db;
}

function openSignetDb(dbPath) {
  const db = open(dbPath, { wal: false });
  db.exec(`
    CREATE TABLE IF NOT EXISTS users (
      username     TEXT PRIMARY KEY,
      password     TEXT NOT NULL,
      display_name TEXT
    );
  `);
  return db;
}

module.exports = {
  initRegistryDb,
  openSignetDb,
};
