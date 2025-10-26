# 🧪 Icumbi Mobile App - Complete Testing Checklist

Use this checklist to systematically test all app features. Check off each item as you complete it.

---

## 📋 Pre-Testing Setup

### Database Setup
- [ ] Run TESTING_SCRIPTS.sql Part 1 - Verify database structure
- [ ] Confirm all 23 RPC functions exist
- [ ] Confirm all 15 tables exist
- [ ] Confirm RLS is enabled on all tables
- [ ] Run TESTING_SCRIPTS.sql Part 2 - Create test data
- [ ] Run TESTING_SCRIPTS.sql Part 3 - Verify test data created

### App Setup
- [ ] App builds without errors
- [ ] App runs on iOS simulator/device
- [ ] App runs on Android emulator/device
- [ ] No console errors on app launch
- [ ] Supabase connection working

---

## 🔐 Authentication Testing (30 minutes)

### Sign Up Flow
- [ ] **Tenant Sign Up**
  - [ ] Navigate to sign-up screen
  - [ ] Select "Tenant" role
  - [ ] Enter valid full name
  - [ ] Enter valid email
  - [ ] Enter valid phone number (+250...)
  - [ ] Enter strong password
  - [ ] Confirm password matches
  - [ ] Submit form
  - [ ] ✅ Account created successfully
  - [ ] ✅ Redirected to tenant dashboard
  - [ ] ✅ `tenant_users` record auto-created
  - [ ] ✅ `tenants` table record created

- [ ] **Landlord Sign Up**
  - [ ] Navigate to sign-up screen
  - [ ] Select "Landlord" role
  - [ ] Enter all required fields
  - [ ] Submit form
  - [ ] ✅ Account created successfully
  - [ ] ✅ Redirected to landlord dashboard
  - [ ] ✅ `users` table record created with role='landlord'

- [ ] **Manager Sign Up**
  - [ ] Navigate to sign-up screen
  - [ ] Select "Manager" role
  - [ ] Enter all required fields
  - [ ] Enter valid landlord PIN
  - [ ] Submit form
  - [ ] ✅ Account created successfully
  - [ ] ✅ Manager assigned to landlord
  - [ ] ✅ Redirected to landlord dashboard (manager view)

### Sign In Flow
- [ ] **Sign In as Tenant**
  - [ ] Open app
  - [ ] Navigate to sign-in
  - [ ] Select "Tenant" role
  - [ ] Enter email/phone
  - [ ] Enter password
  - [ ] Submit
  - [ ] ✅ Signed in successfully
  - [ ] ✅ Tenant dashboard loads
  - [ ] ✅ Lease information displays

- [ ] **Sign In as Landlord**
  - [ ] Sign out if needed
  - [ ] Navigate to sign-in
  - [ ] Select "Landlord" role
  - [ ] Enter credentials
  - [ ] Submit
  - [ ] ✅ Signed in successfully
  - [ ] ✅ Landlord dashboard loads
  - [ ] ✅ Statistics display

- [ ] **Sign In as Manager**
  - [ ] Sign out if needed
  - [ ] Navigate to sign-in
  - [ ] Select "Manager" role
  - [ ] Enter credentials
  - [ ] Submit
  - [ ] ✅ Signed in successfully
  - [ ] ✅ Dashboard loads with assigned properties only

- [ ] **Sign In as Admin**
  - [ ] Sign out if needed
  - [ ] Navigate to sign-in
  - [ ] Use admin@icumbi.com
  - [ ] Enter password
  - [ ] Submit
  - [ ] ✅ Signed in successfully
  - [ ] ✅ Admin dashboard loads
  - [ ] ✅ Platform-wide stats display

### Password Reset Flow
- [ ] **Start Password Reset**
  - [ ] Click "Forgot Password"
  - [ ] Enter email
  - [ ] Submit
  - [ ] ✅ Confirmation message appears
  - [ ] ✅ Email received with 6-digit PIN

- [ ] **Verify PIN**
  - [ ] Enter 6-digit PIN from email
  - [ ] Submit
  - [ ] ✅ PIN verified successfully
  - [ ] ✅ Redirected to new password screen

