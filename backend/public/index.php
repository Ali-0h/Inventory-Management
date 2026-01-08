<?php
// Front controller
header('Content-Type: application/json');
require_once __DIR__.'/../src/Autoloader.php';
\App\Autoloader::register();

use App\Router;
use App\Utils\Response;

// Bootstrap config
$config = require __DIR__.'/../config/config.php';

// CORS (allow same-origin or local dev)
$origin = $_SERVER['HTTP_ORIGIN'] ?? '';
$allowedOrigins = [
  'http://localhost',
  'http://127.0.0.1'
];
if ($origin && in_array(parse_url($origin, PHP_URL_SCHEME).'://'.parse_url($origin, PHP_URL_HOST), $allowedOrigins)) {
  header('Access-Control-Allow-Origin: '.$origin);
}
header('Access-Control-Allow-Credentials: true');
header('Access-Control-Allow-Headers: Content-Type, Authorization');
header('Access-Control-Allow-Methods: GET, POST, PUT, PATCH, DELETE, OPTIONS');
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') { exit; }

$router = new Router($config);

// Auth
$router->post('/auth/login', [App\Controllers\AuthController::class, 'login']);
$router->post('/auth/logout', [App\Controllers\AuthController::class, 'logout']);
$router->get('/auth/me', [App\Controllers\AuthController::class, 'me'], true);

// Users (admin)
$router->get('/users', [App\Controllers\UsersController::class, 'index'], true, ['Admin']);
$router->post('/users', [App\Controllers\UsersController::class, 'create'], true, ['Admin']);
$router->put('/users/(\\d+)', [App\Controllers\UsersController::class, 'update'], true, ['Admin']);

// Categories & Brands
$router->crud('/categories', App\Controllers\CategoriesController::class, ['Admin','Inventory Manager']);
$router->crud('/brands', App\Controllers\BrandsController::class, ['Admin','Inventory Manager']);

// Items
$router->get('/items', [App\Controllers\ItemsController::class, 'index'], true);
$router->get('/items/(\\d+)', [App\Controllers\ItemsController::class, 'show'], true);
$router->post('/items', [App\Controllers\ItemsController::class, 'create'], true, ['Admin','Inventory Manager']);
$router->put('/items/(\\d+)', [App\Controllers\ItemsController::class, 'update'], true, ['Admin','Inventory Manager']);
$router->delete('/items/(\\d+)', [App\Controllers\ItemsController::class, 'destroy'], true, ['Admin','Inventory Manager']);
$router->get('/items/(\\d+)/serials', [App\Controllers\ItemsController::class, 'serials'], true);

// Suppliers
$router->crud('/suppliers', App\Controllers\SuppliersController::class, ['Admin','Inventory Manager']);
$router->get('/items/(\\d+)/suppliers', [App\Controllers\SuppliersController::class, 'itemSuppliers'], true);
$router->post('/items/(\\d+)/suppliers', [App\Controllers\SuppliersController::class, 'attachSupplier'], true, ['Admin','Inventory Manager']);
$router->delete('/items/(\\d+)/suppliers/(\\d+)', [App\Controllers\SuppliersController::class, 'detachSupplier'], true, ['Admin','Inventory Manager']);

// Stock
$router->post('/stock/in', [App\Controllers\StockController::class, 'stockIn'], true, ['Admin','Inventory Manager','Staff']);
$router->post('/stock/out', [App\Controllers\StockController::class, 'stockOut'], true, ['Admin','Inventory Manager','Staff']);
$router->post('/stock/adjust', [App\Controllers\StockController::class, 'adjust'], true, ['Admin','Inventory Manager']);
$router->get('/stock/movements', [App\Controllers\StockController::class, 'movements'], true);

// Alerts
$router->get('/alerts/low-stock', [App\Controllers\AlertsController::class, 'lowStock'], true);

// Purchase Orders
$router->get('/purchase-orders', [App\Controllers\PurchaseOrdersController::class, 'index'], true);
$router->get('/purchase-orders/(\\d+)', [App\Controllers\PurchaseOrdersController::class, 'show'], true);
$router->post('/purchase-orders', [App\Controllers\PurchaseOrdersController::class, 'create'], true, ['Admin','Inventory Manager']);
$router->patch('/purchase-orders/(\\d+)/status', [App\Controllers\PurchaseOrdersController::class, 'updateStatus'], true, ['Admin','Inventory Manager']);
$router->post('/purchase-orders/(\\d+)/receive', [App\Controllers\PurchaseOrdersController::class, 'receive'], true, ['Admin','Inventory Manager']);

// Sales Orders
$router->get('/sales-orders', [App\Controllers\SalesOrdersController::class, 'index'], true);
$router->get('/sales-orders/(\\d+)', [App\Controllers\SalesOrdersController::class, 'show'], true);
$router->post('/sales-orders', [App\Controllers\SalesOrdersController::class, 'create'], true, ['Admin','Inventory Manager']);
$router->post('/sales-orders/(\\d+)/dispatch', [App\Controllers\SalesOrdersController::class, 'dispatch'], true, ['Admin','Inventory Manager','Staff']);
$router->post('/sales-orders/(\\d+)/return', [App\Controllers\SalesOrdersController::class, 'returnItems'], true, ['Admin','Inventory Manager']);

// Import/Export
$router->post('/import/items', [App\Controllers\ImportExportController::class, 'importItems'], true, ['Admin','Inventory Manager']);
$router->post('/import/suppliers', [App\Controllers\ImportExportController::class, 'importSuppliers'], true, ['Admin','Inventory Manager']);
$router->get('/export/items.csv', [App\Controllers\ImportExportController::class, 'exportItems'], true);
$router->get('/export/suppliers.csv', [App\Controllers\ImportExportController::class, 'exportSuppliers'], true);

$router->dispatch();
