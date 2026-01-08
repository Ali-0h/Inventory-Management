# Inventory Management System - Testing Guide

## Prerequisites
1. XAMPP Apache and MySQL services running
2. Database `ims` created and seeded with test data
3. Admin user created: `admin@example.com` / `admin123`

## Testing URL
Frontend: http://localhost/Inventory-system/frontend/login.html

---

## 1. Authentication Testing

### Login
1. Navigate to login page
2. Enter credentials: `admin@example.com` / `admin123`
3. Click "Login"
4. **Expected**: Redirect to dashboard with user name displayed in header

### Session Persistence
1. After logging in, refresh the page
2. **Expected**: User remains logged in (JWT cookie persists)

---

## 2. Dashboard Testing

### KPI Cards
1. Login and view dashboard
2. **Expected**: See 4 KPI cards showing:
   - Total Items count
   - Low Stock Alerts count
   - Total On Hand quantity
   - Today's Movements count

### Charts
1. Check the two charts on dashboard:
   - **Stock by Category** (Doughnut chart)
   - **Top 5 Items by Value** (Horizontal bar chart)
2. **Expected**: Charts display with data from seeded inventory

### Low Stock Table
1. Scroll to bottom of dashboard
2. **Expected**: Table showing items where on_hand <= min_stock

---

## 3. Items Management Testing

### View Items List
1. Click "Items" in navigation
2. **Expected**: Table shows all items with SKU, Name, On Hand, Min Stock, Price

### Search Items
1. Type "Intel" in search box
2. **Expected**: Table filters to show only Intel items in real-time

### Create New Item
1. Fill in the form:
   - SKU: `TEST-001`
   - Name: `Test Product`
   - Brand: Select any brand
   - Category: Select any category
   - Cost: `100`
   - Price: `150`
   - Min Stock: `5`
   - Serial Tracked: Check if needed
2. Click "Create"
3. **Expected**: Success alert, form clears, item appears in table

### View Item Detail
1. Click any SKU link in the items table
2. **Expected**: Redirect to item detail page showing:
   - Item name in header
   - Five tabs: Overview, Movements, Serials, Suppliers, Edit

### Item Detail - Overview Tab
1. **Expected**: Shows SKU, Brand, Category, Cost, Price, On Hand, Min Stock, Serial Tracked, Description

### Item Detail - Movements Tab
1. Click "Movements" tab
2. **Expected**: Table shows all stock movements for this item with Date, Type, Qty, Reason, Reference

### Item Detail - Serials Tab
1. Click "Serials" tab (on serial-tracked item like GPU)
2. **Expected**: Table shows serial numbers with Serial, Status, Added date

### Item Detail - Suppliers Tab
1. Click "Suppliers" tab
2. **Expected**: Table shows suppliers linked to this item

### Item Detail - Edit Tab
1. Click "Edit" tab
2. Modify any field (e.g., change price to `200`)
3. Click "Update"
4. **Expected**: Success alert, page reloads with updated values

---

## 4. Categories & Brands Testing

### View Categories & Brands
1. Click "Categories" in navigation
2. **Expected**: Two-column layout with Categories (left) and Brands (right)

### Add Category
1. Enter category name: `New Category`
2. Enter description: `Test description`
3. Click "Add Category"
4. **Expected**: Success, category appears in table below

### Add Brand
1. Enter brand name: `New Brand`
2. Click "Add Brand"
3. **Expected**: Success, brand appears in table below

### Delete Category/Brand
1. Click "Delete" button on any category or brand
2. Confirm deletion
3. **Expected**: Item removed from list

---

## 5. Stock Operations Testing

### Stock IN
1. Click "Stock Ops" in navigation
2. In the "Stock IN" column:
   - Select an item
   - Quantity: `10`
   - Unit Cost: `50`
   - Reason: `Purchase`
   - Reference: `PO-12345`
3. If item is serial-tracked, enter serial numbers (one per line)
4. Click "Stock IN"
5. **Expected**: Success alert, recent movements table updates

