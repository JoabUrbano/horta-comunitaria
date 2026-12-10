-- Enums
CREATE TYPE user_role AS ENUM ('coordinator', 'volunteer');
CREATE TYPE user_status AS ENUM ('active', 'inactive', 'pending');
CREATE TYPE task_status AS ENUM ('todo', 'inProgress', 'done', 'blockedProgress', 'missingMaterial');
CREATE TYPE task_priority AS ENUM ('low', 'medium', 'high');
CREATE TYPE event_type AS ENUM ('plantio', 'colheita', 'manutencao', 'educacao', 'reuniao', 'visita');
CREATE TYPE plot_status AS ENUM ('healthy', 'needsWater', 'pestIssue', 'readyHarvest');
CREATE TYPE plot_stage AS ENUM ('preparo', 'plantio', 'crescimento', 'colheita', 'pousio');
CREATE TYPE plant_type AS ENUM ('seed', 'seedling', 'insumo');
CREATE TYPE occurrence_type AS ENUM ('praga', 'doenca', 'dano', 'clima', 'manutencao', 'faltaAgua', 'outro');
CREATE TYPE severity_level AS ENUM ('low', 'medium', 'high');
CREATE TYPE tool_status AS ENUM ('available', 'inUse', 'maintenance');
CREATE TYPE request_status AS ENUM ('pending', 'approved', 'denied', 'returned');
CREATE TYPE activity_type AS ENUM ('irrigacao', 'colheita', 'plantio', 'adubacao', 'poda', 'monitoramento', 'limpeza', 'outro');
CREATE TYPE notification_level AS ENUM ('urgent', 'warning', 'info');
CREATE TYPE notification_category AS ENUM ('inventory', 'task', 'event', 'volunteer', 'botanical', 'occurrence');
CREATE TYPE frequency_enum AS ENUM ('diaria', 'semanal', 'quinzenal', 'mensal');
CREATE TYPE weekday_enum AS ENUM ('dom', 'seg', 'ter', 'qua', 'qui', 'sex', 'sab');
CREATE TYPE activity_category AS ENUM ('irrigacao', 'limpeza', 'adubacao', 'monitoramento', 'manutencao', 'colheita');

