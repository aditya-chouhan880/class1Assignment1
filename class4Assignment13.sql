create table students (
    id serial primary key,
    name varchar(100),
    email varchar(100)
);

create table marks (
    id serial primary key,
    student_id int references students(id),
    subject varchar(50),
    marks int
);

create table fees (
    id serial primary key,
    student_id int references students(id),
    amount numeric(10,2),
    payment_status varchar(30)
);

insert into students (name, email) values
('aditya', 'aditya@gmail.com'),
('rahul', 'rahul@gmail.com'),
('vishal', 'vishal@gmail.com'),
('karan', 'karan@gmail.com'),
('rajat', 'rajat@gmail.com');

insert into marks (student_id, subject, marks) values
(1, 'java', 85),
(2, 'sql', 78),
(3, 'react', 90),
(4, 'java', 75),
(5, 'sql', 88);

insert into fees (student_id, amount, payment_status) values
(1, 15000, 'paid'),
(2, 12000, 'pending'),
(3, 15000, 'paid'),
(4, 10000, 'pending'),
(5, 12000, 'paid');

create role teachers nologin;
create role accountants nologin;
create role principal nologin;

grant select on students to teachers;
grant select, insert, update on marks to teachers;

grant select (id, name) on students to accountants;
grant select, insert, update, delete on fees to accountants;

grant select on all tables in schema public to principal;

alter default privileges in schema public
grant select on tables to principal;

create user teacher_user with password 'Teacher@123';
create user accountant_user with password 'Accountant@123';
create user principal_user with password 'Principal@123';

grant teachers to teacher_user;
grant accountants to accountant_user;
grant principal to principal_user;

set role teachers;

select * from students;

select * from marks;

insert into marks (student_id, subject, marks)
values (1, 'python', 92);

update marks
set marks = 95
where id = 1;

select * from fees;

reset role;

set role accountants;

select id, name from students;

select * from fees;

insert into fees (student_id, amount, payment_status)
values (1, 5000, 'pending');

select * from marks;

reset role;

set role principal;

select * from students;
select * from marks;
select * from fees;

reset role;

select
    grantee,
    table_name,
    privilege_type
from information_schema.role_table_grants
where grantee in ('teachers', 'accountants', 'principal')
order by grantee, table_name, privilege_type;

revoke update on marks from teachers;

set role teachers;

update marks
set marks = 99
where id = 1;

reset role;