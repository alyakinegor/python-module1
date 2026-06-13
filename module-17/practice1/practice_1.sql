create table departments(
id serial primary key,
name text not null unique)
;

create table employees(
id serial primary key,
name text not null,
salary numeric(10, 2) check (salary > 0),
department_id int references departments(id),
hired_at date default current_date);
create table projects(
id serial primary key,
name text not null,
employee_id int references employees(id),
budget numeric(12, 2) check (budget >= 0),
is_active boolean default true);

----------------------------------------------------------------

insert into departments (name)
values 
('IT'), ('HR'), ('Finance'), ('Marketing');
insert into employees(name, salary, department_id, hired_at)
values
('Анна Иванова', 150000, 1, '2023-01-15'),
('Иван Петров', 90000, 1, '2023-03-10'),
('Мария Смирнова', 110000, 2, '2022-11-20'),
('Олег Кузнецов', 130000, 3, '2021-06-05'),
('Алексей Орлов', 70000, null, '2024-02-01'),
('Елена Соколова', 160000, 1, '2020-09-12');

insert into projects (name, employee_id, budget, is_active)
values
('CRM System', 1, 500000, true),
('Hiring Platform', 3, 300000, true),
('Accounting Automation', 4, 350000, false),
('Internal Chat', 1, 150000, true)

--------------------------------------------------

delete from projects p where is_active = false returning id, name, is_active
--create table employee_profiles (
--	id serial primary key,
--	employee_id int unique references employees(id),
--	phone text unique,
--	address text,
--	birth_date date
--)
--
--insert into employee_profiles(employee_id, phone, address, birth_date) values 
--(1, '+70000000000', 'address-1', '1980-05-25'),
--(2, '+70000000001', 'address-2', '1981-05-25'),
--(3, '+70000000003', 'address-3', '1982-05-25');

--select e.name as emp_name, ep.phone, ep.address, ep.birth_date from employees e join employee_profiles ep on ep.employee_id = e.id ;

--create table skills (
--	id serial primary key,
--	name text not null unique
--
--);
--
--create table employee_skills (
--	employee_id int references employees(id),
--	skill_id int references skills(id),
--	primary key (employee_id, skill_id)
--)
--
--insert into skills (name)
--values 
--('SQL'),
--('PostrgeSQl'),
--('MySQl'),
--('Excel');
--
--insert into employee_skills (employee_id, skill_id)
--values 
--(1, 1),
--(2, 1), 
--(3, 1),
--(1, 2),
--(2, 2),
--(3, 2),
--(1, 4);


--select e.name, e.salary, d."name" as department_name, ep.phone, ep.address,p."name" as projects_name, s."name" as skill_name from employees e join employee_profiles ep on ep.employee_id = e.id 
--join departments d on d.id = e.department_id join projects p on p.employee_id = e.id join employee_skills es on es.employee_id  = e.id join skills s on s.id = es.skill_id 

--select e.name, coalesce(sum(p.budget), 0) as total_budget from employees e left join projects p on e.id = p.employee_id group by e.name;

--select distinct p.name as project_name, p.budget,e."name",d."name" from projects p 
--join employees e on e.id = p.employee_id join departments d on d.id = e.department_id where p.is_active = true and p.budget > 200000 order by p.budget desc;


select distinct e.name as emp_name, e.salary, d.name, p.name, p.budget  from employees e join departments d on d.id = e.department_id join projects p on p.employee_id = e.id
where e.salary between 90000 and 170000 and d."name" in ('IT', 'HR', 'Finance') and p.is_active = true and p.budget > e.salary ;