-- Quick fix for negative stock levels
-- Add stock IN for items that went negative
USE `ims`;

INSERT INTO stock_movements (item_id, qty, type, reason, reference, unit_cost, performed_by, created_at) VALUES
-- Fix item 13 - Corsair Vengeance 16GB DDR4 (was showing -41)
(13, 100, 'IN', 'Emergency restock', 'PO-EMERGENCY-001', 3800.00, 2, '2025-12-25 10:00:00'),

-- Fix item 5 - AMD Ryzen 7 7800X3D (was showing -18)
(5, 30, 'IN', 'Year-end restock', 'PO-EMERGENCY-002', 20000.00, 2, '2025-12-26 10:00:00'),

-- Fix item 2 - Intel Core i7-14700K (was showing -15)
(2, 50, 'IN', 'Year-end restock', 'PO-EMERGENCY-003', 18000.00, 1, '2025-12-26 11:00:00'),

-- Fix item 19 - WD Black SN850X 2TB (was showing -8)
(19, 30, 'IN', 'SSD restock', 'PO-EMERGENCY-004', 9500.00, 2, '2025-12-27 10:00:00'),

-- Fix item 26 - ASUS TUF X670E (was showing -3)
(26, 15, 'IN', 'Motherboard restock', 'PO-EMERGENCY-005', 14000.00, 1, '2025-12-27 11:00:00'),

-- Fix item 27 - Gigabyte B650 (was showing -2)
(27, 12, 'IN', 'Motherboard restock', 'PO-EMERGENCY-006', 10500.00, 1, '2025-12-27 12:00:00'),

-- Add some buffer stock for other popular items
(1, 20, 'IN', 'Intel i9 restock', 'PO-EMERGENCY-007', 15500.00, 2, '2025-12-28 10:00:00'),
(18, 40, 'IN', 'Samsung SSD restock', 'PO-EMERGENCY-008', 5000.00, 1, '2025-12-29 10:00:00'),
(35, 30, 'IN', 'Monitor restock', 'PO-EMERGENCY-009', 550.00, 2, '2025-12-29 11:00:00'),
(36, 25, 'IN', 'Gaming monitor restock', 'PO-EMERGENCY-010', 850.00, 2, '2025-12-29 12:00:00');

COMMIT;
