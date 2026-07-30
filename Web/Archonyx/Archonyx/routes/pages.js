const express = require('express');
const requireSession = require('../middleware/requireSession');
const pages = require('../controllers/pageController');

const router = express.Router();

router.get('/', pages.index);
router.get('/ledger', pages.dashboard);
router.get('/broker/me', requireSession, pages.profile);
router.get('/widget/convoy-log', requireSession, pages.generateReport);
router.get('/widget/dispatches', requireSession, pages.notifications);
router.get('/file', requireSession, pages.lodgeForm);
router.get('/consignments', requireSession, pages.vaultPage);
router.get('/file-convoy', pages.fileConvoyForm);
router.get('/report', pages.supportForm);
router.post('/report', pages.submitSupport);

module.exports = router;
