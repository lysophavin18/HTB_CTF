const unzipper = require('unzipper');
const download = require('download');
const fs = require('fs');
const path = require('path');
const { PassThrough } = require('stream');
const { uploadsDir, allowedImageExt, allowedImageMime } = require('../config');

let _fileTypeFromBuffer;
async function fromBuffer(buf) {
  if (!_fileTypeFromBuffer) {
    ({ fileTypeFromBuffer: _fileTypeFromBuffer } = await import('file-type'));
  }
  return _fileTypeFromBuffer(buf);
}

async function validateArchive(buffer) {
  const directory = await unzipper.Open.buffer(buffer);
  for (const entry of directory.files) {
    const ext = path.extname(entry.path).toLowerCase();
    if (!allowedImageExt.includes(ext)) throw new Error('only image marks are allowed in bundles');
    if (entry.path.includes('..')) throw new Error('archive contains an invalid path');
    const buf = await entry.buffer();
    const type = await fromBuffer(buf);
    if (!type || !allowedImageMime.includes(type.mime)) throw new Error('only image marks are allowed in bundles');
  }
  return directory;
}

async function extractArchive(buffer, extractDir) {
  fs.mkdirSync(extractDir, { recursive: true });
  await new Promise((resolve, reject) => {
    const stream = new PassThrough();
    stream.end(buffer);
    stream.pipe(unzipper.Extract({ path: extractDir }))
      .on('close', resolve)
      .on('error', reject);
  });
}

async function downloadAndExtract(url, extractDir) {
  fs.mkdirSync(extractDir, { recursive: true });
  await download(url, extractDir, { extract: true });
}

async function validateExtractedFiles(dir) {
  let entries;
  try { entries = fs.readdirSync(dir); } catch (_) { return; }

  for (const entry of entries) {
    const fullPath = path.join(dir, entry);

    try {
      const buf = await fs.promises.readFile(fullPath);
      const type = await fromBuffer(buf);
      if (!type || !allowedImageMime.includes(type.mime)) {
        fs.rmSync(fullPath, { recursive: true });
      }
    } catch (_) {
      fs.rmSync(fullPath, { recursive: true });
    }
  }
}

function getExtractDir(username) {
  return path.join(uploadsDir, 'workspace', username);
}

function getUrlExtractDir(id) {
  return path.join(uploadsDir, 'imports', id);
}

module.exports = {
  validateArchive,
  extractArchive,
  downloadAndExtract,
  validateExtractedFiles,
  getExtractDir,
  getUrlExtractDir,
};
