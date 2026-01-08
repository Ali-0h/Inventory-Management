<?php
namespace App\Controllers;
class BrandsController extends BaseController {
  public function index(){ $this->ok($this->pdo->query('SELECT * FROM brands ORDER BY name')->fetchAll()); }
  public function show($id){ $st=$this->pdo->prepare('SELECT * FROM brands WHERE id=?'); $st->execute([$id]); $row=$st->fetch(); if(!$row){$this->bad('Not found');return;} $this->ok($row);} 
  public function create(){ $in=\App\Utils\Response::input(); $st=$this->pdo->prepare('INSERT INTO brands (name) VALUES (?)'); $st->execute([$in['name']??'']); $this->created(['id'=>$this->pdo->lastInsertId()]); }
  public function update($id){ $in=\App\Utils\Response::input(); $st=$this->pdo->prepare('UPDATE brands SET name=? WHERE id=?'); $st->execute([$in['name']??'', $id]); $this->ok(['ok'=>true]); }
  public function destroy($id){ $st=$this->pdo->prepare('DELETE FROM brands WHERE id=?'); $st->execute([$id]); $this->ok(['ok'=>true]); }
}
