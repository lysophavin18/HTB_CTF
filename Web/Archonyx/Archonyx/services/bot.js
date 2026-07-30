const jwt = require('jsonwebtoken');
const { jwtSecret, appHost, port } = require('../config');

async function visit(url) {
  const { default: puppeteer } = await import('puppeteer');
  const token = jwt.sign({ username: 'bot', role: 'warden' }, jwtSecret);
  let browser;
  try {
    browser = await puppeteer.launch({
      headless: 'new',
      args: [
        '--no-sandbox',
        '--disable-setuid-sandbox',
        '--disable-features=SameSiteByDefaultCookies,CookiesWithoutSameSiteMustBeSecure',
        '--disable-popup-blocking',
      ],
    });
    const page = await browser.newPage();
    await page.setCookie({
      name: 'token',
      value: token,
      url: `http://${appHost}:${port}/`,
      path: '/',
      httpOnly: true,
    });
    await page.goto(url, { waitUntil: 'load', timeout: 10000 });
    await new Promise(r => setTimeout(r, 60000));
  } catch (e) {
    console.error('Bot error:', e.message);
  } finally {
    if (browser) await browser.close();
  }
}

module.exports = { visit };
