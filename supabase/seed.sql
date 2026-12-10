-- Auto-generated seed file

INSERT INTO public.gardens (id, name, is_public) VALUES ('11111111-1111-1111-1111-111111111111', 'Horta Comunitária Principal', true) ON CONFLICT DO NOTHING;

-- Table: auth.users
-- Insert into auth.users
INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token, email_change_token_new, email_change) VALUES 
('33333333-3333-3333-3333-333333333331', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', 'ana.lima@email.com', crypt('password123', gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{"name":"Ana Lima","avatar_url":"AL"}', now(), now(), '', '', '', ''),
('33333333-3333-3333-3333-333333333332', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', 'carlos.s@email.com', crypt('password123', gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{"name":"Carlos Santos","avatar_url":"CS"}', now(), now(), '', '', '', ''),
('33333333-3333-3333-3333-333333333333', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', 'maria.souza@email.com', crypt('password123', gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{"name":"Maria Souza","avatar_url":"MS"}', now(), now(), '', '', '', ''),
('33333333-3333-3333-3333-333333333334', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', 'pedro.costa@email.com', crypt('password123', gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{"name":"Pedro Costa","avatar_url":"PC"}', now(), now(), '', '', '', ''),
('33333333-3333-3333-3333-333333333335', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', 'joao.ferreira@email.com', crypt('password123', gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{"name":"João Ferreira","avatar_url":"JF"}', now(), now(), '', '', '', ''),
('33333333-3333-3333-3333-333333333336', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', 'lucia.ramos@email.com', crypt('password123', gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{"name":"Lúcia Ramos","avatar_url":"LR"}', now(), now(), '', '', '', ''),
('33333333-3333-3333-3333-333333333337', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', 'roberto.a@email.com', crypt('password123', gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{"name":"Roberto Alves","avatar_url":"RA"}', now(), now(), '', '', '', ''),
('33333333-3333-3333-3333-333333333339', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', 'coordenador@horta.org', crypt('123456', gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{"name":"Ana Coordenadora","avatar_url":"AC"}', now(), now(), '', '', '', ''),
('33333333-3333-3333-3333-333333333330', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', 'voluntario@horta.org', crypt('123456', gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{"name":"João Silva","avatar_url":"JS"}', now(), now(), '', '', '', '')
ON CONFLICT (id) DO NOTHING;

-- Insert into auth.identitie
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at) VALUES
(gen_random_uuid(), '33333333-3333-3333-3333-333333333331', '33333333-3333-3333-3333-333333333331', format('{"sub":"%s","email":"%s"}', '33333333-3333-3333-3333-333333333331', 'ana.lima@email.com')::jsonb, 'email', now(), now(), now()),
(gen_random_uuid(), '33333333-3333-3333-3333-333333333332', '33333333-3333-3333-3333-333333333332', format('{"sub":"%s","email":"%s"}', '33333333-3333-3333-3333-333333333332', 'carlos.s@email.com')::jsonb, 'email', now(), now(), now()),
(gen_random_uuid(), '33333333-3333-3333-3333-333333333333', '33333333-3333-3333-3333-333333333333', format('{"sub":"%s","email":"%s"}', '33333333-3333-3333-3333-333333333333', 'maria.souza@email.com')::jsonb, 'email', now(), now(), now()),
(gen_random_uuid(), '33333333-3333-3333-3333-333333333334', '33333333-3333-3333-3333-333333333334', format('{"sub":"%s","email":"%s"}', '33333333-3333-3333-3333-333333333334', 'pedro.costa@email.com')::jsonb, 'email', now(), now(), now()),
(gen_random_uuid(), '33333333-3333-3333-3333-333333333335', '33333333-3333-3333-3333-333333333335', format('{"sub":"%s","email":"%s"}', '33333333-3333-3333-3333-333333333335', 'joao.ferreira@email.com')::jsonb, 'email', now(), now(), now()),
(gen_random_uuid(), '33333333-3333-3333-3333-333333333336', '33333333-3333-3333-3333-333333333336', format('{"sub":"%s","email":"%s"}', '33333333-3333-3333-3333-333333333336', 'lucia.ramos@email.com')::jsonb, 'email', now(), now(), now()),
(gen_random_uuid(), '33333333-3333-3333-3333-333333333337', '33333333-3333-3333-3333-333333333337', format('{"sub":"%s","email":"%s"}', '33333333-3333-3333-3333-333333333337', 'roberto.a@email.com')::jsonb, 'email', now(), now(), now()),
(gen_random_uuid(), '33333333-3333-3333-3333-333333333339', '33333333-3333-3333-3333-333333333339', format('{"sub":"%s","email":"%s"}', '33333333-3333-3333-3333-333333333339', 'coordenador@horta.org')::jsonb, 'email', now(), now(), now()),
(gen_random_uuid(), '33333333-3333-3333-3333-333333333330', '33333333-3333-3333-3333-333333333330', format('{"sub":"%s","email":"%s"}', '33333333-3333-3333-3333-333333333330', 'voluntario@horta.org')::jsonb, 'email', now(), now(), now())
ON CONFLICT (provider_id, provider) DO NOTHING;

