--задание 1
create database Academy;
create table Departments(
    id serial primary key not null,
    financing money not null check (financing >= 0::money) default 0,
    name varchar(100) not null unique check (length(name) > 0)

)

create table Faculties(
    id serial not null primary key,
    dean text not null check (length(dean) > 0),
    name varchar(100) not null check (length(name) > 0) unique,

)

create table Groups(
    id serial not null primary key,
    name varchar(10) not null check (length(name) > 0) unique,
    rating int not null check (rating between 0 and 5),
    year int not null check(year between 1 and 5)
);

create table Teachers(
    id serial not null primary key,
    employmentDate date not null check (EmploymentDate >= '01.01.1990'::date),
    isAssistant bit not null default 0::bit,
    isProfessor bit not null default 0::bit,
    name text not null check (length(name)>0),
    position text not null check (length(position)>0),
    premium money not null check (premium >= 0::money) default 0,
    salary money not null check (salary > 0::money),
    surname text not null check (length(surname) > 0)
);

--задание 2
--1
select name, financing, id from Departments;
--2
select name as "Groups/name", rating as "Groups/rating" from Groups;
--3
select surname, cast(round((salary / premium)::numeric,2) * 100 as int) as "процент ставки к надбавке", cast(round((salary / (salary + premium))::numeric, 2) * 100 as int) as "ставка по отн. к зарплате" from Teachers;
--4
select concat('the dean of facility ', name, ' is ', dean) from Faculties;
--5
select surname from Teachers where isProfessor = 1::bit and salary > 1050::money;
--6
select name from Departments where financing < 11000::money or financing > 25000::money;
--7
select name from Departments where name != 'Computer Science';
--8 
select surname, position from Teachers where isProfessor = 0::bit;
--9
select surname, position, salary, premium from Teachers where isAssistant = 1::bit and premium between 160::money and 550::money;
--10
select surname, salary from Teachers where isAssistant = 1::bit;
--11
select surname, position from Teachers where employmentDate < '01.01.2000'::date;
--12
select name from departments where name < 'Software Development';
--13
select surname from Teachers where isAssistant = 1::bit and  salary + premium <= 1200::money;
--14
select name from Groups where year = 5 and rating between 2 and 4;
--15
select surname from Teachers where isAssistant = 1::bit and (salary < 550::money or premium < 200::money);