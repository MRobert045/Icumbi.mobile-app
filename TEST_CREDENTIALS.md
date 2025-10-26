# 🔑 Test Credentials - Icumbi Mobile App

## Important: Use Test Data Only!

**⚠️ DO NOT use real user credentials for testing**  
**⚠️ All data below is for testing purposes only**

---

## 📧 Test User Accounts

### Admin Account
```
Email: admin@icumbi.com
Password: [Your Admin Password]
Role: Admin
Access: Full platform access
```

**Test Cases:**
- View all properties from all landlords
- View all tenants across platform
- View all payments
- View platform-wide statistics

---

### Landlord Account (Test Data)
```
Email: testlandlord@icumbi.com
Password: TestLandlord123!
Role: Landlord
Properties: Test Property Alpha, Test Property Beta
Access: Own properties only
```

**Test Cases:**
- View own properties
- Manage own tenants
- Record payments
- View dashboard statistics
- Assign managers

---

### Manager Account (Test Data)
```
Email: testmanager@icumbi.com
Password: TestManager123!
Role: Manager
Assigned To: testlandlord@icumbi.com
Properties: Test Property Beta (assigned)
Access: Assigned properties only
```

**Test Cases:**
- View assigned properties only
- Cannot see Test Property Alpha
- Can manage tenants in assigned property
- Can record payments for assigned property
- Cannot add/delete properties

---

### Tenant Account (Test Data)
```
Email: testtenant@icumbi.com
Password: TestTenant123!
Role: Tenant
Property: Test Property Alpha, Room 102
Rent: 50,000 RWF/month
Access: Own data only
```

**Test Cases:**
- View own lease information
- View own payment history
- Send messages to landlord
- View property announcements
- Request lease extension
- Order consumables

---

## 🏢 Test Properties

### Property 1: Test Property Alpha
```
ID: 20000000-0000-0000-0000-000000000001
Owner: testlandlord@icumbi.com
Location: 123 Test Street, Gasabo, Kigali
Floors: 3
Rooms: 12
Status: Published
```

**Rooms:**
- Floor 1: 101, 102, 103, 104
- Floor 2: 201, 202, 203, 204
- Floor 3: 301, 302, 303, 304

**Occupied Rooms:**
- Room 102: testtenant@icumbi.com
- Room 104: (occupied - no test account)
- Room 202: (occupied - no test account)
- Room 301: (occupied - no test account)
- Room 303: (occupied - no test account)

---

### Property 2: Test Property Beta
```
ID: 20000000-0000-0000-0000-000000000002
Owner: testlandlord@icumbi.com
Manager: testmanager@icumbi.com
Location: 456 Demo Avenue, Kicukiro, Kigali
Floors: 2
Rooms: 8
Status: Published
```

**Rooms:**
- Floor 1: 101, 102, 103, 104
- Floor 2: 201, 202, 203, 204

**Occupied Rooms:**
- Room 101: (occupied - no test account)
- Room 103: (occupied - no test account)
- Room 201: (occupied - no test account)
- Room 203: (occupied - no test account)

---

## 💳 Test Payments

### For testtenant@icumbi.com (Room 102)

**Payment 1:**
```
Amount: 50,000 RWF
Date: 2 months ago
Method: Mobile Money
Status: Completed
```

**Payment 2:**
```
Amount: 50,000 RWF
Date: 1 month ago
Method: Mobile Money
Status: Completed
```

**Payment 3:**
```
Amount: 25,000 RWF
Date: 5 days ago
Method: Mobile Money
Status: Completed
```

**Next Payment Due:**
```
Amount: 50,000 RWF
Due: End of current month
Status: Pending
```

---

## 🔐 Database Test Credentials

### Supabase (if needed)
```
Project URL: [From your config.ts]
API Key: [Anon key from config.ts]
Database: PostgreSQL
```

**Note:** Never share your Supabase project credentials publicly!

---

## 📞 Test Phone Numbers

