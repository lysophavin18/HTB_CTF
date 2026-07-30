<?php

$metadata['urn:vaultrune:signet-idp'] = [
    'host' => '__DEFAULT__',

    'privatekey'  => 'idp.key',
    'certificate' => 'idp.crt',

    'auth' => 'vaultrune-sql',

    'NameIDFormat' => 'urn:oasis:names:tc:SAML:2.0:nameid-format:unspecified',
    'authproc' => [
        100 => [
            'class'                => 'saml:AttributeNameID',
            'identifyingAttribute' => 'uid',
            'Format'               => 'urn:oasis:names:tc:SAML:2.0:nameid-format:unspecified',
        ],
    ],

    'saml20.sign.assertion' => true,
    'saml20.sign.response'  => false,

    'signature.algorithm' => 'http://www.w3.org/2001/04/xmldsig-more#rsa-sha256',
];