- [ ] **Set New Password**
  - [ ] Enter new password
  - [ ] Confirm new password
  - [ ] Submit
  - [ ] ✅ Password updated successfully
  - [ ] ✅ Can sign in with new password

### Error Handling
- [ ] **Invalid Credentials**
  - [ ] Try signing in with wrong password
  - [ ] ✅ Error message displays
  - [ ] ✅ Not signed in

- [ ] **Role Mismatch**
  - [ ] Select wrong role for account
  - [ ] Try signing in
  - [ ] ✅ Role mismatch error shows
  - [ ] ✅ Prompted to select correct role

- [ ] **Invalid Email Format**
  - [ ] Enter invalid email in sign-up
  - [ ] ✅ Validation error shows

- [ ] **Weak Password**
  - [ ] Enter short password
  - [ ] ✅ Validation error shows

---

## 👤 Tenant Dashboard Testing (45 minutes)

### Dashboard Overview
- [ ] **Dashboard Loads**
  - [ ] Sign in as tenant
  - [ ] ✅ Dashboard displays without errors
  - [ ] ✅ Tenant name shows
  - [ ] ✅ Loading states work properly

### Current Lease Section
- [ ] **Lease Information Displays**
  - [ ] ✅ Property name shows
  - [ ] ✅ Room number shows
  - [ ] ✅ Rent amount shows
  - [ ] ✅ Move-in date shows
  - [ ] ✅ Lease end date shows
  - [ ] ✅ Days remaining calculated correctly

### Payment History
- [ ] **View Payments**
  - [ ] Navigate to Payments tab
  - [ ] ✅ Payment list displays
  - [ ] ✅ Payment dates correct
  - [ ] ✅ Payment amounts correct
  - [ ] ✅ Payment status shows (paid/pending)
  - [ ] ✅ Can scroll through all payments

### Messages
- [ ] **View Messages**
  - [ ] Navigate to Messages tab
  - [ ] ✅ Message list displays
  - [ ] ✅ Can read messages
  - [ ] ✅ Timestamps show correctly

- [ ] **Send Message**
  - [ ] Click compose/send message
  - [ ] Enter message text
  - [ ] Submit
  - [ ] ✅ Message sent successfully
  - [ ] ✅ Appears in message list
  - [ ] ✅ Landlord can see message

### Announcements
- [ ] **View Announcements**
  - [ ] Navigate to Announcements tab
  - [ ] ✅ Announcement list displays
  - [ ] ✅ Urgent announcements highlighted
  - [ ] ✅ Can read full announcement

### Lease Extensions
- [ ] **Request Extension**
  - [ ] Navigate to Extensions tab
  - [ ] Click request extension
  - [ ] Select new end date
  - [ ] Enter reason
  - [ ] Submit request
  - [ ] ✅ Request submitted successfully
  - [ ] ✅ Appears in requests list
  - [ ] ✅ Status shows "pending"

### Consumable Catalog
- [ ] **View Catalog**
  - [ ] Navigate to Catalog tab
  - [ ] ✅ Consumable items display
  - [ ] ✅ Item names show
  - [ ] ✅ Prices show
  - [ ] ✅ Units show

- [ ] **Order Items**
  - [ ] Add item to cart
  - [ ] ✅ Cart updates
  - [ ] Adjust quantity
  - [ ] ✅ Total updates
  - [ ] Submit order
  - [ ] ✅ Order placed successfully
  - [ ] ✅ Consumption record created

### Theme and Language
- [ ] **Toggle Theme**
  - [ ] Switch to dark mode
  - [ ] ✅ All colors change appropriately
  - [ ] ✅ Text remains readable
  - [ ] Switch back to light mode
  - [ ] ✅ Returns to light theme

- [ ] **Change Language**
  - [ ] Switch to Kinyarwanda
  - [ ] ✅ All text translates
  - [ ] ✅ Navigation labels translate
  - [ ] Switch back to English
  - [ ] ✅ Returns to English

---

## 🏢 Landlord Dashboard Testing (60 minutes)

### Dashboard Overview
- [ ] **Dashboard Loads**
  - [ ] Sign in as landlord
  - [ ] ✅ Dashboard displays without errors
  - [ ] ✅ Statistics load

