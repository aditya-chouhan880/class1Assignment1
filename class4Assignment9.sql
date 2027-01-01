create table customers (
    id serial primary key,
    name varchar(100),
    email varchar(100)
);

insert into customers (name, email)
select
    'user' || i,
    'user' || i || '@mail.com'
from generate_series(1, 10000) as i;

create table orders (
    id serial primary key,
    customer_id int references customers(id),
    amount numeric(10,2),
    created_at timestamp
);

insert into orders (customer_id, amount, created_at)
select
    (i % 10000) + 1,
    (random() * 10000)::numeric(10,2),
    now() - (random() * interval '60 days')
from generate_series(1, 200000) as i;

explain analyze
select *
from orders o
join customers c
on o.customer_id = c.id
where lower(c.email) = 'user500@mail.com'
and o.created_at >= now() - interval '30 days';

create index idx_customers_lower_email
on customers (lower(email));

create index idx_orders_customer_id
on orders (customer_id);

create index idx_orders_created_at
on orders (created_at);

analyze customers;
analyze orders;

explain analyze
select *
from orders o
join customers c
on o.customer_id = c.id
where lower(c.email) = 'user500@mail.com'
and o.created_at >= now() - interval '30 days';

explain analyze
select
    o.id,
    c.name,
    c.email,
    o.amount,
    o.created_at
from orders o
join customers c
on o.customer_id = c.id
where lower(c.email) = 'user500@mail.com'
and o.created_at >= now() - interval '30 days'
order by o.created_at desc
limit 20;