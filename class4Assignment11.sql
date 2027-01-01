create domain email_text as varchar(100)
check (value like '%@%');

create table contacts (
    id serial primary key,
    name varchar(100),
    email email_text
);

insert into contacts (name, email)
values ('aditya', 'aditya@gmail.com');

insert into contacts (name, email)
values ('rahul', 'rahulgmail.com');

create table employees (
    id serial,
    name varchar(100),
    salary numeric(10,2),
    join_date date,
    leave_date date
);

insert into employees (name, salary, join_date, leave_date) values
('aditya', 30000, '2024-01-10', null),
('rahul', 25000, '2024-02-15', null),
('vishal', -5000, '2024-03-20', null),
('karan', 35000, '2024-04-10', '2025-04-10'),
('rajat', 40000, '2024-05-15', null);

alter table employees
add constraint chk_salary_pos
check (salary > 0) not valid;

insert into employees (name, salary, join_date, leave_date)
values ('aman', -1000, '2025-01-01', null);

update employees
set salary = 5000
where salary < 0;

alter table employees
validate constraint chk_salary_pos;

alter table employees
add constraint chk_leave_date
check (leave_date is null or leave_date > join_date);

alter table employees
alter column name set not null;

create table departments (
    id serial primary key,
    department_name varchar(100)
);

alter table employees
add column department_id int;

alter table employees
add constraint fk_employee_department
foreign key (department_id)
references departments(id)
deferrable initially deferred;

begin;

insert into employees (name, salary, join_date, leave_date, department_id)
values ('rohit', 30000, '2025-01-01', null, 1);

insert into departments (id, department_name)
overriding system value
values (1, 'development');

commit;

select * from contacts;

select * from employees;

select * from departments;