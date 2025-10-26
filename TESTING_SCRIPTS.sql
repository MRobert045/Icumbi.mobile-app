-- ============================================================================
-- ICUMBI MOBILE APP - TESTING & VALIDATION SCRIPTS
-- ============================================================================
-- Use these scripts to set up test data and validate your database
-- Run these in Supabase SQL Editor
-- ============================================================================

-- ============================================================================
-- PART 1: DATABASE VALIDATION
-- ============================================================================

-- Check 1: Verify all 23 RPC functions exist
-- Expected: 23 rows returned
SELECT routine_name, routine_type
FROM information_schema.routines 
WHERE routine_schema = 'public' 
  AND routine_type = 'FUNCTION'
  AND routine_name LIKE 'get_%'
ORDER BY routine_name;

-- Check 2: Verify all required tables exist
-- Expected: 15+ rows returned
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' 
  AND table_type = 'BASE TABLE'
ORDER BY table_name;

-- Check 3: Verify RLS is enabled on all tables
-- Expected: All tables should have rls_enabled = true
SELECT tablename, rowsecurity as rls_enabled
FROM pg_tables
WHERE schemaname = 'public'
ORDER BY tablename;

-- Check 4: Count RLS policies per table
-- Expected: Each table should have 3-5 policies
SELECT schemaname, tablename, COUNT(*) as policy_count
FROM pg_policies
WHERE schemaname = 'public'
GROUP BY schemaname, tablename
ORDER BY tablename;

-- ============================================================================
-- PART 2: CREATE TEST DATA
-- ============================================================================

-- Step 1: Create Test Landlord
-- Replace 'test-landlord-uuid' with actual UUID from Supabase Auth
INSERT INTO users (id, email, full_name, role, created_at, updated_at)
VALUES (
  '00000000-0000-0000-0000-000000000001'::uuid,
  'testlandlord@icumbi.com',
  'Test Landlord',
  'landlord',
  NOW(),
  NOW()
) ON CONFLICT (id) DO NOTHING;

-- Step 2: Create Test Manager
INSERT INTO users (id, email, full_name, role, created_at, updated_at)
VALUES (
  '00000000-0000-0000-0000-000000000002'::uuid,
  'testmanager@icumbi.com',
  'Test Manager',
  'manager',
  NOW(),
  NOW()
) ON CONFLICT (id) DO NOTHING;

-- Step 3: Create Test Tenant User
INSERT INTO users (id, email, full_name, role, created_at, updated_at)
VALUES (
  '00000000-0000-0000-0000-000000000003'::uuid,
  'testtenant@icumbi.com',
  'Test Tenant',
  'tenant',
  NOW(),
  NOW()
) ON CONFLICT (id) DO NOTHING;

-- Step 4: Create tenant_users record
INSERT INTO tenant_users (id, auth_user_id, full_name, email, phone_number, status, created_at)
VALUES (
  '10000000-0000-0000-0000-000000000001'::uuid,
  '00000000-0000-0000-0000-000000000003'::uuid,
  'Test Tenant',
  'testtenant@icumbi.com',
  '+250788123456',
  'active',
  NOW()
) ON CONFLICT (auth_user_id) DO NOTHING;

-- Step 5: Create Test Properties
INSERT INTO properties (
  id, 
  landlord_id, 
  name, 
  address, 
  city, 
  district,
  floors_count, 
  rooms_count,
  is_published,
  created_at
)
VALUES 
  (
    '20000000-0000-0000-0000-000000000001'::uuid,
    '00000000-0000-0000-0000-000000000001'::uuid,
    'Test Property Alpha',
    '123 Test Street',
    'Kigali',
    'Gasabo',
    3,
    12,
    true,
    NOW()
  ),
  (
    '20000000-0000-0000-0000-000000000002'::uuid,
    '00000000-0000-0000-0000-000000000001'::uuid,
    'Test Property Beta',
    '456 Demo Avenue',
    'Kigali',
    'Kicukiro',
    2,
    8,
    true,
    NOW()
  )
ON CONFLICT (id) DO NOTHING;

