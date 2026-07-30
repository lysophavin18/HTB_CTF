const jwt = require('jsonwebtoken');
const { jwtSecret } = require('../config');

module.exports = (req, res, next) => {
  req.user = null;
  const token = req.cookies.token;
  if (token) {
    try {
      req.user = jwt.verify(token, jwtSecret);
    } catch (_) {}
  }
  next();
};
