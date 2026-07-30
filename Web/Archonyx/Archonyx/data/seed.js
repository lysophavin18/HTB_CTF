require('dotenv').config({ quiet: true });
const crypto = require('crypto');
const fs = require('fs');
const path = require('path');
const bcrypt = require('bcryptjs');

const DB_PATH = path.join(__dirname, 'db.json');
const ENV_PATH = path.join(__dirname, '..', '.env');

function seed() {
  fs.mkdirSync(path.join(__dirname, '..', 'uploads'), { recursive: true });

  const jwtSecret = crypto.randomBytes(32).toString('hex');
  const adminPassword = crypto.randomBytes(16).toString('hex');
  const botPassword = crypto.randomBytes(16).toString('hex');
  const botApiKey = crypto.randomBytes(6).toString('hex');

  fs.writeFileSync(ENV_PATH, `JWT_SECRET=${jwtSecret}\n`);

  const db = {
    users: [
      {
        username: 'admin',
        password: bcrypt.hashSync(adminPassword, 10),
        role: 'ledgermaster',
        verified: true,
        apiKey: null,
        drawsId: null,
      },
      {
        username: 'bot',
        password: bcrypt.hashSync(botPassword, 10),
        role: 'warden',
        verified: true,
        apiKey: botApiKey,
        drawsId: null,
      },
    ],
    convoys: [],
  };

  fs.writeFileSync(DB_PATH, JSON.stringify(db, null, 2));
  console.log('Seeded:');
  console.log('  admin / %s', adminPassword);
  console.log('  bot / %s  (relay key: %s)', botPassword, botApiKey);
}

seed();
