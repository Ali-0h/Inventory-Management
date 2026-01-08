# Inventory Management System

A complete web-based Inventory Management System for a computer parts shop, built with PHP, MySQL, HTML, CSS, and JavaScript.

## Features

### Core Functionality
- **Stock Management**: Stock IN/OUT/ADJUST operations with serial number tracking
- **Item Management**: Full CRUD for inventory items with brand/category categorization
- **Purchase Orders**: Create POs, receive inventory with partial receipt support
- **Sales Orders**: Create SOs and dispatch items with stock deduction
- **Supplier Management**: Maintain supplier records and item-supplier relationships
- **Categories & Brands**: Organize inventory with custom taxonomies
- **Low Stock Alerts**: Automatic alerts when items fall below minimum stock levels
- **Dashboard Analytics**: KPI cards and charts for at-a-glance insights

### Technical Features
- Role-based access control (Admin, Inventory Manager, Staff)
- JWT authentication with HttpOnly cookies
- Serial number tracking for high-value items
- Stock movement history and audit trail
- Responsive design (mobile-friendly)
- RESTful JSON API
- Chart.js visualizations

## Tech Stack

- **Frontend**: HTML5, CSS3, Vanilla JavaScript
- **Backend**: PHP 7.4+ (PDO, custom routing)
- **Database**: MariaDB 10.4+ / MySQL 5.7+
- **Server**: Apache (XAMPP)
- **Libraries**: Chart.js 4.4.1 (CDN)

## Quick Start (XAMPP)

### 1. Start Services
Start Apache and MySQL in XAMPP Control Panel

### 2. Create Database
Open phpMyAdmin (http://localhost/phpmyadmin) and import:
```bash
# Run backend/db/schema.sql (creates tables)
# Then run backend/db/seed.sql (37 items, 5 suppliers, sample data)
```

Or via command line:
```bash
cd C:\xampp\mysql\bin
mysql.exe -u root -e "CREATE DATABASE IF NOT EXISTS ims CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
mysql.exe -u root ims < C:\xampp\htdocs\Inventory-system\backend\db\schema.sql
mysql.exe -u root ims < C:\xampp\htdocs\Inventory-system\backend\db\seed.sql
```

### 3. Create Admin User
Navigate to: http://localhost/Inventory-system/backend/public/tools/seed_admin.php

This creates:
- Email: `admin@example.com`
- Password: `admin123`

### 4. Login & Access
**Frontend URL**: http://localhost/Inventory-system/frontend/login.html

Login with admin credentials above.

## API Base URL
Default: `http://localhost/Inventory-system/backend/public`

## Testing
See **[TESTING_GUIDE.md](TESTING_GUIDE.md)** for comprehensive testing instructions.

## Features Overview
- ✅ Stock IN/OUT/ADJUST operations
- ✅ Purchase order workflow with receiving
- ✅ Sales order workflow with dispatch
- ✅ Serial number tracking
- ✅ Dashboard with KPIs and charts
- ✅ Low stock alerts
- ✅ Categories & brands management
- ✅ Item detail with movement history
- ⏳ CSV import/export (API exists, UI pending)

## Default Login
- **Email**: admin@example.com
- **Password**: admin123
- **Role**: Admin

⚠️ **Change password in production!**

## Documentation
- [README.md](README.md) - This file (setup & overview)
- [TESTING_GUIDE.md](TESTING_GUIDE.md) - Comprehensive testing guide
- [backend/db/schema.sql](backend/db/schema.sql) - Database schema
- [backend/db/seed.sql](backend/db/seed.sql) - Sample data

## Pages
- `/login.html` - Login
- `/index.html` - Dashboard (KPIs, charts, low stock)
- `/items.html` - Items list & create
- `/item_detail.html?id=X` - Item detail (tabs: overview, movements, serials, suppliers, edit)
- `/stock.html` - Stock IN/OUT/ADJUST
- `/purchase_orders.html` - PO management & receiving
- `/sales_orders.html` - SO creation & dispatch
- `/suppliers.html` - Supplier CRUD
- `/categories.html` - Categories & brands CRUD
- `/report_stock_on_hand.html` - Stock on hand report

## Troubleshooting
- **Blank pages**: Check browser console (F12) for errors
- **Login fails**: Verify database created and admin seeded
- **404 errors**: Ensure .htaccess exists in backend/public/
- **CORS errors**: Check API_BASE in frontend/js/api.js

---

**Built for Computer Parts Shop Inventory Management**  
Version 1.0 | January 2026

