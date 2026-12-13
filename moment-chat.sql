-- MOMENTS: Messenger (chat between friends) + realtime
-- Run after supabase-friends.sql

create table if not exists public.messages (
  id         bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  sender     uuid not null default auth.uid() references public.profiles(id) on delete cascade,
  receiver   uuid not null references public.profiles(id) on delete cascade,
  body       text not null check (char_length(body) between 1 and 500),
  read_at    timestamptz
);
create index if not exists messages_pair_idx   on public.messages (sender, receiver, created_at);
create index if not exists messages_unread_idx on public.messages (receiver, read_at);

alter table public.messages enable row level security;

drop policy if exists "read own messages"     on public.messages;
drop policy if exists "send to friends only"  on public.messages;
drop policy if exists "mark received as read" on public.messages;

create policy "read own messages" on public.messages for select to authenticated
  using (auth.uid() in (sender, receiver));

-- You can only message accepted friends
create policy "send to friends only" on public.messages for insert to authenticated
  with check (
    auth.uid() = sender and exists (
      select 1 from public.friendships f
      where f.status = 'accepted'
        and ((f.requester = sender and f.addressee = receiver)
          or (f.requester = receiver and f.addressee = sender))
    )
  );

create policy "mark received as read" on public.messages for update to authenticated
  using (auth.uid() = receiver) with check (auth.uid() = receiver);

-- Live updates (new messages and friend requests arrive instantly)
do $$ begin alter publication supabase_realtime add table public.messages;
exception when duplicate_object then null; end $$;
do $$ begin alter publication supabase_realtime add table public.friendships;
exception when duplicate_object then null; end $$;
