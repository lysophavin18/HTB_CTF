const fs = require('node:fs');

const SP_ISSUER = 'vaultrune-registry';
const IDP_ENTITY_ID = process.env.IDP_ENTITY_ID || 'urn:vaultrune:signet-idp';
const IDP_SSO_PATH = '/sso/module.php/saml/idp/singleSignOnService';

function loadIdpCert() {
  const certPath = process.env.IDP_CERT_FILE || '/app/data/idp.crt';
  try {
    return fs.readFileSync(certPath, 'utf8');
  } catch {
    return '';
  }
}

module.exports = {
  SP_ISSUER,
  IDP_ENTITY_ID,
  IDP_SSO_PATH,
  loadIdpCert,
};
