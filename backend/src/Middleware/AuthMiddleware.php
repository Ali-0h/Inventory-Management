<?php
namespace App\Middleware;
use App\Utils\Response; use App\Utils\Jwt; use App\Database; use PDO;
class AuthMiddleware {
  public static function requireAuth(array $config, array $roles=[]): ?array {
    $token = $_COOKIE['token'] ?? null;
    if (!$token) { Response::json(['error'=>'Unauthorized'], 401); return null; }
    $payload = Jwt::verify($token, $config['jwt']['secret']);
    if (!$payload) { Response::json(['error'=>'Unauthorized'],401); return null; }
    $db = new Database($config);
    $stmt = $db->pdo()->prepare('SELECT u.id,u.name,u.email,r.name AS role FROM users u JOIN roles r ON r.id=u.role_id WHERE u.id=? AND u.active=1');
    $stmt->execute([$payload['uid'] ?? 0]);
    $user = $stmt->fetch();
    if (!$user) { Response::json(['error'=>'Unauthorized'],401); return null; }
    if ($roles && !in_array($user['role'], $roles)) { Response::json(['error'=>'Forbidden'], 403); return null; }
    return $user;
  }
}
