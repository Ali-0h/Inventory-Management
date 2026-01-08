<?php
namespace App\Controllers;
use App\Services\StockService;
class StockController extends BaseController {
  public function stockIn(){ $in=\App\Utils\Response::input(); $svc=new StockService($this->pdo,$this->user); $mid=$svc->move((int)$in['item_id'], (int)$in['qty'], 'IN', $in['reason']??null, $in['reference']??null, $in['unit_cost']??null, $in['serials']??[]); $this->created(['movement_id'=>$mid]); }
  public function stockOut(){ $in=\App\Utils\Response::input(); $svc=new StockService($this->pdo,$this->user); $mid=$svc->move((int)$in['item_id'], (int)$in['qty'], 'OUT', $in['reason']??null, $in['reference']??null, null, $in['serials']??[]); $this->created(['movement_id'=>$mid]); }
  public function adjust(){ $in=\App\Utils\Response::input(); $svc=new StockService($this->pdo,$this->user); $mid=$svc->move((int)$in['item_id'], (int)$in['qty'], 'ADJUST', $in['reason']??null, $in['reference']??null, null, $in['serials']??[]); $this->created(['movement_id'=>$mid]); }
  public function movements(){
    $itemId = $_GET['item_id']??null; $type=$_GET['type']??null; $from=$_GET['date_from']??null; $to=$_GET['date_to']??null;
    $sql='SELECT * FROM stock_movements WHERE 1=1'; $args=[];
    if($itemId){$sql.=' AND item_id=?';$args[]=(int)$itemId;}
    if($type){$sql.=' AND type=?';$args[]=$type;}
    if($from){$sql.=' AND created_at>=?';$args[]=$from;}
    if($to){$sql.=' AND created_at<=?';$args[]=$to;}
    $sql.=' ORDER BY created_at DESC LIMIT 500';
    $st=$this->pdo->prepare($sql); $st->execute($args); $this->ok($st->fetchAll());
  }
}
