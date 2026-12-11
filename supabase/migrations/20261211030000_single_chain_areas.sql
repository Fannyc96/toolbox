-- 只有一間分店的連鎖店也補上區域
update cafes set area = 'courthouse' where name = 'For Five' and area = '' and locations -> 0 ->> 'address' like '2305 Wilson%';
update cafes set area = 'golden triangle' where name = 'Roasting Plant' and area = '' and locations -> 0 ->> 'address' like '1901 L Street%';
