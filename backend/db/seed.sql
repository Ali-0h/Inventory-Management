-- Seed data for IMS (Inventory Management System)
-- Run this after schema.sql

USE `ims`;

-- Categories
INSERT IGNORE INTO categories (name, description) VALUES
('Processors', 'CPUs and processors'),
('Motherboards', 'Desktop and server motherboards'),
('Memory', 'RAM modules'),
('Storage', 'SSDs, HDDs, and storage devices'),
('Graphics Cards', 'GPUs and video cards'),
('Power Supplies', 'PSUs and power units'),
('Cooling', 'Fans, coolers, and thermal solutions'),
('Cases', 'PC cases and enclosures'),
('Peripherals', 'Keyboards, mice, monitors'),
('Networking', 'Network cards, routers, switches');

-- Brands
INSERT IGNORE INTO brands (name) VALUES
('Intel'),
('AMD'),
('ASUS'),
('MSI'),
('Gigabyte'),
('Corsair'),
('Kingston'),
('Samsung'),
('Western Digital'),
('Seagate'),
('NVIDIA'),
('Cooler Master'),
('Thermaltake'),
('Logitech'),
('Razer');

-- Suppliers
INSERT INTO suppliers (name, contact_name, email, phone, address, lead_time_days, notes) VALUES
('Tech Distributors Inc', 'John Santos', 'john@techdist.ph', '+63-2-1234-5678', '123 Ortigas Ave, Pasig City', 3, 'Main supplier for Intel and AMD products'),
('PC Components Direct', 'Maria Cruz', 'maria@pccomponents.ph', '+63-2-8765-4321', '456 Shaw Blvd, Mandaluyong', 5, 'Good prices on storage and memory'),
('Gaming Hardware PH', 'Rico Tan', 'rico@gaminghw.ph', '+63-917-123-4567', '789 EDSA, Quezon City', 7, 'Specializes in gaming peripherals and GPUs'),
('Enterprise Solutions', 'Anna Reyes', 'anna@entsol.ph', '+63-2-9876-5432', '321 Ayala Ave, Makati', 2, 'Server components and enterprise gear'),
('Budget PC Parts', 'Carlos Garcia', 'carlos@budgetpc.ph', '+63-918-765-4321', '654 Rizal Ave, Manila', 10, 'Budget-friendly options');

-- Items
INSERT INTO items (sku, name, brand_id, category_id, description, cost, price, min_stock, serial_tracked, active, created_by) VALUES
-- Processors
('CPU-INT-I9-14900K', 'Intel Core i9-14900K', 1, 1, '24-Core Desktop Processor, 6.0 GHz Max Turbo', 28500.00, 32999.00, 5, 1, 1, 1),
('CPU-INT-I7-14700K', 'Intel Core i7-14700K', 1, 1, '20-Core Desktop Processor, 5.6 GHz Max Turbo', 21500.00, 24999.00, 8, 1, 1, 1),
('CPU-INT-I5-14600K', 'Intel Core i5-14600K', 1, 1, '14-Core Desktop Processor, 5.3 GHz Max Turbo', 16000.00, 18999.00, 10, 1, 1, 1),
('CPU-AMD-R9-7950X', 'AMD Ryzen 9 7950X', 2, 1, '16-Core Processor, 5.7 GHz Max Boost', 31000.00, 35999.00, 5, 1, 1, 1),
('CPU-AMD-R7-7800X3D', 'AMD Ryzen 7 7800X3D', 2, 1, '8-Core Gaming Processor with 3D V-Cache', 23000.00, 26999.00, 8, 1, 1, 1),
('CPU-AMD-R5-7600X', 'AMD Ryzen 5 7600X', 2, 1, '6-Core Processor, 5.3 GHz Max Boost', 13500.00, 15999.00, 12, 1, 1, 1),

-- Motherboards
('MB-ASUS-Z790-PRO', 'ASUS ROG Maximus Z790 Hero', 3, 2, 'Intel Z790 ATX Gaming Motherboard, DDR5', 22000.00, 25999.00, 3, 1, 1, 1),
('MB-MSI-B760-WIFI', 'MSI MAG B760 Tomahawk WiFi', 4, 2, 'Intel B760 ATX Motherboard, DDR5, WiFi 6E', 11500.00, 13999.00, 5, 1, 1, 1),
('MB-ASUS-X670E-PRO', 'ASUS TUF Gaming X670E-Plus', 3, 2, 'AMD X670E ATX Motherboard, DDR5, PCIe 5.0', 14500.00, 17499.00, 4, 1, 1, 1),
('MB-GIGA-B650-AORUS', 'Gigabyte B650 AORUS Elite AX', 5, 2, 'AMD B650 ATX Motherboard, DDR5, WiFi', 9800.00, 11999.00, 6, 1, 1, 1),

