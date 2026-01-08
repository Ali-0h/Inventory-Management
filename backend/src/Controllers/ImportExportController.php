<?php
namespace App\Controllers;
class ImportExportController extends BaseController {
  public function importItems(){
    if (!isset($_FILES['file'])) { $this->bad('CSV file required'); return; }
    $fh = fopen($_FILES['file']['tmp_name'],'r'); $hdr = fgetcsv($fh);
    $map = array_flip($hdr ?: []);
    $sql='INSERT INTO items (sku,name,brand_id,category_id,description,cost,price,min_stock,serial_tracked,active,created_by) VALUES (?,?,?,?,?,?,?,?,?,?,?)';
    $st=$this->pdo->prepare($sql);
    while(($row=fgetcsv($fh))!==false){
      $st->execute([
        $row[$map['sku']]??'', $row[$map['name']]??'', null, null,
        $row[$map['description']]??null, (float)($row[$map['cost']]??0), (float)($row[$map['price']]??0), (int)($row[$map['min_stock']]??0), (int)($row[$map['serial_tracked']]??0), 1, $this->user['id']
      ]);
    }
    fclose($fh); $this->ok(['ok'=>true]);
  }
  public function importSuppliers(){
    if (!isset($_FILES['file'])) { $this->bad('CSV file required'); return; }
    $fh = fopen($_FILES['file']['tmp_name'],'r'); $hdr = fgetcsv($fh); $map = array_flip($hdr ?: []);
    $st=$this->pdo->prepare('INSERT INTO suppliers (name,contact_name,email,phone,address,lead_time_days,notes) VALUES (?,?,?,?,?,?,?)');
    while(($row=fgetcsv($fh))!==false){
      $st->execute([
        $row[$map['name']]??'', $row[$map['contact_name']]??null, $row[$map['email']]??null,
        $row[$map['phone']]??null, $row[$map['address']]??null, (int)($row[$map['lead_time_days']]??0), $row[$map['notes']]??null
      ]);
    }
    fclose($fh); $this->ok(['ok'=>true]);
  }
  public function exportItems(){
    header('Content-Type: text/csv'); header('Content-Disposition: attachment; filename="items.csv"');
    $out=fopen('php://output','w'); fputcsv($out,['id','sku','name','cost','price','min_stock','serial_tracked','active']);
    $rows=$this->pdo->query('SELECT id,sku,name,cost,price,min_stock,serial_tracked,active FROM items')->fetchAll(); foreach($rows as $r){ fputcsv($out,$r); }
    fclose($out);
  }
  public function exportSuppliers(){
    header('Content-Type: text/csv'); header('Content-Disposition: attachment; filename="suppliers.csv"');
    $out=fopen('php://output','w'); fputcsv($out,['id','name','email','phone']);
    $rows=$this->pdo->query('SELECT id,name,email,phone FROM suppliers')->fetchAll(); foreach($rows as $r){ fputcsv($out,$r); }
    fclose($out);
  }
}