### Statistics Cards
- [ ] **View Stats**
  - [ ] ✅ Total Properties shows correct count
  - [ ] ✅ Total Rooms shows correct count
  - [ ] ✅ Occupied Rooms shows correct count
  - [ ] ✅ Total Tenants shows correct count
  - [ ] ✅ Total Revenue shows correct amount
  - [ ] ✅ Occupancy Rate calculated correctly

### Revenue Charts
- [ ] **View Revenue Chart**
  - [ ] Navigate to Charts tab
  - [ ] ✅ Chart displays
  - [ ] ✅ Monthly data shows
  - [ ] ✅ Can read chart labels
  - [ ] ✅ Data appears accurate

### Payment Status
- [ ] **View Payment Breakdown**
  - [ ] ✅ Paid count shows
  - [ ] ✅ Pending count shows
  - [ ] ✅ Overdue count shows
  - [ ] ✅ Percentages calculated correctly

### Upcoming Due Dates
- [ ] **View Due Dates**
  - [ ] Navigate to Due Dates tab
  - [ ] ✅ List of upcoming payments shows
  - [ ] ✅ Tenant names display
  - [ ] ✅ Amounts display
  - [ ] ✅ Due dates display
  - [ ] ✅ Sorted by date

### Properties Management
- [ ] **View Properties**
  - [ ] Click Properties from sidebar
  - [ ] ✅ Properties page loads
  - [ ] ✅ Property list displays
  - [ ] ✅ Property details show
  - [ ] ✅ Room counts correct

- [ ] **View Property Details**
  - [ ] Click on a property
  - [ ] ✅ Floors display
  - [ ] ✅ Rooms display per floor
  - [ ] ✅ Room status shows (vacant/occupied/maintenance)
  - [ ] ✅ Tenant names show for occupied rooms

- [ ] **Add New Property**
  - [ ] Click Add Property
  - [ ] Fill in all fields
  - [ ] Submit
  - [ ] ✅ Property created successfully
  - [ ] ✅ Appears in property list

### Tenants Management
- [ ] **View Tenants**
  - [ ] Click Tenants from sidebar
  - [ ] ✅ Tenants page loads
  - [ ] ✅ Tenant list displays
  - [ ] ✅ Tenant details show
  - [ ] ✅ Room assignments show

- [ ] **View Tenant Details**
  - [ ] Click on a tenant
  - [ ] ✅ Full details display
  - [ ] ✅ Payment history shows
  - [ ] ✅ Lease information shows

- [ ] **Add New Tenant**
  - [ ] Click Add Tenant
  - [ ] Fill in all fields
  - [ ] Assign to room
  - [ ] Submit
  - [ ] ✅ Tenant created successfully
  - [ ] ✅ Appears in tenant list
  - [ ] ✅ Room status updated to "occupied"

### Payments Management
- [ ] **View Payments**
  - [ ] Click Payments from sidebar
  - [ ] ✅ Payments page loads
  - [ ] ✅ Payment list displays
  - [ ] ✅ Can filter by date
  - [ ] ✅ Can search by tenant

- [ ] **Record Payment**
  - [ ] Click Record Payment
  - [ ] Select tenant
  - [ ] Select room
  - [ ] Enter amount
  - [ ] Select payment method
  - [ ] Submit
  - [ ] ✅ Payment recorded successfully
  - [ ] ✅ Appears in payment list
  - [ ] ✅ Dashboard stats update

### Managers Management
- [ ] **View Managers**
  - [ ] Click Managers from sidebar
  - [ ] ✅ Managers page loads
  - [ ] ✅ Manager list displays
  - [ ] ✅ Assigned properties show

- [ ] **Assign Manager to Property**
  - [ ] Select manager
  - [ ] Select property
  - [ ] Assign
  - [ ] ✅ Assignment successful
  - [ ] ✅ Manager can now access property

---

## 👨‍💼 Manager Dashboard Testing (30 minutes)

### Access Restrictions
- [ ] **Sign In as Manager**
  - [ ] Sign in with manager account
  - [ ] ✅ Dashboard loads

### Verify Limited Access
- [ ] **Can See Assigned Properties Only**
  - [ ] Navigate to Properties
  - [ ] ✅ Only assigned properties display
  - [ ] ✅ Cannot see other landlords' properties
  - [ ] ✅ Cannot see unassigned properties

