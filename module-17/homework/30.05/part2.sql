-- create database Academy;

-- create table Curators(
-- 	id serial not null primary key,
-- 	name text not null check (length(name) > 0),
-- 	surname text not null check (length(surname) > 0)
-- );
-- create table Faculties(
-- 	id serial not null primary key,
-- 	financing money not null check (financing >= 0::money) default 0::money,
-- 	name text not null check (length(name) > 0) unique
	
-- );

-- create table Departments(
-- 	id serial not null primary key,
-- 	financing money not null check (financing >= 0::money) default 0::money,
-- 	name text not null check (length(name) > 0) unique,
-- 	facultyId int not null references Faculties(id)
-- );


-- create table Groups(
-- 	id serial not null primary key,
-- 	name varchar(10) not null check(length(name) > 0) unique,
-- 	year int not null check(year between 1 and 5),
-- 	departmentId int not null references Departments(id)
-- );

-- create table GroupsCurators (
-- 	id serial not null primary key,
-- 	curatorId int not null references Curators(id),
-- 	groupId int not null references Groups(id)
-- );
-- create table Subjects(
-- 	id serial not null primary key,
-- 	name varchar(100) not null check(length(name) > 0) unique
-- );
-- create table Teachers(
-- 	id serial not null primary key,
-- 	name text not null check(length(name) > 0),
-- 	salary money not null check(salary > 0::money),
-- 	surname text not null check (length(surname) > 0)
-- );

-- create table Lectures(
-- 	id serial not null primary key,
-- 	lectureRoom text not null check(length(lectureRoom) > 0),
-- 	subjectId int not null references Subjects(id),
-- 	teacherId int not null references Teachers(id)
-- );
-- create table GroupsLectures(
-- 	id serial not null primary key,
-- 	groupId int not null references Groups(id),
-- 	lectureId int not null references Lectures(id)
	
-- );

--задание 1
select t.name, g.name from Groups g join GroupsLectures gl on g.id = gl.groupId join Lectures l on l.id = gl.lectureId join Teachers t on t.id = l.teacherId;
-- задание 2
select f.name from Faculties f join Departments d on f.id = d.facultyId where d.financing > f.financing;
--задание 3
select c.surname, g.name from Curators c join GroupsCurators gc on gc.curatorId = c.id join Groups g on g.id = gc.groupId;
--задание 4
select t.name, t.surname from Groups g join GroupsLectures gl on g.id = gl.groupId join Lectures l on l.id = gl.lectureId join Teachers t on t.id = l.teacherId where g.name = 'P107';
--задание 5
select t.surname, f.name from Groups g join GroupsLectures gl on g.id = gl.groupId join Lectures l on l.id = gl.lectureId join Teachers t on t.id = l.teacherId join Departments d on d.id = g.departmentId join Faculties f on f.id = d.facultyId;
--задание 6
select d.name as "Department name", g.name as "Group name" from Departments d join Groups g on g.departmentId = d.id;
-- задание 7
select s.name from Subjects s join Lectures l on l.subjectId = s.id join Teachers t on t.id = l.teacherId where t.name = 'Samantha Adams';
-- задание 8
select d.name from Departments d join Groups g on g.departmentId = d.id join GroupsLectures gl on gl.groupId = g.id join Lectures l on l.id = gl.lectureId join Subjects s on s.id = l.subjectId where s.name = 'Database Theory';
-- задание 9
select g.name from Groups g join Departments d on d.id = g.departmentId join Faculties f on f.id = d.facultyId where f.name = 'Computer Science';
-- задание 10
select g.name as "Group name", f.name as "Faculty name" from Groups g join Departments d on d.id = g.departmentId
join Faculties f on f.id = d.facultyId where g.year = 5;
-- задание 11
select concat(t.name, ' ',  t.surname) as "Teacher name", concat(g.name, ' ', s.name) as "Lectures" from Teachers t join Lectures l on l.teacherId = t.id join Subjects s on s.id = l.subjectId join GroupsLectures gl on gl.lectureId = l.id join Groups g on g.id = gl.groupId where l.lectureRoom = 'B103';