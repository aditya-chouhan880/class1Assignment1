CREATE TABLE departments (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary NUMERIC(10,2),
    department_id INT,
    FOREIGN KEY (department_id)
    REFERENCES departments(id)
);

CREATE TABLE id_cards (
    id INT PRIMARY KEY,
    employee_id INT UNIQUE,
    card_no VARCHAR(20),
    issued_on DATE,
    FOREIGN KEY (employee_id)
    REFERENCES employees(id)
);

CREATE TABLE projects (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE employee_projects (
    employee_id INT,
    project_id INT,
    role VARCHAR(50),
    PRIMARY KEY (employee_id, project_id),
    FOREIGN KEY (employee_id)
    REFERENCES employees(id),
    FOREIGN KEY (project_id)
    REFERENCES projects(id)
);

INSERT INTO departments VALUES
(1, 'IT'),
(2, 'HR');

INSERT INTO employees VALUES
(101, 'Aditya', 40000, 1),
(102, 'Rahul', 35000, 1),
(103, 'Karan', 30000, 2),
(104, 'Vishal', 45000, 2);

INSERT INTO id_cards VALUES
(1, 101, 'ID1001', '2026-01-01'),
(2, 102, 'ID1002', '2026-01-02'),
(3, 103, 'ID1003', '2026-01-03'),
(4, 104, 'ID1004', '2026-01-04');

INSERT INTO projects VALUES
(201, 'Website Development'),
(202, 'App Development'),
(203, 'Database Management');

INSERT INTO employee_projects VALUES
(101, 201, 'Developer'),
(102, 201, 'Tester'),
(101, 202, 'Team Lead'),
(103, 202, 'Developer'),
(104, 203, 'Database Admin'),
(102, 203, 'Analyst');

SELECT
    e.id,
    e.name AS employee_name,
    d.name AS department,
    i.card_no
FROM employees e
JOIN departments d
ON e.department_id = d.id
LEFT JOIN id_cards i
ON e.id = i.employee_id;

SELECT
    p.id AS project_id,
    p.name AS project_name,
    e.name AS employee_name,
    ep.role
FROM projects p
LEFT JOIN employee_projects ep
ON p.id = ep.project_id
LEFT JOIN employees e
ON ep.employee_id = e.id
ORDER BY p.id;

INSERT INTO id_cards VALUES
(5, 101, 'ID1005', '2026-02-01');