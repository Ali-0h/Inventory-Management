<?php
namespace App\Controllers;
use PDO;
class PurchaseOrdersController extends BaseController {
  private function nextNumber(): string { return 'PO'.date('Ymd').sprintf('%04d', rand(0,9999)); }
  public function index(){
    $status=$_GET['status']??null; $supplier=$_GET['supplier_id']??null;
    $sql='SELECT po.*, s.name AS supplier FROM purchase_orders po JOIN suppliers s ON s.id=po.supplier_id WHERE 1=1'; $args=[];
    if($status){$sql.=' AND po.status=?';$args[]=$status;}
    if($supplier){$sql.=' AND po.supplier_id=?';$args[]=(int)$supplier;}
    $sql.=' ORDER BY po.created_at DESC LIMIT 200';
    $st=$this->pdo->prepare($sql); $st->execute($args); $this->ok($st->fetchAll());
  }
  public function show($id){
    $st=$this->pdo->prepare('SELECT po.*, s.name AS supplier FROM purchase_orders po JOIN suppliers s ON s.id=po.supplier_id WHERE po.id=?'); $st->execute([$id]); $po=$st->fetch(); if(!$po){$this->bad('Not found');return;}
    $sti=$this->pdo->prepare('SELECT poi.*, i.sku,i.name FROM purchase_order_items poi JOIN items i ON i.id=poi.item_id WHERE poi.purchase_order_id=?'); $sti->execute([$id]); $po['items']=$sti->fetchAll(); $this->ok($po);
  }
  public function create(){
    $in=\App\Utils\Response::input(); $items=$in['items']??[]; if(!$items){$this->bad('No items');return;}
    $this->pdo->beginTransaction();
    try{
      $poNum=$this->nextNumber();
      $st=$this->pdo->prepare('INSERT INTO purchase_orders (po_number,supplier_id,status,ordered_at,notes,created_by) VALUES (?,?,?,?,?,?)');
      $st->execute([$poNum,(int)$in['supplier_id'],'APPROVED',date('Y-m-d H:i:s'),$in['notes']??null,$this->user['id']]);
      $poId=(int)$this->pdo->lastInsertId();
      $sti=$this->pdo->prepare('INSERT INTO purchase_order_items (purchase_order_id,item_id,qty_ordered,unit_cost) VALUES (?,?,?,?)');
      foreach($items as $it){ $sti->execute([$poId,(int)$it['item_id'],(int)$it['qty_ordered'],(float)$it['unit_cost']]); }
      $this->pdo->commit(); $this->created(['id'=>$poId,'po_number'=>$poNum]);
    }catch(\Throwable $e){ $this->pdo->rollBack(); $this->bad($e->getMessage()); }
  }
  public function updateStatus($id){ $in=\App\Utils\Response::input(); $st=$this->pdo->prepare('UPDATE purchase_orders SET status=? WHERE id=?'); $st->execute([$in['status']??'APPROVED',$id]); $this->ok(['ok'=>true]); }
  public function receive($id){
    $in=\App\Utils\Response::input(); $items=$in['items']??[]; if(!$items){$this->bad('No items to receive');return;}
    $this->pdo->beginTransaction();
    try{
      $stiUpd=$this->pdo->prepare('UPDATE purchase_order_items SET qty_received=qty_received+? WHERE purchase_order_id=? AND item_id=?');
      $svc=new \App\Services\StockService($this->pdo,$this->user);
      foreach($items as $it){
        $svc->move((int)$it['item_id'], (int)$it['qty_to_receive'], 'IN', 'PO Receive', 'PO#'.$id, (float)($it['unit_cost']??0), $it['serials']??[]);
        $stiUpd->execute([(int)$it['qty_to_receive'], $id, (int)$it['item_id']]);
      }
      // Update PO status
      $chk=$this->pdo->prepare('SELECT SUM(qty_ordered) o, SUM(qty_received) r FROM purchase_order_items WHERE purchase_order_id=?');
      $chk->execute([$id]); $row=$chk->fetch();
      $status = ((int)$row['r']=== (int)$row['o'])? 'RECEIVED' : 'PARTIAL';
      $st=$this->pdo->prepare('UPDATE purchase_orders SET status=?, received_at=IF(?="RECEIVED", NOW(), received_at) WHERE id=?');
      $st->execute([$status,$status,$id]);
      $this->pdo->commit(); $this->ok(['status'=>$status]);
    }catch(\Throwable $e){ $this->pdo->rollBack(); $this->bad($e->getMessage()); }
  }
}
