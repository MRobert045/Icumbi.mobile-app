# Image Upload Fix Guide

## Issue Summary
The image upload was failing with the error: **"Cannot read property 'Base64' of undefined"**

This issue has been resolved with the following fixes:

## What Was Fixed

### 1. FileSystem Encoding Issue
- **Problem**: The `FileSystem.EncodingType.Base64` was undefined in newer versions of expo-file-system
- **Solution**: Added fallback logic to handle different expo-file-system versions
- **File Modified**: `src/lib/helpers.ts`

### 2. Storage Bucket Setup
- **Problem**: The `property-images` storage bucket may not exist or have proper permissions
- **Solution**: Created SQL script to set up the bucket and RLS policies
- **File Created**: `setup_storage_bucket.sql`

### 3. Enhanced Error Handling
- **Problem**: Generic error messages made debugging difficult
- **Solution**: Added detailed logging and user-friendly error messages
- **File Modified**: `src/lib/helpers.ts`

## Setup Instructions

### Step 1: Set Up Supabase Storage Bucket

1. Open your Supabase project dashboard: https://supabase.com/dashboard
2. Navigate to the **SQL Editor** section
3. Open the file `setup_storage_bucket.sql` from your project root
4. Copy the entire SQL script and paste it into the SQL Editor
5. Click **Run** to execute the script
6. Verify the bucket was created by running:
   ```sql
   SELECT * FROM storage.buckets WHERE name = 'property-images';
   ```

### Step 2: Verify Storage Bucket in Supabase Dashboard

1. In your Supabase project, go to **Storage** section
2. You should see a bucket named `property-images`
3. Click on the bucket to verify it's public and has the correct settings:
   - **Public**: Yes
   - **File size limit**: 5MB
   - **Allowed MIME types**: image/jpeg, image/png, image/webp, image/gif

### Step 3: Test the App

1. Rebuild your app:
   ```bash
   npx expo start --clear
   ```

2. Try to add a new property with an image
3. Check the console logs for detailed information about the upload process
   - Look for logs starting with 🖼️, 📖, 🔄, 📤, ✅, or ❌

## Troubleshooting

### Error: "Storage bucket not configured"
**Solution**: Run the `setup_storage_bucket.sql` script in Supabase SQL Editor

### Error: "Permission denied"
**Solution**: 
1. Check that you're logged in as a landlord
2. Verify RLS policies are correctly set up by running:
   ```sql
   SELECT * FROM pg_policies WHERE tablename = 'objects';
   ```

### Error: "Image file is too large"
**Solution**: 
- Compress the image before uploading
- The maximum file size is 5MB

### Error: "Failed to read image file"
**Solution**:
1. Make sure you've granted camera and photo library permissions
2. Check that expo-file-system is properly installed:
   ```bash
   npm install expo-file-system@~19.0.17
   ```
3. Clear cache and rebuild:
   ```bash
   npx expo start --clear
   ```

### Still Having Issues?

1. **Check Console Logs**: 
   - The app now logs detailed information about each step of the upload process
   - Look for errors in the Expo console

2. **Verify User Authentication**:
   ```sql
   SELECT id, email, role FROM users WHERE id = 'YOUR_USER_ID';
   ```

3. **Check Supabase Storage Logs**:
   - Go to Supabase Dashboard → Storage → Logs
   - Look for failed upload attempts

4. **Test Storage Bucket Directly**:
   - Try uploading a file directly in the Supabase Storage UI
   - This will verify if the bucket is working

## Technical Details

### Changes Made to `src/lib/helpers.ts`

1. **Added Encoding Fallback**:
   ```typescript
   const encoding = EncodingType?.Base64 || FileSystem.EncodingType?.Base64 || 'base64' as any
   ```

2. **Enhanced Logging**:
   - Added emoji-prefixed logs for easy tracking
   - Logs every step of the upload process
   - Detailed error information

3. **Better Error Messages**:
   - User-friendly error messages based on error type
   - Specific guidance for each error scenario

4. **File Size Validation**:
   - Checks file size before upload
   - Maximum 5MB per image

### Storage Bucket Structure

Images are stored in a user-specific folder structure:
```
property-images/
  ├── {user-id-1}/
  │   ├── property-1234567890-abc123.jpg
  │   ├── property-1234567891-def456.jpg
  │   └── ...
  ├── {user-id-2}/
  │   └── ...
  └── ...
```

### RLS Policies

1. **Insert Policy**: Users can only upload to their own folder
2. **Select Policy**: Public read access to all images
3. **Update Policy**: Users can only update their own images
4. **Delete Policy**: Users can only delete their own images

## Testing Checklist

- [ ] SQL script executed successfully
- [ ] Storage bucket appears in Supabase Dashboard
- [ ] Bucket is marked as PUBLIC
- [ ] RLS policies are created
- [ ] App rebuilt and cache cleared
- [ ] Camera permission granted
- [ ] Photo library permission granted
- [ ] Can select image from gallery
- [ ] Can capture image with camera
- [ ] Image uploads successfully
- [ ] Public URL is generated
- [ ] Image can be viewed in app

## Support

If you continue to experience issues after following this guide:

1. Check the Expo console for detailed error logs
2. Check Supabase Storage logs
3. Verify all SQL scripts ran successfully
4. Ensure you're using the correct Supabase project credentials

## Files Modified/Created

- ✅ `src/lib/helpers.ts` - Fixed encoding issue and added enhanced logging
- ✅ `setup_storage_bucket.sql` - SQL script to set up storage bucket
- ✅ `IMAGE_UPLOAD_FIX_GUIDE.md` - This guide

## Next Steps

After successful setup, you should be able to:
- Upload property images from camera
- Upload property images from gallery
- View uploaded images in property listings
- Delete/update images as needed

---

**Last Updated**: October 2025
**Version**: 2.0.0

