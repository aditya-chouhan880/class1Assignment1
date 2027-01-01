
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE exams (
    exam_id INT PRIMARY KEY,
    subject VARCHAR(50),
    max_marks INT
);

CREATE TABLE results (
    result_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(student_id),
    exam_id INT REFERENCES exams(exam_id),
    marks INT
);

INSERT INTO students VALUES
(1, 'Aditya', 'Bhopal'),
(2, 'Rahul', 'Indore'),
(3, 'Karan', 'Delhi'),
(4, 'Vishal', 'Bhopal'),
(5, 'Rajat', 'Pune'),
(6, 'Aman', 'Indore');

INSERT INTO exams VALUES
(101, 'Maths', 100),
(102, 'Physics', 100),
(103, 'Chemistry', 100),
(104, 'English', 100);

INSERT INTO results (student_id, exam_id, marks) VALUES
(1, 101, 85),
(1, 102, 75),
(1, 103, 90),
(2, 101, 60),
(2, 102, 55),
(2, 103, 70),
(3, 101, 95),
(3, 102, 80),
(3, 103, 65),
(4, 101, 45),
(4, 102, 50),
(4, 103, 60),
(5, 101, 78),
(5, 102, 88),
(5, 103, 72);

SELECT *
FROM results
WHERE marks > (
    SELECT AVG(marks)
    FROM results
);

SELECT name
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM results
    WHERE exam_id IN (
        SELECT exam_id
        FROM exams
        WHERE subject = 'Maths'
    )
);

SELECT *
FROM students
WHERE student_id NOT IN (
    SELECT student_id
    FROM results
);

SELECT *
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM results r
    WHERE r.student_id = s.student_id
);

SELECT *
FROM exams
WHERE exam_id NOT IN (
    SELECT exam_id
    FROM results
);

SELECT *
FROM (
    SELECT student_id, AVG(marks) AS average_marks
    FROM results
    GROUP BY student_id
) AS student_avg
WHERE average_marks > 60;

UPDATE results
SET marks = marks + 5
WHERE exam_id = (
    SELECT exam_id
    FROM exams
    WHERE subject = 'Physics'
);

SELECT r.result_id, s.name, e.subject, r.marks
FROM results r
JOIN students s
ON r.student_id = s.student_id
JOIN exams e
ON r.exam_id = e.exam_id
WHERE e.subject = 'Physics';