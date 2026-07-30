const crypto = require('crypto');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const db = require('../services/db');
const { jwtSecret } = require('../config');

exports.registerForm = (req, res) => {
  if (req.user) return res.redirect('/ledger');
  res.render('join');
};

exports.register = (req, res) => {
  const { username, password } = req.body;

  if (!username || !password) {
    return res.render('join', { error: 'Broker name and passphrase are required.' });
  }
  if (!/^[a-zA-Z0-9_]{3,20}$/.test(username)) {
    return res.render('join', { error: 'Broker name must be 3–20 alphanumeric characters.' });
  }
  if (password.length < 8) {
    return res.render('join', { error: 'Passphrase must be at least 8 characters.' });
  }
  if (db.findUser(username)) {
    return res.render('join', { error: 'That broker name is already registered with the Ledger.' });
  }

  db.createUser({
    username,
    password: bcrypt.hashSync(password, 10),
    role: 'broker',
    verified: false,
    apiKey: null,
    drawsId: null,
  });

  res.redirect('/verify');
};

exports.verifyPending = (req, res) => {
  if (req.user) return res.redirect('/ledger');
  res.render('verify', {
    success: "Your name has been entered in the register. Await the Ledgermaster's clearance before you may file or trade on the Ledger.",
  });
};

exports.loginForm = (req, res) => {
  if (req.user) return res.redirect('/ledger');
  res.render('enter');
};

exports.login = (req, res) => {
  const { username, password } = req.body;
  const user = db.findUser(username);

  if (!user || !bcrypt.compareSync(password, user.password)) {
    return res.render('enter', { error: 'Your credentials were not recognized by the Ledger.' });
  }
  if (!user.verified) {
    return res.render('enter', { error: "Your admission is pending the Ledgermaster's approval." });
  }

  const token = jwt.sign({ username: user.username, role: user.role }, jwtSecret);
  res.cookie('token', token, { httpOnly: true });
  res.redirect('/ledger');
};

exports.logout = (req, res) => {
  res.clearCookie('token');
  res.redirect('/enter');
};