-- Insert into public.users explicitly (Bypasses any issues where triggers are disabled during seed)
INSERT INTO public.users (id, email, name, avatar_url) VALUES 
('33333333-3333-3333-3333-333333333331', 'ana.lima@email.com', 'Ana Lima', 'AL'),
('33333333-3333-3333-3333-333333333332', 'carlos.s@email.com', 'Carlos Santos', 'CS'),
('33333333-3333-3333-3333-333333333333', 'maria.souza@email.com', 'Maria Souza', 'MS'),
('33333333-3333-3333-3333-333333333334', 'pedro.costa@email.com', 'Pedro Costa', 'PC'),
('33333333-3333-3333-3333-333333333335', 'joao.ferreira@email.com', 'João Ferreira', 'JF'),
('33333333-3333-3333-3333-333333333336', 'lucia.ramos@email.com', 'Lúcia Ramos', 'LR'),
('33333333-3333-3333-3333-333333333337', 'roberto.a@email.com', 'Roberto Alves', 'RA'),
('33333333-3333-3333-3333-333333333339', 'coordenador@horta.org', 'Ana Coordenadora', 'AC'),
('33333333-3333-3333-3333-333333333330', 'voluntario@horta.org', 'João Silva', 'JS')
ON CONFLICT (id) DO NOTHING;

-- Table: garden_members
INSERT INTO public.garden_members (garden_id, user_id, role, status) VALUES ('11111111-1111-1111-1111-111111111111', '33333333-3333-3333-3333-333333333331', 'coordinator', 'active') ON CONFLICT DO NOTHING;
INSERT INTO public.garden_members (garden_id, user_id, role, status) VALUES ('11111111-1111-1111-1111-111111111111', '33333333-3333-3333-3333-333333333332', 'volunteer', 'active') ON CONFLICT DO NOTHING;
INSERT INTO public.garden_members (garden_id, user_id, role, status) VALUES ('11111111-1111-1111-1111-111111111111', '33333333-3333-3333-3333-333333333333', 'volunteer', 'active') ON CONFLICT DO NOTHING;
INSERT INTO public.garden_members (garden_id, user_id, role, status) VALUES ('11111111-1111-1111-1111-111111111111', '33333333-3333-3333-3333-333333333334', 'volunteer', 'active') ON CONFLICT DO NOTHING;
INSERT INTO public.garden_members (garden_id, user_id, role, status) VALUES ('11111111-1111-1111-1111-111111111111', '33333333-3333-3333-3333-333333333335', 'volunteer', 'active') ON CONFLICT DO NOTHING;
INSERT INTO public.garden_members (garden_id, user_id, role, status) VALUES ('11111111-1111-1111-1111-111111111111', '33333333-3333-3333-3333-333333333336', 'volunteer', 'active') ON CONFLICT DO NOTHING;
INSERT INTO public.garden_members (garden_id, user_id, role, status) VALUES ('11111111-1111-1111-1111-111111111111', '33333333-3333-3333-3333-333333333337', 'volunteer', 'active') ON CONFLICT DO NOTHING;
INSERT INTO public.garden_members (garden_id, user_id, role, status) VALUES ('11111111-1111-1111-1111-111111111111', '33333333-3333-3333-3333-333333333339', 'coordinator', 'active') ON CONFLICT DO NOTHING;
INSERT INTO public.garden_members (garden_id, user_id, role, status) VALUES ('11111111-1111-1111-1111-111111111111', '33333333-3333-3333-3333-333333333330', 'volunteer', 'active') ON CONFLICT DO NOTHING;

