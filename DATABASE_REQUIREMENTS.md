# Database Requirements - Icumbi Mobile App

## Overview

This document lists ALL database requirements for the Icumbi mobile app to function correctly.

---

## 🔧 Required Supabase RPC Functions

Your app requires **23 RPC (Remote Procedure Call) functions** to be created in Supabase. These functions bypass RLS (Row Level Security) recursion issues and provide optimized data aggregation.

### Properties Management (6 functions)

1. **`get_landlord_properties(p_landlord_id UUID)`**
   - Returns: All properties owned by a specific landlord
   - Used in: `properties-page.tsx`, `landlord-dashboard.tsx`
   - Required by: Landlords

2. **`get_manager_properties(p_manager_id UUID)`**
   - Returns: All properties assigned to a specific manager
   - Used in: `properties-page.tsx`, `landlord-dashboard.tsx`
   - Required by: Managers

3. **`get_property_rooms(p_property_id UUID)`**
   - Returns: All rooms in a specific property with tenant information
   - Used in: `properties-page.tsx`, `landlord-dashboard.tsx`
   - Required by: Landlords, Managers

4. **`get_admin_properties()`**
   - Returns: ALL properties in the platform
   - Used in: `admin-dashboard.tsx`
   - Required by: Admin

5. **`get_public_properties(p_search_query TEXT, p_sort_order TEXT, p_page INT, p_items_per_page INT)`**
   - Returns: Public property listings with pagination
   - Used in: `index.tsx` (public home page)
   - Required by: All users (public)

6. **`get_public_properties_by_price(p_search_query TEXT, p_sort_order TEXT, p_page INT, p_items_per_page INT)`**
   - Returns: Public property listings sorted by price
   - Used in: `index.tsx` (public home page)
   - Required by: All users (public)

---

### Tenant Management (2 functions)

7. **`get_landlord_tenants(p_landlord_id UUID)`**
   - Returns: All tenants in a landlord's properties
   - Used in: `tenants-page.tsx`
   - Required by: Landlords

8. **`get_all_tenants_admin()`**
   - Returns: ALL tenants in the platform
   - Used in: `admin-dashboard.tsx`, `admin-tenants-page.tsx`
   - Required by: Admin

---

### Payment Management (3 functions)

9. **`get_landlord_payments(p_landlord_id UUID, p_start_date TIMESTAMPTZ, p_end_date TIMESTAMPTZ)`**
   - Returns: All payments for a landlord's properties within date range
   - Used in: `payments-page.tsx`
   - Required by: Landlords

10. **`get_recent_payments_admin(limit_count INT)`**
    - Returns: Most recent payments across platform
    - Used in: `admin-dashboard.tsx`, `admin-payments-page.tsx`
    - Required by: Admin

11. **`get_urgent_payments_admin()`**
    - Returns: Overdue and urgent payments across platform
    - Used in: `admin-dashboard.tsx`
    - Required by: Admin

---

### Dashboard Statistics (7 functions)

12. **`get_enhanced_dashboard_stats(landlord_user_id UUID)`**
    - Returns: Comprehensive dashboard statistics for a landlord
    - Fields: total_properties, total_rooms, occupied_rooms, total_tenants, revenue, etc.
    - Used in: `landlord-dashboard.tsx`
    - Required by: Landlords

13. **`get_landlord_revenue_chart(landlord_user_id UUID)`**
    - Returns: Monthly revenue data for charts
    - Used in: `landlord-dashboard.tsx`
    - Required by: Landlords

14. **`get_landlord_payment_status(landlord_user_id UUID)`**
    - Returns: Payment status breakdown (paid, pending, overdue)
    - Used in: `landlord-dashboard.tsx`
    - Required by: Landlords

15. **`get_landlord_upcoming_due_dates(landlord_user_id UUID)`**
    - Returns: Upcoming payment due dates for landlord's properties
    - Used in: `landlord-dashboard.tsx`
    - Required by: Landlords

