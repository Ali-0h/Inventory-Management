<?php
namespace App\Controllers;
use PDO;
class ItemsController extends BaseController {
  public function index(){
    $q = $_GET['search'] ?? '';
    $brand = $_GET['brand_id'] ?? null; $cat = $_GET['category_id'] ?? null; $low = $_GET['low_stock'] ?? null; $active = $_GET['active'] ?? null;
    $sql = "SELECT i.*, b.name AS brand, c.name AS category, v.on_hand FROM items i
            LEFT JOIN brands b ON b.id=i.brand_id
            LEFT JOIN categories c ON c.id=i.category_id
            LEFT JOIN view_stock_on_hand v ON v.item_id=i.id WHERE 1=1";
    $args=[];
    if ($q) { $sql.=" AND (i.sku LIKE ? OR i.name LIKE ?)"; $args[] = "%$q%"; $args[] = "%$q%"; }
    if ($brand) { $sql.=" AND i.brand_id=?"; $args[]=(int)$brand; }
    if ($cat) { $sql.=" AND i.category_id=?"; $args[]=(int)$cat; }
    if ($active!==null) { $sql.=" AND i.active=?"; $args[]=(int)$active; }
    if ($low) { $sql.=" AND v.on_hand <= i.min_stock"; }
    $sql .= " ORDER BY i.name";
    $st=$this->pdo->prepare($sql); $st->execute($args);
    $this->ok($st->fetchAll());
  }
  public function show($id){
    $st=$this->pdo->prepare('SELECT i.*, b.name AS brand, c.name AS category FROM items i LEFT JOIN brands b ON b.id=i.brand_id LEFT JOIN categories c ON c.id=i.category_id WHERE i.id=?');
    $st->execute([$id]); $row=$st->fetch(); if(!$row){$this->bad('Not found');return;} $this->ok($row);
  }
  public function create(){
    $in=\App\Utils\Response::input();
    $st=$this->pdo->prepare('INSERT INTO items (sku,name,brand_id,category_id,description,cost,price,min_stock,serial_tracked,image_url,active,created_by) VALUES (?,?,?,?,?,?,?,?,?,?,?,?)');
    $st->execute([
      $in['sku']??'', $in['name']??'', $in['brand_id']??null, $in['category_id']??null,
      $in['description']??null, $in['cost']??0, $in['price']??0, $in['min_stock']??0,
      isset($in['serial_tracked'])?(int)$in['serial_tracked']:0, $in['image_url']??null,
      isset($in['active'])?(int)$in['active']:1, $this->user['id'] ?? null
    ]);
    $this->created(['id'=>$this->pdo->lastInsertId()]);
  }
  public function update($id){
    $in=\App\Utils\Response::input();
    $st=$this->pdo->prepare('UPDATE items SET sku=?,name=?,brand_id=?,category_id=?,description=?,cost=?,price=?,min_stock=?,serial_tracked=?,image_url=?,active=? WHERE id=?');
    $st->execute([
      $in['sku']??'', $in['name']??'', $in['brand_id']??null, $in['category_id']??null,
      $in['description']??null, $in['cost']??0, $in['price']??0, $in['min_stock']??0,
      isset($in['serial_tracked'])?(int)$in['serial_tracked']:0, $in['image_url']??null,
      isset($in['active'])?(int)$in['active']:1, $id
    ]);
    $this->ok(['ok'=>true]);
  }
  public function destroy($id){ $st=$this->pdo->prepare('UPDATE items SET active=0 WHERE id=?'); $st->execute([$id]); $this->ok(['ok'=>true]); }
  public function serials($id){ $st=$this->pdo->prepare('SELECT * FROM serials WHERE item_id=? ORDER BY id DESC'); $st->execute([$id]); $this->ok($st->fetchAll()); }
}