For phone-based authentication testing:

```
Valid Test Formats:
+250788123456
+250788234567
+250788345678
+250788456789
```

**Note:** These are test numbers. Replace with real test SIM cards if testing SMS.

---

## 🧪 Testing Scenarios

### Scenario 1: New Tenant Journey
```
1. Sign up as tenant (use a new email)
2. Verify email received
3. Sign in
4. View empty dashboard (no lease yet)
5. Contact landlord (message)
6. Wait for landlord to assign room
7. View lease information
8. Make payment
9. View payment history
```

### Scenario 2: Landlord Managing Properties
```
1. Sign in as testlandlord@icumbi.com
2. View dashboard statistics
3. Add new property
4. Add rooms to property
5. Add new tenant
6. Assign tenant to room
7. Record payment
8. View updated statistics
```

### Scenario 3: Manager Limited Access
```
1. Sign in as testmanager@icumbi.com
2. Try viewing all properties (should only see assigned)
3. View Test Property Beta (should work)
4. Try viewing Test Property Alpha (should not see it)
5. Record payment for assigned property
6. Verify statistics only show assigned property data
```

### Scenario 4: Admin Oversight
```
1. Sign in as admin@icumbi.com
2. View platform-wide dashboard
3. See all landlords
4. See all properties (both Alpha and Beta)
5. See all tenants
6. See all payments
7. View urgent items
8. Generate reports
```

### Scenario 5: Password Reset
```
1. Click "Forgot Password"
2. Enter: testtenant@icumbi.com
3. Check email for 6-digit PIN
4. Enter PIN
5. Set new password
6. Sign in with new password
7. Reset password back to original for other tests
```

---

## 🎯 Test Data Quick Reference

### UUIDs for Direct Database Queries

**Users:**
```sql
Test Landlord: 00000000-0000-0000-0000-000000000001
Test Manager:  00000000-0000-0000-0000-000000000002
Test Tenant:   00000000-0000-0000-0000-000000000003
```

**Properties:**
```sql
Property Alpha: 20000000-0000-0000-0000-000000000001
Property Beta:  20000000-0000-0000-0000-000000000002
```

**Rooms:**
```sql
Room 102 (Alpha): 30000000-0000-0000-0000-000000000002
Room 101 (Beta):  30000000-0000-0000-0000-000000000013
```

**Tenant:**
```sql
Test Tenant: 40000000-0000-0000-0000-000000000001
```

---

## ⚠️ Important Notes

1. **Never commit this file to public repositories!**
2. **Change all passwords after testing**
3. **Delete test data before production launch**
4. **Use real data for production**
5. **Keep test credentials secure**

---

## 🗑️ Cleanup After Testing

When you're done testing, run:

```sql
-- See TESTING_SCRIPTS.sql Part 5 for cleanup commands
-- This will remove all test data
```

Or manually delete:
- All users with email containing "test"
- All properties with name containing "Test Property"
- Associated rooms, tenants, and payments

---

## 📝 Testing Log Template

Use this to track your testing sessions:

```
Date: __________
Tester: __________
Account Used: __________
Tests Performed: __________
Issues Found: __________
Notes: __________
```

---

## 🔄 Rotating Test Credentials

For security, consider rotating test credentials:

**Weekly:**
- Change all test account passwords
- Update this document

**Monthly:**
- Delete and recreate test data
- Verify RLS policies still working
- Test with fresh accounts

---

## 📞 Support Contacts

If you encounter issues during testing:

**Technical Issues:**
- Check COMPREHENSIVE_AUDIT_FIXES.md
- Check DATABASE_REQUIREMENTS.md
- Review console logs

**Database Issues:**
- Run verification queries in TESTING_SCRIPTS.sql
- Check Supabase dashboard
- Verify RLS policies

**App Crashes:**
- Check device logs
- Clear app cache
- Reinstall app
- Check network connection

---

**Remember: Test thoroughly, document everything, and fix issues before launch!** 🚀