-- Memory (RAM)
('RAM-CORS-32GB-6000', 'Corsair Vengeance DDR5 32GB (2x16GB) 6000MHz', 6, 3, 'DDR5-6000 CL30 RGB Desktop Memory', 7200.00, 8999.00, 15, 0, 1, 1),
('RAM-KING-32GB-5600', 'Kingston Fury Beast DDR5 32GB (2x16GB) 5600MHz', 7, 3, 'DDR5-5600 CL36 Desktop Memory', 6400.00, 7799.00, 20, 0, 1, 1),
('RAM-CORS-16GB-3200', 'Corsair Vengeance LPX 16GB (2x8GB) DDR4 3200MHz', 3, 3, 'DDR4-3200 CL16 Desktop Memory', 2800.00, 3499.00, 25, 0, 1, 1),
('RAM-KING-16GB-3200', 'Kingston HyperX Fury 16GB (2x8GB) DDR4 3200MHz', 7, 3, 'DDR4-3200 CL16 Desktop Memory', 2600.00, 3299.00, 30, 0, 1, 1),

-- Storage
('SSD-SAM-990PRO-2TB', 'Samsung 990 PRO 2TB NVMe SSD', 8, 4, 'PCIe 4.0 M.2 NVMe SSD, 7450/6900 MB/s', 9500.00, 11999.00, 10, 1, 1, 1),
('SSD-SAM-990PRO-1TB', 'Samsung 990 PRO 1TB NVMe SSD', 8, 4, 'PCIe 4.0 M.2 NVMe SSD, 7450/6900 MB/s', 5800.00, 7199.00, 15, 1, 1, 1),
('SSD-WD-SN850X-2TB', 'WD Black SN850X 2TB NVMe SSD', 9, 4, 'PCIe 4.0 M.2 NVMe SSD, 7300/6600 MB/s', 9200.00, 11499.00, 8, 1, 1, 1),
('SSD-SAM-870EVO-1TB', 'Samsung 870 EVO 1TB SATA SSD', 8, 4, '2.5" SATA SSD, 560/530 MB/s', 4200.00, 5299.00, 20, 1, 1, 1),
('HDD-SEA-4TB-BARR', 'Seagate BarraCuda 4TB HDD', 10, 4, '3.5" 7200RPM SATA HDD, 256MB Cache', 4500.00, 5699.00, 12, 1, 1, 1),

-- Graphics Cards
('GPU-ASUS-RTX4090', 'ASUS ROG Strix RTX 4090 OC 24GB', 3, 5, 'NVIDIA GeForce RTX 4090, 24GB GDDR6X', 98000.00, 115999.00, 2, 1, 1, 1),
('GPU-MSI-RTX4080', 'MSI Gaming X Trio RTX 4080 16GB', 4, 5, 'NVIDIA GeForce RTX 4080, 16GB GDDR6X', 68000.00, 79999.00, 3, 1, 1, 1),
('GPU-GIGA-RTX4070TI', 'Gigabyte Gaming OC RTX 4070 Ti 12GB', 5, 5, 'NVIDIA GeForce RTX 4070 Ti, 12GB GDDR6X', 48000.00, 56999.00, 5, 1, 1, 1),
('GPU-ASUS-RTX4060TI', 'ASUS Dual RTX 4060 Ti 8GB', 3, 5, 'NVIDIA GeForce RTX 4060 Ti, 8GB GDDR6', 24500.00, 28999.00, 8, 1, 1, 1),
('GPU-MSI-RX7900XTX', 'MSI Gaming Trio RX 7900 XTX 24GB', 4, 5, 'AMD Radeon RX 7900 XTX, 24GB GDDR6', 58000.00, 67999.00, 4, 1, 1, 1),

-- Power Supplies
('PSU-CORS-RM1000X', 'Corsair RM1000x 1000W 80+ Gold', 6, 6, 'Fully Modular ATX PSU, 80 Plus Gold', 7800.00, 9499.00, 8, 1, 1, 1),
('PSU-CORS-RM850X', 'Corsair RM850x 850W 80+ Gold', 6, 6, 'Fully Modular ATX PSU, 80 Plus Gold', 6200.00, 7699.00, 10, 1, 1, 1),
('PSU-THERM-GF1-750', 'Thermaltake Toughpower GF1 750W', 13, 6, 'Fully Modular ATX PSU, 80 Plus Gold', 5100.00, 6399.00, 12, 1, 1, 1),

