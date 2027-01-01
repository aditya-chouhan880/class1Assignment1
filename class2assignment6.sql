CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    salary NUMERIC(10,2) NOT NULL CHECK (salary > 0),
    bonus NUMERIC(10,2),

    CONSTRAINT chk_emp_bonus_positive
    CHECK (bonus >= 0),

    CONSTRAINT chk_emp_bonus_limit
    CHECK (bonus <= salary)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(80) NOT NULL,
    start_date DATE,
    end_date DATE,

    CONSTRAINT chk_projects_dates
    CHECK (end_date >= start_date)
);


ALTER TABLE projects
ADD COLUMN team_size INT;


ALTER TABLE projects
ADD CONSTRAINT chk_projects_team
CHECK (team_size >= 2);


SELECT
    conrelid::regclass AS table_name,
    conname,
    pg_get_constraintdef(oid) AS rule
FROM pg_constraint
WHERE contype = 'c'
AND conrelid IN (
    'employees'::regclass,
    'projects'::regclass
);