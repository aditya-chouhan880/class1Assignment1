create table students
(
roll_no int primary key,
student_name varchar(50),
aadhar_no char(12) unique
);

create table exam_seats(
seat_id serial primary key,
exam_id int,
hall_no int,
seat_no int,
roll_no int
)

ALTER TABLE exam_seats
ADD CONSTRAINT uq_exam_hall_seat
UNIQUE (exam_id, hall_no, seat_no);

ALTER TABLE exam_seats
ADD CONSTRAINT uq_exam_roll
UNIQUE (exam_id, roll_no);

alter table students
add column email varchar(100)


ALTER TABLE students
ADD CONSTRAINT uq_students_email
UNIQUE (email);


SELECT conrelid::regclass AS table_name, conname, contype FROM pg_constraint WHERE conrelid IN ('students'::regclass, 'exam_seats'::regclass);