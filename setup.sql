create table public.activities (id uuid primary key default gen_random_uuid(), title text not null check (char_length(title) between 1 and 300), done boolean not null default false, created_at timestamptz not null default now());
create table public.joy_members (user_id uuid primary key references auth.users(id));
alter table public.activities enable row level security;
alter table public.joy_members enable row level security;
create policy own_membership on public.joy_members for select to authenticated using (user_id=auth.uid());
create policy members_read on public.activities for select to authenticated using (exists(select 1 from public.joy_members where user_id=auth.uid()));
create policy members_insert on public.activities for insert to authenticated with check (exists(select 1 from public.joy_members where user_id=auth.uid()));
create policy members_update on public.activities for update to authenticated using (exists(select 1 from public.joy_members where user_id=auth.uid())) with check (exists(select 1 from public.joy_members where user_id=auth.uid()));