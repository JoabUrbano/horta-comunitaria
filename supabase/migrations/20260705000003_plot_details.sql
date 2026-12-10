-- Add name to plots
ALTER TABLE public.plots ADD COLUMN name TEXT;

-- Create storage bucket for plot images if not exists
INSERT INTO storage.buckets (id, name, public)
VALUES ('plot_images', 'plot_images', true)
ON CONFLICT (id) DO NOTHING;

-- Storage policies for plot_images
CREATE POLICY "Public plot images access"
ON storage.objects FOR SELECT
USING ( bucket_id = 'plot_images' );

CREATE POLICY "Authenticated users can upload plot images"
ON storage.objects FOR INSERT
TO authenticated
WITH CHECK ( bucket_id = 'plot_images' );

CREATE POLICY "Authenticated users can update plot images"
ON storage.objects FOR UPDATE
TO authenticated
USING ( bucket_id = 'plot_images' );
