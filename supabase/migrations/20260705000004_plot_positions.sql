-- Add position coordinates to plots table for flexible mapping
ALTER TABLE public.plots 
ADD COLUMN position_x DOUBLE PRECISION,
ADD COLUMN position_y DOUBLE PRECISION;
