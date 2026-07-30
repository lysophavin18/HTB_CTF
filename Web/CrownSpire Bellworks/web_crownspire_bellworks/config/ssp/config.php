<?php

$signet = @parse_ini_file('/app/data/signet-secrets.ini');
if (!is_array($signet)) {
    $signet = [];
}

$config = [
    'baseurlpath' => 'sso/',
    'certdir' => '/app/data/',

    'loggingdir'      => '/tmp/ssp-log/',
    'tempdir'         => '/tmp/ssp-tmp/',
    'datadir'         => '/tmp/ssp-data/',
    'logging.level'   => SimpleSAML\Logger::NOTICE,
    'logging.handler' => 'errorlog',

    'secretsalt'         => $signet['secretsalt'] ?? bin2hex(random_bytes(32)),
    'auth.adminpassword' => $signet['adminpassword'] ?? bin2hex(random_bytes(32)),
    'admin.protectindexpage'   => true,
    'admin.protectmetadata'    => false,

    'technicalcontact_name'  => 'Vaultrune Signet Authority',
    'technicalcontact_email' => 'signet@vaultrune.valyssar.local',

    'timezone' => 'UTC',

    'debug' => [
        'saml'        => false,
        'backtraces'  => true,
        'validatexml' => false,
    ],
    'showerrors'          => false,
    'errorreporting'      => false,
    'logging.processname' => 'signet',

    'enable.saml20-idp' => true,
    'enable.adfs-idp'   => false,

    'module.enable' => [
        'saml'       => true,
        'sqlauth'    => true,
        'admin'      => true,
        'core'       => true,
        'vaultrune' => true,
    ],

    'store.type'                    => 'phpsession',
    'session.duration'              => 8 * 60 * 60,
    'session.datastore.timeout'     => 4 * 60 * 60,
    'session.cookie.name'           => 'SignetSession',
    'session.cookie.path'           => '/',
    'session.cookie.secure'         => false,
    'session.cookie.samesite'       => 'Lax',
    'session.phpsession.cookiename' => 'SignetPHP',
    'session.phpsession.savepath'   => '/tmp/ssp-sessions/',

    'trusted.url.domains' => [],
    'trusted.url.regex'   => false,

    'language.available'   => ['en'],
    'language.default'     => 'en',
    'theme.use'            => 'vaultrune:signet',

    'enable.http_post' => false,
];
