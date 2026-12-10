-- R1: alertas de estoque e validade.
-- Validade e estoque mínimo por item. Valores padrão mantêm os dados atuais
-- válidos: sem validade informada e sem mínimo (0 = sem alerta de estoque).
ALTER TABLE public.seed_inventory
  ADD COLUMN IF NOT EXISTS expiry_date DATE,
  ADD COLUMN IF NOT EXISTS min_quantity INTEGER NOT NULL DEFAULT 0 CHECK (min_quantity >= 0);

ALTER TABLE public.tools
  ADD COLUMN IF NOT EXISTS min_quantity INTEGER NOT NULL DEFAULT 0 CHECK (min_quantity >= 0);
