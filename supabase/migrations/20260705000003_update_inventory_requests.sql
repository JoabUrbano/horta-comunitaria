-- 1. optional tool_id
ALTER TABLE public.inventory_requests ALTER COLUMN tool_id DROP NOT NULL;

-- 2. add seeds/plants column
ALTER TABLE public.inventory_requests ADD COLUMN seed_inventory_id UUID REFERENCES public.seed_inventory(id) ON DELETE CASCADE;