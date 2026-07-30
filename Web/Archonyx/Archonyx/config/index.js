const path = require('path');
const crypto = require('crypto');

module.exports = {
  port: parseInt(process.env.PORT) || 1337,
  jwtSecret: process.env.JWT_SECRET || crypto.randomBytes(32).toString('hex'),
  uploadsDir: path.join(__dirname, '..', 'uploads'),
  appHost: process.env.APP_HOST || '127.0.0.1',
  allowedImageExt: ['.png', '.jpg', '.jpeg'],
  allowedImageMime: ['image/png', 'image/jpeg'],
  allowedThemes: ['dark', 'light'],
  convoyHouses: ['Marrowcairn', 'Veyr'],
  maxConvoys: 50,
  convoyActions: { clear: 'cleared', hold: 'held' },
};
