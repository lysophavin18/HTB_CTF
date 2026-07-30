const { initRegistryDb, openSignetDb } = require('./lib/db');
const { createRegistryApp } = require('./apps/registry');

const db = initRegistryDb(process.env.REGISTRY_DB_PATH || '/app/data/registry.db');
const signetDb = openSignetDb(process.env.SIGNET_DB_PATH || '/var/lib/signet/users.sqlite');
const port = Number(process.env.REGISTRY_PORT || 7000);
createRegistryApp(db, signetDb).listen(port, '127.0.0.1', () => {
  console.log(`registry app listening on 127.0.0.1:${port}`);
});
