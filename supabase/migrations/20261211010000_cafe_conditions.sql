-- Cafes 的條件可以在 Settings 裡自訂：兩種類型
--   yesno  ：Yes / No（例如 Natural light、Independent）
--   rating ：good / okay / sad（例如 Comfy seating）
-- 每間店的條件值改存在 cafes.attrs（{ "light": true, "seats": "good", ... }），key 對應 cafe_conditions.key。
-- 舊的欄位（natural_lighting、kind…）保留不刪，但前端不再依賴。
create table if not exists cafe_conditions (
  key text primary key,
  label text not null,
  kind text not null check (kind in ('yesno', 'rating')),
  icon text not null default 'star',
  position int not null default 0,
  created_at timestamptz not null default now()
);

alter table cafe_conditions enable row level security;
create policy "anyone can read cafe_conditions" on cafe_conditions for select using (true);
create policy "anyone can insert cafe_conditions" on cafe_conditions for insert with check (true);
create policy "anyone can update cafe_conditions" on cafe_conditions for update using (true);
create policy "anyone can delete cafe_conditions" on cafe_conditions for delete using (true);

insert into cafe_conditions (key, label, kind, icon, position) values
  ('light',   'Natural light',      'yesno',  'sun',      0),
  ('outdoor', 'Outdoor seating',    'yesno',  'umbrella', 1),
  ('seats',   'Comfy seating',      'rating', 'armchair', 2),
  ('food',    'Good food & drinks', 'rating', 'pie',      3),
  ('hours',   'Good hours',         'rating', 'moon',     4),
  ('indie',   'Independent',        'yesno',  'store',    5)
on conflict (key) do nothing;

alter table cafes add column if not exists attrs jsonb not null default '{}';
update cafes set attrs = jsonb_build_object(
  'light', natural_lighting, 'outdoor', outdoor_seats,
  'seats', comfortable_seats, 'food', food_drink, 'hours', opening_time,
  'indie', kind = 'independent'
) where attrs = '{}'::jsonb;