-- Table: botanical_catalog
INSERT INTO public.botanical_catalog (id, name, season) VALUES ('55555555-5555-5555-5555-555555555551', 'Alface crespa', 'Inverno');
INSERT INTO public.botanical_catalog (id, name, season) VALUES ('55555555-5555-5555-5555-555555555552', 'Tomate cereja', 'Verão');
INSERT INTO public.botanical_catalog (id, name, season) VALUES ('55555555-5555-5555-5555-555555555553', 'Cenoura Nantes', 'Outono');
INSERT INTO public.botanical_catalog (id, name, season) VALUES ('55555555-5555-5555-5555-555555555554', 'Coentro', 'Ano todo');
INSERT INTO public.botanical_catalog (id, name, season) VALUES ('55555555-5555-5555-5555-555555555555', 'Brócolis', 'Inverno');
INSERT INTO public.botanical_catalog (id, name, season) VALUES ('55555555-5555-5555-5555-555555555556', 'Rúcula', 'Inverno');
INSERT INTO public.botanical_catalog (id, name, season) VALUES ('55555555-5555-5555-5555-555555555557', 'Couve manteiga', 'Ano todo');
INSERT INTO public.botanical_catalog (id, name, season) VALUES ('55555555-5555-5555-5555-555555555558', 'Composto', 'N/A');

-- Table: plots
INSERT INTO public.plots (id, garden_id, number, status) VALUES ('44444444-4444-4444-4444-444444444441', '11111111-1111-1111-1111-111111111111', 1, 'healthy');
INSERT INTO public.plots (id, garden_id, number, status) VALUES ('44444444-4444-4444-4444-444444444442', '11111111-1111-1111-1111-111111111111', 2, 'healthy');
INSERT INTO public.plots (id, garden_id, number, status) VALUES ('44444444-4444-4444-4444-444444444443', '11111111-1111-1111-1111-111111111111', 3, 'healthy');
INSERT INTO public.plots (id, garden_id, number, status) VALUES ('44444444-4444-4444-4444-444444444444', '11111111-1111-1111-1111-111111111111', 4, 'healthy');
INSERT INTO public.plots (id, garden_id, number, status) VALUES ('44444444-4444-4444-4444-444444444445', '11111111-1111-1111-1111-111111111111', 5, 'healthy');
INSERT INTO public.plots (id, garden_id, number, status) VALUES ('44444444-4444-4444-4444-444444444446', '11111111-1111-1111-1111-111111111111', 6, 'healthy');
INSERT INTO public.plots (id, garden_id, number, status) VALUES ('44444444-4444-4444-4444-444444444447', '11111111-1111-1111-1111-111111111111', 7, 'healthy');
INSERT INTO public.plots (id, garden_id, number, status) VALUES ('44444444-4444-4444-4444-444444444448', '11111111-1111-1111-1111-111111111111', 8, 'healthy');

-- Table: diary_entries
INSERT INTO public.diary_entries (garden_id, activity, observations, production_volume, date, plot_id, author_id) VALUES ('11111111-1111-1111-1111-111111111111', 'irrigacao', 'Irrigação completa. Solo levemente seco. Uso de mangueira por 20 min.', NULL, '2026-06-14T07:45:00Z', '44444444-4444-4444-4444-444444444443', '33333333-3333-3333-3333-333333333336');
INSERT INTO public.diary_entries (garden_id, activity, observations, production_volume, date, plot_id, author_id) VALUES ('11111111-1111-1111-1111-111111111111', 'colheita', 'Colheita de brócolis. Aprox. 2kg. Encaminhado para distribuição.', NULL, '2026-06-13T08:30:00Z', '44444444-4444-4444-4444-444444444445', '33333333-3333-3333-3333-333333333336');
INSERT INTO public.diary_entries (garden_id, activity, observations, production_volume, date, plot_id, author_id) VALUES ('11111111-1111-1111-1111-111111111111', 'poda', 'Poda das ervas aromáticas — manjericão e hortelã. Material descartado.', NULL, '2026-06-08T09:00:00Z', '44444444-4444-4444-4444-444444444447', '33333333-3333-3333-3333-333333333336');

-- Table: occurrences
INSERT INTO public.occurrences (garden_id, type, severity, description, action, date, resolved, plot_id, author_id) VALUES ('11111111-1111-1111-1111-111111111111', 'praga', 'high', 'Infestação de pulgões nas folhas do tomate. Colônias visíveis na parte inferior das folhas.', 'Aplicação de calda de alho diluída. Retornar em 3 dias para verificar.', '2026-06-14T08:00:00Z', false, '44444444-4444-4444-4444-444444444446', '33333333-3333-3333-3333-333333333336');
INSERT INTO public.occurrences (garden_id, type, severity, description, action, date, resolved, plot_id, author_id) VALUES ('11111111-1111-1111-1111-111111111111', 'faltaAgua', 'medium', 'Solo muito seco. Plântulas de alface com sinais de murcha leve pela manhã.', 'Aumento da frequência de irrigação para 2x por dia por esta semana.', '2026-06-13T07:30:00Z', true, '44444444-4444-4444-4444-444444444441', '33333333-3333-3333-3333-333333333336');
INSERT INTO public.occurrences (garden_id, type, severity, description, action, date, resolved, plot_id, author_id) VALUES ('11111111-1111-1111-1111-111111111111', 'doenca', 'medium', 'Manchas amarelas nas folhas do tomateiro. Possível requeima ou alternária.', '', '2026-06-09T09:15:00Z', false, '44444444-4444-4444-4444-444444444443', '33333333-3333-3333-3333-333333333331');

