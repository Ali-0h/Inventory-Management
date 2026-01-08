<?php
namespace App\Controllers;
class AlertsController extends BaseController {
  public function lowStock(){ $this->ok($this->pdo->query('SELECT * FROM view_low_stock ORDER BY on_hand ASC')->fetchAll()); }
}
