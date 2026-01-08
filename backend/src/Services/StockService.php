<?php
namespace App\Services;
use PDO; use App\Utils\Response;
class StockService {
  private PDO $pdo; private array $user;
  public function __construct(PDO $pdo, array $user){ $this->pdo=$pdo; $this->user=$user; }
  public function move(int $itemId, int $qty, string $type, ?string $reason, ?string $reference, ?float $unitCost=null, array $serials=[]): int {
    if (!in_array($type, ['IN','OUT','ADJUST'])) throw new \InvalidArgumentException('Invalid movement type');
    $this->pdo->beginTransaction();
    try {
      $st=$this->pdo->prepare('INSERT INTO stock_movements (item_id,qty,type,reason,reference,unit_cost,performed_by) VALUES (?,?,?,?,?,?,?)');
      $st->execute([$itemId,$qty,$type,$reason,$reference,$unitCost,$this->user['id']]);
      $mid = (int)$this->pdo->lastInsertId();
      // Handle serials
      if (!empty($serials)) {
        foreach ($serials as $sn) {
          if ($type==='IN') {
            $stS=$this->pdo->prepare('INSERT INTO serials (item_id,serial_no,status,last_movement_id) VALUES (?,?,"IN_STOCK",?)');
            $stS->execute([$itemId, $sn, $mid]);
          } elseif ($type==='OUT') {
            // mark sold
            $stS=$this->pdo->prepare('UPDATE serials SET status="SOLD", last_movement_id=? WHERE item_id=? AND serial_no=?');
            $stS->execute([$mid, $itemId, $sn]);
          } elseif ($type==='ADJUST') {
            // no-op default; could be damaged/returned via reason
          }
        }
      }
      $this->pdo->commit();
      return $mid;
    } catch (\Throwable $e) {
      $this->pdo->rollBack();
      throw $e;
    }
  }
}
