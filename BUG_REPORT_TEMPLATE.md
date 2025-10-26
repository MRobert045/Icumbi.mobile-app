# 🐛 Bug Report Template

Use this template to report bugs found during testing.

---

## Bug #___ - [Short Description]

**Date Reported:** YYYY-MM-DD  
**Reported By:** [Your Name]  
**Severity:** ☐ Critical ☐ High ☐ Medium ☐ Low  
**Status:** ☐ Open ☐ In Progress ☐ Fixed ☐ Verified ☐ Closed  

---

### Summary
Brief one-line description of the bug

---

### Environment
- **Device:** iPhone 12 / Samsung Galaxy S21 / Emulator
- **OS Version:** iOS 16.0 / Android 12
- **App Version:** v2.0.0
- **Network:** WiFi / 4G / Offline

---

### Steps to Reproduce
1. Step one
2. Step two
3. Step three
4. ...

---

### Expected Behavior
Describe what should happen

---

### Actual Behavior
Describe what actually happens

---

### Screenshots/Video
[Attach screenshots or screen recording if available]

---

### Console Logs
```
Paste relevant console/error logs here
```

---

### User Impact
How does this affect users?
- [ ] Blocks critical functionality
- [ ] Causes data loss
- [ ] Makes feature unusable
- [ ] Minor inconvenience
- [ ] Visual issue only

---

### Frequency
How often does this occur?
- [ ] Always (100%)
- [ ] Often (>75%)
- [ ] Sometimes (25-75%)
- [ ] Rarely (<25%)
- [ ] Once

---

### Workaround
Is there a temporary workaround?
- [ ] Yes (describe below)
- [ ] No

**Workaround description:**
[If yes, describe the workaround]

---

### Suggested Fix
If you have ideas on how to fix:

---

### Related Issues
Link to any related bugs:
- Bug #___
- Bug #___

---

## Priority Assessment

**Business Impact:** ☐ High ☐ Medium ☐ Low  
**User Experience Impact:** ☐ High ☐ Medium ☐ Low  
**Fix Difficulty:** ☐ Easy ☐ Medium ☐ Hard  

**Should fix before launch?** ☐ Yes ☐ No ☐ Maybe

---

## Resolution

**Fixed By:** [Developer Name]  
**Fix Date:** YYYY-MM-DD  
**Files Changed:**
- file1.tsx
- file2.tsx

**Fix Description:**
Describe what was changed to fix the bug

---

**Verified By:** [Tester Name]  
**Verification Date:** YYYY-MM-DD  
**Status:** ☐ Verified ☐ Not Fixed ☐ Needs Re-testing

---

# Bug Report Examples

---

## Example Bug #1 - Sign-in crashes with long passwords

**Date Reported:** 2025-10-25  
**Reported By:** John Doe  
**Severity:** ☑ Critical ☐ High ☐ Medium ☐ Low  
**Status:** ☑ Open ☐ In Progress ☐ Fixed ☐ Verified ☐ Closed  

### Summary
App crashes when user enters password longer than 50 characters during sign-in

### Environment
- **Device:** iPhone 12
- **OS Version:** iOS 16.0
- **App Version:** v2.0.0
- **Network:** WiFi

### Steps to Reproduce
1. Open app
2. Navigate to Sign In screen
3. Select "Tenant" role
4. Enter valid email
5. Enter password longer than 50 characters
6. Tap "Sign In" button
7. App crashes

### Expected Behavior
App should handle long passwords gracefully, either:
- Accept the password if valid
- Show validation error if too long
- Not crash

### Actual Behavior
App immediately crashes with no error message. User returns to phone home screen.

### Console Logs
```
ERROR: String too long for text input
at TextInput.onChange (TextInput.tsx:245)
Fatal Exception: RangeError
```

### User Impact
- [x] Blocks critical functionality (cannot sign in)
- [ ] Causes data loss
- [x] Makes feature unusable
- [ ] Minor inconvenience
- [ ] Visual issue only

