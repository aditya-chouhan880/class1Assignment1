create table employees (
    id serial primary key,
    name varchar(100),
    dept varchar(50),
    basic_salary numeric(10,2),
    bonus numeric(10,2)
);

insert into employees (name, dept, basic_salary, bonus) values
('aditya', 'it', 40000, 5000),
('rahul', 'it', 35000, null),
('vishal', 'hr', 30000, 3000),
('karan', 'hr', 25000, null),
('rajat', 'finance', 50000, 7000),
('aman', 'finance', 45000, null);

create or replace function net_salary(
    p_basic numeric,
    p_bonus numeric
)
returns numeric
language sql
as $$
    select round((p_basic + coalesce(p_bonus, 0)) * 0.90, 2);
$$;

select net_salary(40000, 5000);

create or replace function salary_band(p_amount numeric)
returns varchar
language plpgsql
as $$
begin
    if p_amount >= 50000 then
        return 'High';
    elsif p_amount >= 30000 then
        return 'Medium';
    else
        return 'Low';
    end if;
end;
$$;

select salary_band(55000);
select salary_band(35000);
select salary_band(20000);

create or replace function employees_in_dept(p_dept varchar)
returns table (
    name varchar,
    net numeric
)
language sql
as $$
    select
        e.name,
        net_salary(e.basic_salary, e.bonus)
    from employees e
    where e.dept = p_dept;
$$;

select * from employees_in_dept('it');

create or replace procedure give_raise(
    p_dept varchar,
    p_percent int
)
language plpgsql
as $$
begin
    update employees
    set basic_salary = basic_salary + (basic_salary * p_percent / 100.0)
    where dept = p_dept;

    raise notice 'department: %, raise: % percent',
    p_dept, p_percent;
end;
$$;

call give_raise('it', 10);

select id, name, dept, basic_salary, bonus
from employees
where dept = 'it';

select
    routine_name,
    routine_type,
    data_type
from information_schema.routines
where specific_schema = 'public'
order by routine_name;

drop function salary_band(numeric);