-- Table: events
INSERT INTO public.events (garden_id, title, start_time, location, capacity, type, description) VALUES ('11111111-1111-1111-1111-111111111111', 'Mutirão de Plantio', '2026-06-14T09:00:00Z', 'Canteiros 1-4', 20, 'plantio', 'Plantio coletivo de hortaliças da estação.');
INSERT INTO public.events (garden_id, title, start_time, location, capacity, type, description) VALUES ('11111111-1111-1111-1111-111111111111', 'Oficina de Compostagem', '2026-06-14T09:00:00Z', 'Área de Compostagem', 15, 'educacao', 'Aprendendo a fazer compostagem em casa.');
INSERT INTO public.events (garden_id, title, start_time, location, capacity, type, description) VALUES ('11111111-1111-1111-1111-111111111111', 'Colheita Coletiva', '2026-06-14T09:00:00Z', 'Canteiros 3, 5 e 7', 25, 'colheita', 'Colheita de tomates, alface e cenoura.');
INSERT INTO public.events (garden_id, title, start_time, location, capacity, type, description) VALUES ('11111111-1111-1111-1111-111111111111', 'Reunião de Planejamento', '2026-06-14T09:00:00Z', 'Sede da Horta', 10, 'reuniao', 'Planejamento das atividades de julho.');
INSERT INTO public.events (garden_id, title, start_time, location, capacity, type, description) VALUES ('11111111-1111-1111-1111-111111111111', 'Manutenção das Ferramentas', '2026-06-14T09:00:00Z', 'Depósito', 8, 'manutencao', 'Limpeza e afiação das ferramentas.');
INSERT INTO public.events (garden_id, title, start_time, location, capacity, type, description) VALUES ('11111111-1111-1111-1111-111111111111', 'Plantio de Mudas de Inverno', '2026-06-14T09:00:00Z', 'Canteiros 6 e 8', 18, 'plantio', 'Início do ciclo de inverno com brócolis e couve.');

-- Table: tasks
INSERT INTO public.tasks (garden_id, title, status, priority, description, volunteer_id, due_date) VALUES ('11111111-1111-1111-1111-111111111111', 'Irrigação dos canteiros 1-4', 'todo', 'high', 'Verificar umidade antes de irrigar.', '33333333-3333-3333-3333-333333333336', '2026-06-10T00:00:00Z');
INSERT INTO public.tasks (garden_id, title, status, priority, description, volunteer_id, plot_id, due_date) VALUES ('11111111-1111-1111-1111-111111111111', 'Verificar pragas nas alfaces', 'inProgress', 'high', 'Inspeção semanal obrigatória.', '33333333-3333-3333-3333-333333333336', '44444444-4444-4444-4444-444444444441', '2026-06-10T00:00:00Z');
INSERT INTO public.tasks (garden_id, title, status, priority, description, volunteer_id, plot_id, due_date) VALUES ('11111111-1111-1111-1111-111111111111', 'Colher tomates maduros', 'todo', 'medium', '', '33333333-3333-3333-3333-333333333336', '44444444-4444-4444-4444-444444444443', '2026-06-11T00:00:00Z');
INSERT INTO public.tasks (garden_id, title, status, priority, description, volunteer_id, plot_id, due_date) VALUES ('11111111-1111-1111-1111-111111111111', 'Aplicar adubo orgânico', 'todo', 'medium', '', '33333333-3333-3333-3333-333333333331', '44444444-4444-4444-4444-444444444445', '2026-06-11T00:00:00Z');
INSERT INTO public.tasks (garden_id, title, status, priority, description, volunteer_id, plot_id, due_date) VALUES ('11111111-1111-1111-1111-111111111111', 'Poda das ervas aromáticas', 'todo', 'low', 'Cortar no máximo 1/3 da planta.', '33333333-3333-3333-3333-333333333333', '44444444-4444-4444-4444-444444444447', '2026-06-12T00:00:00Z');
INSERT INTO public.tasks (garden_id, title, status, priority, description, volunteer_id, plot_id, due_date) VALUES ('11111111-1111-1111-1111-111111111111', 'Transplante de mudas de alface', 'inProgress', 'high', '', '33333333-3333-3333-3333-333333333334', '44444444-4444-4444-4444-444444444442', '2026-06-10T00:00:00Z');
INSERT INTO public.tasks (garden_id, title, status, priority, description, volunteer_id, plot_id, due_date) VALUES ('11111111-1111-1111-1111-111111111111', 'Controle de pragas — pulgões', 'inProgress', 'high', 'Usar calda de alho diluída.', '33333333-3333-3333-3333-333333333331', '44444444-4444-4444-4444-444444444446', '2026-06-10T00:00:00Z');
INSERT INTO public.tasks (garden_id, title, status, priority, description, volunteer_id, plot_id, due_date) VALUES ('11111111-1111-1111-1111-111111111111', 'Preparar canteiro para novas mudas', 'inProgress', 'medium', '', '33333333-3333-3333-3333-333333333335', '44444444-4444-4444-4444-444444444448', '2026-06-13T00:00:00Z');
INSERT INTO public.tasks (garden_id, title, status, priority, description, volunteer_id, plot_id, due_date) VALUES ('11111111-1111-1111-1111-111111111111', 'Colheita de tomates cereja', 'done', 'medium', '', '33333333-3333-3333-3333-333333333332', '44444444-4444-4444-4444-444444444443', '2026-06-09T00:00:00Z');
INSERT INTO public.tasks (garden_id, title, status, priority, description, volunteer_id, due_date) VALUES ('11111111-1111-1111-1111-111111111111', 'Limpeza das ferramentas', 'done', 'low', '', '33333333-3333-3333-3333-333333333336', '2026-06-08T00:00:00Z');

