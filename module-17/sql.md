## 2.работа с данными

`update`

```update employees set salary = salary * 1.10 where department_id = 1;```


`set`

задает новые значения

```update employees set salary = salary * 1.10,  set is_active = TRUE where department_id = 1;```

`delete`
удаляет значения
```delete from employees where salary < 1000```

## 3.Фильтрация данных

`where`

```select * from employees where salary > 1000```

`and`

```sql
select * from employees 
where salary > 10000 and is_active = TRUE

```

`or`

```sql
select * from employees 
where salary > 10000 or is_active = TRUE

```


`not`

```sql
select * from projects
where is_active is not true

```

`in`

```sql
select * from employees
where department_id IN (1, 2, 3)

```

`between`

```sql
select * from employees 
where salary between 8000 and 15000
```

`like`

```sql
select * from employees where name like "A%"(ilike без учета регистра)
```

`is null/is not null`

```sql
select * from employees
where department_id is null
```

`exists`

```sql
select * from departments as d
where exists (select 1 from employees as 1 where e.department_id = d.id)

## 4.Сортировка и ограничение результата

`order by`

```sql
select * from employees order by salary (asc/desc)
```

`limit`

```sql
select * from emplyoees limit 5
```
`offset`

```sql
select * from employees
order by id limit 10 offset 20

## 5.группировка и агрегаты

`group by`

```sql
select department_id, count(*) as c from employees group by department_id
```

`having`

```sql
select department_id, count(*) as c from employees group by department_id having c > 10
```

`count`

```sql
select count(*) from employees
```
`sum`

```sql
select sum(budget) from projects
```

`avg`
```sql
select avg(budget) from projects
```
`min`
```sql
select min(budget) from projects
```

`max`
```sql
select max(budget) from projects
```

`distinct`

```sql
select distinct department_id from employees
```

## 6.Соединение таблиц

`join`

```sql
select e.name, d.name from employees as e
join departments d on e.department_id = d.id(inner join)
```

`left join`
показывает все из левой + совпадения
```sql
select e.name, p.name as project
from employees as e
left join projects p on p.employee_id = e.id
```

`right join`
показывает все из правой таблицы + совпадения
```sql
select e.name, p.name as project
from employees as e
right join projects p on p.employee_id = e.id
```

`full join`
показывает все строки
```sql
select e.name, p.name as project
from employees as e
full join projects p on p.employee_id = e.id
```

## 7.Алиасы
`AS`
Дает псевдоним

```sql
select name as n, salary as s from employees as e
```
```sql
select name n, salary s from employees e
```

## 8.ограничение таблиц

`primary key`

```sql
create table dp(
    id serial primary key,
    name txt
)
```
`foreign key`

```sql
create table dp(
    id serial primary key,
    name txt,
    dp_id int,
    foreign key(dp_id) references departament(id)

)
```

`not null`
```sql
name text not null
```

`null`
отсутствует значение

```sql
values(1, NULL, "1")
```

`unique`

```sql
alter table employees 
add constraint c1 UNIQUE (email)

`constraint`
дает имя ограничению

`check`
проверяет условие
```sql
add constraint s check (salary > 0)
```

`default`
значение по умолчанию
```sql
alter column is_active set default true
```
##9. типы данных

`INT`
целые числа
```sql
create table employees(
    id int,
    name text,
    age int

)
```
`SMALLINT`
малые целые числа
```sql
create table employees(
    id smallint,
    name text,
    age small int

)
```
`BIGINT`
малые целые числа
```sql
create table employees(
    id bigint,
    name text,
    age small int

)
```

`serial`
автоматически-создаваемое целое число

`generated`
генерирует значение средствами базы данных
```sql
generated always as identity
```
`always`
```sql
generated always as identity
```
`text`
хранит текст без ограничения длинны
`varchar`
хранит текст с огранниченой длинной
`char`
хранит строку фикс.длинны
`numeric`
хранит точные числовые значения
```sql
numeric(10,2)
```
`decimal`
хранит точные дробные числа
`boolean`
хранит логические значения
`date`
хранит дату без времени (2026-05-20)
`time`
позволяет хранить только время
`timestamp`
хранит дату и время(2026-05-05 18:30:00)

`enum`
ограничивает значение заданным набором
```sql
create type order status as enum ("new", "paid", "shipped")
```
`null`
отсутствует значение
##10. Условные выражения
`case`
```sql
select name, salary,
case
when salary >= 15000 then "high"
when salary >= 80000 then "medium"
else "low"
end as salary_level
```
`coalesce`
возвращает первое значение, если оно не NULL
```sql
select name, coalesce(salary, 0) as salary from employees


