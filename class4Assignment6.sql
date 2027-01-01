CREATE SCHEMA hr;

CREATE SCHEMA sales;

CREATE TABLE hr.employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary NUMERIC(10,2)
);

CREATE TABLE sales.employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    target NUMERIC(10,2)
);

INSERT INTO hr.employees VALUES
(1, 'Aditya', 40000),
(2, 'Rahul', 35000),
(3, 'Karan', 30000);

INSERT INTO sales.employees VALUES
(1, 'Aditya', 50000),
(2, 'Rahul', 45000),
(3, 'Vishal', 60000);

SELECT * FROM hr.employees;

SELECT * FROM sales.employees;

SELECT
    h.id,
    h.name,
    h.salary,
    s.target
FROM hr.employees h
JOIN sales.employees s
ON h.name = s.name;

CREATE TABLE public.offices (
    id INT PRIMARY KEY,
    office_name VARCHAR(50),
    city VARCHAR(50)
);

ALTER TABLE public.offices
SET SCHEMA hr;

SELECT * FROM hr.offices;

DROP SCHEMA sales;

DROP SCHEMA sales CASCADE;

SELECT schema_name
FROM information_schema.schemata
ORDER BY schema_name;