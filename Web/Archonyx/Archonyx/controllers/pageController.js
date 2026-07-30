const { allowedThemes } = require('../config');
const db = require('../services/db');
const bot = require('../services/bot');

exports.index = (req, res) => {
  res.redirect('/ledger');
};

exports.dashboard = (req, res) => {
  if (!req.user) return res.redirect('/enter');
  const theme = req.query.theme;
  if (theme && !allowedThemes.includes(theme)) {
    return res.status(400).send('Invalid theme');
  }
  res.render('ledger', { user: req.user, query: req.query });
};

exports.profile = (req, res) => {
  const user = db.findUser(req.user.username);
  res.render('record', { user, apiKey: user.apiKey });
};

exports.generateReport = (req, res) => {
  res.render('transmission-log');
};

exports.notifications = (req, res) => {
  res.render('dispatches');
};

exports.lodgeForm = (req, res) => {
  res.render('submit', { user: req.user });
};

exports.vaultPage = (req, res) => {
  res.render('vault', { user: req.user });
};

exports.fileConvoyForm = (req, res) => {
  res.render('file-convoy');
};

exports.supportForm = (req, res) => {
  res.render('petition');
};

exports.submitSupport = (req, res) => {
  const { body, url } = req.body;
  if (!body) return res.render('petition', { error: 'Details of the delay or dispute are required.' });
  if (url) {
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      return res.render('petition', { error: 'The provided link is not a valid station address.' });
    }
    bot.visit(url);
  }
  res.render('petition', { success: "Your report has been filed. A Ledger Warden will review it shortly." });
};
