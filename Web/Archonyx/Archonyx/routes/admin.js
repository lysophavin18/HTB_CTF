const express = require('express');
const requireRole = require('../middleware/requireRole');
const admin = require('../controllers/adminController');
const convoy = require('../controllers/convoyController');

const router = express.Router();

router.use(requireRole('ledgermaster'));
router.get('/', admin.index);
router.get('/clear', admin.certifyPage);
router.post('/brokers/:username/clear', admin.approveUser);
router.post('/render', admin.setCertificationTemplate);
router.post('/convoys/:id/:action', convoy.setStatus);

module.exports = router;
