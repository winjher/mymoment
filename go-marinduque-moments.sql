-- GO Marinduque Moments: run this whole file once in Supabase -> SQL Editor.

-- 1) Tables -----------------------------------------------------------------
create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null check (char_length(display_name) between 1 and 30),
  role text not null default 'tourist' check (role in ('tourist','ferry','admin')),
  created_at timestamptz not null default now()
);

create table public.posts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  spot text not null check (char_length(spot) <= 60),
  caption text check (char_length(caption) <= 500),
  photo_paths text[] not null check (array_length(photo_paths, 1) between 1 and 4),
  status text not null default 'approved' check (status in ('approved','hidden')),
  created_at timestamptz not null default now()
);
create index posts_created_idx on public.posts (created_at desc);

create table public.likes (
  post_id uuid not null references public.posts(id) on delete cascade,
  user_id uuid not null references public.profiles(id) on delete cascade,
  primary key (post_id, user_id)
);

create table public.comments (
  id uuid primary key default gen_random_uuid(),
  post_id uuid not null references public.posts(id) on delete cascade,
  user_id uuid not null references public.profiles(id) on delete cascade,
  body text not null check (char_length(body) between 1 and 300),
  created_at timestamptz not null default now()
);
create index comments_post_idx on public.comments (post_id);

create table public.reports (
  id uuid primary key default gen_random_uuid(),
  post_id uuid not null references public.posts(id) on delete cascade,
  user_id uuid not null references public.profiles(id) on delete cascade,
  reason text,
  created_at timestamptz not null default now(),
  unique (post_id, user_id)
);

-- 2) Helpers ----------------------------------------------------------------
create or replace function public.is_admin()
returns boolean language sql security definer set search_path = public stable as $$
  select exists (select 1 from public.profiles where id = auth.uid() and role = 'admin');
$$;

-- Create a profile automatically when someone signs up.
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, display_name)
  values (
    new.id,
    coalesce(nullif(left(new.raw_user_meta_data->>'display_name', 30), ''), left(split_part(new.email, '@', 1), 30))
  );
  return new;
end;
$$;

create trigger on_auth_user_created
after insert on auth.users
for each row execute function public.handle_new_user();

-- 3) Row Level Security -------------------------------------------------------
alter table public.profiles enable row level security;
alter table public.posts    enable row level security;
alter table public.likes    enable row level security;
alter table public.comments enable row level security;
alter table public.reports  enable row level security;

-- profiles: names are public; people can only edit their own display name (never their role)
create policy "profiles readable" on public.profiles for select using (true);
create policy "profiles update own" on public.profiles for update to authenticated
  using (auth.uid() = id) with check (auth.uid() = id);
revoke update on public.profiles from authenticated;
grant update (display_name) on public.profiles to authenticated;

-- posts
create policy "posts read" on public.posts for select
  using (status = 'approved' or user_id = auth.uid() or public.is_admin());
create policy "posts insert own" on public.posts for insert to authenticated
  with check (auth.uid() = user_id and status = 'approved');
create policy "posts admin moderate" on public.posts for update to authenticated
  using (public.is_admin()) with check (public.is_admin());
create policy "posts delete own or admin" on public.posts for delete to authenticated
  using (auth.uid() = user_id or public.is_admin());

-- likes
create policy "likes read" on public.likes for select using (true);
create policy "likes insert own" on public.likes for insert to authenticated with check (auth.uid() = user_id);
create policy "likes delete own" on public.likes for delete to authenticated using (auth.uid() = user_id);

-- comments
create policy "comments read" on public.comments for select using (true);
create policy "comments insert own" on public.comments for insert to authenticated with check (auth.uid() = user_id);
create policy "comments delete own or admin" on public.comments for delete to authenticated
  using (auth.uid() = user_id or public.is_admin());

-- reports: anyone signed in can report; only admins can read them
create policy "reports insert own" on public.reports for insert to authenticated with check (auth.uid() = user_id);
create policy "reports admin read" on public.reports for select to authenticated using (public.is_admin());

-- 4) Photo storage --------------------------------------------------------------
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('photos', 'photos', true, 2097152, array['image/jpeg','image/png','image/webp'])
on conflict (id) do nothing;

-- Each person can only upload into a folder named after their own user id.
create policy "photos upload own folder" on storage.objects for insert to authenticated
  with check (bucket_id = 'photos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "photos delete own or admin" on storage.objects for delete to authenticated
  using (bucket_id = 'photos' and ((storage.foldername(name))[1] = auth.uid()::text or public.is_admin()));

-- 5) Make yourself the admin (after you sign up in the app) -----------------------
-- Replace the email, then run this single line:
-- update public.profiles set role = 'admin' where id = (select id from auth.users where email = 'you@example.com');
