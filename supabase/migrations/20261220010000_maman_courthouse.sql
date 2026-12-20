-- Maman 加 Courthouse 分店；條件值照現有的 Maman 複製
insert into cafes (name, area, kind, natural_lighting, outdoor_seats, comfortable_seats, food_drink, opening_time, attrs, note, locations)
select c.name, 'arlington', c.kind, c.natural_lighting, c.outdoor_seats, c.comfortable_seats, c.food_drink, c.opening_time, c.attrs, '',
       '[{"address": "2055 15th Street North, Arlington", "lat": 38.891137, "lng": -77.084402}]'::jsonb
from (select * from cafes where name = 'Maman' order by id limit 1) c
where not exists (select 1 from cafes x where x.name = 'Maman' and x.locations -> 0 ->> 'address' = '2055 15th Street North, Arlington');
