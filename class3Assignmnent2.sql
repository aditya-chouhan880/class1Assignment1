create table flights (
    flight_id serial primary key,
    airline varchar(30),
    from_city varchar(30),
    to_city varchar(30),
    fare numeric(8,2),
    seats_left int,
    travel_date date
);

insert into flights (airline, from_city, to_city, fare, seats_left, travel_date)
values
('IndiGo', 'Indore', 'Delhi', 4500, 20, '2027-02-10'),
('Air India', 'Indore', 'Delhi', 4800, 15, '2027-02-10'),
('SpiceJet', 'Indore', 'Mumbai', 3500, 40, '2027-02-10'),
('IndiGo', 'Bhopal', 'Goa', 5500, 3, '2027-02-11'),
('Air India', 'Bhopal', 'Delhi', 4200, 25, '2027-02-11'),
('SpiceJet', 'Bhopal', 'Mumbai', 3800, 60, '2027-02-12'),
('IndiGo', 'Bhopal', 'Mumbai', 3900, 12, '2027-02-12'),
('Air India', 'Indore', 'Goa', 5200, 4, '2027-02-13'),
('SpiceJet', 'Indore', 'Delhi', 4700, 8, '2027-02-13'),
('IndiGo', 'Delhi', 'Mumbai', 3600, 55, '2027-02-14'),
('Air India', 'Mumbai', 'Goa', 3200, 30, '2027-02-14'),
('SpiceJet', 'Bhopal', 'Goa', 4500, 6, '2027-02-15');

select * from flights
where from_city = 'Indore' and to_city = 'Delhi';

select * from flights
where from_city = 'Indore' and to_city = 'Delhi' and fare < 5000;

select * from flights
where to_city = 'Mumbai' or to_city = 'Goa';

select * from flights
where (airline = 'IndiGo' or airline = 'Air India')
and from_city = 'Bhopal'
and seats_left >= 10;

select * from flights
where travel_date = '2027-02-12'
and (fare < 4000 or seats_left > 50);

update flights
set fare = fare + 500
where to_city = 'Goa' and seats_left < 5;