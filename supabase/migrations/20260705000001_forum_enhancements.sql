-- Add reply_to_id and is_pinned to forum_messages
ALTER TABLE public.forum_messages
ADD COLUMN reply_to_id UUID REFERENCES public.forum_messages(id) ON DELETE SET NULL,
ADD COLUMN is_pinned BOOLEAN NOT NULL DEFAULT false;

-- Create an index to quickly fetch pinned messages (optional but good practice)
CREATE INDEX IF NOT EXISTS idx_forum_messages_garden_pinned ON public.forum_messages(garden_id) WHERE is_pinned = true;
