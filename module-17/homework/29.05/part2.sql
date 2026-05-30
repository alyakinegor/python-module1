--задание 1
select * from store where good_type = 'vegetable' and cal < 2000;
--
select * from store where good_type = 'fruit' and cal between 0 and 1500;
--
select * from store where good_type = 'vegetable' and name like '%tomato%';
--
select * from store where description like '%fruit%';
--
select * from store where color in ('red', 'yellow');
--задание 2
select count(*) from store where good_type = 'vegetable';
--
select count(*) from store where good_type = 'fruit';
--
select count(*) from store where color = 'green';
--
select color, count(*) from store group by color;
--
select color, count(*) from store group by color order by count(*) asc limit 1;
--
select color, count(*) from store group by color order by count(*) desc limit 1;
--
select cal from store order by cal asc limit 1;
--
select cal from store order by cal desc limit 1;
--
select ceil(avg(cal)) from store;
--
select cal from store where good_type = 'fruit' order by cal asc limit 1;
--
select cal from store where good_type = 'fruit' order by cal desc limit 1;
