CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    city VARCHAR(50)
);

CREATE TABLE menu_items (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(50) NOT NULL,
    category VARCHAR(30),
    price NUMERIC(10,2) NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL,
    order_date DATE,
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),
    FOREIGN KEY (item_id)
    REFERENCES menu_items(item_id)
);

INSERT INTO customers
(customer_name, phone, city) VALUES
('Aditya', '9876543210', 'Bhopal'),
('Rahul', '9876543211', 'Indore'),
('Karan', '9876543212', 'Delhi');

INSERT INTO menu_items
(item_name, category, price) VALUES
('Pizza', 'Fast Food', 250),
('Burger', 'Fast Food', 120),
('Pasta', 'Italian', 180),
('Sandwich', 'Snacks', 100),
('Cold Coffee', 'Beverages', 90);

INSERT INTO orders
(customer_id, item_id, quantity, order_date) VALUES
(1, 1, 2, '2026-12-25'),
(2, 2, 1, '2026-12-26'),
(3, 3, 2, '2026-12-27'),
(1, 4, 3, '2026-12-28'),
(2, 5, 2, '2026-12-29');

SELECT
    o.order_id,
    c.customer_name,
    m.item_name,
    o.quantity,
    m.price,
    o.order_date
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN menu_items m
ON o.item_id = m.item_id
ORDER BY o.order_id;