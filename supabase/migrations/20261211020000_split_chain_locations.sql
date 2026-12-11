-- 連鎖店拆開：一個分店一筆。名稱、條件、備註都一樣，只有 locations 不同（各一個地點）。
insert into cafes (name, area, kind, natural_lighting, outdoor_seats, comfortable_seats, food_drink, opening_time, attrs, note, locations)
select c.name, c.area, c.kind, c.natural_lighting, c.outdoor_seats, c.comfortable_seats, c.food_drink, c.opening_time, c.attrs, c.note,
       jsonb_build_array(l.loc)
from cafes c
cross join lateral jsonb_array_elements(c.locations) with ordinality as l(loc, n)
where jsonb_array_length(c.locations) > 1 and l.n > 1;

update cafes set locations = jsonb_build_array(locations -> 0)
where jsonb_array_length(locations) > 1;

-- 每個分店填上分店名稱／所在區域（依地址對應；來源：各品牌官網、Yext／MapQuest 分店名、在地新聞）
update cafes set area = v.area
from (values
  ('Maman',         '141 N Street Southeast',          'navy yard'),
  ('Maman',         '1501 K Street Northwest',         'mcpherson square'),
  ('Maman',         '1353 Wisconsin Avenue Northwest', 'georgetown'),
  ('Maman',         '1300 4th Street Northeast',       'union market'),
  ('Maman',         '2000 Pennsylvania Avenue Northwest', 'foggy bottom'),
  ('Tatte',         '13 Ridge Square Northwest',       'city ridge'),
  ('Tatte',         '1200 New Hampshire Avenue Northwest', 'west end'),
  ('Tatte',         '1090 I Street Northwest',         'city center'),
  ('Tatte',         '250 Massachusetts Avenue Northwest', 'capitol crossing'),
  ('Tatte',         '1545 Wisconsin Avenue Northwest', 'georgetown'),
  ('La Colombe',    '1710 I Street Northwest',         'farragut square'),
  ('La Colombe',    '201 M Street Northeast',          'noma'),
  ('La Colombe',    '900 6th Street Northwest',        'chinatown'),
  ('La Colombe',    '924 N Street Northwest',          'blagden alley'),
  ('Blank Street',  '2121 M Street Northwest',         'west end'),
  ('Blank Street',  '3243 Prospect Street Northwest',  'georgetown'),
  ('Emissary',      '2032 P Street NW',                'dupont circle'),
  ('Emissary',      '1726 20th Street NW',             'dupont circle'),
  ('Grace Street',  '3210 Grace Street NW',            'georgetown'),
  ('Grace Street',  '3299 K Street NW',                'georgetown')
) as v(name, address, area)
where cafes.name = v.name and cafes.locations -> 0 ->> 'address' like v.address || '%';