-- Table: tools
INSERT INTO public.tools (garden_id, name, status, location, quantity, id) VALUES ('11111111-1111-1111-1111-111111111111', 'Enxada grande', 'available', 'Depósito A', 8, '66666666-6666-6666-6666-666666666661');
INSERT INTO public.tools (garden_id, name, status, location, quantity, id) VALUES ('11111111-1111-1111-1111-111111111111', 'Regador 10L', 'available', 'Depósito A', 4, '66666666-6666-6666-6666-666666666662');
INSERT INTO public.tools (garden_id, name, status, location, quantity, id) VALUES ('11111111-1111-1111-1111-111111111111', 'Tesoura de poda', 'maintenance', 'Depósito B', 2, '66666666-6666-6666-6666-666666666663');
INSERT INTO public.tools (garden_id, name, status, location, quantity, id, last_used) VALUES ('11111111-1111-1111-1111-111111111111', 'Mangueira 20m', 'inUse', 'Depósito A', 3, '66666666-6666-6666-6666-666666666664', '2026-06-14T00:00:00Z');
INSERT INTO public.tools (garden_id, name, status, location, quantity, id) VALUES ('11111111-1111-1111-1111-111111111111', 'Ancinho', 'available', 'Depósito A', 5, '66666666-6666-6666-6666-666666666665');
INSERT INTO public.tools (garden_id, name, status, location, quantity, id) VALUES ('11111111-1111-1111-1111-111111111111', 'Pá de jardinagem', 'available', 'Depósito B', 6, '66666666-6666-6666-6666-666666666666');
INSERT INTO public.tools (garden_id, name, status, location, quantity, id) VALUES ('11111111-1111-1111-1111-111111111111', 'Luvas de proteção', 'available', 'Armário 1', 10, '66666666-6666-6666-6666-666666666667');
INSERT INTO public.tools (garden_id, name, status, location, quantity, id, last_used) VALUES ('11111111-1111-1111-1111-111111111111', 'Pulverizador 5L', 'inUse', 'Depósito B', 2, '66666666-6666-6666-6666-666666666668', '2026-06-13T00:00:00Z');

-- Table: inventory_requests
INSERT INTO public.inventory_requests (garden_id, qty, reason, status, tool_id, volunteer_id, return_date, requested_at) VALUES ('11111111-1111-1111-1111-111111111111', 2, 'Preparo do solo no Canteiro 8', 'pending', '66666666-6666-6666-6666-666666666661', '33333333-3333-3333-3333-333333333336', '2026-06-13T00:00:00Z', '2026-06-14T08:30:00Z');
INSERT INTO public.inventory_requests (garden_id, qty, reason, status, tool_id, volunteer_id, return_date, requested_at) VALUES ('11111111-1111-1111-1111-111111111111', 1, 'Irrigação semanal dos canteiros 1-4', 'approved', '66666666-6666-6666-6666-666666666664', '33333333-3333-3333-3333-333333333336', '2026-06-12T00:00:00Z', '2026-06-13T07:15:00Z');
INSERT INTO public.inventory_requests (garden_id, qty, reason, status, tool_id, volunteer_id, return_date, requested_at) VALUES ('11111111-1111-1111-1111-111111111111', 2, 'Irrigação manual das mudas', 'returned', '66666666-6666-6666-6666-666666666662', '33333333-3333-3333-3333-333333333331', '2026-06-09T00:00:00Z', '2026-06-08T09:00:00Z');

