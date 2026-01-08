<?php
namespace App\Controllers;
use App\Database; use App\Utils\Response; use PDO;
class BaseController {
  protected array $config; protected ?array $user; protected Database $db; protected PDO $pdo;
  public function __construct(array $config, ?array $user=null){
    $this->config = $config; $this->user = $user; $this->db = new Database($config); $this->pdo = $this->db->pdo();
  }
  protected function ok($data){ \App\Utils\Response::json($data,200); }
  protected function created($data){ \App\Utils\Response::json($data,201); }
  protected function bad($msg){ \App\Utils\Response::json(['error'=>$msg],400); }
}
