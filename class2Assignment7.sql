create table menu(
item_id serial primary key,
item_name varchar(50) not null unique,
price numeric(6,2) check (price>0),
is_veg boolean default true
)

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    item_id INT REFERENCES menu(item_id),
    quantity INT DEFAULT 1 CHECK (quantity > 0),
    customer VARCHAR(50),
    ordered_on DATE DEFAULT CURRENT_DATE
);


INSERT INTO menu (item_name, price, is_veg)
VALUES
('Pizza', 250.00, DEFAULT),
('Burger', 150.00, DEFAULT),
('Pasta', 180.00, DEFAULT),
('Sandwich', 100.00, DEFAULT),
('Chicken Biryani', 220.00, FALSE)
RETURNING *;



INSERT INTO orders (item_id, quantity, customer)
VALUES
(1, 2, 'Aditya'),
(2, DEFAULT, 'Rahul'),
(3, 3, DEFAULT),
(5, 2, 'Amit')
RETURNING *;


INSERT INTO menu (item_name, price)
VALUES ('Pizza', 300.00);


INSERT INTO menu (item_name, price)
VALUES ('Cold Coffee', -20);


INSERT INTO orders (item_id, quantity, customer)
VALUES (99, 2, 'Rohit');

SELECT * FROM menu;

SELECT * FROM orders;

SELECT
    o.order_id,
    m.item_name,
    o.quantity,
    o.customer,
    o.ordered_on
FROM orders o
JOIN menu m
ON o.item_id = m.item_id;