-- Step 6: Assign Manager to Property
INSERT INTO property_managers (property_id, manager_id, assigned_at)
VALUES (
  '20000000-0000-0000-0000-000000000002'::uuid,
  '00000000-0000-0000-0000-000000000002'::uuid,
  NOW()
) ON CONFLICT (property_id, manager_id) DO NOTHING;

-- Step 7: Create Test Rooms
INSERT INTO rooms (
  id,
  property_id,
  room_number,
  floor_number,
  rent_amount,
  status,
  created_at
)
VALUES
  -- Property Alpha - Floor 1
  ('30000000-0000-0000-0000-000000000001'::uuid, '20000000-0000-0000-0000-000000000001'::uuid, '101', 1, 50000, 'vacant', NOW()),
  ('30000000-0000-0000-0000-000000000002'::uuid, '20000000-0000-0000-0000-000000000001'::uuid, '102', 1, 50000, 'occupied', NOW()),
  ('30000000-0000-0000-0000-000000000003'::uuid, '20000000-0000-0000-0000-000000000001'::uuid, '103', 1, 55000, 'vacant', NOW()),
  ('30000000-0000-0000-0000-000000000004'::uuid, '20000000-0000-0000-0000-000000000001'::uuid, '104', 1, 55000, 'occupied', NOW()),
  -- Property Alpha - Floor 2
  ('30000000-0000-0000-0000-000000000005'::uuid, '20000000-0000-0000-0000-000000000001'::uuid, '201', 2, 60000, 'vacant', NOW()),
  ('30000000-0000-0000-0000-000000000006'::uuid, '20000000-0000-0000-0000-000000000001'::uuid, '202', 2, 60000, 'occupied', NOW()),
  ('30000000-0000-0000-0000-000000000007'::uuid, '20000000-0000-0000-0000-000000000001'::uuid, '203', 2, 65000, 'maintenance', NOW()),
  ('30000000-0000-0000-0000-000000000008'::uuid, '20000000-0000-0000-0000-000000000001'::uuid, '204', 2, 65000, 'vacant', NOW()),
  -- Property Alpha - Floor 3
  ('30000000-0000-0000-0000-000000000009'::uuid, '20000000-0000-0000-0000-000000000001'::uuid, '301', 3, 70000, 'occupied', NOW()),
  ('30000000-0000-0000-0000-000000000010'::uuid, '20000000-0000-0000-0000-000000000001'::uuid, '302', 3, 70000, 'vacant', NOW()),
  ('30000000-0000-0000-0000-000000000011'::uuid, '20000000-0000-0000-0000-000000000001'::uuid, '303', 3, 75000, 'occupied', NOW()),
  ('30000000-0000-0000-0000-000000000012'::uuid, '20000000-0000-0000-0000-000000000001'::uuid, '304', 3, 75000, 'vacant', NOW()),
  -- Property Beta - Floor 1
  ('30000000-0000-0000-0000-000000000013'::uuid, '20000000-0000-0000-0000-000000000002'::uuid, '101', 1, 45000, 'occupied', NOW()),
  ('30000000-0000-0000-0000-000000000014'::uuid, '20000000-0000-0000-0000-000000000002'::uuid, '102', 1, 45000, 'vacant', NOW()),
  ('30000000-0000-0000-0000-000000000015'::uuid, '20000000-0000-0000-0000-000000000002'::uuid, '103', 1, 50000, 'occupied', NOW()),
  ('30000000-0000-0000-0000-000000000016'::uuid, '20000000-0000-0000-0000-000000000002'::uuid, '104', 1, 50000, 'vacant', NOW()),
  -- Property Beta - Floor 2
  ('30000000-0000-0000-0000-000000000017'::uuid, '20000000-0000-0000-0000-000000000002'::uuid, '201', 2, 55000, 'occupied', NOW()),
  ('30000000-0000-0000-0000-000000000018'::uuid, '20000000-0000-0000-0000-000000000002'::uuid, '202', 2, 55000, 'vacant', NOW()),
  ('30000000-0000-0000-0000-000000000019'::uuid, '20000000-0000-0000-0000-000000000002'::uuid, '203', 2, 60000, 'occupied', NOW()),
  ('30000000-0000-0000-0000-000000000020'::uuid, '20000000-0000-0000-0000-000000000002'::uuid, '204', 2, 60000, 'vacant', NOW())
