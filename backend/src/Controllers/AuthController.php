<?php
namespace App\Controllers;
use App\Utils\Response; use App\Utils\Jwt; use PDO;
class AuthController extends BaseController {
  public function login(): void {
    $in = \App\Utils\Response::input();
    $email = trim($in['email'] ?? '');
    $password = $in['password'] ?? '';
    if (!$email || !$password) { $this->bad('Email and password required'); return; }
    $stmt = $this->pdo->prepare('SELECT u.id,u.name,u.email,u.password_hash,r.name AS role FROM users u JOIN roles r ON r.id=u.role_id WHERE u.email=? AND u.active=1');
    $stmt->execute([$email]);
    $user = $stmt->fetch();
    if (!$user || !password_verify($password, $user['password_hash'])) { $this->bad('Invalid credentials'); return; }
    $jwt = Jwt::sign(['uid'=>$user['id']], $this->config['jwt']['secret'], $this->config['jwt']['issuer'], $this->config['jwt']['expiry_seconds']);
    setcookie('token', $jwt, [ 'expires'=>time()+$this->config['jwt']['expiry_seconds'], 'path'=>'/', 'httponly'=>true, 'samesite'=>'Lax' ]);
    unset($user['password_hash']);
    $this->ok(['user'=>$user]);
  }
  public function logout(): void {
    setcookie('token','', ['expires'=>time()-3600, 'path'=>'/']);
    $this->ok(['ok'=>true]);
  }
  public function me(): void {
    $this->ok(['user'=>$this->user]);
  }
}
