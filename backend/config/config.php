<?php
return [
  'db' => [
    'host' => '127.0.0.1',
    'port' => 3306,
    'database' => 'ims',
    'username' => 'root',
    'password' => '',
    'charset' => 'utf8mb4',
  ],
  'jwt' => [
    'secret' => 'CHANGE_ME_TO_A_LONG_RANDOM_SECRET',
    'issuer' => 'ims',
    'expiry_seconds' => 86400
  ],
  'app' => [
    'base_url' => '/Inventory-system/backend/public'
  ]
];
