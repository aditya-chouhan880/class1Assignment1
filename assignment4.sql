create table products(
id int primary key,
name varchar(20),
stock int check (stock>=0)
)


create table order_items(
id int primary key,
product_id int,
qty int
)

 insert into products
 values  (1,'laptop',10),
 (2,'mobile',5),
 (3,'mouse',20)

 SELECT * FROM products;

begin;

insert into order_items values(1,1,2);
update products
set stock = stock -2
where id  = 1;


SAVEPOINT sp1;


INSERT INTO order_items VALUES (2, 2, 10);


UPDATE products
SET stock = stock - 10
WHERE id = 2;


ROLLBACK TO sp1;


COMMIT;


SELECT * FROM products;
SELECT * FROM order_items;

 