16. **`get_landlord_revenue_summary(landlord_user_id UUID)`**
    - Returns: Revenue summary and trends
    - Used in: `landlord-dashboard.tsx`
    - Required by: Landlords

17. **`get_admin_dashboard_stats()`**
    - Returns: Platform-wide dashboard statistics
    - Fields: total_properties, total_rooms, total_tenants, total_revenue, etc.
    - Used in: `admin-dashboard.tsx`
    - Required by: Admin

18. **`get_admin_dashboard_data()`**
    - Returns: Comprehensive admin dashboard data
    - Used in: `admin-dashboard.tsx` (fallback function)
    - Required by: Admin

---

### Manager Management (2 functions)

19. **`get_landlord_managers(p_landlord_id UUID)`**
    - Returns: All managers assigned to a landlord's properties
    - Used in: `managers-page.tsx`
    - Required by: Landlords

20. **`get_all_managers_admin()`**
    - Returns: ALL managers in the platform
    - Used in: `admin-dashboard.tsx`, `admin-managers-page.tsx`
    - Required by: Admin

---

### Admin Functions (3 functions)

21. **`get_all_landlords_admin()`**
    - Returns: ALL landlords in the platform
    - Used in: `admin-dashboard.tsx`, `admin-landlords-page.tsx`
    - Required by: Admin

22. **`get_all_users_admin_simple()`**
    - Returns: ALL users in the platform (simplified data)
    - Used in: `admin-dashboard.tsx`, `admin-users-page.tsx`
    - Required by: Admin

23. **`get_all_upcoming_due_dates_admin()`**
    - Returns: ALL upcoming payment due dates across platform
    - Used in: `admin-dashboard.tsx`
    - Required by: Admin

---

## 🗄️ Required Database Tables

Your app expects these tables to exist:

### Core Tables
1. **`users`** - All user accounts
2. **`properties`** - Property listings
3. **`rooms`** - Rooms within properties
4. **`tenants`** - Tenant information
5. **`tenant_users`** - Tenant user profile data
6. **`room_tenants`** - Assignment of tenants to rooms
7. **`payments`** - Payment records
8. **`property_managers`** - Manager-property assignments

### Additional Tables
9. **`property_announcements`** - Announcements for tenants
10. **`tenant_messages`** - Messages between tenants and landlords
11. **`lease_extension_requests`** - Tenant lease extension requests
12. **`consumable_items`** - Catalog of consumable items
13. **`consumable_consumption`** - Tenant consumable usage
14. **`consumable_bills`** - Bills for consumable usage
15. **`password_reset_tokens`** - Password reset PIN storage

---

## 🔐 Required RLS (Row Level Security) Policies

Each table needs proper RLS policies. Here's what each role should access:

### Tenants
```sql
-- Tenants can SELECT their own data
CREATE POLICY "Tenants can view own data"
ON tenants FOR SELECT
USING (auth.uid() = (SELECT auth_user_id FROM tenant_users WHERE id = tenant_user_id));

-- Tenants can view own payments
CREATE POLICY "Tenants can view own payments"
ON payments FOR SELECT
USING (tenant_id IN (SELECT id FROM tenants WHERE tenant_user_id IN (SELECT id FROM tenant_users WHERE auth_user_id = auth.uid())));
```

### Landlords
```sql
-- Landlords can SELECT/UPDATE/INSERT their properties
CREATE POLICY "Landlords can manage own properties"
ON properties FOR ALL
USING (landlord_id = auth.uid());

-- Landlords can view tenants in their properties
CREATE POLICY "Landlords can view own tenants"
ON tenants FOR SELECT
USING (id IN (
  SELECT t.id FROM tenants t
  JOIN room_tenants rt ON rt.tenant_id = t.id
  JOIN rooms r ON r.id = rt.room_id
  JOIN properties p ON p.id = r.property_id
  WHERE p.landlord_id = auth.uid()
));
```

