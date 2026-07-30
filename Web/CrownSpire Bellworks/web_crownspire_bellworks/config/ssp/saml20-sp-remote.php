<?php

$xfh    = $_SERVER['HTTP_X_FORWARDED_HOST'] ?? null;
$host   = $xfh ? trim(explode(',', $xfh)[0]) : trim($_SERVER['HTTP_HOST'] ?? 'localhost:8080');
$xfp    = $_SERVER['HTTP_X_FORWARDED_PROTO'] ?? null;
$scheme = $xfp
    ? trim(explode(',', $xfp)[0])
    : ((!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off') ? 'https' : 'http');
$acsUrl = $scheme . '://' . $host . '/saml/acs';

$metadata['vaultrune-registry'] = [
    'AssertionConsumerService' => [
        [
            'Binding'  => 'urn:oasis:names:tc:SAML:2.0:bindings:HTTP-POST',
            'Location' => $acsUrl,
            'index'    => 0,
        ],
    ],

    'NameIDFormat'               => 'urn:oasis:names:tc:SAML:2.0:nameid-format:unspecified',
    'simplesaml.nameidattribute' => 'uid',

    'saml20.sign.assertion' => true,
    'saml20.sign.response'  => false,
    'validate.authnrequest' => false,
    'saml20.sign.logout'    => false,
];
