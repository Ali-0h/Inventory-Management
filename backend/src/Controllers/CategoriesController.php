<?php
namespace App\Controllers;
class CategoriesController extends BaseController {
  public function index(){ $this->ok($this->pdo->query('SELECT * FROM categories ORDER BY name')->fetchAll()); }
  public function show($id){
    $st=$this->pdo->prepare('SELECT * FROM categories WHERE id=?'); $st->execute([$id]); $row=$st->fetch(); if(!$row){$this->bad('Not found');return;} $this->ok($row);
  }
  public function create(){ $in=\App\Utils\Response::input(); $st=$this->pdo->prepare('INSERT INTO categories (name,description) VALUES (?,?)'); $st->execute([$in['name']??'', $in['description']??null]); $this->created(['id'=>$this->pdo->lastInsertId()]); }
  public function update($id){ $in=\App\Utils\Response::input(); $st=$this->pdo->prepare('UPDATE categories SET name=?, description=? WHERE id=?'); $st->execute([$in['name']??'', $in['description']??null,$id]); $this->ok(['ok'=>true]); }
  public function destroy($id){ $st=$this->pdo->prepare('DELETE FROM categories WHERE id=?'); $st->execute([$id]); $this->ok(['ok'=>true]); }
}
