CREATE TABLE teachers (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE subjects (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    teacher_id INT,
    CONSTRAINT fk_subjects_teacher
    FOREIGN KEY (teacher_id)
    REFERENCES teachers(id)
    ON DELETE SET NULL
);

INSERT INTO teachers VALUES
(1, 'Aditya'),
(2, 'Rahul'),
(3, 'Karan');

INSERT INTO subjects VALUES
(101, 'Java', 1),
(102, 'SQL', 1),
(103, 'Python', 2),
(104, 'React', 2),
(105, 'HTML', 3);

DELETE FROM teachers
WHERE id = 1;

SELECT * FROM subjects;

CREATE TABLE fees (
    id INT PRIMARY KEY,
    student_name VARCHAR(50),
    amount NUMERIC(10,2)
);

ALTER TABLE fees
ADD COLUMN subject_id INT;

ALTER TABLE fees
ADD CONSTRAINT fk_fees_subject
FOREIGN KEY (subject_id)
REFERENCES subjects(id);

CREATE TABLE staff (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    manager_id INT,
    CONSTRAINT fk_staff_manager
    FOREIGN KEY (manager_id)
    REFERENCES staff(id)
);

INSERT INTO staff VALUES
(1, 'Aditya', NULL),
(2, 'Rahul', 1),
(3, 'Karan', 1),
(4, 'Vishal', 2);

SELECT
    s.id,
    s.name AS staff_name,
    s.manager_id,
    m.name AS manager_name
FROM staff s
LEFT JOIN staff m
ON s.manager_id = m.id;