CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    salary NUMERIC(10,2),
    bonus NUMERIC(10,2),
    dob DATE
);

INSERT INTO employees (name, salary, bonus, dob) VALUES
('Aditya', 40000, 5000, '2004-05-26'),
('Rahul', 35000, NULL, '2002-08-15'),
('Karan', 30000, 3000, '2003-11-20'),
('Vishal', 45000, NULL, '2001-04-10'),
('Rajat', 50000, 7000, '2000-12-05');

SELECT
    name,
    LOWER(name) AS small_letters,
    LEFT(name, 3) AS first_three_letters
FROM employees;

SELECT
    name,
    salary,
    ROUND(salary * 1.10) AS salary_after_raise
FROM employees;

SELECT
    name,
    bonus,
    COALESCE(bonus, 0) AS bonus_after_null
FROM employees;

SELECT
    name,
    dob,
    EXTRACT(YEAR FROM dob) AS birth_year,
    AGE(CURRENT_DATE, dob) AS current_age
FROM employees;

SELECT
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employees;