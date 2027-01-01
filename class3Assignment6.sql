create table bill_items (
    item_id serial primary key,
    bill_no int,
    product varchar(50),
    brand varchar(30),
    qty int,
    unit_price numeric(10,2),
    discount numeric(10,2),
    bill_date date
);

insert into bill_items (bill_no, product, brand, qty, unit_price, discount, bill_date)
values
(1, 'smartphone', 'Samsung', 2, 20000, 1000, '2026-12-02'),
(1, 'earphones', 'Sony', 3, 1500, null, '2026-12-02'),
(1, 'smartwatch', 'Apple', 1, 12000, 500, '2026-12-02'),
(2, 'led tv', 'Samsung', 1, 35000, 2000, '2026-12-05'),
(2, 'headphones', 'Sony', 2, 3000, 300, '2026-12-05'),
(2, 'tablet', 'Apple', 1, 25000, null, '2026-12-05'),
(3, 'smartphone', 'Samsung', 2, 18000, 1500, '2026-12-08'),
(3, 'speaker', 'Sony', 2, 4000, null, '2026-12-08'),
(3, 'keyboard', 'Apple', 3, 2000, 200, '2026-12-08'),
(4, 'monitor', 'Samsung', 2, 10000, 500, '2026-12-15'),
(4, 'camera', 'Sony', 1, 22000, 1000, '2026-12-15'),
(4, 'mouse', 'Apple', 4, 800, null, '2026-12-15'),
(5, 'refrigerator', 'Samsung', 1, 28000, 1500, '2026-12-20'),
(5, 'soundbar', 'Sony', 2, 6000, 500, '2026-12-20'),
(5, 'laptop', 'Apple', 1, 55000, null, '2026-12-20');

select * from bill_items;

select sum(qty) as total_quantity
from bill_items;

select sum(qty * unit_price) as total_sales
from bill_items;

select sum(discount) as total_discount
from bill_items;

select 
sum(qty * unit_price) as total_sales,
sum(discount) as total_discount,
sum(qty * unit_price) - sum(discount) as net_sales
from bill_items;

select sum(qty * unit_price) as samsung_sony_sales
from bill_items
where brand in ('Samsung', 'Sony');

select sum(qty * unit_price) as first_10_days_sales
from bill_items
where bill_date between '2026-12-01' and '2026-12-10';

select 
count(*) as total_items,
sum(qty) as total_quantity
from bill_items
where bill_no = 3;