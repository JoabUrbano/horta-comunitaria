-- Add event_status enum and status column to public.events

CREATE TYPE public.event_status AS ENUM ('scheduled', 'completed', 'cancelled');

ALTER TABLE public.events 
ADD COLUMN status public.event_status NOT NULL DEFAULT 'scheduled';
