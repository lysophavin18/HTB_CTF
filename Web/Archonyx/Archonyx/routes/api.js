const express = require('express');
const multer = require('multer');
const resolveAuth = require('../middleware/resolveAuth');
const api = require('../controllers/apiController');
const convoy = require('../controllers/convoyController');

const router = express.Router();
const upload = multer({ storage: multer.memoryStorage() });

router.get('/relay-key',              resolveAuth, api.getKeys);
router.get('/feed/:file.json',                     api.getPublicFile);
router.get('/dispatches',             resolveAuth, api.getNotifications);
router.post('/manifest', upload.single('zip'), resolveAuth, api.upload);
router.post('/fetch',                 resolveAuth, api.uploadUrl);
router.get('/manifests',              resolveAuth, api.listWorkspace);
router.get('/manifests/:filename/raw',resolveAuth, api.getWorkspaceFileRaw);
router.get('/cargo',                  resolveAuth, api.listVault);
router.get('/cargo/:filename/raw',    resolveAuth, api.getFileRaw);

router.get('/convoys',  convoy.list);
router.post('/convoys', convoy.add);

module.exports = router;
