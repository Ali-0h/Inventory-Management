<?php
namespace App\Controllers;
class SalesOrdersController extends BaseController {
  private function nextNumber(): string { return 'SO'.date('Ymd').sprintf('%04d', rand(0,9999)); }
  public function index(){ $st=$this->pdo->query('SELECT * FROM sales_orders ORDER BY created_at DESC LIMIT 200'); $this->ok($st->fetchAll()); }
  public function show($id){ $st=$this->pdo->prepare('SELECT * FROM sales_orders WHERE id=?'); $st->execute([$id]); $so=$st->fetch(); if(!$so){$this->bad('Not found');return;} $sti=$this->pdo->prepare('SELECT soi.*, i.sku,i.name FROM sales_order_items soi JOIN items i ON i.id=soi.item_id WHERE soi.sales_order_id=?'); $sti->execute([$id]); $so['items']=$sti->fetchAll(); $this->ok($so); }
  public function create(){
    $in=\App\Utils\Response::input(); $items=$in['items']??[]; if(!$items){$this->bad('No items');return;}
    $this->pdo->beginTransaction();
    try{
      $soNum=$this->nextNumber();
      $st=$this->pdo->prepare('INSERT INTO sales_orders (so_number,customer_name,status,notes,created_by) VALUES (?,?,?,?,?)');
      $st->execute([$soNum,$in['customer_name']??null,'DRAFT',$in['notes']??null,$this->user['id']]);
      $soId=(int)$this->pdo->lastInsertId();
      $sti=$this->pdo->prepare('INSERT INTO sales_order_items (sales_order_id,item_id,qty,unit_price) VALUES (?,?,?,?)');
      foreach($items as $it){ $sti->execute([$soId,(int)$it['item_id'],(int)$it['qty'],(float)$it['unit_price']]); }
      $this->pdo->commit(); $this->created(['id'=>$soId,'so_number'=>$soNum]);
    }catch(\Throwable $e){ $this->pdo->rollBack(); $this->bad($e->getMessage()); }
  }
  public function dispatch($id){
    $in=\App\Utils\Response::input(); $items=$in['items']??[]; if(!$items){$this->bad('No items to dispatch');return;}
    $svc=new \App\Services\StockService($this->pdo,$this->user);
    $this->pdo->beginTransaction();
    try{
      foreach($items as $it){ $svc->move((int)$it['item_id'], (int)$it['qty'], 'OUT', 'SO Dispatch', 'SO#'.$id, null, $it['serials']??[]); }
      $st=$this->pdo->prepare('UPDATE sales_orders SET status="DISPATCHED", dispatched_at=NOW() WHERE id=?'); $st->execute([$id]);
      $this->pdo->commit(); $this->ok(['status'=>'DISPATCHED']);
    }catch(\Throwable $e){ $this->pdo->rollBack(); $this->bad($e->getMessage()); }
  }
  public function returnItems($id){
    $in=\App\Utils\Response::input(); $items=$in['items']??[]; if(!$items){$this->bad('No items to return');return;}
    $svc=new \App\Services\StockService($this->pdo,$this->user);
    foreach($items as $it){ $svc->move((int)$it['item_id'], (int)$it['qty'], 'IN', 'SO Return', 'SO#'.$id, null, $it['serials']??[]); }
    $this->ok(['ok'=>true]);
  }
}