-- Cooling
('COOL-CORS-H150I', 'Corsair iCUE H150i Elite LCD', 6, 7, '360mm AIO Liquid CPU Cooler, LCD Display', 11500.00, 13999.00, 6, 1, 1, 1),
('COOL-CM-ML360', 'Cooler Master MasterLiquid ML360', 12, 7, '360mm AIO Liquid CPU Cooler, ARGB', 6800.00, 8299.00, 8, 1, 1, 1),
('FAN-CORS-LL120-3PK', 'Corsair LL120 RGB 3-Pack', 6, 7, '120mm RGB LED PWM Fans with Controller', 3800.00, 4699.00, 15, 0, 1, 1),

-- Cases
('CASE-CORS-5000D', 'Corsair 5000D Airflow ATX', 6, 8, 'Mid-Tower ATX Case, Tempered Glass', 6500.00, 7999.00, 5, 1, 1, 1),
('CASE-CM-HAF700', 'Cooler Master HAF 700 EVO', 12, 8, 'Full Tower Case, Dual Tempered Glass', 21000.00, 24999.00, 2, 1, 1, 1),
('CASE-THERM-V250', 'Thermaltake V250 TG ARGB', 13, 8, 'Mid-Tower ATX Case, ARGB, Mesh Front', 3200.00, 3999.00, 8, 1, 1, 1),

-- Peripherals
('KB-LOGI-G915-TKL', 'Logitech G915 TKL Wireless', 14, 9, 'Low Profile Mechanical Gaming Keyboard, Tactile', 9500.00, 11499.00, 5, 1, 1, 1),
('KB-RAZER-BW-V4', 'Razer BlackWidow V4 Pro', 15, 9, 'Mechanical Gaming Keyboard, Green Switches', 12000.00, 14499.00, 4, 1, 1, 1),
('MOUSE-LOGI-G502X', 'Logitech G502 X Wireless', 14, 9, 'Wireless Gaming Mouse, HERO 25K Sensor', 5800.00, 6999.00, 10, 1, 1, 1),
('MOUSE-RAZER-V3PRO', 'Razer Viper V3 Pro', 15, 9, 'Wireless Gaming Mouse, Focus Pro 30K', 7500.00, 8999.00, 8, 1, 1, 1),
('MON-ASUS-PG27UQ', 'ASUS ROG Swift PG27UQ', 3, 9, '27" 4K 144Hz IPS Gaming Monitor, G-Sync', 42000.00, 49999.00, 3, 1, 1, 1);

-- Link items to suppliers
INSERT INTO item_suppliers (item_id, supplier_id, supplier_sku, last_cost, preferred) VALUES
-- Tech Distributors (main for Intel/AMD CPUs)
(1, 1, 'TD-I9-14900K', 28500.00, 1),
(2, 1, 'TD-I7-14700K', 21500.00, 1),
(3, 1, 'TD-I5-14600K', 16000.00, 1),
(4, 1, 'TD-R9-7950X', 31000.00, 1),
(5, 1, 'TD-R7-7800X3D', 23000.00, 1),
(6, 1, 'TD-R5-7600X', 13500.00, 1),
-- PC Components Direct (storage and memory)
(11, 2, 'PCD-RAM32-6000', 7200.00, 1),
(12, 2, 'PCD-RAM32-5600', 6400.00, 1),
(13, 2, 'PCD-RAM16-3200C', 2800.00, 1),
(14, 2, 'PCD-RAM16-3200K', 2600.00, 1),
(15, 2, 'PCD-990P-2TB', 9500.00, 1),
(16, 2, 'PCD-990P-1TB', 5800.00, 1),
-- Gaming Hardware PH (GPUs and peripherals)
(20, 3, 'GH-RTX4090', 98000.00, 1),
(21, 3, 'GH-RTX4080', 68000.00, 1),
(22, 3, 'GH-RTX4070TI', 48000.00, 1),
(23, 3, 'GH-RTX4060TI', 24500.00, 1),
(24, 3, 'GH-RX7900XTX', 58000.00, 1),
(33, 3, 'GH-G915TKL', 9500.00, 1),
(35, 3, 'GH-G502X', 5800.00, 1),
-- Enterprise Solutions (motherboards)
(7, 4, 'ES-Z790-HERO', 22000.00, 1),
(8, 4, 'ES-B760-WIFI', 11500.00, 1),
(9, 4, 'ES-X670E-PLUS', 14500.00, 1),
(10, 4, 'ES-B650-ELITE', 9800.00, 1);