- [ ] **Can Manage Assigned Properties**
  - [ ] View property details
  - [ ] ✅ Can see all property information
  - [ ] ✅ Can view rooms
  - [ ] ✅ Can view tenants in property

- [ ] **Can Record Payments**
  - [ ] Navigate to Payments
  - [ ] Record payment for assigned property tenant
  - [ ] ✅ Payment recorded successfully
  - [ ] ✅ Only sees payments for assigned properties

### Verify Cannot Access
- [ ] **Cannot Add Properties**
  - [ ] ✅ Add Property button not visible or disabled
  
- [ ] **Cannot Delete Properties**
  - [ ] ✅ Delete options not available

- [ ] **Cannot Manage Other Properties**
  - [ ] Try accessing URL for non-assigned property (if possible)
  - [ ] ✅ Access denied or empty data

---

## 👑 Admin Dashboard Testing (45 minutes)

### Platform-Wide Access
- [ ] **Sign In as Admin**
  - [ ] Use admin@icumbi.com
  - [ ] ✅ Admin dashboard loads

### Dashboard Statistics
- [ ] **View Platform Stats**
  - [ ] ✅ Total Properties (all landlords)
  - [ ] ✅ Total Rooms (all properties)
  - [ ] ✅ Total Tenants (all properties)
  - [ ] ✅ Total Revenue (platform-wide)
  - [ ] ✅ Number of Landlords
  - [ ] ✅ Number of Managers

### View All Landlords
- [ ] **Landlords List**
  - [ ] Navigate to Landlords page
  - [ ] ✅ All landlords display
  - [ ] ✅ Landlord details show
  - [ ] ✅ Property counts per landlord

### View All Properties
- [ ] **Properties List**
  - [ ] Navigate to Properties page
  - [ ] ✅ ALL properties display (from all landlords)
  - [ ] ✅ Can see landlord name per property
  - [ ] ✅ Can view property details

### View All Tenants
- [ ] **Tenants List**
  - [ ] Navigate to Tenants page
  - [ ] ✅ ALL tenants display (from all properties)
  - [ ] ✅ Can see property assignment
  - [ ] ✅ Can view tenant details

### View All Managers
- [ ] **Managers List**
  - [ ] Navigate to Managers page
  - [ ] ✅ ALL managers display
  - [ ] ✅ Can see assigned landlord
  - [ ] ✅ Can see assigned properties

### View All Payments
- [ ] **Payments List**
  - [ ] Navigate to Payments page
  - [ ] ✅ ALL payments display (platform-wide)
  - [ ] ✅ Can filter by landlord
  - [ ] ✅ Can filter by property
  - [ ] ✅ Can see payment trends

### Urgent Items
- [ ] **View Urgent Payments**
  - [ ] Navigate to Urgent tab
  - [ ] ✅ Overdue payments list shows
  - [ ] ✅ Sorted by urgency
  - [ ] ✅ Landlord contact info available

---

## 📱 Mobile Responsiveness Testing (30 minutes)

### Different Screen Sizes
- [ ] **Small Phone (iPhone SE, 375x667)**
  - [ ] ✅ All text readable
  - [ ] ✅ Buttons accessible
  - [ ] ✅ No horizontal scroll
  - [ ] ✅ Forms usable

- [ ] **Medium Phone (iPhone 12, 390x844)**
  - [ ] ✅ Layout looks good
  - [ ] ✅ All features accessible
  - [ ] ✅ Cards properly sized

- [ ] **Large Phone (iPhone 14 Pro Max, 428x926)**
  - [ ] ✅ Content well-distributed
  - [ ] ✅ No wasted space
  - [ ] ✅ Readable and usable

- [ ] **Tablet (iPad, 768x1024)**
  - [ ] ✅ Layout adapts appropriately
  - [ ] ✅ All features work
  - [ ] ✅ Good use of space

### Orientations
- [ ] **Portrait Mode**
  - [ ] ✅ All screens work in portrait
  - [ ] ✅ Navigation accessible
  - [ ] ✅ Content readable

