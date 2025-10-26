# 🚀 Quick Fix Instructions - Image Upload Issue

## ⚡ Fast Track Solution

Follow these 3 simple steps to fix the image upload issue:

### Step 1: Run SQL Script in Supabase (2 minutes)

1. Go to https://supabase.com/dashboard
2. Open your project
3. Click **SQL Editor** in the left sidebar
4. Copy and paste the contents of `setup_storage_bucket.sql`
5. Click **Run** or press `Ctrl+Enter`

✅ **Expected Result**: You should see "Success. No rows returned"

### Step 2: Verify Storage Bucket (30 seconds)

1. Click **Storage** in the left sidebar
2. You should see a bucket named `property-images`
3. Click on it to verify:
   - Public: ✅ Yes
   - File size limit: 5MB

### Step 3: Restart Your App (1 minute)

```bash
# Stop the current expo server (Ctrl+C)
# Then run:
npx expo start --clear
```

## 🎉 That's It!

Try uploading a property image again. You should see detailed logs in the console showing the upload progress.

## ⚠️ Still Not Working?

Check these common issues:

### Issue 1: Permission Errors
- Make sure you're logged in as a **landlord** role
- Check console logs for "❌" emoji indicators

### Issue 2: Camera/Gallery Not Opening
- Go to phone Settings → Apps → Your App → Permissions
- Enable Camera and Photos/Gallery permissions

### Issue 3: "Storage bucket not configured"
- Re-run the SQL script from Step 1
- Wait 30 seconds for Supabase to process
- Try again

## 📱 Testing Tips

1. **Check Console Logs**:
   - 🖼️ = Upload started
   - 📖 = Reading file
   - 🔄 = Converting to blob
   - 📤 = Uploading to Supabase
   - ✅ = Success!
   - ❌ = Error (read the message)

2. **Try Both Methods**:
   - Take a photo with camera
   - Select from gallery

3. **Check Image Size**:
   - Must be under 5MB
   - JPEG, PNG, WEBP, or GIF format

## 🆘 Need More Help?

See the detailed guide: `IMAGE_UPLOAD_FIX_GUIDE.md`

---

**Time to Fix**: ~3 minutes
**Difficulty**: Easy ⭐
**Impact**: Fixes all image upload issues ✅

