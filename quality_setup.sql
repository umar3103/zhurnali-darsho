-- Бахши назорати сифати таълим барои «Журнали дарсҳо»
-- Ин файлро як маротиба дар Supabase → SQL Editor иҷро кунед.

create table if not exists public.quality_records (
  id uuid primary key default gen_random_uuid(),
  kind text not null check (kind in ('weekly_template','weekly_check','meeting','observation')),
  data jsonb not null default '{}'::jsonb,
  created_by uuid references auth.users(id) on delete set null default auth.uid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists quality_records_kind_idx
  on public.quality_records(kind);

create index if not exists quality_records_created_at_idx
  on public.quality_records(created_at desc);

alter table public.quality_records enable row level security;

drop policy if exists "quality_records_read_authenticated" on public.quality_records;
create policy "quality_records_read_authenticated"
  on public.quality_records
  for select
  to authenticated
  using (true);

drop policy if exists "quality_records_insert_admin_operator" on public.quality_records;
create policy "quality_records_insert_admin_operator"
  on public.quality_records
  for insert
  to authenticated
  with check (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid()
        and p.role in ('admin','operator')
    )
  );

drop policy if exists "quality_records_update_admin_operator" on public.quality_records;
create policy "quality_records_update_admin_operator"
  on public.quality_records
  for update
  to authenticated
  using (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid()
        and p.role in ('admin','operator')
    )
  )
  with check (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid()
        and p.role in ('admin','operator')
    )
  );

drop policy if exists "quality_records_delete_admin_operator" on public.quality_records;
create policy "quality_records_delete_admin_operator"
  on public.quality_records
  for delete
  to authenticated
  using (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid()
        and p.role in ('admin','operator')
    )
  );

grant select, insert, update, delete on public.quality_records to authenticated;