-- Table: seed_inventory
INSERT INTO public.seed_inventory (garden_id, type, quantity, unit, location, catalog_id) VALUES ('11111111-1111-1111-1111-111111111111', 'seed', 8, 'pacotes', 'Armário 1', '55555555-5555-5555-5555-555555555551');
INSERT INTO public.seed_inventory (garden_id, type, quantity, unit, location, catalog_id) VALUES ('11111111-1111-1111-1111-111111111111', 'seed', 2, 'pacotes', 'Armário 1', '55555555-5555-5555-5555-555555555552');
INSERT INTO public.seed_inventory (garden_id, type, quantity, unit, location, catalog_id) VALUES ('11111111-1111-1111-1111-111111111111', 'seed', 6, 'pacotes', 'Armário 1', '55555555-5555-5555-5555-555555555554');
INSERT INTO public.seed_inventory (garden_id, type, quantity, unit, location, catalog_id) VALUES ('11111111-1111-1111-1111-111111111111', 'seedling', 40, 'mudas', 'Estufa', '55555555-5555-5555-5555-555555555556');
INSERT INTO public.seed_inventory (garden_id, type, quantity, unit, location, catalog_id) VALUES ('11111111-1111-1111-1111-111111111111', 'seedling', 15, 'mudas', 'Estufa', '55555555-5555-5555-5555-555555555555');
INSERT INTO public.seed_inventory (garden_id, type, quantity, unit, location, catalog_id) VALUES ('11111111-1111-1111-1111-111111111111', 'seedling', 8, 'mudas', 'Estufa', '55555555-5555-5555-5555-555555555557');
INSERT INTO public.seed_inventory (garden_id, type, quantity, unit, location, catalog_id) VALUES ('11111111-1111-1111-1111-111111111111', 'insumo', 150, 'kg', 'Área de Compostagem', '55555555-5555-5555-5555-555555555558');

-- Table: plot_cycles
INSERT INTO public.plot_cycles (garden_id, stage, progress, notes, plot_id, catalog_id, volunteer_id, planted_date, estimated_harvest) VALUES ('11111111-1111-1111-1111-111111111111', 'colheita', 90, 'Pronta para colheita nos próximos dias.', '44444444-4444-4444-4444-444444444441', '55555555-5555-5555-5555-555555555551', '33333333-3333-3333-3333-333333333331', '2026-04-15T00:00:00Z', '2026-06-15T00:00:00Z');
INSERT INTO public.plot_cycles (garden_id, stage, progress, notes, plot_id, catalog_id, volunteer_id, planted_date, estimated_harvest) VALUES ('11111111-1111-1111-1111-111111111111', 'crescimento', 55, 'Flores surgindo. Irrigar com frequência.', '44444444-4444-4444-4444-444444444442', '55555555-5555-5555-5555-555555555552', '33333333-3333-3333-3333-333333333332', '2026-05-01T00:00:00Z', '2026-08-01T00:00:00Z');
INSERT INTO public.plot_cycles (garden_id, stage, progress, notes, plot_id, catalog_id, volunteer_id, planted_date, estimated_harvest) VALUES ('11111111-1111-1111-1111-111111111111', 'plantio', 10, 'Semeado recentemente. Acompanhar germinação.', '44444444-4444-4444-4444-444444444443', '55555555-5555-5555-5555-555555555553', '33333333-3333-3333-3333-333333333334', '2026-06-05T00:00:00Z', '2026-09-05T00:00:00Z');
INSERT INTO public.plot_cycles (garden_id, stage, progress, notes, plot_id, catalog_id, volunteer_id, planted_date, estimated_harvest) VALUES ('11111111-1111-1111-1111-111111111111', 'colheita', 95, 'Colheita urgente antes do florescimento.', '44444444-4444-4444-4444-444444444444', '55555555-5555-5555-5555-555555555554', '33333333-3333-3333-3333-333333333331', '2026-04-10T00:00:00Z', '2026-06-10T00:00:00Z');
INSERT INTO public.plot_cycles (garden_id, stage, progress, notes, plot_id, catalog_id, volunteer_id, planted_date, estimated_harvest) VALUES ('11111111-1111-1111-1111-111111111111', 'crescimento', 60, 'Desenvolvimento saudável. Monitorar pragas.', '44444444-4444-4444-4444-444444444445', '55555555-5555-5555-5555-555555555555', '33333333-3333-3333-3333-333333333333', '2026-04-20T00:00:00Z', '2026-07-20T00:00:00Z');
INSERT INTO public.plot_cycles (garden_id, stage, progress, notes, plot_id, catalog_id, volunteer_id, estimated_harvest) VALUES ('11111111-1111-1111-1111-111111111111', 'preparo', 5, 'Solo em processo de calagem e adubação.', '44444444-4444-4444-4444-444444444446', '55555555-5555-5555-5555-555555555556', '33333333-3333-3333-3333-333333333335', '2026-07-20T00:00:00Z');
INSERT INTO public.plot_cycles (garden_id, stage, progress, notes, plot_id, catalog_id, volunteer_id, planted_date, estimated_harvest) VALUES ('11111111-1111-1111-1111-111111111111', 'crescimento', 70, 'Colheita folha a folha. Planta perene.', '44444444-4444-4444-4444-444444444447', '55555555-5555-5555-5555-555555555557', '33333333-3333-3333-3333-333333333332', '2026-04-01T00:00:00Z', NULL);
INSERT INTO public.plot_cycles (garden_id, stage, progress, notes, plot_id, estimated_harvest) VALUES ('11111111-1111-1111-1111-111111111111', 'pousio', 0, 'Aguardando novo ciclo.', '44444444-4444-4444-4444-444444444448', NULL);

