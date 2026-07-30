const crypto = require('crypto');
const less = require('less');
const db = require('../services/db');

const MAX_TEMPLATE_SIZE = 32 * 1024;

class TemplateResourcePolicy extends less.AbstractFileManager {
  supports(filename) {
    return /^[a-z][a-z0-9+\-.]*:\/\//i.test(filename);
  }
  supportsSync(filename) {
    return this.supports(filename);
  }
  loadFile() {
    return Promise.reject({ type: 'File', message: 'Remote resources are not permitted in a seal design' });
  }
  loadFileSync() {
    return { error: { type: 'File', message: 'Remote resources are not permitted in a seal design' } };
  }
}

const templateSecurityPlugin = {
  install(_, pluginManager) {
    pluginManager.fileManagers.unshift(new TemplateResourcePolicy());
  },
  minVersion: [4, 0, 0],
};


exports.index = (req, res) => {
  res.render('seal-template');
};

exports.certifyPage = (req, res) => {
  const { users } = db.read();
  const pending = users.filter(u => !u.verified);
  res.render('certify', { pending });
};

exports.approveUser = (req, res) => {
  const user = db.findUser(req.params.username);
  if (!user) return res.status(404).json({ error: 'broker not found' });
  if (user.verified) return res.status(400).json({ error: 'broker already cleared' });

  db.updateUser(user.username, {
    verified: true,
    apiKey: crypto.randomBytes(6).toString('hex'),
  });

  res.json({ data: 'Broker cleared' });
};

exports.setCertificationTemplate = async (req, res) => {
  if (!req.is('application/json')) {
    return res.status(415).json({ error: 'Content-Type must be application/json' });
  }
  const { css } = req.body;
  if (!css) return res.status(400).json({ error: 'No seal design provided' });
  if (css.length > MAX_TEMPLATE_SIZE) {
    return res.status(400).json({ error: 'Seal design too large' });
  }

  try {
    await less.render(css, { plugins: [templateSecurityPlugin] });
    res.json({ data: 'Seal cast' });
  } catch (e) {
    res.status(500).json({ error: 'Seal casting failed' });
  }
};