ON CONFLICT (id) DO NOTHING;

-- Step 8: Create Test Tenants
INSERT INTO tenants (
  id,
  tenant_user_id,
  national_id,
  phone_number,
  emergency_contact,
  created_at
)
VALUES
  (
    '40000000-0000-0000-0000-000000000001'::uuid,
    '10000000-0000-0000-0000-000000000001'::uuid,
    '1199912345678901',
    '+250788123456',
    '+250788999888',
    NOW()
  )
ON CONFLICT (id) DO NOTHING;

-- Step 9: Assign Tenant to Room
INSERT INTO room_tenants (
  room_id,
  tenant_id,
  move_in_date,
  lease_end_date,
  rent_amount,
  status,
  created_at
)
VALUES (
  '30000000-0000-0000-0000-000000000002'::uuid,
  '40000000-0000-0000-0000-000000000001'::uuid,
  NOW() - INTERVAL '3 months',
  NOW() + INTERVAL '9 months',
  50000,
  'active',
  NOW()
) ON CONFLICT (room_id, tenant_id) DO NOTHING;

-- Step 10: Create Test Payments
INSERT INTO payments (
  tenant_id,
  room_id,
  amount,
  payment_date,
  payment_method,
  status,
  created_at
)
VALUES
  (
    '40000000-0000-0000-0000-000000000001'::uuid,
    '30000000-0000-0000-0000-000000000002'::uuid,
    50000,
    NOW() - INTERVAL '2 months',
    'mobile_money',
    'completed',
    NOW()
  ),
  (
    '40000000-0000-0000-0000-000000000001'::uuid,
    '30000000-0000-0000-0000-000000000002'::uuid,
    50000,
    NOW() - INTERVAL '1 month',
    'mobile_money',
    'completed',
    NOW()
  ),
  (
    '40000000-0000-0000-0000-000000000001'::uuid,
    '30000000-0000-0000-0000-000000000002'::uuid,
    25000,
    NOW() - INTERVAL '5 days',
    'mobile_money',
    'completed',
    NOW()
  );

-- Step 11: Create Test Announcements
INSERT INTO property_announcements (
  property_id,
  title,
  message,
  created_by,
  is_urgent,
  created_at
)
VALUES
  (
    '20000000-0000-0000-0000-000000000001'::uuid,
    'Water Maintenance Notice',
    'Water will be shut off tomorrow from 9 AM to 2 PM for maintenance. Please plan accordingly.',
    '00000000-0000-0000-0000-000000000001'::uuid,
    true,
    NOW()
  ),
  (
    '20000000-0000-0000-0000-000000000001'::uuid,
    'Rent Payment Reminder',
    'Friendly reminder: Rent is due by the 5th of each month. Please pay on time to avoid late fees.',
    '00000000-0000-0000-0000-000000000001'::uuid,
    false,
    NOW() - INTERVAL '1 week'
  );

-- ============================================================================
-- PART 3: VERIFICATION QUERIES
-- ============================================================================

-- Verify Test Data was Created Successfully

-- Check users
SELECT id, email, full_name, role 
FROM users 
WHERE email LIKE 'test%@icumbi.com';

-- Check properties
SELECT id, name, landlord_id, floors_count, rooms_count 
FROM properties 
WHERE name LIKE 'Test Property%';

-- Check rooms
SELECT r.id, r.room_number, r.floor_number, r.rent_amount, r.status, p.name as property_name
FROM rooms r
JOIN properties p ON p.id = r.property_id
WHERE p.name LIKE 'Test Property%'
ORDER BY p.name, r.floor_number, r.room_number;

-- Check tenants
SELECT t.id, tu.full_name, tu.email, tu.phone_number
FROM tenants t
JOIN tenant_users tu ON tu.id = t.tenant_user_id
WHERE tu.email LIKE 'test%@icumbi.com';

-- Check room assignments
SELECT 
  rt.tenant_id,
  tu.full_name,
  r.room_number,
  p.name as property_name,
  rt.rent_amount,
  rt.move_in_date,
  rt.lease_end_date,
  rt.status