### Frequency
- [x] Always (100%)

### Workaround
- [x] Yes

**Workaround description:**
User must use a password shorter than 50 characters. Can reset password to shorter version.

### Suggested Fix
Add maxLength={50} to password input field and show validation message

### Priority Assessment
**Business Impact:** ☑ High ☐ Medium ☐ Low  
**User Experience Impact:** ☑ High ☐ Medium ☐ Low  
**Fix Difficulty:** ☑ Easy ☐ Medium ☐ Hard  
**Should fix before launch?** ☑ Yes

---

## Example Bug #2 - Dashboard stats show wrong occupancy rate

**Date Reported:** 2025-10-25  
**Reported By:** Jane Smith  
**Severity:** ☐ Critical ☑ High ☐ Medium ☐ Low  
**Status:** ☐ Open ☑ In Progress ☐ Fixed ☐ Verified ☐ Closed  

### Summary
Landlord dashboard shows occupancy rate as 150% instead of correct 75%

### Environment
- **Device:** Samsung Galaxy S21
- **OS Version:** Android 12
- **App Version:** v2.0.0
- **Network:** 4G

### Steps to Reproduce
1. Sign in as landlord with multiple properties
2. Have exactly 8 total rooms
3. Have exactly 6 occupied rooms
4. View dashboard
5. Observe occupancy rate

### Expected Behavior
Occupancy rate should show 75% (6/8 rooms occupied)

### Actual Behavior
Occupancy rate shows 150%

### Screenshots/Video
[Screenshot showing 150% occupancy rate]

### Console Logs
```
Calculating occupancy: 6 / 8 * 200 = 150
```

### User Impact
- [ ] Blocks critical functionality
- [ ] Causes data loss
- [ ] Makes feature unusable
- [x] Minor inconvenience (data is wrong but doesn't block usage)
- [ ] Visual issue only

### Frequency
- [x] Always (100%)

### Workaround
- [x] Yes

**Workaround description:**
Landlord can manually calculate correct rate or view individual property stats

### Suggested Fix
Formula appears to be multiplying by 200 instead of 100. Change:
```typescript
// FROM:
const occupancyRate = (occupied / total) * 200

// TO:
const occupancyRate = (occupied / total) * 100
```

### Priority Assessment
**Business Impact:** ☐ High ☑ Medium ☐ Low  
**User Experience Impact:** ☑ High ☐ Medium ☐ Low  
**Fix Difficulty:** ☑ Easy ☐ Medium ☐ Hard  
**Should fix before launch?** ☑ Yes

---

# Bug Tracking Summary

## Critical Bugs (Must Fix Before Launch)
- [ ] Bug #1 - Sign-in crashes with long passwords
- [ ] Bug #___
- [ ] Bug #___

## High Priority Bugs (Should Fix Before Launch)
- [ ] Bug #2 - Wrong occupancy rate calculation
- [ ] Bug #___
- [ ] Bug #___

## Medium Priority Bugs (Fix If Time Allows)
- [ ] Bug #___
- [ ] Bug #___

## Low Priority Bugs (Can Fix After Launch)
- [ ] Bug #___
- [ ] Bug #___

---

## Bug Statistics

**Total Bugs Found:** ___  
**Critical:** ___  
**High:** ___  
**Medium:** ___  
**Low:** ___  

**Status Breakdown:**
- Open: ___
- In Progress: ___
- Fixed: ___
- Verified: ___
- Closed: ___

**Target for Launch:**
- Critical bugs: 0
- High priority bugs: 0
- Medium priority bugs: < 3
- Low priority bugs: Any number acceptable

---

## Notes for Developers

### Common Issues Found
1. [Pattern or trend noticed]
2. [Pattern or trend noticed]

### Testing Recommendations
1. [Suggestion for better testing]
2. [Suggestion for better testing]

### Code Quality Observations
1. [General observation]
2. [General observation]

---

**Remember to be detailed and specific when reporting bugs!**  
**Good bug reports help developers fix issues faster!** 🚀

