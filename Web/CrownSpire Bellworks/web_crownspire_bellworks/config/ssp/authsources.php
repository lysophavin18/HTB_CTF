<?php

$config = [

    'admin' => [
        'core:AdminPassword',
    ],

    'vaultrune-sql' => [
        'sqlauth:SQL2',

        'databases' => [
            'signet' => [
                'dsn'      => 'sqlite:/var/lib/signet/users.sqlite',
                'username' => '',
                'password' => '',
            ],
        ],

        'auth_queries' => [
            'signet' => [
                'database' => 'signet',
                'query'    => 'SELECT username AS uid, display_name AS displayName, password AS pwhash'
                            . ' FROM users WHERE username = :username',
                'password_verify_hash_column' => 'pwhash',
            ],
        ],
    ],
];
