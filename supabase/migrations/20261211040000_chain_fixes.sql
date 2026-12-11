-- Roasting Plant 改成 dupont circle
update cafes set area = 'dupont circle' where name = 'Roasting Plant';

-- For Five：加 Rosslyn、City Center、Foggy Bottom 三間（條件跟原本那間一樣）
insert into cafes (name, area, kind, natural_lighting, outdoor_seats, comfortable_seats, food_drink, opening_time, attrs, note, locations)
select c.name, v.area, c.kind, c.natural_lighting, c.outdoor_seats, c.comfortable_seats, c.food_drink, c.opening_time, c.attrs, c.note, v.loc::jsonb
from (select * from cafes where name = 'For Five' order by id limit 1) c
cross join (values
  ('rosslyn',      '[{"address": "1735 N Lynn Street, Arlington", "lat": 38.896073, "lng": -77.070561}]'),
  ('city center',  '[{"address": "901 K Street NW, Washington", "lat": 38.902984, "lng": -77.025441}]'),
  ('foggy bottom', '[{"address": "2001 Pennsylvania Avenue NW, Washington", "lat": 38.901673, "lng": -77.045332}]')
) as v(area, loc)
where not exists (select 1 from cafes x where x.name = 'For Five' and x.area = v.area);

-- Grace Street、Emissary 合回一筆（兩個地點都留著）
with keep as (select name, min(id) as id from cafes where name in ('Grace Street', 'Emissary') group by name),
     locs as (select c.name, jsonb_agg(l order by c.id) as locations from cafes c, jsonb_array_elements(c.locations) l where c.name in ('Grace Street', 'Emissary') group by c.name)
update cafes set locations = locs.locations from keep, locs where cafes.id = keep.id and locs.name = keep.name;
delete from cafes c using (select name, min(id) as id from cafes where name in ('Grace Street', 'Emissary') group by name) k
where c.name = k.name and c.id <> k.id;
