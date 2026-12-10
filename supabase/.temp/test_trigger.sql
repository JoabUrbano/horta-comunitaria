DO $do$
BEGIN
  EXECUTE 'CREATE SCHEMA IF NOT EXISTS private';
  EXECUTE 'REVOKE ALL ON SCHEMA private FROM PUBLIC, anon, authenticated';
  
  EXECUTE $exec$
    CREATE OR REPLACE FUNCTION private.handle_new_user()
    RETURNS trigger
    LANGUAGE plpgsql
    SECURITY DEFINER SET search_path = ''
    AS $func$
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
    $func$
  $exec$;

  EXECUTE 'DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users';
  
  EXECUTE 'CREATE TRIGGER on_auth_user_created AFTER INSERT ON auth.users FOR EACH ROW EXECUTE FUNCTION private.handle_new_user()';
END
$do$;