-- Initial stock movements (some items already in stock)
INSERT INTO stock_movements (item_id, qty, type, reason, reference, unit_cost, performed_by) VALUES
-- Processors
(1, 10, 'IN', 'Initial stock', 'PO-INIT-001', 28500.00, 1),
(2, 15, 'IN', 'Initial stock', 'PO-INIT-001', 21500.00, 1),
(3, 20, 'IN', 'Initial stock', 'PO-INIT-001', 16000.00, 1),
(4, 8, 'IN', 'Initial stock', 'PO-INIT-002', 31000.00, 1),
(5, 12, 'IN', 'Initial stock', 'PO-INIT-002', 23000.00, 1),
(6, 18, 'IN', 'Initial stock', 'PO-INIT-002', 13500.00, 1),
-- RAM
(11, 25, 'IN', 'Initial stock', 'PO-INIT-003', 7200.00, 1),
(12, 30, 'IN', 'Initial stock', 'PO-INIT-003', 6400.00, 1),
(13, 40, 'IN', 'Initial stock', 'PO-INIT-003', 2800.00, 1),
(14, 45, 'IN', 'Initial stock', 'PO-INIT-003', 2600.00, 1),
-- Storage
(15, 15, 'IN', 'Initial stock', 'PO-INIT-004', 9500.00, 1),
(16, 25, 'IN', 'Initial stock', 'PO-INIT-004', 5800.00, 1),
(17, 12, 'IN', 'Initial stock', 'PO-INIT-004', 9200.00, 1),
(18, 30, 'IN', 'Initial stock', 'PO-INIT-004', 4200.00, 1),
-- GPUs (lower stock)
(20, 3, 'IN', 'Initial stock', 'PO-INIT-005', 98000.00, 1),
(21, 5, 'IN', 'Initial stock', 'PO-INIT-005', 68000.00, 1),
(22, 8, 'IN', 'Initial stock', 'PO-INIT-005', 48000.00, 1),
(23, 12, 'IN', 'Initial stock', 'PO-INIT-005', 24500.00, 1),
-- Some sales (stock out)
(2, 3, 'OUT', 'Customer sale', 'SO-20260105-001', NULL, 1),
(3, 5, 'OUT', 'Customer sale', 'SO-20260105-002', NULL, 1),
(13, 8, 'OUT', 'Customer sale', 'SO-20260106-001', NULL, 1),
(16, 4, 'OUT', 'Customer sale', 'SO-20260106-002', NULL, 1),
(23, 2, 'OUT', 'Customer sale', 'SO-20260107-001', NULL, 1),
-- Some adjustments
(11, -2, 'ADJUST', 'Damaged during inspection', 'ADJ-001', NULL, 1),
(18, 1, 'ADJUST', 'Found in warehouse', 'ADJ-002', NULL, 1);

-- Sample serials for serial-tracked items (CPUs and GPUs that are currently in stock)
INSERT INTO serials (item_id, serial_no, status) VALUES
-- i9-14900K (10 in, 0 out = 10 in stock)
(1, 'I914900K-SN001', 'IN_STOCK'),
(1, 'I914900K-SN002', 'IN_STOCK'),
(1, 'I914900K-SN003', 'IN_STOCK'),
(1, 'I914900K-SN004', 'IN_STOCK'),
(1, 'I914900K-SN005', 'IN_STOCK'),
-- i7-14700K (15 in, 3 out = 12 in stock, but we'll add 12 serials)
(2, 'I714700K-SN001', 'IN_STOCK'),
(2, 'I714700K-SN002', 'IN_STOCK'),
(2, 'I714700K-SN003', 'IN_STOCK'),
(2, 'I714700K-SN004', 'IN_STOCK'),
(2, 'I714700K-SN005', 'IN_STOCK'),
-- RTX 4090 (3 in stock)
(20, 'RTX4090-SN001', 'IN_STOCK'),
(20, 'RTX4090-SN002', 'IN_STOCK'),
(20, 'RTX4090-SN003', 'IN_STOCK'),
-- RTX 4080 (5 in stock)
(21, 'RTX4080-SN001', 'IN_STOCK'),
(21, 'RTX4080-SN002', 'IN_STOCK'),
(21, 'RTX4080-SN003', 'IN_STOCK'),
(21, 'RTX4080-SN004', 'IN_STOCK'),
(21, 'RTX4080-SN005', 'IN_STOCK');