-- Table: recurring_activities
INSERT INTO public.recurring_activities (garden_id, title, category, frequency, weekdays, time, duration, location, active, notes, volunteer_id, next_occurrence, last_done) VALUES ('11111111-1111-1111-1111-111111111111', 'Irrigação dos canteiros 1-4', 'irrigacao', 'diaria', '{"seg","ter","qua","qui","sex","sab"}', '07:00', '45 min', 'Canteiros 1-4', true, 'Verificar umidade do solo antes de iniciar.', '33333333-3333-3333-3333-333333333331', '2026-06-15T07:00:00Z', '2026-06-14T07:00:00Z');
INSERT INTO public.recurring_activities (garden_id, title, category, frequency, weekdays, time, duration, location, active, notes, volunteer_id, next_occurrence, last_done) VALUES ('11111111-1111-1111-1111-111111111111', 'Irrigação dos canteiros 5-8', 'irrigacao', 'diaria', '{"seg","ter","qua","qui","sex","sab"}', '07:45', '45 min', 'Canteiros 5-8', true, 'Canteiro 6 precisa de mais água (solo argiloso).', '33333333-3333-3333-3333-333333333332', '2026-06-15T07:45:00Z', '2026-06-14T07:45:00Z');
INSERT INTO public.recurring_activities (garden_id, title, category, frequency, weekdays, time, duration, location, active, notes, volunteer_id, next_occurrence, last_done) VALUES ('11111111-1111-1111-1111-111111111111', 'Limpeza dos corredores', 'limpeza', 'semanal', '{"sab"}', '09:00', '1h 30min', 'Área geral da horta', true, 'Incluir limpeza da área de compostagem.', '33333333-3333-3333-3333-333333333333', '2026-06-13T09:00:00Z', '2026-06-06T09:00:00Z');
INSERT INTO public.recurring_activities (garden_id, title, category, frequency, weekdays, time, duration, location, active, notes, volunteer_id, next_occurrence, last_done) VALUES ('11111111-1111-1111-1111-111111111111', 'Adubação orgânica', 'adubacao', 'quinzenal', '{"qua"}', '08:00', '2h', 'Todos os canteiros', true, 'Usar composto maduro do próprio sistema.', '33333333-3333-3333-3333-333333333332', '2026-06-17T08:00:00Z', '2026-06-03T08:00:00Z');
INSERT INTO public.recurring_activities (garden_id, title, category, frequency, weekdays, time, duration, location, active, notes, volunteer_id, next_occurrence, last_done) VALUES ('11111111-1111-1111-1111-111111111111', 'Monitoramento de pragas', 'monitoramento', 'semanal', '{"ter","sex"}', '08:30', '30 min', 'Todos os canteiros', true, 'Registrar qualquer ocorrência no diário agrícola.', '33333333-3333-3333-3333-333333333331', '2026-06-12T08:30:00Z', '2026-06-09T08:30:00Z');
INSERT INTO public.recurring_activities (garden_id, title, category, frequency, weekdays, time, duration, location, active, notes, volunteer_id, next_occurrence, last_done) VALUES ('11111111-1111-1111-1111-111111111111', 'Manutenção e limpeza das ferramentas', 'manutencao', 'mensal', '{"seg"}', '09:00', '2h', 'Depósito', true, 'Verificar necessidade de substituição de peças.', '33333333-3333-3333-3333-333333333334', '2026-07-06T09:00:00Z', '2026-06-09T09:00:00Z');
INSERT INTO public.recurring_activities (garden_id, title, category, frequency, weekdays, time, duration, location, active, notes, volunteer_id, last_done) VALUES ('11111111-1111-1111-1111-111111111111', 'Colheita de ervas aromáticas', 'colheita', 'semanal', '{"qua","sab"}', '08:00', '1h', 'Canteiro 7', false, 'Temporariamente pausada. Canteiro em período de crescimento.', '33333333-3333-3333-3333-333333333331', '2026-06-06T08:00:00Z');

