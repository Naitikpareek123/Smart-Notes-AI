-- ==============================================================================
-- SmartNotes AI: Supabase Storage Buckets & Policies
-- ==============================================================================

-- 1. Create Storage Buckets if they don't already exist
INSERT INTO storage.buckets (id, name, public)
VALUES
    ('documents', 'documents', false),
    ('voice_recordings', 'voice_recordings', false),
    ('avatars', 'avatars', true)
ON CONFLICT (id) DO NOTHING;

-- 2. Documents Bucket Policies
-- Users can only upload, read, and delete documents inside their own user folder: <user_id>/<filename>
DROP POLICY IF EXISTS "Users can upload their own documents" ON storage.objects;
CREATE POLICY "Users can upload their own documents" ON storage.objects
FOR INSERT TO authenticated WITH CHECK (
    bucket_id = 'documents' AND
    (storage.foldername(name))[1] = auth.uid()::text
);

DROP POLICY IF EXISTS "Users can read their own documents" ON storage.objects;
CREATE POLICY "Users can read their own documents" ON storage.objects
FOR SELECT TO authenticated USING (
    bucket_id = 'documents' AND
    (storage.foldername(name))[1] = auth.uid()::text
);

DROP POLICY IF EXISTS "Users can delete their own documents" ON storage.objects;
CREATE POLICY "Users can delete their own documents" ON storage.objects
FOR DELETE TO authenticated USING (
    bucket_id = 'documents' AND
    (storage.foldername(name))[1] = auth.uid()::text
);

-- 3. Voice Recordings Bucket Policies
DROP POLICY IF EXISTS "Users can upload their own voice recordings" ON storage.objects;
CREATE POLICY "Users can upload their own voice recordings" ON storage.objects
FOR INSERT TO authenticated WITH CHECK (
    bucket_id = 'voice_recordings' AND
    (storage.foldername(name))[1] = auth.uid()::text
);

DROP POLICY IF EXISTS "Users can read their own voice recordings" ON storage.objects;
CREATE POLICY "Users can read their own voice recordings" ON storage.objects
FOR SELECT TO authenticated USING (
    bucket_id = 'voice_recordings' AND
    (storage.foldername(name))[1] = auth.uid()::text
);

DROP POLICY IF EXISTS "Users can delete their own voice recordings" ON storage.objects;
CREATE POLICY "Users can delete their own voice recordings" ON storage.objects
FOR DELETE TO authenticated USING (
    bucket_id = 'voice_recordings' AND
    (storage.foldername(name))[1] = auth.uid()::text
);

-- 4. Avatars Bucket Policies
DROP POLICY IF EXISTS "Users can upload their own avatar" ON storage.objects;
CREATE POLICY "Users can upload their own avatar" ON storage.objects
FOR INSERT TO authenticated WITH CHECK (
    bucket_id = 'avatars' AND
    (storage.foldername(name))[1] = auth.uid()::text
);

DROP POLICY IF EXISTS "Users can update their own avatar" ON storage.objects;
CREATE POLICY "Users can update their own avatar" ON storage.objects
FOR UPDATE TO authenticated USING (
    bucket_id = 'avatars' AND
    (storage.foldername(name))[1] = auth.uid()::text
);

DROP POLICY IF EXISTS "Public can view avatars" ON storage.objects;
CREATE POLICY "Public can view avatars" ON storage.objects
FOR SELECT TO public USING (
    bucket_id = 'avatars'
);
