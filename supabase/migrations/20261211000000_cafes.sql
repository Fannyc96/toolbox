-- Cafes：咖啡廳清單。一間店可以有多個地點（連鎖店的分店），存在 locations 陣列裡。
create table if not exists cafes (
  id bigserial primary key,
  name text not null,
  area text not null default '',
  kind text not null default 'independent' check (kind in ('independent', 'chain')),
  natural_lighting boolean not null default false,
  outdoor_seats boolean not null default false,
  comfortable_seats text not null default 'okay' check (comfortable_seats in ('good', 'okay', 'sad')),
  food_drink text not null default 'okay' check (food_drink in ('good', 'okay', 'sad')),
  opening_time text not null default 'okay' check (opening_time in ('good', 'okay', 'sad')),
  locations jsonb not null default '[]', -- [{ "address": "...", "lat": 38.9, "lng": -77.0 }]
  note text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table cafes enable row level security;
create policy "anyone can read cafes" on cafes for select using (true);
create policy "anyone can insert cafes" on cafes for insert with check (true);
create policy "anyone can update cafes" on cafes for update using (true);
create policy "anyone can delete cafes" on cafes for delete using (true);

-- 初始資料：來自「Cafes - DMV.csv」，位置由 OpenStreetMap 查詢
insert into cafes (name, area, kind, natural_lighting, outdoor_seats, comfortable_seats, food_drink, opening_time, locations) values
('For Five', '', 'chain', false, true, 'good', 'okay', 'good', '[{"address": "2305 Wilson Boulevard, Arlington", "lat": 38.891083, "lng": -77.086907}]'::jsonb),
('Roasting Plant', '', 'chain', false, true, 'good', 'good', 'okay', '[{"address": "1901 L Street Northwest, Washington", "lat": 38.904018, "lng": -77.043698}]'::jsonb),
('Maman', '', 'chain', true, false, 'good', 'okay', 'okay', '[{"address": "141 N Street Southeast, Washington", "lat": 38.874454, "lng": -77.004559}, {"address": "1501 K Street Northwest, Washington", "lat": 38.902799, "lng": -77.034865}, {"address": "1353 Wisconsin Avenue Northwest, Washington", "lat": 38.907975, "lng": -77.063477}, {"address": "1300 4th Street Northeast, Washington", "lat": 38.909302, "lng": -76.999233}, {"address": "2000 Pennsylvania Avenue Northwest, Washington", "lat": 38.900252, "lng": -77.045155}]'::jsonb),
('Bayou', 'arlington', 'independent', true, true, 'good', 'good', 'okay', '[{"address": "1515 North Courthouse Road, Arlington", "lat": 38.891047, "lng": -77.083655}]'::jsonb),
('Flor', 'georgetown', 'independent', true, false, 'good', 'good', 'sad', '[{"address": "1222 31st Street Northwest, Washington", "lat": 38.905767, "lng": -77.061332}]'::jsonb),
('Grounded', 'anacostia', 'independent', true, false, 'good', 'okay', 'good', '[{"address": "1913 Martin Luther King Junior Avenue Southeast, Washington", "lat": 38.867137, "lng": -76.988908}]'::jsonb),
('Land of a Thousand Hills', 'colombia heights', 'independent', true, false, 'good', 'okay', 'good', '[{"address": "2601 14th Street NW, Washington", "lat": 38.923892, "lng": -77.032047}]'::jsonb),
('Teaism', 'dupont circle', 'independent', true, false, 'good', 'good', 'good', '[{"address": "2009 R Street Northwest, Washington", "lat": 38.912758, "lng": -77.045936}]'::jsonb),
('The Potter''s House Café & Bookstore', 'adams morgan', 'independent', true, true, 'good', 'okay', 'sad', '[{"address": "1658 Columbia Road NW, Washington", "lat": 38.925012, "lng": -77.03875}]'::jsonb),
('Tatte', '', 'chain', true, true, 'okay', 'good', 'good', '[{"address": "13 Ridge Square Northwest, Washington", "lat": 38.940916, "lng": -77.077958}, {"address": "1200 New Hampshire Avenue Northwest, Washington", "lat": 38.905423, "lng": -77.047732}, {"address": "1090 I Street Northwest, Washington", "lat": 38.900695, "lng": -77.026772}, {"address": "250 Massachusetts Avenue Northwest, Washington", "lat": 38.89934, "lng": -77.014558}, {"address": "1545 Wisconsin Avenue Northwest, Washington", "lat": 38.910266, "lng": -77.064667}]'::jsonb),
('Blank Street', '', 'chain', false, false, 'okay', 'good', 'sad', '[{"address": "2121 M Street Northwest, Washington", "lat": 38.90542, "lng": -77.04809}, {"address": "3243 Prospect Street Northwest, Washington", "lat": 38.906131, "lng": -77.063216}]'::jsonb),
('Baker''s Daughter', 'city center', 'independent', true, false, 'okay', 'okay', 'okay', '[{"address": "1201 K Street NW, Washington", "lat": 38.902603, "lng": -77.028234}]'::jsonb),
('Big Bear', 'bloomingdale', 'independent', true, true, 'okay', 'sad', 'good', '[{"address": "1700 1st Street Northwest, Washington", "lat": 38.91275, "lng": -77.012387}]'::jsonb),
('Courtyard at National Gallery', 'china town', 'independent', true, false, 'okay', 'sad', 'okay', '[{"address": "8th Street NW & G Street NW, Washington", "lat": 38.8984, "lng": -77.0229}]'::jsonb),
('Doubles', 'howard', 'independent', true, false, 'okay', 'okay', 'sad', '[{"address": "3118 Georgia Avenue NW, Washington", "lat": 38.929575, "lng": -77.023635}]'::jsonb),
('Ebenezers Coffeehouse', 'union station', 'independent', true, true, 'okay', 'okay', 'okay', '[{"address": "201 F Street NE, Washington", "lat": 38.897122, "lng": -77.003297}]'::jsonb),
('Emissary', 'dupont circle', 'independent', false, true, 'okay', 'good', 'okay', '[{"address": "2032 P Street NW, Washington", "lat": 38.909495, "lng": -77.046384}, {"address": "1726 20th Street NW, Washington", "lat": 38.913688, "lng": -77.045066}]'::jsonb),
('Kaldi''s Social', 'arlington', 'independent', false, true, 'okay', 'good', 'sad', '[{"address": "3100 10th Street North, Arlington", "lat": 38.884258, "lng": -77.09481}]'::jsonb),
('Northside', 'arlington', 'independent', false, true, 'okay', 'okay', 'good', '[{"address": "3211 Wilson Boulevard, Arlington", "lat": 38.885423, "lng": -77.097876}]'::jsonb),
('Origin', 'pentagon city', 'independent', false, true, 'okay', 'okay', 'good', '[{"address": "1101 South Joyce Street, Arlington", "lat": 38.863627, "lng": -77.062731}]'::jsonb),
('Simona', 'arlington', 'independent', true, true, 'okay', 'good', 'okay', '[{"address": "2507 North Franklin Road, Arlington", "lat": 38.890754, "lng": -77.088952}]'::jsonb),
('The coffee bar', 'U street', 'independent', false, true, 'okay', 'okay', 'sad', '[{"address": "1201 S Street Northwest, Washington", "lat": 38.914268, "lng": -77.028272}]'::jsonb),
('Tryst', 'adams morgan', 'independent', false, false, 'okay', 'okay', 'good', '[{"address": "2459 18th Street Northwest, Washington", "lat": 38.921957, "lng": -77.042152}]'::jsonb),
('Unido', 'U street', 'independent', true, false, 'okay', 'good', 'okay', '[{"address": "908 W Street Northwest, Washington", "lat": 38.91903, "lng": -77.024554}]'::jsonb),
('La Colombe', '', 'chain', true, false, 'sad', 'good', 'okay', '[{"address": "1710 I Street Northwest, Washington", "lat": 38.901185, "lng": -77.040084}, {"address": "201 M Street Northeast, Washington", "lat": 38.905323, "lng": -77.002659}, {"address": "900 6th Street Northwest, Washington", "lat": 38.90107, "lng": -77.02012}, {"address": "924 N Street Northwest, Washington", "lat": 38.906531, "lng": -77.024918}]'::jsonb),
('Grace Street', 'georgetown', 'independent', true, true, 'sad', 'good', 'okay', '[{"address": "3210 Grace Street NW, Washington", "lat": 38.903778, "lng": -77.063433}, {"address": "3299 K Street NW, Washington", "lat": 38.903172, "lng": -77.064816}]'::jsonb);
