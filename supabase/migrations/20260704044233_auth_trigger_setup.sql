create schema if not exists "private";

set check_function_bodies = off;

CREATE OR REPLACE FUNCTION private.handle_new_user()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
    DECLARE
      extracted_name text;
    BEGIN
      -- Extract name from metadata, defaulting to the email prefix if missing or empty
      extracted_name := coalesce(
        nullif(trim(NEW.raw_user_meta_data->>'name'), ''),
        split_part(NEW.email, '@', 1)
      );

      -- Insert the new user into public.users
      INSERT INTO public.users (id, email, name, avatar_url)
      VALUES (
        NEW.id,
        NEW.email,
        extracted_name,
        NEW.raw_user_meta_data->>'avatar_url'
      );
      
      RETURN NEW;
    END;
    $function$
;

CREATE TRIGGER on_auth_user_created AFTER INSERT ON auth.users FOR EACH ROW EXECUTE FUNCTION private.handle_new_user();