-- Tables
CREATE TABLE public.gardens (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  location TEXT,
  description TEXT,
  is_public BOOLEAN NOT NULL DEFAULT false,
  created_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE public.users (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  phone TEXT,
  avatar_url TEXT,
  join_date TIMESTAMPTZ DEFAULT now(),
  last_access TIMESTAMPTZ
);

CREATE TABLE public.garden_members (
  garden_id UUID REFERENCES public.gardens(id) ON DELETE CASCADE,
  user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
  role user_role NOT NULL DEFAULT 'volunteer',
  status user_status NOT NULL DEFAULT 'pending',
  join_date TIMESTAMPTZ DEFAULT now(),
  PRIMARY KEY (garden_id, user_id)
);

CREATE TABLE public.botanical_catalog (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  season TEXT NOT NULL
);

CREATE TABLE public.seed_inventory (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  garden_id UUID NOT NULL REFERENCES public.gardens(id) ON DELETE CASCADE,
  catalog_id UUID REFERENCES public.botanical_catalog(id) ON DELETE CASCADE,
  type plant_type NOT NULL,
  quantity INTEGER NOT NULL DEFAULT 0,
  unit TEXT NOT NULL,
  location TEXT NOT NULL
);

CREATE TABLE public.tools (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  garden_id UUID NOT NULL REFERENCES public.gardens(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  status tool_status NOT NULL DEFAULT 'available',
  location TEXT NOT NULL,
  used_by_id UUID REFERENCES public.users(id) ON DELETE SET NULL,
  last_used TIMESTAMPTZ,
  quantity INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE public.plots (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  garden_id UUID NOT NULL REFERENCES public.gardens(id) ON DELETE CASCADE,
  number INTEGER NOT NULL,
  catalog_id UUID REFERENCES public.botanical_catalog(id) ON DELETE SET NULL,
  status plot_status NOT NULL DEFAULT 'healthy',
  planted_date TIMESTAMPTZ,
  assignee_id UUID REFERENCES public.users(id) ON DELETE SET NULL,
  image_url TEXT
);

CREATE TABLE public.plot_cycles (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  garden_id UUID NOT NULL REFERENCES public.gardens(id) ON DELETE CASCADE,
  plot_id UUID REFERENCES public.plots(id) ON DELETE CASCADE,
  catalog_id UUID REFERENCES public.botanical_catalog(id) ON DELETE SET NULL,
  stage plot_stage NOT NULL,
  planted_date TIMESTAMPTZ,
  estimated_harvest TIMESTAMPTZ,
  progress INTEGER NOT NULL DEFAULT 0,
  volunteer_id UUID REFERENCES public.users(id) ON DELETE SET NULL,
  notes TEXT
);

CREATE TABLE public.tasks (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  garden_id UUID NOT NULL REFERENCES public.gardens(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  volunteer_id UUID REFERENCES public.users(id) ON DELETE SET NULL,
  plot_id UUID REFERENCES public.plots(id) ON DELETE SET NULL,
  due_date TIMESTAMPTZ,
  status task_status NOT NULL DEFAULT 'todo',
  priority task_priority NOT NULL DEFAULT 'medium',
  description TEXT
);

CREATE TABLE public.events (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  garden_id UUID NOT NULL REFERENCES public.gardens(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  start_time TIMESTAMPTZ NOT NULL,
  location TEXT NOT NULL,
  capacity INTEGER NOT NULL,
  type event_type NOT NULL,
  description TEXT
);

CREATE TABLE public.event_volunteers (
  event_id UUID REFERENCES public.events(id) ON DELETE CASCADE,
  volunteer_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
  PRIMARY KEY (event_id, volunteer_id)
);

CREATE TABLE public.diary_entries (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  garden_id UUID NOT NULL REFERENCES public.gardens(id) ON DELETE CASCADE,
  plot_id UUID REFERENCES public.plots(id) ON DELETE CASCADE,
  activity activity_type NOT NULL,
  observations TEXT NOT NULL,
  production_volume TEXT,
  author_id UUID REFERENCES public.users(id) ON DELETE SET NULL,
  date TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE public.forum_messages (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  garden_id UUID NOT NULL REFERENCES public.gardens(id) ON DELETE CASCADE,
  author_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
  content TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  replies_count INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE public.forum_likes (
  message_id UUID REFERENCES public.forum_messages(id) ON DELETE CASCADE,
  user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
  PRIMARY KEY (message_id, user_id)
);

CREATE TABLE public.inventory_requests (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  garden_id UUID NOT NULL REFERENCES public.gardens(id) ON DELETE CASCADE,
  tool_id UUID REFERENCES public.tools(id) ON DELETE CASCADE,
  qty INTEGER NOT NULL,
  reason TEXT NOT NULL,
  return_date TIMESTAMPTZ,
  requested_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  volunteer_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
  status request_status NOT NULL DEFAULT 'pending'
);

CREATE TABLE public.occurrences (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  garden_id UUID NOT NULL REFERENCES public.gardens(id) ON DELETE CASCADE,
  type occurrence_type NOT NULL,
  plot_id UUID REFERENCES public.plots(id) ON DELETE CASCADE,
  severity severity_level NOT NULL,
  description TEXT NOT NULL,
  action TEXT NOT NULL,
  author_id UUID REFERENCES public.users(id) ON DELETE SET NULL,
  date TIMESTAMPTZ NOT NULL DEFAULT now(),
  resolved BOOLEAN NOT NULL DEFAULT false
);

CREATE TABLE public.recurring_activities (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  garden_id UUID NOT NULL REFERENCES public.gardens(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  category activity_category NOT NULL,
  frequency frequency_enum NOT NULL,
  weekdays weekday_enum[] NOT NULL,
  time TIME NOT NULL,
  duration TEXT NOT NULL,
  volunteer_id UUID REFERENCES public.users(id) ON DELETE SET NULL,
  location TEXT NOT NULL,
  active BOOLEAN NOT NULL DEFAULT true,
  next_occurrence TIMESTAMPTZ,
  last_done TIMESTAMPTZ,
  notes TEXT
);

CREATE INDEX idx_recurring_activities_weekdays ON public.recurring_activities USING GIN (weekdays);

CREATE TABLE public.notifications (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  garden_id UUID NOT NULL REFERENCES public.gardens(id) ON DELETE CASCADE,
  level notification_level NOT NULL,
  category notification_category NOT NULL,
  title TEXT NOT NULL,
  description TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  resolved BOOLEAN NOT NULL DEFAULT false
);

-- Helper Functions
CREATE OR REPLACE FUNCTION public.has_garden_role(_garden_id UUID, _role user_role)
RETURNS boolean AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.garden_members
    WHERE garden_id = _garden_id
      AND user_id = auth.uid()
      AND role = _role
  );
$$ LANGUAGE sql SECURITY DEFINER SET search_path = '';

CREATE OR REPLACE FUNCTION public.is_garden_member(_garden_id UUID)
RETURNS boolean AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.garden_members
    WHERE garden_id = _garden_id
      AND user_id = auth.uid()
  );
$$ LANGUAGE sql SECURITY DEFINER SET search_path = '';

-- RLS Enablement
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.gardens ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.garden_members ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.botanical_catalog ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.seed_inventory ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.tools ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.plots ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.plot_cycles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.tasks ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.events ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.event_volunteers ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.diary_entries ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.forum_messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.forum_likes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.inventory_requests ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.occurrences ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.recurring_activities ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.notifications ENABLE ROW LEVEL SECURITY;

-- RLS Policies

-- Users
CREATE POLICY "Users can view all profiles" ON public.users FOR SELECT USING (true);
CREATE POLICY "Users can update own profile" ON public.users FOR UPDATE USING (id = auth.uid()) WITH CHECK (id = auth.uid());

-- Gardens
CREATE POLICY "Public or members can view gardens" ON public.gardens FOR SELECT USING (is_public = true OR public.is_garden_member(id));

-- Garden Members
CREATE POLICY "Members can view other members" ON public.garden_members FOR SELECT USING (user_id = auth.uid() OR public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can insert members" ON public.garden_members FOR INSERT WITH CHECK (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can update members" ON public.garden_members FOR UPDATE USING (public.has_garden_role(garden_id, 'coordinator')) WITH CHECK (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can delete members" ON public.garden_members FOR DELETE USING (public.has_garden_role(garden_id, 'coordinator'));

-- Botanical Catalog
CREATE POLICY "Anyone can view botanical catalog" ON public.botanical_catalog FOR SELECT USING (true);

-- Seed Inventory
CREATE POLICY "Members can view seed inventory" ON public.seed_inventory FOR SELECT USING (public.is_garden_member(garden_id));
CREATE POLICY "Coordinators can insert seed inventory" ON public.seed_inventory FOR INSERT WITH CHECK (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can update seed inventory" ON public.seed_inventory FOR UPDATE USING (public.has_garden_role(garden_id, 'coordinator')) WITH CHECK (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can delete seed inventory" ON public.seed_inventory FOR DELETE USING (public.has_garden_role(garden_id, 'coordinator'));

-- Tools
CREATE POLICY "Members can view tools" ON public.tools FOR SELECT USING (public.is_garden_member(garden_id));
CREATE POLICY "Coordinators can insert tools" ON public.tools FOR INSERT WITH CHECK (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can update tools" ON public.tools FOR UPDATE USING (public.has_garden_role(garden_id, 'coordinator')) WITH CHECK (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can delete tools" ON public.tools FOR DELETE USING (public.has_garden_role(garden_id, 'coordinator'));

-- Plots
CREATE POLICY "Members can view plots" ON public.plots FOR SELECT USING (public.is_garden_member(garden_id));
CREATE POLICY "Coordinators can insert plots" ON public.plots FOR INSERT WITH CHECK (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can update plots" ON public.plots FOR UPDATE USING (public.has_garden_role(garden_id, 'coordinator')) WITH CHECK (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can delete plots" ON public.plots FOR DELETE USING (public.has_garden_role(garden_id, 'coordinator'));

-- Plot Cycles
CREATE POLICY "Members can view plot cycles" ON public.plot_cycles FOR SELECT USING (public.is_garden_member(garden_id));
CREATE POLICY "Coordinators can insert plot cycles" ON public.plot_cycles FOR INSERT WITH CHECK (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can update plot cycles" ON public.plot_cycles FOR UPDATE USING (public.has_garden_role(garden_id, 'coordinator')) WITH CHECK (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can delete plot cycles" ON public.plot_cycles FOR DELETE USING (public.has_garden_role(garden_id, 'coordinator'));

-- Tasks
CREATE POLICY "Members can view tasks" ON public.tasks FOR SELECT USING (public.is_garden_member(garden_id));
CREATE POLICY "Coordinators can insert tasks" ON public.tasks FOR INSERT WITH CHECK (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can update tasks" ON public.tasks FOR UPDATE USING (public.has_garden_role(garden_id, 'coordinator')) WITH CHECK (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Volunteers can update own tasks" ON public.tasks FOR UPDATE USING (public.is_garden_member(garden_id) AND volunteer_id = auth.uid()) WITH CHECK (public.is_garden_member(garden_id) AND volunteer_id = auth.uid());
CREATE POLICY "Coordinators can delete tasks" ON public.tasks FOR DELETE USING (public.has_garden_role(garden_id, 'coordinator'));

-- Events
CREATE POLICY "Members can view events" ON public.events FOR SELECT USING (public.is_garden_member(garden_id));
CREATE POLICY "Coordinators can insert events" ON public.events FOR INSERT WITH CHECK (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can update events" ON public.events FOR UPDATE USING (public.has_garden_role(garden_id, 'coordinator')) WITH CHECK (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can delete events" ON public.events FOR DELETE USING (public.has_garden_role(garden_id, 'coordinator'));

-- Event Volunteers
CREATE POLICY "Members can view event volunteers" ON public.event_volunteers FOR SELECT USING (EXISTS(SELECT 1 FROM public.events WHERE public.events.id = event_id AND public.is_garden_member(public.events.garden_id)));
CREATE POLICY "Volunteers can register themselves" ON public.event_volunteers FOR INSERT WITH CHECK (volunteer_id = auth.uid());
CREATE POLICY "Volunteers can unregister themselves" ON public.event_volunteers FOR DELETE USING (volunteer_id = auth.uid());
CREATE POLICY "Coordinators can register anyone" ON public.event_volunteers FOR INSERT WITH CHECK (EXISTS(SELECT 1 FROM public.events WHERE public.events.id = event_id AND public.has_garden_role(public.events.garden_id, 'coordinator')));
CREATE POLICY "Coordinators can delete anyone" ON public.event_volunteers FOR DELETE USING (EXISTS(SELECT 1 FROM public.events WHERE public.events.id = event_id AND public.has_garden_role(public.events.garden_id, 'coordinator')));

-- Diary Entries
CREATE POLICY "Members can view diary entries" ON public.diary_entries FOR SELECT USING (public.is_garden_member(garden_id));
CREATE POLICY "Members can insert diary entries" ON public.diary_entries FOR INSERT WITH CHECK (public.is_garden_member(garden_id));
CREATE POLICY "Authors can update own diary entries" ON public.diary_entries FOR UPDATE USING (author_id = auth.uid() OR public.has_garden_role(garden_id, 'coordinator')) WITH CHECK (author_id = auth.uid() OR public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Authors can delete own diary entries" ON public.diary_entries FOR DELETE USING (author_id = auth.uid() OR public.has_garden_role(garden_id, 'coordinator'));

-- Forum Messages
CREATE POLICY "Members can view forum messages" ON public.forum_messages FOR SELECT USING (public.is_garden_member(garden_id));
CREATE POLICY "Members can insert forum messages" ON public.forum_messages FOR INSERT WITH CHECK (public.is_garden_member(garden_id));
CREATE POLICY "Authors can update own forum messages" ON public.forum_messages FOR UPDATE USING (author_id = auth.uid() OR public.has_garden_role(garden_id, 'coordinator')) WITH CHECK (author_id = auth.uid() OR public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Authors can delete own forum messages" ON public.forum_messages FOR DELETE USING (author_id = auth.uid() OR public.has_garden_role(garden_id, 'coordinator'));

-- Forum Likes
CREATE POLICY "Members can view forum likes" ON public.forum_likes FOR SELECT USING (EXISTS(SELECT 1 FROM public.forum_messages WHERE public.forum_messages.id = message_id AND public.is_garden_member(public.forum_messages.garden_id)));
CREATE POLICY "Users can insert own likes" ON public.forum_likes FOR INSERT WITH CHECK (user_id = auth.uid());
CREATE POLICY "Users can delete own likes" ON public.forum_likes FOR DELETE USING (user_id = auth.uid());

-- Inventory Requests
CREATE POLICY "Members can view inventory requests" ON public.inventory_requests FOR SELECT USING (public.is_garden_member(garden_id));
CREATE POLICY "Members can insert inventory requests" ON public.inventory_requests FOR INSERT WITH CHECK (public.is_garden_member(garden_id) AND volunteer_id = auth.uid());
CREATE POLICY "Volunteers and coordinators can update inventory requests" ON public.inventory_requests FOR UPDATE USING (  volunteer_id = auth.uid() OR   public.has_garden_role(garden_id, 'coordinator')) WITH CHECK (  volunteer_id = auth.uid() OR   public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Volunteers and coordinators can delete inventory requests" ON public.inventory_requests FOR DELETE USING (  volunteer_id = auth.uid() OR   public.has_garden_role(garden_id, 'coordinator'));
-- Occurrences
CREATE POLICY "Members can view occurrences" ON public.occurrences FOR SELECT USING (public.is_garden_member(garden_id));
CREATE POLICY "Members can insert occurrences" ON public.occurrences FOR INSERT WITH CHECK (public.is_garden_member(garden_id));
CREATE POLICY "Authors and coordinators can update occurrences" ON public.occurrences FOR UPDATE USING (  author_id = auth.uid() OR   public.has_garden_role(garden_id, 'coordinator')) WITH CHECK (  author_id = auth.uid() OR   public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Authors and coordinators can delete occurrences" ON public.occurrences FOR DELETE USING (  author_id = auth.uid() OR   public.has_garden_role(garden_id, 'coordinator'));

-- Recurring Activities
CREATE POLICY "Members can view recurring activities" ON public.recurring_activities FOR SELECT USING (public.is_garden_member(garden_id));
CREATE POLICY "Coordinators can insert recurring activities" ON public.recurring_activities FOR INSERT WITH CHECK (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can update recurring activities" ON public.recurring_activities FOR UPDATE USING (public.has_garden_role(garden_id, 'coordinator')) WITH CHECK (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can delete recurring activities" ON public.recurring_activities FOR DELETE USING (public.has_garden_role(garden_id, 'coordinator'));

-- Notifications
CREATE POLICY "Members can view notifications" ON public.notifications FOR SELECT USING (public.is_garden_member(garden_id));
CREATE POLICY "Coordinators can insert notifications" ON public.notifications FOR INSERT WITH CHECK (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can update notifications" ON public.notifications FOR UPDATE USING (public.has_garden_role(garden_id, 'coordinator')) WITH CHECK (public.has_garden_role(garden_id, 'coordinator'));
CREATE POLICY "Coordinators can delete notifications" ON public.notifications FOR DELETE USING (public.has_garden_role(garden_id, 'coordinator'));

-- API Role Permissions
GRANT USAGE ON SCHEMA public TO anon, authenticated, service_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO anon, authenticated, service_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO anon, authenticated, service_role;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO anon, authenticated, service_role;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO anon, authenticated, service_role;
