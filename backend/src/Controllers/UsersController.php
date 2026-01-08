<?php
namespace App\Controllers;
class UsersController extends BaseController {
  public function index(){ $this->ok($this->pdo->query('SELECT u.id,u.name,u.email,u.active,r.name AS role FROM users u JOIN roles r ON r.id=u.role_id ORDER BY u.id DESC')->fetchAll()); }
  public function create(){ $in=\App\Utils\Response::input(); if(!($in['email']??null)||!($in['password']??null)){ $this->bad('email & password required'); return; }
    $hash=password_hash($in['password'], PASSWORD_BCRYPT);
    $st=$this->pdo->prepare('INSERT INTO users (name,email,password_hash,role_id,active) VALUES (?,?,?,?,1)');
    $roleId = match(($in['role']??'Staff')){ 'Admin'=>1, 'Inventory Manager'=>2, default=>3 };
    $st->execute([$in['name']??'User',$in['email'],$hash,$roleId]);
    $this->created(['id'=>$this->pdo->lastInsertId()]);
  }
  public function update($id){ $in=\App\Utils\Response::input(); $sets=[]; $args=[]; if(isset($in['name'])){$sets[]='name=?';$args[]=$in['name'];}
    if(isset($in['email'])){$sets[]='email=?';$args[]=$in['email'];}
    if(isset($in['password'])){$sets[]='password_hash=?';$args[]=password_hash($in['password'], PASSWORD_BCRYPT);} 
    if(isset($in['role'])){ $sets[]='role_id=?'; $args[] = match($in['role']){ 'Admin'=>1, 'Inventory Manager'=>2, default=>3 }; }
    if(isset($in['active'])){ $sets[]='active=?'; $args[]=(int)$in['active']; }
    if(!$sets){ $this->bad('No fields to update'); return; }
    $args[]=$id; $sql='UPDATE users SET '.implode(',', $sets).' WHERE id=?'; $st=$this->pdo->prepare($sql); $st->execute($args); $this->ok(['ok'=>true]);
  }
}
