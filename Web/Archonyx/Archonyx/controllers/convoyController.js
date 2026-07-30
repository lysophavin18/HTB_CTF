const crypto = require('crypto');
const db = require('../services/db');
const { convoyHouses, maxConvoys, convoyActions } = require('../config');

const clip = (v, n) => String(v == null ? '' : v).slice(0, n).trim();

function view(c) {
  return { id: c.id, name: c.name, house: c.house, cargo: c.cargo, status: c.status };
}

exports.list = (req, res) => {
  res.json({ data: db.listConvoys().map(view) });
};

exports.add = (req, res) => {
  const body = (req.body && typeof req.body === 'object' && !Array.isArray(req.body)) ? req.body : {};
  const name  = clip(body.name, 40);
  const cargo = clip(body.cargo, 40) || 'sundries';
  let   house = clip(body.house, 20);
  if (!name) return res.status(400).json({ error: 'convoy name is required' });
  if (!convoyHouses.includes(house)) house = convoyHouses[0];
  if (db.listConvoys().length >= maxConvoys) return res.status(400).json({ error: 'the register is full' });
  const convoy = { id: 'cv_' + crypto.randomBytes(6).toString('hex'), name, house, cargo, status: 'queued' };
  db.addConvoy(convoy);
  res.json({ data: view(convoy) });
};

exports.setStatus = (req, res) => {
  const status = convoyActions[req.params.action];
  if (!status) return res.status(400).json({ error: 'invalid action' });
  const c = db.setConvoyStatus(req.params.id, status);
  if (!c) return res.status(404).json({ error: 'convoy not found' });
  res.json({ data: view(c) });
};
