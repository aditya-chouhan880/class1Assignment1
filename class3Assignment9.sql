create table calls (
    call_id serial primary key,
    agent varchar(40),
    team varchar(20),
    minutes int,
    rating int,
    call_date date
);

insert into calls (agent, team, minutes, rating, call_date)
values
('aditya', 'team_a', 20, 5, '2026-12-01'),
('rahul', 'team_a', 15, 4, '2026-12-02'),
('vishal', 'team_a', 18, 5, '2026-12-03'),
('aditya', 'team_a', 25, 4, '2026-12-04'),
('rahul', 'team_a', 12, 3, '2026-12-05'),
('vishal', 'team_a', 22, 5, '2026-12-06'),
('karan', 'team_b', 10, 4, '2026-12-01'),
('karan', 'team_b', 12, 5, '2026-12-02'),
('aman', 'team_b', 14, 3, '2026-12-03'),
('aman', 'team_b', 16, 4, '2026-12-04'),
('karan', 'team_b', 18, 5, '2026-12-05'),
('aman', 'team_b', 20, 4, '2026-12-06'),
('rohit', 'team_c', 12, 5, '2026-12-01'),
('rohit', 'team_c', 15, 4, '2026-12-02'),
('sahil', 'team_c', 10, 3, '2026-12-03'),
('sahil', 'team_c', 14, 4, '2026-12-04'),
('rohit', 'team_c', 18, 5, '2026-12-05'),
('sahil', 'team_c', 12, 4, '2026-12-06'),
('aditya', 'team_a', 30, 5, '2026-12-07'),
('rahul', 'team_a', 25, 4, '2026-12-08');

select * from calls;

select agent, count(*) as total_calls
from calls
group by agent
having count(*) > 3;

select agent, sum(minutes) as total_minutes
from calls
group by agent
having sum(minutes) > 60;

select team, avg(rating) as average_rating
from calls
group by team
having avg(rating) >= 4;

select agent, count(*) as total_calls
from calls
where rating in (4, 5)
group by agent
having count(*) >= 2;

select team,
count(*) as total_calls,
avg(minutes) as average_minutes
from calls
group by team
having count(*) >= 5
and avg(minutes) < 15;

select agent, count(*) as total_calls,
sum(minutes) as total_minutes
from calls
group by agent
having count(*) > 2
order by total_minutes desc
limit 2;