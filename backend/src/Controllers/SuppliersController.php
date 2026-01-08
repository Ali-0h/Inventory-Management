<?php
namespace App\Controllers;
class SuppliersController extends BaseController {
  public function index(){ $this->ok($this->pdo->query('SELECT * FROM suppliers ORDER BY name')->fetchAll()); }
  public function show($id){ $st=$this->pdo->prepare('SELECT * FROM suppliers WHERE id=?'); $st->execute([$id]); $row=$st->fetch(); if(!$row){$this->bad('Not found');return;} $this->ok($row);} 
  public function create(){ $in=\App\Utils\Response::input(); $st=$this->pdo->prepare('INSERT INTO suppliers (name,contact_name,email,phone,address,lead_time_days,notes) VALUES (?,?,?,?,?,?,?)'); $st->execute([ $in['name']??'', $in['contact_name']??null, $in['email']??null, $in['phone']??null, $in['address']??null, $in['lead_time_days']??null, $in['notes']??null ]); $this->created(['id'=>$this->pdo->lastInsertId()]); }
  public function update($id){ $in=\App\Utils\Response::input(); $st=$this->pdo->prepare('UPDATE suppliers SET name=?,contact_name=?,email=?,phone=?,address=?,lead_time_days=?,notes=? WHERE id=?'); $st->execute([ $in['name']??'', $in['contact_name']??null, $in['email']??null, $in['phone']??null, $in['address']??null, $in['lead_time_days']??null, $in['notes']??null, $id ]); $this->ok(['ok'=>true]); }
  public function destroy($id){ $st=$this->pdo->prepare('DELETE FROM suppliers WHERE id=?'); $st->execute([$id]); $this->ok(['ok'=>true]); }
  public function itemSuppliers($itemId){ $st=$this->pdo->prepare('SELECT isup.*, s.name AS supplier_name FROM item_suppliers isup JOIN suppliers s ON s.id=isup.supplier_id WHERE isup.item_id=?'); $st->execute([$itemId]); $this->ok($st->fetchAll()); }
  public function attachSupplier($itemId){ $in=\App\Utils\Response::input(); $st=$this->pdo->prepare('REPLACE INTO item_suppliers (item_id,supplier_id,supplier_sku,last_cost,preferred) VALUES (?,?,?,?,?)'); $st->execute([$itemId,$in['supplier_id']??0,$in['supplier_sku']??null,$in['last_cost']??null, isset($in['preferred'])?(int)$in['preferred']:0]); $this->ok(['ok'=>true]); }
  public function detachSupplier($itemId,$supplierId){ $st=$this->pdo->prepare('DELETE FROM item_suppliers WHERE item_id=? AND supplier_id=?'); $st->execute([$itemId,$supplierId]); $this->ok(['ok'=>true]); }
}
