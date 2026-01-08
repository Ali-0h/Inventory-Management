-- Additional seed data to simulate active system usage
-- Run this AFTER seed.sql to add realistic business activity
USE `ims`;

-- Add more users (Inventory Manager and Staff roles)
INSERT INTO users (name, email, password_hash, role_id, active) VALUES
('Maria Santos', 'maria@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 2, 1),  -- manager, password: password
('Juan dela Cruz', 'juan@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 3, 1),     -- staff, password: password
('Lisa Reyes', 'lisa@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 2, 1),          -- manager, password: password
('Carlos Mendoza', 'carlos@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 3, 1);      -- staff, password: password

-- Add more purchase orders with different statuses
INSERT INTO purchase_orders (po_number, supplier_id, status, ordered_at, received_at, notes, created_by, created_at) VALUES
-- Recent orders
('PO20260108001', 1, 'APPROVED', '2026-01-08 09:00:00', NULL, 'Restock high-demand processors', 2, '2026-01-08 08:30:00'),
('PO20260107001', 3, 'PARTIAL', '2026-01-07 10:00:00', '2026-01-08 14:00:00', 'GPU shipment - partial delivery', 2, '2026-01-07 09:45:00'),
('PO20260106001', 2, 'RECEIVED', '2026-01-06 11:00:00', '2026-01-07 10:30:00', 'Memory modules bulk order', 1, '2026-01-06 10:00:00'),
('PO20260105001', 5, 'RECEIVED', '2026-01-05 14:00:00', '2026-01-06 11:00:00', 'Keyboard and mouse restock', 3, '2026-01-05 13:30:00'),
('PO20260104001', 4, 'CANCELLED', '2026-01-04 09:00:00', NULL, 'Better price found elsewhere', 1, '2026-01-04 08:45:00'),

-- Older orders
('PO20260103001', 1, 'RECEIVED', '2026-01-03 10:00:00', '2026-01-04 15:00:00', 'SSD bulk order', 2, '2026-01-03 09:00:00'),
('PO20260102001', 2, 'RECEIVED', '2026-01-02 11:00:00', '2026-01-03 09:30:00', 'Motherboard restock', 1, '2026-01-02 10:15:00'),
('PO20260101001', 3, 'RECEIVED', '2026-01-01 08:00:00', '2026-01-02 14:00:00', 'New year inventory', 2, '2025-12-30 15:00:00'),
('PO20251228001', 1, 'RECEIVED', '2025-12-28 10:00:00', '2025-12-29 16:00:00', 'End of year restock', 1, '2025-12-28 09:00:00'),
('PO20251220001', 5, 'RECEIVED', '2025-12-20 09:00:00', '2025-12-22 10:00:00', 'Christmas season stock', 2, '2025-12-20 08:30:00');

-- Get PO IDs for line items
SET @po1 = (SELECT id FROM purchase_orders WHERE po_number = 'PO20260108001');
SET @po2 = (SELECT id FROM purchase_orders WHERE po_number = 'PO20260107001');
SET @po3 = (SELECT id FROM purchase_orders WHERE po_number = 'PO20260106001');
SET @po4 = (SELECT id FROM purchase_orders WHERE po_number = 'PO20260105001');
SET @po5 = (SELECT id FROM purchase_orders WHERE po_number = 'PO20260103001');
SET @po6 = (SELECT id FROM purchase_orders WHERE po_number = 'PO20260102001');
SET @po7 = (SELECT id FROM purchase_orders WHERE po_number = 'PO20260101001');
SET @po8 = (SELECT id FROM purchase_orders WHERE po_number = 'PO20251228001');
SET @po9 = (SELECT id FROM purchase_orders WHERE po_number = 'PO20251220001');

-- Purchase order line items
INSERT INTO purchase_order_items (purchase_order_id, item_id, qty_ordered, qty_received, unit_cost) VALUES
-- PO20260108001 (APPROVED - not received yet)
(@po1, 1, 15, 0, 15500.00),   -- Intel Core i9-13900K
(@po1, 3, 10, 0, 22000.00),   -- AMD Ryzen 9 7950X

-- PO20260107001 (PARTIAL - 5 of 10 received)
(@po2, 8, 10, 5, 45000.00),   -- RTX 4080
(@po2, 10, 8, 4, 25000.00),   -- RTX 4060 Ti

-- PO20260106001 (RECEIVED)
(@po3, 13, 50, 50, 3800.00),  -- Corsair Vengeance 16GB
(@po3, 14, 30, 30, 7200.00),  -- G.Skill Trident Z5 32GB
(@po3, 15, 20, 20, 4500.00),  -- Kingston Fury 16GB

-- PO20260105001 (RECEIVED)
(@po4, 32, 25, 25, 1200.00),  -- Logitech G502
(@po4, 33, 30, 30, 4500.00),  -- Corsair K95 RGB
(@po4, 34, 20, 20, 950.00),   -- Razer DeathAdder

-- PO20260103001 (RECEIVED)
(@po5, 18, 40, 40, 5200.00),  -- Samsung 980 Pro 1TB
(@po5, 19, 25, 25, 9800.00),  -- WD Black SN850X 2TB

-- PO20260102001 (RECEIVED)
(@po6, 24, 15, 15, 12000.00), -- ASUS ROG Strix Z790
(@po6, 25, 12, 12, 8500.00),  -- MSI MAG B650

-- PO20260101001 (RECEIVED)
(@po7, 1, 20, 20, 15200.00),  -- Intel Core i9-13900K
(@po7, 8, 8, 8, 44000.00),    -- RTX 4080

-- PO20251228001 (RECEIVED)
(@po8, 28, 25, 25, 7500.00),  -- Corsair RM850x
(@po8, 29, 20, 20, 5800.00),  -- Seasonic Focus GX-750

-- PO20251220001 (RECEIVED)
(@po9, 35, 50, 50, 550.00),   -- Samsung 27" Monitor
(@po9, 36, 30, 30, 850.00),   -- LG 32" Gaming Monitor
(@po9, 37, 20, 20, 1200.00);  -- Dell UltraSharp 27"

-- Stock movements for received POs (using StockService flow)
INSERT INTO stock_movements (item_id, qty, type, reason, reference, unit_cost, performed_by, created_at) VALUES
-- PO20260107001 partial receive (Jan 8)
(8, 5, 'IN', 'PO Receive', 'PO20260107001', 45000.00, 2, '2026-01-08 14:00:00'),
(10, 4, 'IN', 'PO Receive', 'PO20260107001', 25000.00, 2, '2026-01-08 14:05:00'),

-- PO20260106001 receive (Jan 7)
(13, 50, 'IN', 'PO Receive', 'PO20260106001', 3800.00, 1, '2026-01-07 10:30:00'),
(14, 30, 'IN', 'PO Receive', 'PO20260106001', 7200.00, 1, '2026-01-07 10:35:00'),
(15, 20, 'IN', 'PO Receive', 'PO20260106001', 4500.00, 1, '2026-01-07 10:40:00'),

-- PO20260105001 receive (Jan 6)
(32, 25, 'IN', 'PO Receive', 'PO20260105001', 1200.00, 3, '2026-01-06 11:00:00'),
(33, 30, 'IN', 'PO Receive', 'PO20260105001', 4500.00, 3, '2026-01-06 11:05:00'),
(34, 20, 'IN', 'PO Receive', 'PO20260105001', 950.00, 3, '2026-01-06 11:10:00'),

-- PO20260103001 receive (Jan 4)
(18, 40, 'IN', 'PO Receive', 'PO20260103001', 5200.00, 2, '2026-01-04 15:00:00'),
(19, 25, 'IN', 'PO Receive', 'PO20260103001', 9800.00, 2, '2026-01-04 15:05:00'),

-- PO20260102001 receive (Jan 3)
(24, 15, 'IN', 'PO Receive', 'PO20260102001', 12000.00, 1, '2026-01-03 09:30:00'),
(25, 12, 'IN', 'PO Receive', 'PO20260102001', 8500.00, 1, '2026-01-03 09:35:00'),

-- PO20260101001 receive (Jan 2)
(1, 20, 'IN', 'PO Receive', 'PO20260101001', 15200.00, 2, '2026-01-02 14:00:00'),
(8, 8, 'IN', 'PO Receive', 'PO20260101001', 44000.00, 2, '2026-01-02 14:10:00'),

-- PO20251228001 receive (Dec 29)
(28, 25, 'IN', 'PO Receive', 'PO20251228001', 7500.00, 1, '2025-12-29 16:00:00'),
(29, 20, 'IN', 'PO Receive', 'PO20251228001', 5800.00, 1, '2025-12-29 16:05:00'),

-- PO20251220001 receive (Dec 22)
(35, 50, 'IN', 'PO Receive', 'PO20251220001', 550.00, 2, '2025-12-22 10:00:00'),
(36, 30, 'IN', 'PO Receive', 'PO20251220001', 850.00, 2, '2025-12-22 10:05:00'),
(37, 20, 'IN', 'PO Receive', 'PO20251220001', 1200.00, 2, '2025-12-22 10:10:00');

-- Add more serial numbers for GPU partial receive
SET @last_movement_8 = (SELECT id FROM stock_movements WHERE item_id = 8 AND reference = 'PO20260107001' AND created_at = '2026-01-08 14:00:00');
INSERT INTO serials (item_id, serial_no, status, last_movement_id, created_at) VALUES
(8, 'RTX4080-SN-08001', 'IN_STOCK', @last_movement_8, '2026-01-08 14:00:00'),
(8, 'RTX4080-SN-08002', 'IN_STOCK', @last_movement_8, '2026-01-08 14:00:00'),
(8, 'RTX4080-SN-08003', 'IN_STOCK', @last_movement_8, '2026-01-08 14:00:00'),
(8, 'RTX4080-SN-08004', 'IN_STOCK', @last_movement_8, '2026-01-08 14:00:00'),
(8, 'RTX4080-SN-08005', 'IN_STOCK', @last_movement_8, '2026-01-08 14:00:00');

SET @last_movement_10 = (SELECT id FROM stock_movements WHERE item_id = 10 AND reference = 'PO20260107001');
INSERT INTO serials (item_id, serial_no, status, last_movement_id, created_at) VALUES
(10, 'RTX4060TI-SN-08001', 'IN_STOCK', @last_movement_10, '2026-01-08 14:05:00'),
(10, 'RTX4060TI-SN-08002', 'IN_STOCK', @last_movement_10, '2026-01-08 14:05:00'),
(10, 'RTX4060TI-SN-08003', 'IN_STOCK', @last_movement_10, '2026-01-08 14:05:00'),
(10, 'RTX4060TI-SN-08004', 'IN_STOCK', @last_movement_10, '2026-01-08 14:05:00');

-- Sales Orders with various statuses
INSERT INTO sales_orders (so_number, customer_name, status, dispatched_at, notes, created_by, created_at) VALUES
-- Today's orders
('SO20260108001', 'TechHub Solutions Inc.', 'DISPATCHED', '2026-01-08 10:30:00', 'Bulk order for office setup', 2, '2026-01-08 09:00:00'),
('SO20260108002', 'GamerZone PH', 'DISPATCHED', '2026-01-08 13:15:00', 'Gaming PC components', 4, '2026-01-08 11:00:00'),
('SO20260108003', 'ByteCraft Systems', 'DRAFT', NULL, 'Quote pending approval', 3, '2026-01-08 14:30:00'),

-- Recent orders
('SO20260107001', 'Digital Dreams Co.', 'DISPATCHED', '2026-01-07 15:00:00', 'Workstation build', 2, '2026-01-07 10:00:00'),
('SO20260107002', 'PowerPlay Gaming Cafe', 'DISPATCHED', '2026-01-07 16:30:00', '5 gaming rigs upgrade', 4, '2026-01-07 12:00:00'),
('SO20260106001', 'SmartOffice Corp.', 'DISPATCHED', '2026-01-06 14:00:00', 'Office computer upgrades', 2, '2026-01-06 09:00:00'),
('SO20260106002', 'John Michael Cruz', 'RETURNED', '2026-01-06 11:00:00', 'Customer returned defective RAM', 3, '2026-01-06 10:00:00'),
('SO20260105001', 'Maria Teresa Santos', 'DISPATCHED', '2026-01-05 16:00:00', 'Personal gaming PC', 4, '2026-01-05 14:00:00'),

-- Older orders
('SO20260104001', 'CodeCraft Studios', 'DISPATCHED', '2026-01-04 15:00:00', 'Developer workstations', 2, '2026-01-04 10:00:00'),
('SO20260103001', 'EduTech Academy', 'DISPATCHED', '2026-01-03 14:00:00', 'Computer lab equipment', 2, '2026-01-03 09:00:00'),
('SO20260102001', 'Robert Chen', 'DISPATCHED', '2026-01-02 16:00:00', 'High-end gaming build', 4, '2026-01-02 13:00:00'),
('SO20260101001', 'TechStart Inc.', 'DISPATCHED', '2026-01-01 15:00:00', 'New year startup package', 2, '2025-12-31 10:00:00'),
('SO20251230001', 'Gaming Lounge Pro', 'DISPATCHED', '2025-12-30 14:00:00', 'Gaming cafe setup', 2, '2025-12-30 09:00:00'),
('SO20251228001', 'Sarah Lee', 'DISPATCHED', '2025-12-28 16:00:00', 'Christmas gift PC build', 4, '2025-12-28 14:00:00'),
('SO20251226001', 'Office Hub PH', 'CANCELLED', NULL, 'Customer cancelled order', 2, '2025-12-26 10:00:00');

-- Get SO IDs
SET @so1 = (SELECT id FROM sales_orders WHERE so_number = 'SO20260108001');
SET @so2 = (SELECT id FROM sales_orders WHERE so_number = 'SO20260108002');
SET @so3 = (SELECT id FROM sales_orders WHERE so_number = 'SO20260108003');
SET @so4 = (SELECT id FROM sales_orders WHERE so_number = 'SO20260107001');
SET @so5 = (SELECT id FROM sales_orders WHERE so_number = 'SO20260107002');
SET @so6 = (SELECT id FROM sales_orders WHERE so_number = 'SO20260106001');
SET @so7 = (SELECT id FROM sales_orders WHERE so_number = 'SO20260106002');
SET @so8 = (SELECT id FROM sales_orders WHERE so_number = 'SO20260105001');
SET @so9 = (SELECT id FROM sales_orders WHERE so_number = 'SO20260104001');
SET @so10 = (SELECT id FROM sales_orders WHERE so_number = 'SO20260103001');
SET @so11 = (SELECT id FROM sales_orders WHERE so_number = 'SO20260102001');
SET @so12 = (SELECT id FROM sales_orders WHERE so_number = 'SO20260101001');
SET @so13 = (SELECT id FROM sales_orders WHERE so_number = 'SO20251230001');
SET @so14 = (SELECT id FROM sales_orders WHERE so_number = 'SO20251228001');

-- Sales order line items
INSERT INTO sales_order_items (sales_order_id, item_id, qty, unit_price) VALUES
-- SO20260108001 - Office setup
(@so1, 2, 10, 18500.00),   -- Intel Core i7-13700K
(@so1, 13, 20, 4200.00),   -- Corsair Vengeance 16GB
(@so1, 18, 10, 5800.00),   -- Samsung 980 Pro 1TB
(@so1, 24, 10, 13500.00),  -- ASUS ROG Strix Z790
(@so1, 35, 10, 650.00),    -- Samsung 27" Monitor

-- SO20260108002 - Gaming components
(@so2, 1, 2, 18500.00),    -- Intel Core i9-13900K
(@so2, 9, 2, 58000.00),    -- RTX 4090
(@so2, 14, 4, 8200.00),    -- G.Skill Trident Z5 32GB
(@so2, 19, 2, 11500.00),   -- WD Black SN850X 2TB
(@so2, 36, 2, 1050.00),    -- LG 32" Gaming

-- SO20260108003 - Draft quote
(@so3, 3, 5, 24500.00),    -- AMD Ryzen 9 7950X
(@so3, 14, 10, 8200.00),   -- G.Skill Trident Z5 32GB
(@so3, 18, 5, 5800.00),    -- Samsung 980 Pro 1TB

-- SO20260107001 - Workstation
(@so4, 2, 3, 18500.00),    -- Intel Core i7-13700K
(@so4, 14, 6, 8200.00),    -- G.Skill Trident Z5 32GB
(@so4, 18, 3, 5800.00),    -- Samsung 980 Pro 1TB
(@so4, 24, 3, 13500.00),   -- ASUS ROG Strix Z790

-- SO20260107002 - Gaming cafe
(@so5, 2, 5, 18500.00),    -- Intel Core i7-13700K
(@so5, 10, 5, 28500.00),   -- RTX 4060 Ti
(@so5, 13, 10, 4200.00),   -- Corsair Vengeance 16GB
(@so5, 18, 5, 5800.00),    -- Samsung 980 Pro 1TB
(@so5, 36, 5, 1050.00),    -- LG 32" Gaming

-- SO20260106001 - Office upgrades
(@so6, 13, 15, 4200.00),   -- RAM
(@so6, 18, 10, 5800.00),   -- SSD
(@so6, 35, 10, 650.00),    -- Monitors

-- SO20260106002 - Returned order
(@so7, 13, 2, 4200.00),    -- Corsair Vengeance (returned)

-- SO20260105001 - Gaming PC
(@so8, 1, 1, 18500.00),    -- Intel Core i9-13900K
(@so8, 8, 1, 52000.00),    -- RTX 4080
(@so8, 14, 2, 8200.00),    -- G.Skill Trident Z5 32GB
(@so8, 19, 1, 11500.00),   -- WD Black SN850X 2TB
(@so8, 36, 1, 1050.00),    -- LG 32" Gaming

-- SO20260104001 - Developer workstations
(@so9, 3, 4, 24500.00),    -- AMD Ryzen 9 7950X
(@so9, 14, 8, 8200.00),    -- G.Skill Trident Z5 32GB
(@so9, 19, 4, 11500.00),   -- WD Black SN850X 2TB
(@so9, 25, 4, 9500.00),    -- MSI MAG B650

-- SO20260103001 - Computer lab
(@so10, 5, 20, 8500.00),   -- Intel Core i5-13400F
(@so10, 13, 40, 4200.00),  -- Corsair Vengeance 16GB
(@so10, 17, 20, 2800.00),  -- Crucial P3 500GB
(@so10, 35, 20, 650.00),   -- Samsung 27" Monitor

-- SO20260102001 - High-end gaming
(@so11, 1, 1, 18500.00),   -- Intel Core i9-13900K
(@so11, 9, 1, 58000.00),   -- RTX 4090
(@so11, 14, 2, 8200.00),   -- G.Skill Trident Z5 32GB
(@so11, 19, 2, 11500.00),  -- WD Black SN850X 2TB
(@so11, 37, 1, 1450.00),   -- Dell UltraSharp

-- SO20260101001 - Startup package
(@so12, 2, 8, 18500.00),   -- Intel Core i7-13700K
(@so12, 13, 16, 4200.00),  -- Corsair Vengeance 16GB
(@so12, 18, 8, 5800.00),   -- Samsung 980 Pro 1TB
(@so12, 35, 8, 650.00),    -- Samsung 27" Monitor

-- SO20251230001 - Gaming cafe
(@so13, 5, 10, 8500.00),   -- Intel Core i5-13400F
(@so13, 11, 10, 18500.00), -- RTX 4060
(@so13, 13, 20, 4200.00),  -- Corsair Vengeance 16GB
(@so13, 18, 10, 5800.00),  -- Samsung 980 Pro 1TB
(@so13, 36, 10, 1050.00),  -- LG 32" Gaming

-- SO20251228001 - Christmas build
(@so14, 2, 1, 18500.00),   -- Intel Core i7-13700K
(@so14, 10, 1, 28500.00),  -- RTX 4060 Ti
(@so14, 13, 2, 4200.00),   -- Corsair Vengeance 16GB
(@so14, 18, 1, 5800.00),   -- Samsung 980 Pro 1TB
(@so14, 36, 1, 1050.00);   -- LG 32" Gaming

-- Stock OUT movements for dispatched sales orders
INSERT INTO stock_movements (item_id, qty, type, reason, reference, unit_cost, performed_by, created_at) VALUES
-- SO20260108001 dispatch
(2, 10, 'OUT', 'SO Dispatch', 'SO20260108001', NULL, 2, '2026-01-08 10:30:00'),
(13, 20, 'OUT', 'SO Dispatch', 'SO20260108001', NULL, 2, '2026-01-08 10:35:00'),
(18, 10, 'OUT', 'SO Dispatch', 'SO20260108001', NULL, 2, '2026-01-08 10:40:00'),
(24, 10, 'OUT', 'SO Dispatch', 'SO20260108001', NULL, 2, '2026-01-08 10:45:00'),
(35, 10, 'OUT', 'SO Dispatch', 'SO20260108001', NULL, 2, '2026-01-08 10:50:00'),

-- SO20260108002 dispatch
(1, 2, 'OUT', 'SO Dispatch', 'SO20260108002', NULL, 4, '2026-01-08 13:15:00'),
(9, 2, 'OUT', 'SO Dispatch', 'SO20260108002', NULL, 4, '2026-01-08 13:20:00'),
(14, 4, 'OUT', 'SO Dispatch', 'SO20260108002', NULL, 4, '2026-01-08 13:25:00'),
(19, 2, 'OUT', 'SO Dispatch', 'SO20260108002', NULL, 4, '2026-01-08 13:30:00'),
(36, 2, 'OUT', 'SO Dispatch', 'SO20260108002', NULL, 4, '2026-01-08 13:35:00'),

-- SO20260107001 dispatch
(2, 3, 'OUT', 'SO Dispatch', 'SO20260107001', NULL, 2, '2026-01-07 15:00:00'),
(14, 6, 'OUT', 'SO Dispatch', 'SO20260107001', NULL, 2, '2026-01-07 15:05:00'),
(18, 3, 'OUT', 'SO Dispatch', 'SO20260107001', NULL, 2, '2026-01-07 15:10:00'),
(24, 3, 'OUT', 'SO Dispatch', 'SO20260107001', NULL, 2, '2026-01-07 15:15:00'),

-- SO20260107002 dispatch
(2, 5, 'OUT', 'SO Dispatch', 'SO20260107002', NULL, 4, '2026-01-07 16:30:00'),
(10, 5, 'OUT', 'SO Dispatch', 'SO20260107002', NULL, 4, '2026-01-07 16:35:00'),
(13, 10, 'OUT', 'SO Dispatch', 'SO20260107002', NULL, 4, '2026-01-07 16:40:00'),
(18, 5, 'OUT', 'SO Dispatch', 'SO20260107002', NULL, 4, '2026-01-07 16:45:00'),
(36, 5, 'OUT', 'SO Dispatch', 'SO20260107002', NULL, 4, '2026-01-07 16:50:00'),

-- SO20260106001 dispatch
(13, 15, 'OUT', 'SO Dispatch', 'SO20260106001', NULL, 2, '2026-01-06 14:00:00'),
(18, 10, 'OUT', 'SO Dispatch', 'SO20260106001', NULL, 2, '2026-01-06 14:05:00'),
(35, 10, 'OUT', 'SO Dispatch', 'SO20260106001', NULL, 2, '2026-01-06 14:10:00'),

-- SO20260106002 dispatch and return
(13, 2, 'OUT', 'SO Dispatch', 'SO20260106002', NULL, 3, '2026-01-06 11:00:00'),
(13, 2, 'IN', 'SO Return', 'SO20260106002', NULL, 3, '2026-01-07 09:00:00'),

-- SO20260105001 dispatch
(1, 1, 'OUT', 'SO Dispatch', 'SO20260105001', NULL, 4, '2026-01-05 16:00:00'),
(8, 1, 'OUT', 'SO Dispatch', 'SO20260105001', NULL, 4, '2026-01-05 16:05:00'),
(14, 2, 'OUT', 'SO Dispatch', 'SO20260105001', NULL, 4, '2026-01-05 16:10:00'),
(19, 1, 'OUT', 'SO Dispatch', 'SO20260105001', NULL, 4, '2026-01-05 16:15:00'),
(36, 1, 'OUT', 'SO Dispatch', 'SO20260105001', NULL, 4, '2026-01-05 16:20:00'),

-- Older dispatched orders (continuing pattern...)
(3, 4, 'OUT', 'SO Dispatch', 'SO20260104001', NULL, 2, '2026-01-04 15:00:00'),
(14, 8, 'OUT', 'SO Dispatch', 'SO20260104001', NULL, 2, '2026-01-04 15:05:00'),
(19, 4, 'OUT', 'SO Dispatch', 'SO20260104001', NULL, 2, '2026-01-04 15:10:00'),
(25, 4, 'OUT', 'SO Dispatch', 'SO20260104001', NULL, 2, '2026-01-04 15:15:00'),

(5, 20, 'OUT', 'SO Dispatch', 'SO20260103001', NULL, 2, '2026-01-03 14:00:00'),
(13, 40, 'OUT', 'SO Dispatch', 'SO20260103001', NULL, 2, '2026-01-03 14:05:00'),
(17, 20, 'OUT', 'SO Dispatch', 'SO20260103001', NULL, 2, '2026-01-03 14:10:00'),
(35, 20, 'OUT', 'SO Dispatch', 'SO20260103001', NULL, 2, '2026-01-03 14:15:00'),

(1, 1, 'OUT', 'SO Dispatch', 'SO20260102001', NULL, 4, '2026-01-02 16:00:00'),
(9, 1, 'OUT', 'SO Dispatch', 'SO20260102001', NULL, 4, '2026-01-02 16:05:00'),
(14, 2, 'OUT', 'SO Dispatch', 'SO20260102001', NULL, 4, '2026-01-02 16:10:00'),
(19, 2, 'OUT', 'SO Dispatch', 'SO20260102001', NULL, 4, '2026-01-02 16:15:00'),
(37, 1, 'OUT', 'SO Dispatch', 'SO20260102001', NULL, 4, '2026-01-02 16:20:00'),

(2, 8, 'OUT', 'SO Dispatch', 'SO20260101001', NULL, 2, '2026-01-01 15:00:00'),
(13, 16, 'OUT', 'SO Dispatch', 'SO20260101001', NULL, 2, '2026-01-01 15:05:00'),
(18, 8, 'OUT', 'SO Dispatch', 'SO20260101001', NULL, 2, '2026-01-01 15:10:00'),
(35, 8, 'OUT', 'SO Dispatch', 'SO20260101001', NULL, 2, '2026-01-01 15:15:00'),

(5, 10, 'OUT', 'SO Dispatch', 'SO20251230001', NULL, 2, '2025-12-30 14:00:00'),
(11, 10, 'OUT', 'SO Dispatch', 'SO20251230001', NULL, 2, '2025-12-30 14:05:00'),
(13, 20, 'OUT', 'SO Dispatch', 'SO20251230001', NULL, 2, '2025-12-30 14:10:00'),
(18, 10, 'OUT', 'SO Dispatch', 'SO20251230001', NULL, 2, '2025-12-30 14:15:00'),
(36, 10, 'OUT', 'SO Dispatch', 'SO20251230001', NULL, 2, '2025-12-30 14:20:00'),

(2, 1, 'OUT', 'SO Dispatch', 'SO20251228001', NULL, 4, '2025-12-28 16:00:00'),
(10, 1, 'OUT', 'SO Dispatch', 'SO20251228001', NULL, 4, '2025-12-28 16:05:00'),
(13, 2, 'OUT', 'SO Dispatch', 'SO20251228001', NULL, 4, '2025-12-28 16:10:00'),
(18, 1, 'OUT', 'SO Dispatch', 'SO20251228001', NULL, 4, '2025-12-28 16:15:00'),
(36, 1, 'OUT', 'SO Dispatch', 'SO20251228001', NULL, 4, '2025-12-28 16:20:00');

-- Serial numbers for dispatched GPUs (mark as SOLD)
SET @mv_so2_rtx4090 = (SELECT id FROM stock_movements WHERE item_id = 9 AND reference = 'SO20260108002' LIMIT 1);
UPDATE serials SET status = 'SOLD', last_movement_id = @mv_so2_rtx4090 WHERE serial_no IN ('RTX4090-SN-001', 'RTX4090-SN-002');

SET @mv_so8_rtx4080 = (SELECT id FROM stock_movements WHERE item_id = 8 AND reference = 'SO20260105001' LIMIT 1);
UPDATE serials SET status = 'SOLD', last_movement_id = @mv_so8_rtx4080 WHERE serial_no = 'RTX4080-SN-001';

SET @mv_so11_rtx4090 = (SELECT id FROM stock_movements WHERE item_id = 9 AND reference = 'SO20260102001' LIMIT 1);
UPDATE serials SET status = 'SOLD', last_movement_id = @mv_so11_rtx4090 WHERE serial_no = 'RTX4090-SN-003';

-- Additional stock adjustments (inventory counts, damages, etc.)
INSERT INTO stock_movements (item_id, qty, type, reason, reference, unit_cost, performed_by, created_at) VALUES
-- Inventory adjustments
(32, -3, 'ADJUST', 'Damaged during shipping', 'ADJ-20260107-001', NULL, 3, '2026-01-07 17:00:00'),
(34, 2, 'ADJUST', 'Found in warehouse recount', 'ADJ-20260106-001', NULL, 2, '2026-01-06 18:00:00'),
(33, -1, 'ADJUST', 'Display unit damaged', 'ADJ-20260105-001', NULL, 3, '2026-01-05 17:30:00'),
(35, -2, 'ADJUST', 'Dead pixels discovered', 'ADJ-20260104-001', NULL, 2, '2026-01-04 16:00:00'),
(17, 5, 'ADJUST', 'Inventory recount correction', 'ADJ-20260103-001', NULL, 2, '2026-01-03 18:00:00'),
(21, -1, 'ADJUST', 'Customer demo unit', 'ADJ-20260102-001', NULL, 3, '2026-01-02 17:00:00'),
(23, 3, 'ADJUST', 'Returns from supplier', 'ADJ-20260101-001', NULL, 2, '2026-01-01 16:00:00');

-- Update item costs based on recent purchases (simulate price changes)
UPDATE items SET cost = 15500.00, price = 18500.00 WHERE id = 1;  -- Intel i9 price adjustment
UPDATE items SET cost = 45000.00, price = 52000.00 WHERE id = 8;  -- RTX 4080 price drop
UPDATE items SET cost = 3800.00, price = 4200.00 WHERE id = 13;   -- RAM price update

COMMIT;
