create table orders (
    id serial primary key,
    customer_email varchar(100),
    city varchar(50),
    status varchar(20),
    amount numeric(10,2),
    created_at timestamp
);

insert into orders (customer_email, city, status, amount, created_at)
select
    'customer' || i || '@gmail.com',
    case
        when i % 4 = 0 then 'bhopal'
        when i % 4 = 1 then 'indore'
        when i % 4 = 2 then 'delhi'
        else 'mumbai'
    end,
    case
        when i % 1000 = 0 then 'pending'
        else 'completed'
    end,
    (random() * 10000)::numeric(10,2),
    now() - (i || ' minutes')::interval
from generate_series(1, 100000) as i;

select count(*) from orders;

explain analyze
select *
from orders
where city = 'bhopal'
and status = 'completed';

create index idx_orders_city_status
on orders (city, status);

analyze orders;

explain analyze
select *
from orders
where city = 'bhopal'
and status = 'completed';

explain analyze
select *
from orders
where status = 'pending'
order by created_at;

create index idx_orders_pending
on orders (created_at)
where status = 'pending';

analyze orders;

explain analyze
select *
from orders
where status = 'pending'
order by created_at;

explain analyze
select *
from orders
where lower(customer_email) = 'customer100@gmail.com';

create index idx_orders_lower_email
on orders (lower(customer_email));

analyze orders;

explain analyze
select *
from orders
where lower(customer_email) = 'customer100@gmail.com';

select indexname, indexdef
from pg_indexes
where tablename = 'orders';