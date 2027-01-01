create table customers (
    customer_id int primary key,
    name varchar(50),
    city varchar(30)
);

create table products (
    product_id int primary key,
    product_name varchar(50),
    price numeric(10,2)
);

create table order_items (
    item_id int primary key,
    customer_id int,
    product_id int,
    qty int,
    foreign key (customer_id) references customers(customer_id),
    foreign key (product_id) references products(product_id)
);

insert into customers (customer_id, name, city)
values
(1, 'aditya', 'bhopal'),
(2, 'rahul', 'indore'),
(3, 'vishal', 'delhi'),
(4, 'karan', 'mumbai'),
(5, 'priya', 'pune');

insert into products (product_id, product_name, price)
values
(101, 'laptop', 55000),
(102, 'mobile', 25000),
(103, 'keyboard', 1500),
(104, 'mouse', 800),
(105, 'monitor', 12000),
(106, 'printer', 9000);

insert into order_items (item_id, customer_id, product_id, qty)
values
(1, 1, 101, 2),
(2, 1, 102, 1),
(3, 2, 103, 5),
(4, 2, 104, 3),
(5, 3, 101, 1),
(6, 3, 105, 2),
(7, 4, 102, 4),
(8, 4, 103, 2),
(9, 1, 105, 3),
(10, 2, 101, 2);

select * from customers;

select * from products;

select * from order_items;

select c.name, oi.product_id, oi.qty
from customers c
left join order_items oi
on c.customer_id = oi.customer_id;

select c.name
from customers c
left join order_items oi
on c.customer_id = oi.customer_id
where oi.customer_id is null;

select p.product_name
from products p
left join order_items oi
on p.product_id = oi.product_id
where oi.product_id is null;

select p.product_name,
coalesce(sum(oi.qty), 0) as total_quantity_sold
from products p
left join order_items oi
on p.product_id = oi.product_id
group by p.product_id, p.product_name;

select c.name,
count(oi.item_id) as total_order_items
from customers c
left join order_items oi
on c.customer_id = oi.customer_id
group by c.customer_id, c.name;

select c.name, oi.product_id, oi.qty
from customers c
left join order_items oi
on c.customer_id = oi.customer_id
where oi.qty > 2;

select c.name, oi.product_id, oi.qty
from customers c
left join order_items oi
on c.customer_id = oi.customer_id
and oi.qty > 2;