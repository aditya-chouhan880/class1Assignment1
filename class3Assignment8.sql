create table marks (
    id serial primary key,
    student_name varchar(50),
    course varchar(20),
    semester int,
    subject varchar(30),
    score int
);

insert into marks (student_name, course, semester, subject, score)
values
('aditya', 'BCA', 1, 'java', 85),
('rahul', 'BCA', 1, 'maths', 78),
('vishal', 'BCA', 1, 'english', 72),
('karan', 'BCA', 1, 'computer', 90),
('rajat', 'BCA', 2, 'java', 88),
('aman', 'BCA', 2, 'maths', 65),
('rohit', 'BCA', 2, 'english', 80),

('neha', 'BBA', 1, 'accounting', 92),
('priya', 'BBA', 1, 'economics', 85),
('simran', 'BBA', 1, 'management', 76),
('pooja', 'BBA', 1, 'accounting', 88),
('riya', 'BBA', 2, 'economics', 90),
('kajal', 'BBA', 2, 'management', 68),
('sonam', 'BBA', 2, 'accounting', 82),

('mohit', 'BSc', 1, 'physics', 75),
('sahil', 'BSc', 1, 'chemistry', 80),
('nisha', 'BSc', 1, 'biology', 95),
('deepak', 'BSc', 2, 'physics', 85),
('ankit', 'BSc', 2, 'chemistry', 35),
('muskan', 'BSc', 2, 'biology', 70);

select * from marks;

select course, count(*) as total_rows
from marks
group by course;

select course, avg(score) as average_score
from marks
group by course
order by average_score desc;

select subject,
sum(score) as total_score,
avg(score) as average_score
from marks
group by subject;

select course, semester,
count(*) as total_rows,
avg(score) as average_score
from marks
group by course, semester
order by course, semester;

select course, avg(score) as average_score
from marks
where score >= 40
group by course
order by average_score desc;

select subject, avg(score) as average_score
from marks
group by subject
order by average_score desc
limit 2;