- [ ] **Landscape Mode**
  - [ ] ✅ All screens work in landscape
  - [ ] ✅ Layout adapts
  - [ ] ✅ No content cut off

---

## 🔒 Security Testing (30 minutes)

### Role-Based Access Control
- [ ] **Tenant Restrictions**
  - [ ] Tenant cannot see other tenants' data
  - [ ] Tenant cannot access landlord features
  - [ ] Tenant cannot see property management

- [ ] **Landlord Restrictions**
  - [ ] Landlord can only see own properties
  - [ ] Landlord cannot see other landlords' data
  - [ ] Landlord cannot access admin features

- [ ] **Manager Restrictions**
  - [ ] Manager can only see assigned properties
  - [ ] Manager cannot add/delete properties
  - [ ] Manager cannot see unassigned properties

- [ ] **Admin Access**
  - [ ] Admin can see all data
  - [ ] Admin has no restrictions
  - [ ] Admin cannot be impersonated

### Data Integrity
- [ ] **RLS Policies Working**
  - [ ] Users only see authorized data
  - [ ] No unauthorized data leakage
  - [ ] Database queries properly filtered

---

## 🌐 Network Testing (15 minutes)

### Offline Scenarios
- [ ] **App Behavior When Offline**
  - [ ] Turn off internet
  - [ ] Try loading dashboard
  - [ ] ✅ Appropriate error message shows
  - [ ] ✅ App doesn't crash
  - [ ] Turn on internet
  - [ ] ✅ Data loads automatically

### Slow Connection
- [ ] **Slow Network Behavior**
  - [ ] Throttle network to 3G
  - [ ] Try loading data
  - [ ] ✅ Loading indicators show
  - [ ] ✅ User knows data is loading
  - [ ] ✅ Data eventually loads

### Connection Loss During Operation
- [ ] **Mid-Operation Network Loss**
  - [ ] Start submitting form
  - [ ] Disconnect internet mid-submission
  - [ ] ✅ Error message shows
  - [ ] ✅ Data not corrupted
  - [ ] ✅ Can retry when back online

---

## 🐛 Error Handling Testing (20 minutes)

### Form Errors
- [ ] **Invalid Inputs**
  - [ ] Try submitting empty forms
  - [ ] ✅ Validation errors show
  - [ ] Try invalid email format
  - [ ] ✅ Format error shows
  - [ ] Try weak password
  - [ ] ✅ Password strength error shows

### Server Errors
- [ ] **Handle Server Errors**
  - [ ] Simulate server error (if possible)
  - [ ] ✅ User-friendly error message
  - [ ] ✅ Option to retry
  - [ ] ✅ App doesn't crash

### Data Loading Errors
- [ ] **Handle Empty States**
  - [ ] View page with no data
  - [ ] ✅ Empty state message shows
  - [ ] ✅ Suggestions provided
  - [ ] ✅ Not a blank screen

---

## ✅ Final Checks

### Performance
- [ ] App loads in < 3 seconds
- [ ] Dashboard renders smoothly
- [ ] No lag when scrolling
- [ ] Forms submit quickly
- [ ] Charts render without delay

### User Experience
- [ ] All buttons respond to touch
- [ ] No confusing error messages
- [ ] Navigation is intuitive
- [ ] Theme changes smoothly
- [ ] Language changes work correctly

### Data Accuracy
- [ ] Statistics are correct
- [ ] Payment calculations accurate
- [ ] Date calculations correct
- [ ] Occupancy rates accurate

---

## 📊 Testing Summary

After completing this checklist, fill in your results:

**Total Tests:** _______  
**Passed:** _______  
**Failed:** _______  
**Blocked:** _______  

**Critical Issues Found:** _______  
**Medium Issues Found:** _______  
**Minor Issues Found:** _______  

**Ready for Production?** ☐ Yes ☐ No ☐ With Fixes

---

## 🚀 Next Steps After Testing

1. Document all bugs found in BUG_REPORT.md
2. Prioritize bugs (Critical, High, Medium, Low)
3. Fix critical and high priority bugs
4. Re-test fixed issues
5. User acceptance testing
6. Deploy to production!

---

**Testing completed by:** __________________  
**Date:** __________________  
**Tested on devices:** __________________  
**Overall assessment:** __________________

