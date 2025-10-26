-- ============================================================================
-- ICUMBI - STORAGE BUCKET SETUP FOR PROPERTY IMAGES
-- ============================================================================
-- Run this script in Supabase SQL Editor to set up image storage
-- This creates the storage bucket and configures permissions
-- ============================================================================

-- Step 1: Create the storage bucket for property images
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
  'property-images',
  'property-images',
  true, -- Make bucket public so images can be viewed without auth
  5242880, -- 5MB file size limit
  ARRAY['image/jpeg', 'image/jpg', 'image/png', 'image/webp', 'image/gif']
)
ON CONFLICT (id) DO UPDATE SET
  public = true,
  file_size_limit = 5242880,
  allowed_mime_types = ARRAY['image/jpeg', 'image/jpg', 'image/png', 'image/webp', 'image/gif'];

-- Step 2: Create RLS policies for the storage bucket

-- Policy 1: Allow authenticated users to upload images
CREATE POLICY "Allow authenticated users to upload property images"
ON storage.objects
FOR INSERT
TO authenticated
WITH CHECK (
  bucket_id = 'property-images' AND
  -- Only allow users to upload to their own folder (user_id/filename)
  (storage.foldername(name))[1] = auth.uid()::text
);

-- Policy 2: Allow public read access to property images
CREATE POLICY "Allow public read access to property images"
ON storage.objects
FOR SELECT
TO public
USING (bucket_id = 'property-images');

-- Policy 3: Allow users to update their own images
CREATE POLICY "Allow users to update their own property images"
ON storage.objects
FOR UPDATE
TO authenticated
USING (
  bucket_id = 'property-images' AND
  (storage.foldername(name))[1] = auth.uid()::text
)
WITH CHECK (
  bucket_id = 'property-images' AND
  (storage.foldername(name))[1] = auth.uid()::text
);

-- Policy 4: Allow users to delete their own images
CREATE POLICY "Allow users to delete their own property images"
ON storage.objects
FOR DELETE
TO authenticated
USING (
  bucket_id = 'property-images' AND
  (storage.foldername(name))[1] = auth.uid()::text
);

-- ============================================================================
-- VERIFICATION QUERIES
-- ============================================================================

-- Check if bucket was created successfully
SELECT * FROM storage.buckets WHERE name = 'property-images';

-- Check if policies were created successfully
SELECT * FROM pg_policies 
WHERE tablename = 'objects' 
AND policyname LIKE '%property images%';

-- ============================================================================
-- TEST QUERIES (Optional)
-- ============================================================================

-- Test if bucket is accessible (should return the bucket info)
SELECT id, name, public, file_size_limit, allowed_mime_types 
FROM storage.buckets 
WHERE name = 'property-images';

-- ============================================================================
-- TROUBLESHOOTING
-- ============================================================================

-- If you need to delete and recreate the bucket (WARNING: This deletes all images!)
/*
-- First delete all objects in the bucket
DELETE FROM storage.objects WHERE bucket_id = 'property-images';

-- Then delete the bucket
DELETE FROM storage.buckets WHERE id = 'property-images';

-- Now you can run the setup script again
*/

-- ============================================================================
-- NOTES
-- ============================================================================
-- 1. The bucket is set to PUBLIC, meaning images can be viewed without auth
-- 2. Users can only upload/modify/delete images in their own folder
-- 3. File size limit is 5MB per image
-- 4. Only image files (JPEG, PNG, WEBP, GIF) are allowed
-- 5. Images are stored in a folder structure: {user_id}/{filename}
-- ============================================================================

