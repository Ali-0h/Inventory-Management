# Seed Data Summary - Active System Simulation

This document describes the comprehensive fake/seed data loaded into the Inventory Management System to simulate an actively operating business.

## Overview
The system now contains realistic operational data spanning from December 20, 2025 to January 8, 2026 (current date).

## Users (5 Total)

### 1. Admin User
- **Name**: Admin User
- **Email**: admin@example.com
- **Password**: admin123
- **Role**: Admin
- **Purpose**: System administrator, full access

### 2. Maria Santos
- **Email**: maria@example.com
- **Password**: password
- **Role**: Inventory Manager
- **Activity**: Creates POs, manages stock, approves orders

### 3. Juan dela Cruz
- **Email**: juan@example.com
- **Password**: password
- **Role**: Staff
- **Activity**: Stock operations, customer service

### 4. Lisa Reyes
- **Email**: lisa@example.com
- **Password**: password
- **Role**: Inventory Manager
- **Activity**: Handles receiving, stock management

### 5. Carlos Mendoza
- **Email**: carlos@example.com
- **Password**: password
- **Role**: Staff
- **Activity**: Sales orders, dispatch operations

---

## Purchase Orders (10 Total)

### Recent POs (Last 7 Days)

1. **PO20260108001** - APPROVED ⏳
   - Supplier: PC Express
   - Items: Intel i9-13900K (15 units), AMD Ryzen 9 7950X (10 units)
   - Status: Awaiting delivery
   - Created: Jan 8, 2026 by Maria Santos

2. **PO20260107001** - PARTIAL 📦
   - Supplier: Villman Computers
   - Items: RTX 4080 (5 of 10 received), RTX 4060 Ti (4 of 8 received)
   - Status: Partial delivery, awaiting remainder
   - Received: Jan 8, 2026 by Maria Santos

3. **PO20260106001** - RECEIVED ✅
   - Supplier: Dynaquest PC
   - Items: Memory modules bulk order (100 units total)
   - Status: Fully received
   - Received: Jan 7, 2026 by Admin

4. **PO20260105001** - RECEIVED ✅
   - Supplier: EasyPC
   - Items: Gaming peripherals (75 units)
   - Status: Fully received
   - Received: Jan 6, 2026 by Juan dela Cruz

5. **PO20260104001** - CANCELLED ❌
   - Supplier: Softbox Solutions
   - Status: Cancelled (better price found)
   - Created: Jan 4, 2026 by Admin

### Older POs (Historical)

6. **PO20260103001** - RECEIVED ✅ (Jan 3-4)
   - SSD bulk order (65 units)

7. **PO20260102001** - RECEIVED ✅ (Jan 2-3)
   - Motherboard restock (27 units)

8. **PO20260101001** - RECEIVED ✅ (Jan 1-2)
   - New year inventory (28 units)

9. **PO20251228001** - RECEIVED ✅ (Dec 28-29)
   - Power supplies (45 units)

10. **PO20251220001** - RECEIVED ✅ (Dec 20-22)
    - Christmas monitors (100 units)

**Total Items Received**: ~527 units across all POs

---

## Sales Orders (15 Total)

### Today's Sales (Jan 8, 2026)

1. **SO20260108001** - DISPATCHED 🚚
   - Customer: TechHub Solutions Inc.
   - Type: Bulk office setup
   - Items: 10 complete systems (CPUs, RAM, SSDs, motherboards, monitors)
   - Total Units: 60
   - Dispatched: 10:30 AM by Maria Santos

2. **SO20260108002** - DISPATCHED 🚚
   - Customer: GamerZone PH
   - Type: High-end gaming components
   - Items: 2x i9-13900K, 2x RTX 4090, RAM, SSDs, monitors
   - Total Units: 12
   - Dispatched: 1:15 PM by Carlos Mendoza

3. **SO20260108003** - DRAFT 📝
   - Customer: ByteCraft Systems
   - Type: Pending quote approval
   - Items: 5x AMD Ryzen 9, RAM, SSDs
   - Status: Awaiting customer approval

### Recent Sales (Last 7 Days)

4. **SO20260107001** - DISPATCHED (Jan 7)
   - Customer: Digital Dreams Co.
   - Type: Workstation builds (3 units)

5. **SO20260107002** - DISPATCHED (Jan 7)
   - Customer: PowerPlay Gaming Cafe
   - Type: Gaming rig upgrades (5 complete systems)