-- Table: forum_messages
INSERT INTO public.forum_messages (garden_id, content, created_at) VALUES ('11111111-1111-1111-1111-111111111111', 'Terminei de instalar o novo sistema de irrigação no canteiro 3. Agora está automatizado!', '2026-06-13T00:00:00Z');
INSERT INTO public.forum_messages (garden_id, content, created_at) VALUES ('11111111-1111-1111-1111-111111111111', 'Alguém sabe quando é a próxima entrega de adubo orgânico? Preciso programar a adubação.', '2026-06-13T00:00:00Z');
INSERT INTO public.forum_messages (garden_id, content, created_at) VALUES ('11111111-1111-1111-1111-111111111111', 'Lembrete: Amanhã tem oficina de compostagem às 14h. Não percam!', '2026-06-14T06:00:00Z');
INSERT INTO public.forum_messages (garden_id, content, created_at) VALUES ('11111111-1111-1111-1111-111111111111', 'Ótima colheita de tomates hoje! Conseguimos 8kg. Obrigado a todos que ajudaram no cuidado! 🍅', '2026-06-14T08:00:00Z');
INSERT INTO public.forum_messages (garden_id, content, created_at) VALUES ('11111111-1111-1111-1111-111111111111', 'Pessoal, alguém tem dicas para controlar pulgões naturalmente? Estou tendo problemas no canteiro de alfaces.', '2026-06-14T10:00:00Z');

-- Table: notifications
INSERT INTO public.notifications (garden_id, level, title, description, category, resolved, created_at) VALUES ('11111111-1111-1111-1111-111111111111', 'urgent', 'Estoque crítico: Sementes de cenoura', 'Apenas 2 pacotes restantes. Mínimo recomendado: 5 pacotes.', 'inventory', false, '2026-06-14T11:00:00Z');
INSERT INTO public.notifications (garden_id, level, title, description, category, resolved, created_at) VALUES ('11111111-1111-1111-1111-111111111111', 'urgent', 'Tarefa vencida: Poda das árvores frutíferas', 'Responsável: João Ferreira. Data limite era 08/06/2026. Não iniciada.', 'task', false, '2026-06-14T10:00:00Z');
INSERT INTO public.notifications (garden_id, level, title, description, category, resolved, created_at) VALUES ('11111111-1111-1111-1111-111111111111', 'warning', 'Mutirão de 14/06 — confirmações insuficientes', '5 vagas em aberto de 20. Faltam 2 dias para o evento.', 'event', false, '2026-06-14T09:00:00Z');
INSERT INTO public.notifications (garden_id, level, title, description, category, resolved, created_at) VALUES ('11111111-1111-1111-1111-111111111111', 'warning', 'Estoque baixo: Sementes de tomate', '3 pacotes restantes (mínimo: 4). Repor antes do próximo ciclo.', 'inventory', false, '2026-06-14T07:00:00Z');
INSERT INTO public.notifications (garden_id, level, title, description, category, resolved, created_at) VALUES ('11111111-1111-1111-1111-111111111111', 'info', 'João Ferreira completou 40 horas voluntárias', 'Marco importante atingido! Considere reconhecer a contribuição.', 'volunteer', false, '2026-06-13T12:00:00Z');
INSERT INTO public.notifications (garden_id, level, title, description, category, resolved, created_at) VALUES ('11111111-1111-1111-1111-111111111111', 'info', 'Relatório mensal disponível', 'Dados de maio consolidados: 70kg colhidos, 35 voluntários ativos.', 'botanical', false, '2026-06-12T12:00:00Z');

