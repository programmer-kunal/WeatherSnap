-- ==============================================================================
-- WeatherSnap: 2-Day Rolling Retention & Expiration-Aware Cleanup Policies
-- Target: Supabase PostgreSQL (Public Schema & Storage)
-- Retention Window: Today & Yesterday (created_at >= start of yesterday UTC)
-- Expired: created_at < ((now() AT TIME ZONE 'UTC')::date - INTERVAL '1 day')
-- ==============================================================================

-- 1. Table RLS: Allow authenticated users to delete their own reports OR any expired report
DROP POLICY IF EXISTS "Users can delete only their own reports" ON public.community_reports;
DROP POLICY IF EXISTS "Users can delete own or expired reports" ON public.community_reports;
CREATE POLICY "Users can delete own or expired reports"
    ON public.community_reports
    FOR DELETE
    TO authenticated
    USING (
        auth.uid() IS NOT NULL
        AND (
            user_id = auth.uid()
            OR created_at < ((now() AT TIME ZONE 'UTC')::date - INTERVAL '1 day')
        )
    );

-- 2. Storage RLS: Allow authenticated users to inspect metadata and delete photos
-- from 'report-photos' if they are the owner OR if the photo object is expired.
-- Note: 'storage.objects' contains 'created_at timestamptz' and 'name text'.
-- For 'report-photos', object path is: {user_id}/{unique_filename}.jpg

-- Policy A: SELECT metadata on storage.objects
DROP POLICY IF EXISTS "Users can view own report photos metadata" ON storage.objects;
DROP POLICY IF EXISTS "Users can view own or expired report photos metadata" ON storage.objects;
CREATE POLICY "Users can view own or expired report photos metadata"
    ON storage.objects
    FOR SELECT
    TO authenticated
    USING (
        bucket_id = 'report-photos'
        AND auth.uid() IS NOT NULL
        AND (
            (storage.foldername(name))[1] = auth.uid()::text
            OR created_at < ((now() AT TIME ZONE 'UTC')::date - INTERVAL '1 day')
        )
    );

-- Policy B: DELETE from storage.objects via Storage API
DROP POLICY IF EXISTS "Users can delete only their own report photos" ON storage.objects;
DROP POLICY IF EXISTS "Users can delete own or expired report photos" ON storage.objects;
CREATE POLICY "Users can delete own or expired report photos"
    ON storage.objects
    FOR DELETE
    TO authenticated
    USING (
        bucket_id = 'report-photos'
        AND auth.uid() IS NOT NULL
        AND (
            (storage.foldername(name))[1] = auth.uid()::text
            OR created_at < ((now() AT TIME ZONE 'UTC')::date - INTERVAL '1 day')
        )
    );
