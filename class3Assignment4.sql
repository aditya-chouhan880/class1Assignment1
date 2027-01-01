create table results (
    roll_no int primary key,
    student_name varchar(50),
    class varchar(5),
    maths int,
    science int,
    exam_date date
);

insert into results (roll_no, student_name, class, maths, science, exam_date)
values
(1, 'aditya', '10A', 95, 90, '2025-03-10'),
(2, 'rahul', '10A', 85, 88, '2025-03-10'),
(3, 'vishal', '10A', 78, 75, '2025-03-10'),
(4, 'karan', '10A', 65, null, '2025-03-10'),
(5, 'rajat', '10B', 92, 94, '2025-03-11'),
(6, 'aman', '10B', 88, 80, '2025-03-11'),
(7, 'rohit', '10B', 72, 70, '2025-03-11'),
(8, 'mohit', '10B', 55, null, '2025-03-11'),
(9, 'neha', '10C', 98, 96, '2025-03-12'),
(10, 'priya', '10C', 89, 91, '2025-03-12'),
(11, 'simran', '10C', 76, 82, '2025-03-12'),
(12, 'pooja', '10C', 68, 74, '2025-03-12');

select * from results;

select * from results
order by student_name asc;

select roll_no, student_name, maths
from results
order by maths desc;

select class, student_name, maths
from results
order by class asc, maths desc;

select roll_no, student_name, maths, science,
(maths + science) as total
from results
order by total desc nulls last
limit 5;

select roll_no, student_name, maths
from results
where class = '10A'
order by maths asc
limit 3;

select student_name, science
from results
order by science desc nulls last;

select * from results
order by exam_date desc;