### Stock OUT
1. In the "Stock OUT" column:
   - Select an item with stock
   - Quantity: `5`
   - Reason: `Sale`
   - Reference: `SO-12345`
2. Click "Stock OUT"
3. **Expected**: Success alert, recent movements table updates

### Stock ADJUST
1. In the "Stock ADJUST" column:
   - Select an item
   - Adjustment Qty: `-2` (or any +/- number)
   - Reason: `Damaged`
4. Click "Adjust"
5. **Expected**: Success alert, recent movements table updates

### Recent Movements Table
1. **Expected**: Shows last 50 movements with Date, Item, Qty, Type, Reason, Reference

---

## 6. Purchase Orders Testing

### View POs
1. Click "Purchase Orders" in navigation
2. **Expected**: Table shows existing POs with PO#, Supplier, Status, Ordered date

### Create Purchase Order
1. Select a supplier from dropdown
2. Click "+ Add Item" to add line items
3. For each line:
   - Select item
   - Enter qty (e.g., `5`)
   - Enter cost (e.g., `100`)
4. Add notes (optional)
5. Click "Create PO"
6. **Expected**: Success alert, PO appears in table with status "APPROVED"

### Receive Against PO
1. Click "Receive" button on an APPROVED or PARTIAL PO
2. Modal opens showing all PO items with:
   - Ordered quantity
   - Already received quantity
   - Remaining quantity
3. Adjust receive quantities if needed
4. Click "Receive"
5. **Expected**: 
   - Success alert
   - Modal closes
   - PO status updates to PARTIAL (if not fully received) or RECEIVED (if complete)
   - Stock movements created for received items

---

## 7. Sales Orders Testing

### View SOs
1. Click "Sales Orders" in navigation
2. **Expected**: Table shows sales orders with SO#, Customer, Status, Created date

### Create Sales Order
1. Enter customer name: `John Doe`
2. Click "+ Add Item"
3. For each line:
   - Select item (price auto-fills)
   - Enter qty (e.g., `2`)
   - Verify/adjust price
4. Add notes (optional)
5. Click "Create SO"
6. **Expected**: Success alert, SO appears in table with status "DRAFT"

### Dispatch Sales Order
1. Click "Dispatch" button on a DRAFT SO
2. Modal opens showing all SO items with qty and price
3. Click "Dispatch"
4. **Expected**:
   - Success alert
   - Modal closes
   - SO status updates to "DISPATCHED"
   - Stock OUT movements created for all items

---

## 8. Suppliers Testing

### View Suppliers
1. Click "Suppliers" in navigation
2. **Expected**: Table shows all suppliers with Name, Email, Phone

### Create Supplier
1. Fill in form:
   - Name: `New Supplier Inc.`
   - Email: `supplier@example.com`
   - Phone: `555-1234`
2. Click "Create"
3. **Expected**: Success, supplier appears in table

---

## 9. Integration Testing Scenarios

### Complete Purchase-to-Stock Flow
1. Create a Purchase Order for Item X, Qty 10
2. Receive the PO (full or partial)
3. Go to Item Detail page for Item X
4. Check Movements tab - verify IN movement exists
5. Check Overview tab - verify On Hand increased by 10

### Complete Sale-to-Dispatch Flow
1. Create a Sales Order for Item Y, Qty 5
2. Dispatch the SO
3. Go to Item Detail page for Item Y
4. Check Movements tab - verify OUT movement exists
5. Check Overview tab - verify On Hand decreased by 5

### Serial Number Tracking
1. Find a serial-tracked item (e.g., RTX 4090)
2. Stock IN with serials:
   ```
   SN001
   SN002
   SN003
   ```
3. Go to Item Detail > Serials tab
4. **Expected**: All 3 serials listed with status "IN_STOCK"
5. Create SO with this item, qty 1
6. Dispatch SO
7. Return to Serials tab
8. **Expected**: One serial changed to "SOLD" status

