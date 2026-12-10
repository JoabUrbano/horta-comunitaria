-- Add soft delete and attachment columns
ALTER TABLE public.forum_messages
ADD COLUMN is_deleted BOOLEAN NOT NULL DEFAULT false,
ADD COLUMN attachment_url TEXT,
ADD COLUMN attachment_type TEXT;

-- Create storage bucket for forum attachments if not exists
INSERT INTO storage.buckets (id, name, public)
VALUES ('forum_attachments', 'forum_attachments', true)
ON CONFLICT (id) DO NOTHING;

-- Storage policies for forum_attachments
CREATE POLICY "Authenticated users can upload attachments" 
ON storage.objects FOR INSERT 
TO authenticated 
WITH CHECK ( bucket_id = 'forum_attachments' );

CREATE POLICY "Anyone can read attachments" 
ON storage.objects FOR SELECT 
TO public 
USING ( bucket_id = 'forum_attachments' );
