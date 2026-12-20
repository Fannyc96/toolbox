-- Tatte 再加 5 間分店；條件值照現有的 Tatte 複製
insert into cafes (name, area, kind, natural_lighting, outdoor_seats, comfortable_seats, food_drink, opening_time, attrs, note, locations)
select c.name, v.area, c.kind, c.natural_lighting, c.outdoor_seats, c.comfortable_seats, c.food_drink, c.opening_time, c.attrs, '',
       jsonb_build_array(jsonb_build_object('address', v.address, 'lat', v.lat, 'lng', v.lng))
from (select * from cafes where name = 'Tatte' order by id limit 1) c
cross join (values
  ('foggy bottom',    '2129 I Street NW, Washington',           38.900871, -77.047760),
  ('farragut square', '1634 I Street NW, Washington',           38.901076, -77.038941),
  ('dupont circle',   '1301 Connecticut Avenue NW, Washington', 38.907512, -77.041896),
  ('U street',        '1400 W Street NW, Washington',           38.919041, -77.032209),
  ('clarendon',       '2805 Clarendon Boulevard, Arlington',    38.888655, -77.091887)
) as v(area, address, lat, lng)
where not exists (select 1 from cafes x where x.name = 'Tatte' and x.locations -> 0 ->> 'address' = v.address);
