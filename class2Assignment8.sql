create table employees (
    emp_id serial primary key,
    first_name varchar(30),
    last_name varchar(30),
    department varchar(30),
    city varchar(30),
    monthly_salary numeric(10,2)
);


insert into employees (first_name, last_name, department, city, monthly_salary)
values
('aditya', 'chouhan', 'it', 'bhopal', 35000),
('rahul', 'sharma', 'hr', 'indore', 28000),
('vishal', 'verma', 'sales', 'ujjain', 25000),
('karan', 'patel', 'it', 'indore', 40000),
('rajat', 'singh', 'hr', 'bhopal', 30000),
('amit', 'gupta', 'sales', 'ujjain', 32000),
('rohit', 'mehta', 'it', 'bhopal', 45000),
('aman', 'jain', 'hr', 'indore', 27000);


select * from employees;

select
    first_name || ' ' || last_name as full_name,
    department
from employees;


select
    first_name || ' ' || last_name as full_name,
    monthly_salary,
    monthly_salary * 12 as yearly_salary
from employees;


select distinct department
from employees;


select distinct department, city
from employees;

select
    first_name || ' ' || last_name as "Employee",
    monthly_salary as "Salary"
from employees
limit 4;