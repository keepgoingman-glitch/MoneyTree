-- =============================================
-- 우리가족 용돈기입장 — Supabase Schema
-- Supabase > SQL Editor 에 붙여넣고 Run
-- =============================================

create table if not exists entries (
  id          text primary key,
  member      text not null,
  amount      integer not null,
  source      text,
  type        text not null check (type in ('income','expense')),
  date        timestamptz not null default now(),
  created_at  timestamptz not null default now()
);

create table if not exists assets (
  id          text primary key,
  member      text not null,
  name        text not null,
  buy_price   numeric not null,
  cur_price   numeric not null,
  qty         integer not null default 1,
  date        timestamptz not null default now(),
  created_at  timestamptz not null default now()
);

-- RLS 활성화
alter table entries enable row level security;
alter table assets  enable row level security;

-- 가족 전용 앱: anon key 로 전체 허용
create policy "allow_all_entries" on entries for all using (true) with check (true);
create policy "allow_all_assets"  on assets  for all using (true) with check (true);

-- 인덱스
create index if not exists idx_entries_date on entries(date desc);
create index if not exists idx_assets_date  on assets(date desc);
