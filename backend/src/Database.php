<?php
namespace App;
use PDO; use PDOException;
class Database {
  private PDO $pdo;
  public function __construct(array $cfg){
    $dsn = sprintf('mysql:host=%s;port=%d;dbname=%s;charset=%s', $cfg['db']['host'],$cfg['db']['port'],$cfg['db']['database'],$cfg['db']['charset']);
    $this->pdo = new PDO($dsn, $cfg['db']['username'], $cfg['db']['password'], [
      PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
      PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    ]);
  }
  public function pdo(): PDO { return $this->pdo; }
}