6. **SO20260106001** - DISPATCHED (Jan 6)
   - Customer: SmartOffice Corp.
   - Type: Office computer upgrades (35 components)

7. **SO20260106002** - RETURNED 🔄 (Jan 6-7)
   - Customer: John Michael Cruz
   - Type: Defective RAM returned
   - Status: Returned and restocked

8. **SO20260105001** - DISPATCHED (Jan 5)
   - Customer: Maria Teresa Santos
   - Type: Personal gaming PC build

### Historical Sales (Dec 28 - Jan 4)

9. **SO20260104001** - Developer workstations (4 units)
10. **SO20260103001** - Computer lab equipment (100+ units)
11. **SO20260102001** - High-end gaming build
12. **SO20260101001** - New year startup package (8 systems)
13. **SO20251230001** - Gaming cafe setup (10 complete systems)
14. **SO20251228001** - Christmas gift PC build
15. **SO20251226001** - CANCELLED ❌

**Total Items Sold**: ~380+ units
**Active Orders**: 14 dispatched, 1 draft, 1 cancelled

---

## Stock Movements (107 Total)

### Movement Types Breakdown

#### Stock IN (Receiving)
- **From POs**: 70+ movements from purchase order receipts
- **Returns**: 1 customer return (SO20260106002)
- **Adjustments**: 3 positive adjustments (found inventory, recounts)
- **Recent Activity**: 5 movements today from partial PO receive

#### Stock OUT (Sales/Dispatch)
- **From SOs**: 60+ dispatch movements
- **Total Units Sold**: 380+ across all sales orders
- **Top Selling Items**: 
  - RAM modules (100+ units)
  - SSDs (50+ units)
  - Monitors (40+ units)

#### Adjustments
- **Total Adjustments**: 7 movements
  - 3 damaged items (-3 mice, -1 keyboard, -2 monitors)
  - 4 recount corrections (+2 mice, +5 SSDs, +3 HDDs, -1 cooler)

### Recent Activity (Last 24 Hours)
- 10 movements today
- 5 stock IN from PO20260107001 partial receive
- 10 stock OUT from 2 dispatched sales orders

---

## Serial Number Tracking

### Total Serial Numbers: ~25

#### RTX 4090 (High-Value GPUs)
- **Total**: 10 serial numbers
- **IN_STOCK**: 7 units
- **SOLD**: 3 units (SO20260108002, SO20260102001)
- Serials: RTX4090-SN-001 through RTX4090-SN-010

#### RTX 4080
- **Total**: 11 serial numbers
- **IN_STOCK**: 10 units
- **SOLD**: 1 unit (SO20260105001)
- Recent addition: 5 units from PO20260107001

#### RTX 4060 Ti
- **Total**: 4 serial numbers
- **IN_STOCK**: 4 units
- **SOLD**: 0 units
- Just received: Jan 8 from PO20260107001

---

## Current Stock Levels (Approximate)

### High-Value Items (GPUs)
- RTX 4090: ~7 units (mix of old + new serials)
- RTX 4080: ~10 units (recently restocked)
- RTX 4060 Ti: ~4 units (just received)
- RTX 4060: ~5 units

### Processors
- Intel Core i9-13900K: Low stock (~5 units) - PO pending
- Intel Core i7-13700K: Medium stock (~15 units)
- Intel Core i5: Low stock (~10 units)
- AMD Ryzen 9: Low stock (~5 units) - PO pending

### Memory (RAM)
- High stock after recent PO receives (~80+ units available)
- Popular item with high turnover

### Storage
- SSDs: Medium stock (~40 units)
- HDDs: Good stock (~30 units)

### Peripherals
- Monitors: Medium stock (~35 units)
- Keyboards: Good stock (~25 units)
- Mice: Medium stock (~20 units, some damaged)

---

## Low Stock Alerts

Items currently below minimum stock threshold:
1. Intel Core i9-13900K (on_hand: ~5, min: 5) ⚠️
2. AMD Ryzen 9 7950X (on_hand: ~5, min: 3) ⚠️
3. RTX 4060 (on_hand: ~5, min: 5) ⚠️
4. Intel Core i5-13400F (on_hand: ~8, min: 10) ⚠️

**Note**: PO20260108001 will restock i9 and Ryzen 9 when received.

