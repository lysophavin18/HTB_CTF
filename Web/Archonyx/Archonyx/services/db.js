const fs = require('fs');
const path = require('path');

const DB_PATH = path.join(__dirname, '..', 'data', 'db.json');

function read() {
  return JSON.parse(fs.readFileSync(DB_PATH, 'utf8'));
}

function write(data) {
  fs.writeFileSync(DB_PATH, JSON.stringify(data, null, 2));
}

function findUser(username) {
  return read().users.find(u => u.username === username) || null;
}

function findByApiKey(key) {
  return read().users.find(u => u.apiKey === key) || null;
}

function createUser(user) {
  const data = read();
  data.users.push(user);
  write(data);
}

function updateUser(username, updates) {
  const data = read();
  const user = data.users.find(u => u.username === username);
  if (user) Object.assign(user, updates);
  write(data);
}

function listConvoys() {
  const data = read();
  return Array.isArray(data.convoys) ? data.convoys : [];
}

function addConvoy(convoy) {
  const data = read();
  if (!Array.isArray(data.convoys)) data.convoys = [];
  data.convoys.push(convoy);
  write(data);
  return convoy;
}

function setConvoyStatus(id, status) {
  const data = read();
  if (!Array.isArray(data.convoys)) return null;
  const c = data.convoys.find(c => c.id === id);
  if (!c) return null;
  c.status = status;
  write(data);
  return c;
}

module.exports = { read, write, findUser, findByApiKey, createUser, updateUser, listConvoys, addConvoy, setConvoyStatus };
