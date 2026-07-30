const express = require('express');
const auth = require('../controllers/authController');

const router = express.Router();

router.get('/join', auth.registerForm);
router.post('/join', auth.register);
router.get('/verify', auth.verifyPending);
router.get('/enter', auth.loginForm);
router.post('/enter', auth.login);
router.get('/depart', auth.logout);

module.exports = router;