### Low Stock Alert
1. Find an item's current On Hand and Min Stock
2. Perform Stock OUT to bring On Hand below Min Stock
3. Go to Dashboard
4. **Expected**: Item appears in Low Stock Alerts table and count updates

---

## 10. Error Handling Testing

### Invalid Login
1. Enter wrong credentials
2. **Expected**: Error message displayed

### Missing Required Fields
1. Try to create item without SKU
2. **Expected**: Browser validation prevents submission

### Stock OUT More Than Available
1. Attempt to stock out more quantity than on hand
2. **Expected**: Error from backend (may show alert with error message)

### Duplicate SKU
1. Try to create item with existing SKU
2. **Expected**: Error message about duplicate

---

## 11. Navigation & UI Testing

### Cross-Page Navigation
1. Navigate through all pages using the navigation menu
2. **Expected**: Each page loads correctly, user name persists in header

### Responsive Layout
1. Resize browser window to mobile size (< 768px)
2. **Expected**: Tables become scrollable, forms stack vertically, navigation adapts

### Tab Switching (Item Detail)
1. Click through all 5 tabs on item detail page
2. **Expected**: Only active tab content shown, data loads on demand for Movements/Serials/Suppliers

---

## 12. Data Verification

### Database Check
1. Open phpMyAdmin: http://localhost/phpmyadmin
2. Select `ims` database
3. Check tables:
   - `items` - should have ~37 items from seed data
   - `stock_movements` - should accumulate movements as you test
   - `serials` - should have entries for serial-tracked items
   - `purchase_orders` and `purchase_order_items` - POs you created
   - `sales_orders` and `sales_order_items` - SOs you created

### Stock On Hand View
1. In phpMyAdmin, run query:
   ```sql
   SELECT * FROM view_stock_on_hand ORDER BY on_hand DESC;
   ```
2. **Expected**: Accurate stock levels reflecting all movements

### Low Stock View
1. In phpMyAdmin, run query:
   ```sql
   SELECT * FROM view_low_stock;
   ```
2. **Expected**: Items where on_hand <= min_stock

---

## Known Limitations
1. CSV Import/Export UI not yet implemented (API exists)
2. No user management UI (admin seeded via script)
3. Alerts are shown on dashboard only (no notifications)
4. No audit trail UI (data captured in database)

## Quick Test Checklist
- [ ] Login works
- [ ] Dashboard shows data and charts
- [ ] Can create/view/edit items
- [ ] Can create categories and brands
- [ ] Stock IN/OUT/ADJUST work
- [ ] Can create and receive purchase orders
- [ ] Can create and dispatch sales orders
- [ ] Item detail page shows all tabs
- [ ] Navigation works across all pages
- [ ] Serial tracking works for appropriate items
- [ ] Low stock alerts display correctly

## Browser Console Errors
If pages don't work, check browser console (F12) for JavaScript errors:
- Look for 404s (missing files)
- Look for API errors (red network requests)
- Check for JWT/auth issues

## API Testing (Optional)
Use browser DevTools Network tab or curl to verify API endpoints:
```bash
# Login (get JWT cookie)
curl -X POST http://localhost/Inventory-system/backend/public/auth/login \
  -H "Content-Type: application/json" \
  -d "{\"email\":\"admin@example.com\",\"password\":\"admin123\"}" \
  -c cookies.txt

# Get items (using cookie)
curl http://localhost/Inventory-system/backend/public/items -b cookies.txt
```

---

## Troubleshooting

### Pages show blank/white screen
- Check browser console for errors
- Verify Apache/MySQL are running
- Check API_BASE in frontend/js/api.js matches your setup

### "Not authenticated" errors
- Clear browser cookies
- Re-login
- Check JWT secret in backend/config/config.php

### Database errors
- Verify schema.sql was imported
- Check seed.sql was imported
- Verify admin user was seeded

### Stock movements not showing
- Check if stock_movements table has data
- Verify item_id matches in movements vs items
- Check Recent Movements section loads (may be CORS issue)

---

**Happy Testing! 🎉**
