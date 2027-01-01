create table routes (
    route_id int primary key,
    from_city varchar(40),
    to_city varchar(40),
    fare numeric(8,2)
);

create table bookings (
    booking_id int primary key,
    route_id int references routes(route_id),
    passenger varchar(40),
    travel_date date,
    seats int
);

insert into routes values
(1, 'Indore', 'Bhopal', 450.00),
(2, 'Indore', 'Ujjain', 250.00),
(3, 'Bhopal', 'Jabalpur', 700.00),
(4, 'Indore', 'Dewas', 150.00),
(5, 'Delhi', 'Agra', 500.00),
(6, 'Pune', 'Mumbai', 600.00);

insert into bookings values
(101, 1, 'Aditya', '2027-01-05', 1),
(102, 1, 'Rahul', '2027-01-05', 2),
(103, 1, 'Vishal', '2027-01-06', 1),
(104, 1, 'Karan', '2027-01-07', 3),
(105, 3, 'Amit', '2027-01-08', 2),
(106, 3, 'Rohit', '2027-01-08', 1),
(107, 3, 'Neha', '2027-01-09', 2),
(108, 4, 'Priya', '2027-01-10', 1),
(109, 4, 'Pooja', '2027-01-10', 2),
(110, 6, 'Ankit', '2027-01-11', 2),
(111, 6, 'Sahil', '2027-01-12', 1),
(112, null, 'Meena', '2027-01-12', 1);


select
    r.route_id,
    r.from_city,
    r.to_city,
    b.passenger
from bookings b
right join routes r
on b.route_id = r.route_id
order by r.route_id;


select
    r.route_id,
    r.from_city,
    r.to_city
from routes r
left join bookings b
on r.route_id = b.route_id
where b.booking_id is null;


select
    r.route_id,
    r.from_city,
    r.to_city,
    count(b.booking_id) as total_bookings,
    coalesce(sum(b.seats), 0) as total_seats
from routes r
left join bookings b
on r.route_id = b.route_id
group by r.route_id, r.from_city, r.to_city
order by r.route_id;


select
    r.route_id,
    r.from_city,
    r.to_city,
    b.passenger
from routes r
left join bookings b
on r.route_id = b.route_id
and r.from_city = 'Indore'
where r.from_city = 'Indore'
order by r.route_id;

select 'right join' as join_type, count(*) as total_rows
from bookings b
right join routes r
on b.route_id = r.route_id

union all

select 'left join', count(*)
from routes r
left join bookings b
on r.route_id = b.route_id

union all

select 'inner join', count(*)
from routes r
inner join bookings b
on r.route_id = b.route_id;