CREATE TABLE appraisals (
    emp_id SERIAL PRIMARY KEY,
    name VARCHAR(40),
    department VARCHAR(20),
    rating INT CHECK (rating BETWEEN 1 AND 5),
    salary NUMERIC(10,2)
);

INSERT INTO appraisals (name, department, rating, salary) VALUES
('Aditya', 'IT', 5, 40000),
('Rahul', 'Sales', 4, 35000),
('Karan', 'HR', 3, 30000),
('Vishal', 'IT', 2, 28000),
('Rajat', 'Sales', 5, 45000),
('Aman', 'HR', 4, 32000),
('Rohit', 'IT', 3, 38000),
('Mohit', 'Sales', 2, 25000),
('Ankit', 'HR', 1, 22000),
('Sumit', 'IT', 4, 42000);

SELECT name, rating,
CASE rating
    WHEN 5 THEN 'Outstanding'
    WHEN 4 THEN 'Very Good'
    WHEN 3 THEN 'Good'
    ELSE 'Needs Improvement'
END AS performance
FROM appraisals;

SELECT name, department, salary
FROM appraisals
ORDER BY
CASE department
    WHEN 'IT' THEN 1
    WHEN 'Sales' THEN 2
    ELSE 3
END;

SELECT
COUNT(CASE WHEN rating >= 4 THEN 1 END) AS rating_4_or_more,
COUNT(CASE WHEN rating < 3 THEN 1 END) AS rating_below_3
FROM appraisals;

SELECT
CASE rating
    WHEN 5 THEN 'Outstanding'
    WHEN 4 THEN 'Very Good'
    WHEN 3 THEN 'Good'
    ELSE 'Needs Improvement'
END AS performance,
COUNT(*) AS total_employees
FROM appraisals
GROUP BY
CASE rating
    WHEN 5 THEN 'Outstanding'
    WHEN 4 THEN 'Very Good'
    WHEN 3 THEN 'Good'
    ELSE 'Needs Improvement'
END
ORDER BY performance;

SELECT emp_id, name, rating, salary AS salary_before
FROM appraisals
ORDER BY emp_id;

UPDATE appraisals
SET salary = salary *
CASE
    WHEN rating = 5 THEN 1.15
    WHEN rating = 4 THEN 1.10
    WHEN rating = 3 THEN 1.05
    ELSE 1.00
END;

SELECT emp_id, name, rating, salary AS salary_after
FROM appraisals
ORDER BY emp_id;