<?php
namespace App\Utils;
class Jwt {
  public static function base64UrlEncode(string $data): string {
    return rtrim(strtr(base64_encode($data), '+/','-_'),'=');
  }
  public static function base64UrlDecode(string $data): string {
    return base64_decode(strtr($data,'-_','+/'));
  }
  public static function sign(array $payload, string $secret, string $issuer='ims', int $expSeconds=86400): string {
    $header = ['typ'=>'JWT','alg'=>'HS256'];
    $now = time();
    $payload = array_merge(['iss'=>$issuer,'iat'=>$now,'exp'=>$now+$expSeconds], $payload);
    $segments = [self::base64UrlEncode(json_encode($header)), self::base64UrlEncode(json_encode($payload))];
    $signature = hash_hmac('sha256', implode('.', $segments), $secret, true);
    $segments[] = self::base64UrlEncode($signature);
    return implode('.', $segments);
  }
  public static function verify(string $jwt, string $secret): ?array {
    $parts = explode('.', $jwt);
    if (count($parts) !== 3) return null;
    [$h, $p, $s] = $parts;
    $sig = self::base64UrlDecode($s);
    $check = hash_hmac('sha256', $h.'.'.$p, $secret, true);
    if (!hash_equals($check, $sig)) return null;
    $payload = json_decode(self::base64UrlDecode($p), true);
    if (!$payload || ($payload['exp'] ?? 0) < time()) return null;
    return $payload;
  }
}
