const fs = require('fs');
const path = require('path');
const crypto = require('crypto');
const db = require('../services/db');
let _fileTypeFromBuffer;
async function fromBuffer(buf) {
  if (!_fileTypeFromBuffer) ({ fileTypeFromBuffer: _fileTypeFromBuffer } = await import('file-type'));
  return _fileTypeFromBuffer(buf);
}
const uploadService = require('../services/uploadService');
const { uploadsDir } = require('../config');

exports.getKeys = (req, res) => {
  res.json({ data: req.caller.apiKey });
};

const { CONVOY_REGISTER, PORT_BULLETINS } = require('../data/content');
const CONVOY_STATES = ['queued', 'held', 'cleared'];

exports.getPublicFile = (req, res) => {
  const state = req.params.file;
  if (!CONVOY_STATES.includes(state)) return res.status(404).json({ error: 'not found' });
  res.json({ data: CONVOY_REGISTER[state] });
};

exports.getNotifications = (req, res) => {
  res.json({ data: PORT_BULLETINS });
};

exports.upload = async (req, res) => {
  if (!req.file) return res.status(400).json({ error: 'No bundle attached' });

  const { allowedImageMime } = require('../config');
  const detected = await fromBuffer(req.file.buffer);

  if (detected && allowedImageMime.includes(detected.mime)) {
    const mimeToExt = { 'image/png': '.png', 'image/jpeg': '.jpg' };
    const ext = mimeToExt[detected.mime] || '.bin';
    const base = path.basename(req.file.originalname, path.extname(req.file.originalname)).replace(/[^a-zA-Z0-9_-]/g, '_');
    const safeName = base + ext;
    const destDir  = uploadService.getExtractDir(req.caller.username);
    fs.mkdirSync(destDir, { recursive: true });
    fs.writeFileSync(path.join(destDir, safeName), req.file.buffer);
    return res.json({ data: 'Cargo image lodged to your workspace' });
  }

  try {
    await uploadService.validateArchive(req.file.buffer);
    const extractDir = uploadService.getExtractDir(req.caller.username);
    await uploadService.extractArchive(req.file.buffer, extractDir);
    res.json({ data: 'Bundle lodged to your workspace' });
    setImmediate(() => uploadService.validateExtractedFiles(extractDir));
  } catch (e) {
    const status = (e.message.includes('only image') || e.message.includes('invalid')) ? 400 : 500;
    res.status(status).json({ error: e.message });
  }
};

exports.uploadUrl = async (req, res) => {
  const { url } = req.body;
  if (!url) return res.status(400).json({ error: 'No station address provided' });
  if (!url.startsWith('http://') && !url.startsWith('https://')) {
    return res.status(400).json({ error: 'Station address must use http or https' });
  }

  if (!req.caller.drawsId) {
    const drawsId = crypto.randomUUID();
    db.updateUser(req.caller.username, { drawsId });
    req.caller.drawsId = drawsId;
  }

  const extractDir = uploadService.getUrlExtractDir(req.caller.drawsId);

  try {
    await uploadService.downloadAndExtract(url, extractDir);
    res.json({ data: 'Mirror station bundle fetched and lodged' });
    setImmediate(() => uploadService.validateExtractedFiles(extractDir));
  } catch (e) {
    res.status(500).json({ error: e.message });
  }
};

function resolveFilePath(caller, filename) {
  if (!filename || path.basename(filename) !== filename) return null;
  if (!caller.drawsId) return null;
  return path.join(uploadsDir, 'imports', caller.drawsId, filename);
}

exports.listVault = (req, res) => {
  if (!req.caller.drawsId) return res.json({ data: [] });
  const dir = uploadService.getUrlExtractDir(req.caller.drawsId);
  try {
    const files = fs.readdirSync(dir).filter(f => fs.statSync(path.join(dir, f)).isFile());
    res.json({ data: files });
  } catch {
    res.json({ data: [] });
  }
};

exports.listWorkspace = (req, res) => {
  const dir = uploadService.getExtractDir(req.caller.username);
  try {
    const files = fs.readdirSync(dir).filter(f => fs.statSync(path.join(dir, f)).isFile());
    res.json({ data: files });
  } catch {
    res.json({ data: [] });
  }
};

exports.getWorkspaceFileRaw = async (req, res) => {
  const filename = path.basename(req.params.filename);
  if (!filename) return res.status(400).json({ error: 'invalid filename' });
  const filePath = path.join(uploadService.getExtractDir(req.caller.username), filename);
  try {
    const buf = await fs.promises.readFile(filePath);
    const t = await fromBuffer(buf);
    res.setHeader('Content-Type', t?.mime ?? 'application/octet-stream');
    res.send(buf);
  } catch {
    res.status(404).json({ error: 'cargo not found' });
  }
};

exports.getFileRaw = async (req, res) => {
  const filePath = resolveFilePath(req.caller, req.params.filename);
  if (!filePath) return res.status(400).json({ error: 'invalid filename' });
  try {
    const buf = await fs.promises.readFile(filePath);
    res.send(buf);
  } catch {
    res.status(404).json({ error: 'cargo not found' });
  }
};