### Managers
```sql
-- Managers can view assigned properties
CREATE POLICY "Managers can view assigned properties"
ON properties FOR SELECT
USING (id IN (SELECT property_id FROM property_managers WHERE manager_id = auth.uid()));

-- Managers can view tenants in assigned properties
CREATE POLICY "Managers can view assigned tenants"
ON tenants FOR SELECT
USING (id IN (
  SELECT t.id FROM tenants t
  JOIN room_tenants rt ON rt.tenant_id = t.id
  JOIN rooms r ON r.id = rt.room_id
  WHERE r.property_id IN (SELECT property_id FROM property_managers WHERE manager_id = auth.uid())
));
```

### Admin
```sql
-- Admin can access ALL data
CREATE POLICY "Admin has full access"
ON properties FOR ALL
USING (EXISTS (SELECT 1 FROM users WHERE id = auth.uid() AND role = 'admin'));

-- Repeat for all tables with admin access
```

---

## 📝 How to Verify Your Database

### Step 1: Check RPC Functions Exist

```sql
-- Run this in Supabase SQL Editor
SELECT routine_name 
FROM information_schema.routines 
WHERE routine_schema = 'public' 
  AND routine_type = 'FUNCTION'
  AND routine_name LIKE 'get_%'
ORDER BY routine_name;
```

**Expected result:** You should see all 23 functions listed above.

**If missing:** You need to create the missing functions. See `SQL_FUNCTIONS_TEMPLATE.sql` for examples.

---

### Step 2: Check Tables Exist

```sql
-- Run this in Supabase SQL Editor
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' 
  AND table_type = 'BASE TABLE'
ORDER BY table_name;
```

**Expected result:** You should see all 15 tables listed above.

---

### Step 3: Check RLS Policies

```sql
-- Run this in Supabase SQL Editor
SELECT schemaname, tablename, policyname, permissive, roles, cmd, qual
FROM pg_policies
WHERE schemaname = 'public'
ORDER BY tablename, policyname;
```

**Expected result:** Each table should have 3-5 policies for different roles.

---

## 🚨 Common Issues

### Issue 1: "Function does not exist"
**Problem:** RPC function is missing  
**Solution:** Create the function in Supabase SQL Editor

### Issue 2: "Permission denied for table"
**Problem:** RLS policy too restrictive or missing  
**Solution:** Review and update RLS policies

### Issue 3: "No data showing in dashboard"
**Problem:** RLS blocking data access  
**Solution:** Check if user role matches expected role

---

## 🔧 Quick Setup Script

Run this to create a test environment:

```sql
-- 1. Create test landlord
INSERT INTO users (id, email, full_name, role, created_at)
VALUES (
  'test-landlord-uuid',
  'landlord@test.com',
  'Test Landlord',
  'landlord',
  NOW()
);

-- 2. Create test property
INSERT INTO properties (id, landlord_id, name, address, city, floors_count, is_published)
VALUES (
  'test-property-uuid',
  'test-landlord-uuid',
  'Test Property',
  '123 Test Street',
  'Kigali',
  3,
  true
);

-- 3. Create test rooms
INSERT INTO rooms (property_id, room_number, floor_number, rent_amount, status)
VALUES 
  ('test-property-uuid', '101', 1, 50000, 'vacant'),
  ('test-property-uuid', '102', 1, 60000, 'occupied'),
  ('test-property-uuid', '201', 2, 70000, 'vacant');
```

---

## ✅ Verification Checklist

Before testing the app, ensure:

- [ ] All 23 RPC functions exist
- [ ] All 15 tables exist
- [ ] RLS policies configured for all roles
- [ ] Test data created (users, properties, tenants)
- [ ] Admin user exists (admin@icumbi.com)
- [ ] Supabase URL and keys configured in `config.ts`

---

## 📞 Next Steps

1. **Run the verification queries above**
2. **Create any missing functions** (see SQL_FUNCTIONS_TEMPLATE.sql)
3. **Test with sample data**
4. **Report any missing functions to the developer**

---

**Note:** This document is generated from your app code. All requirements are based on actual function calls in your application files.

