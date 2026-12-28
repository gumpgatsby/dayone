-- DayOne 云同步数据库初始化脚本（在 Supabase Dashboard -> SQL Editor 中执行）
create table if not exists public.dayone_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.dayone_data enable row level security;

-- 每个账号只能读取、写入和删除自己的数据
 drop policy if exists "Users can read own DayOne data" on public.dayone_data;
create policy "Users can read own DayOne data" on public.dayone_data
  for select to authenticated using (auth.uid() = user_id);

 drop policy if exists "Users can insert own DayOne data" on public.dayone_data;
create policy "Users can insert own DayOne data" on public.dayone_data
  for insert to authenticated with check (auth.uid() = user_id);

 drop policy if exists "Users can update own DayOne data" on public.dayone_data;
create policy "Users can update own DayOne data" on public.dayone_data
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

 drop policy if exists "Users can delete own DayOne data" on public.dayone_data;
create policy "Users can delete own DayOne data" on public.dayone_data
  for delete to authenticated using (auth.uid() = user_id);