FROM room_tenants rt
JOIN rooms r ON r.id = rt.room_id
JOIN properties p ON p.id = r.property_id
JOIN tenants t ON t.id = rt.tenant_id
JOIN tenant_users tu ON tu.id = t.tenant_user_id
WHERE tu.email LIKE 'test%@icumbi.com';

-- Check payments
SELECT 
  p.id,
  tu.full_name as tenant_name,
  r.room_number,
  pr.name as property_name,
  p.amount,
  p.payment_date,
  p.payment_method,
  p.status
FROM payments p
JOIN tenants t ON t.id = p.tenant_id
JOIN tenant_users tu ON tu.id = t.tenant_user_id
JOIN rooms r ON r.id = p.room_id
JOIN properties pr ON pr.id = r.property_id
WHERE tu.email LIKE 'test%@icumbi.com'
ORDER BY p.payment_date DESC;

-- ============================================================================
-- PART 4: TEST RPC FUNCTIONS
-- ============================================================================

-- Test landlord properties function
-- Replace UUID with your test landlord ID
SELECT * FROM get_landlord_properties('00000000-0000-0000-0000-000000000001'::uuid);

-- Test property rooms function
-- Replace UUID with your test property ID
SELECT * FROM get_property_rooms('20000000-0000-0000-0000-000000000001'::uuid);

-- Test dashboard stats function
-- Replace UUID with your test landlord ID
SELECT * FROM get_enhanced_dashboard_stats('00000000-0000-0000-0000-000000000001'::uuid);

-- Test landlord tenants function
SELECT * FROM get_landlord_tenants('00000000-0000-0000-0000-000000000001'::uuid);

-- Test landlord payments function
SELECT * FROM get_landlord_payments(
  '00000000-0000-0000-0000-000000000001'::uuid,
  NOW() - INTERVAL '1 year',
  NOW()
);

-- ============================================================================
-- PART 5: CLEANUP TEST DATA (Optional)
-- ============================================================================

-- WARNING: Only run this if you want to remove all test data!

-- Uncomment below to delete test data:

/*
DELETE FROM payments WHERE tenant_id IN (
  SELECT id FROM tenants WHERE tenant_user_id IN (
    SELECT id FROM tenant_users WHERE email LIKE 'test%@icumbi.com'
  )
);

DELETE FROM room_tenants WHERE tenant_id IN (
  SELECT id FROM tenants WHERE tenant_user_id IN (
    SELECT id FROM tenant_users WHERE email LIKE 'test%@icumbi.com'
  )
);

DELETE FROM property_announcements WHERE property_id IN (
  SELECT id FROM properties WHERE name LIKE 'Test Property%'
);

DELETE FROM tenants WHERE tenant_user_id IN (
  SELECT id FROM tenant_users WHERE email LIKE 'test%@icumbi.com'
);

DELETE FROM tenant_users WHERE email LIKE 'test%@icumbi.com';

DELETE FROM rooms WHERE property_id IN (
  SELECT id FROM properties WHERE name LIKE 'Test Property%'
);

DELETE FROM property_managers WHERE property_id IN (
  SELECT id FROM properties WHERE name LIKE 'Test Property%'
);

DELETE FROM properties WHERE name LIKE 'Test Property%';

DELETE FROM users WHERE email LIKE 'test%@icumbi.com';
*/

-- ============================================================================
-- PART 6: PERFORMANCE CHECKS
-- ============================================================================

-- Check table sizes
SELECT 
  schemaname,
  tablename,
  pg_size_pretty(pg_total_relation_size(schemaname||'.'||tablename)) AS size
FROM pg_tables
WHERE schemaname = 'public'
ORDER BY pg_total_relation_size(schemaname||'.'||tablename) DESC;

-- Check slow queries (if you have pg_stat_statements enabled)
-- SELECT query, calls, total_time, mean_time
-- FROM pg_stat_statements
-- ORDER BY mean_time DESC
-- LIMIT 10;

-- ============================================================================
-- END OF TESTING SCRIPTS
-- ============================================================================

-- Next Steps:
-- 1. Run Part 1 to validate database structure
-- 2. Run Part 2 to create test data
-- 3. Run Part 3 to verify test data was created
-- 4. Run Part 4 to test RPC functions
-- 5. Use the app with test credentials to complete runtime testing
-- 6. Run Part 5 to cleanup when done testing (optional)

