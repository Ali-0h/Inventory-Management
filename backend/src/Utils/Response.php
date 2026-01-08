<?php
namespace App\Utils;
class Response {
  public static function json($data, int $status=200): void {
    http_response_code($status);
    echo json_encode($data);
  }
  public static function input(): array {
    $raw = file_get_contents('php://input');
    $ct = $_SERVER['CONTENT_TYPE'] ?? '';
    if (str_contains($ct, 'application/json')) {
      return json_decode($raw ?: '[]', true) ?: [];
    }
    return $_POST ?: [];
  }
}
