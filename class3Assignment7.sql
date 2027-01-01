create table reviews (
    review_id serial primary key,
    product varchar(50),
    brand varchar(30),
    rating numeric(2,1) check (rating between 1 and 5),
    price_paid numeric(10,2)
);

insert into reviews (product, brand, rating, price_paid)
values
('smartphone', 'Samsung', 4.5, 25000),
('smartphone', 'Samsung', 4.0, 23000),
('smartphone', 'Apple', 5.0, 55000),
('smartphone', 'Apple', 4.5, 52000),
('laptop', 'Dell', 4.0, 45000),
('laptop', 'Dell', 3.5, 42000),
('laptop', 'HP', 4.5, 40000),
('laptop', 'HP', null, 38000),
('headphones', 'Sony', 4.0, 3000),
('headphones', 'Sony', 5.0, 3500),
('headphones', 'Boat', 3.5, 1500),
('headphones', 'Boat', null, 1200),
('smartwatch', 'Samsung', 4.5, 8000),
('smartwatch', 'Apple', null, 12000),
('smartwatch', 'Boat', 3.0, 2500);

select * from reviews;

select avg(rating) as average_rating
from reviews;

select avg(rating) as average_smartphone_rating
from reviews
where product = 'smartphone';

select avg(price_paid) as average_price
from reviews
where brand in ('Samsung', 'Apple');

select 
count(*) as total_reviews,
count(rating) as total_ratings,
avg(rating) as average_rating
from reviews;

select 
sum(rating) / count(rating) as sum_div_count,
avg(rating) as average_rating
from reviews;

select 
sum(rating) / count(*) as sum_div_total_reviews,
avg(rating) as average_rating
from reviews;