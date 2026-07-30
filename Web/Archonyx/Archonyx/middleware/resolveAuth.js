const db = require('../services/db');

module.exports = (req, res, next) => {
  const key = req.headers['x-api-key'];
  if (key) {
    const owner = db.findByApiKey(key);
    if (!owner || !owner.verified) return res.status(403).json({ error: 'invalid relay key' });
    req.caller = owner;
    return next();
  }
  if (!req.user) return res.status(401).json({ error: 'unauthorized' });
  const user = db.findUser(req.user.username);
  if (!user) return res.status(401).json({ error: 'unauthorized' });
  req.caller = user;
  next();
};