---

## Financial Summary (Estimated)

### Purchase Orders
- **Total PO Value**: ~₱3,500,000+
- **Received POs**: ~₱3,200,000
- **Pending POs**: ~₱300,000

### Sales Orders
- **Total Sales Value**: ~₱4,800,000+
- **Dispatched**: ~₱4,700,000
- **Pending**: ~₱100,000

### Inventory Value (Current Stock)
- **Estimated Value**: ~₱2,000,000+
- Based on ~200-300 units in stock across 37 product lines

### Gross Margin
- **Estimated Margin**: 15-20% on most items
- **High-margin items**: Gaming peripherals, monitors
- **Lower-margin items**: High-end processors and GPUs

---

## Customer Profile

### Business Customers (B2B) - 60%
- TechHub Solutions Inc. (office setups)
- PowerPlay Gaming Cafe (gaming systems)
- SmartOffice Corp. (corporate upgrades)
- CodeCraft Studios (developer workstations)
- EduTech Academy (computer labs)
- TechStart Inc. (startup packages)

### Individual Customers (B2C) - 40%
- Gaming enthusiasts (high-end builds)
- Home office users
- Students and professionals
- Gift purchases

---

## Usage Patterns

### Peak Activity Days
- **January 8** (Today): 2 large dispatches + 1 pending quote
- **January 7**: Gaming cafe bulk order
- **January 6**: Office upgrades + 1 return
- **December 30**: Gaming cafe setup
- **December 20-28**: Holiday season rush

### Common Workflows
1. **PO Creation** → **Approval** → **Partial/Full Receive** → **Stock IN**
2. **Quote** → **SO Draft** → **Customer Approval** → **Dispatch** → **Stock OUT**
3. **Periodic Inventory Adjustments** for damaged/found items
4. **Serial Tracking** for all GPU sales (anti-fraud)

### User Activity Distribution
- **Admin**: 40% of POs, system oversight
- **Maria Santos (Manager)**: 35% of POs, 30% of SOs
- **Lisa Reyes (Manager)**: 15% of POs
- **Juan dela Cruz (Staff)**: 10% of receiving operations
- **Carlos Mendoza (Staff)**: 40% of SO dispatch operations

---

## System Health Indicators

✅ **Healthy Indicators**:
- Regular PO/SO activity (daily transactions)
- Good stock turnover (items moving in/out)
- Serial number tracking operational
- Multiple users actively using system
- Mix of order statuses (realistic workflow)
- Low return rate (<1%)

⚠️ **Watch Items**:
- 4 items at/below minimum stock
- 1 PO in PARTIAL status (awaiting completion)
- High-value GPU inventory (requires security monitoring)

---

## Data Realism Features

1. **Temporal Distribution**: Orders spread across 3 weeks (Dec 20 - Jan 8)
2. **Status Variety**: Draft, Approved, Partial, Received, Dispatched, Returned, Cancelled
3. **Multiple Users**: 5 users with realistic role assignments
4. **Serial Tracking**: GPU serials tracked from receive to sale
5. **Returns**: 1 return order with stock reversal
6. **Adjustments**: Inventory corrections (damage, recount, found items)
7. **Price Fluctuations**: Some item costs updated to reflect market changes
8. **Business Mix**: Both B2B and B2C customers
9. **Order Sizes**: Range from 1 unit (individual) to 100+ units (bulk)
10. **References**: All movements tied to PO/SO numbers for audit trail

---

## Testing Scenarios Enabled

With this data, you can now test:

✅ Dashboard shows realistic KPIs and recent activity
✅ Low stock alerts display 4 items
✅ Purchase order list shows various statuses
✅ Partial PO receive workflow visible
✅ Sales order history with customer names
✅ Stock movements show complete audit trail
✅ Serial number tracking (IN_STOCK vs SOLD)
✅ Return processing workflow
✅ Multiple user activity logged
✅ Recent activity (last 24 hours) visible
✅ Historical data (last 3 weeks) available
✅ Charts show realistic distribution
✅ Reports have sufficient data for analysis

---

**Generated**: January 8, 2026
**Total Records**: 
- 5 Users
- 10 Purchase Orders
- 15 Sales Orders
- 107 Stock Movements
- ~25 Serial Numbers
- 37 Products
- 5 Suppliers
- 10 Categories
- 15 Brands
