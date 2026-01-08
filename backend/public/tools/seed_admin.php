<?php
require_once __DIR__.'/../../src/Autoloader.php';
\App\Autoloader::register();
$config = require __DIR__.'/../../config/config.php';
$db = new \App\Database($config);
$pdo = $db->pdo();
$exists = $pdo->query('SELECT COUNT(*) c FROM users')->fetch()['c'] ?? 0;
if ($exists>0){ header('Content-Type: text/plain'); echo "Users already exist. Skipping.\n"; exit; }
$name = $_GET['name'] ?? 'Admin';
$email = $_GET['email'] ?? 'admin@example.com';
$pass = $_GET['password'] ?? 'admin123';
$hash = password_hash($pass, PASSWORD_BCRYPT);
$st=$pdo->prepare('INSERT INTO users (name,email,password_hash,role_id,active) VALUES (?,?,?,?,1)');
$st->execute([$name,$email,$hash,1]);
header('Content-Type: text/plain');
echo "Admin created:\n";
echo "Email: $email\nPassword: $pass\n";
