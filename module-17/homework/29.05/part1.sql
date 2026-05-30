--задание 1
create database birds;

--задание 2
alter database birds
rename to cats;

--задание 3
drop database cats;

--задание 4
create type fr_type as enum ('fruit', 'vegetable');
create table store(
name text,
good_type fr_type,
color varchar(15),
cal int,
description text
);
--задание 5
select * from store where good_type = 'vegetable';
--
select * from store where good_type = 'fruit';
--
select name from store;
--
select distinct color from store;
--
select * from store where color = 'red' and good_type = 'fruit'
--
select * from store where color = 'red' and good_type = 'vegetable';

