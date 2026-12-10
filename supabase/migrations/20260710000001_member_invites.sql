-- R3: cadastro e convite de pessoas pelo coordenador.
-- O coordenador informa e-mail e perfil. Se a pessoa já tem conta, entra no
-- jardim na hora; se não tem, o convite fica guardado e ela entra sozinha
-- (com o perfil definido) quando criar a conta com esse e-mail.

CREATE TABLE IF NOT EXISTS public.garden_invites (
  garden_id UUID NOT NULL REFERENCES public.gardens(id) ON DELETE CASCADE,
  email TEXT NOT NULL,
  role user_role NOT NULL DEFAULT 'volunteer',
  invited_by UUID REFERENCES public.users(id) ON DELETE SET NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  PRIMARY KEY (garden_id, email)
);

ALTER TABLE public.garden_invites ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Coordinators can view invites" ON public.garden_invites
  FOR SELECT USING (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can delete invites" ON public.garden_invites
  FOR DELETE USING (public.has_garden_role(garden_id, 'coordinator'));

-- Convida (ou adiciona) uma pessoa ao jardim. Retorna 'added' ou 'invited'.
CREATE OR REPLACE FUNCTION public.invite_member(_garden_id UUID, _email TEXT, _role user_role)
RETURNS TEXT
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  _clean_email TEXT := lower(trim(_email));
  _user_id UUID;
BEGIN
  IF NOT public.has_garden_role(_garden_id, 'coordinator') THEN
    RAISE EXCEPTION 'Apenas coordenadores podem convidar pessoas.';
  END IF;

  IF _clean_email IS NULL OR _clean_email !~ '^\S+@\S+\.\S+$' THEN
    RAISE EXCEPTION 'E-mail inválido.';
  END IF;

  SELECT id INTO _user_id FROM public.users WHERE lower(email) = _clean_email;

  IF _user_id IS NOT NULL THEN
    INSERT INTO public.garden_members (garden_id, user_id, role, status)
    VALUES (_garden_id, _user_id, _role, 'active')
    ON CONFLICT (garden_id, user_id) DO UPDATE SET role = EXCLUDED.role;
    RETURN 'added';
  END IF;

  INSERT INTO public.garden_invites (garden_id, email, role, invited_by)
  VALUES (_garden_id, _clean_email, _role, auth.uid())
  ON CONFLICT (garden_id, email) DO UPDATE SET role = EXCLUDED.role;
  RETURN 'invited';
END;
$$;

REVOKE ALL ON FUNCTION public.invite_member(UUID, TEXT, user_role) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.invite_member(UUID, TEXT, user_role) TO authenticated;

-- Ao criar a conta, aplica os convites pendentes desse e-mail.
CREATE OR REPLACE FUNCTION private.handle_new_user()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO ''
AS $function$
DECLARE
  extracted_name text;
BEGIN
  extracted_name := coalesce(
    nullif(trim(NEW.raw_user_meta_data->>'name'), ''),
    split_part(NEW.email, '@', 1)
  );

  INSERT INTO public.users (id, email, name, avatar_url)
  VALUES (NEW.id, NEW.email, extracted_name, NEW.raw_user_meta_data->>'avatar_url');

  INSERT INTO public.garden_members (garden_id, user_id, role, status)
  SELECT garden_id, NEW.id, role, 'active'
  FROM public.garden_invites
  WHERE lower(email) = lower(NEW.email)
  ON CONFLICT (garden_id, user_id) DO NOTHING;

  DELETE FROM public.garden_invites WHERE lower(email) = lower(NEW.email);

  RETURN NEW;
END;
$function$;
