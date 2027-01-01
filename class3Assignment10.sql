create table doctors (
    doctor_id int primary key,
    doctor_name varchar(50),
    specialty varchar(40)
);

create table patients (
    patient_id int primary key,
    patient_name varchar(50),
    city varchar(30)
);

create table appointments (
    appt_id int primary key,
    doctor_id int,
    patient_id int,
    appt_date date,
    fee numeric(8,2),
    foreign key (doctor_id) references doctors(doctor_id),
    foreign key (patient_id) references patients(patient_id)
);

insert into doctors (doctor_id, doctor_name, specialty)
values
(1, 'dr. sharma', 'cardiology'),
(2, 'dr. verma', 'neurology'),
(3, 'dr. gupta', 'cardiology'),
(4, 'dr. singh', 'orthopedic');

insert into patients (patient_id, patient_name, city)
values
(101, 'aditya', 'bhopal'),
(102, 'rahul', 'indore'),
(103, 'vishal', 'delhi'),
(104, 'karan', 'mumbai'),
(105, 'priya', 'bhopal'),
(106, 'neha', 'indore');

insert into appointments (appt_id, doctor_id, patient_id, appt_date, fee)
values
(1, 1, 101, '2026-12-20', 1500),
(2, 1, 102, '2026-12-21', 2000),
(3, 1, 103, '2026-12-22', 1800),
(4, 2, 104, '2026-12-20', 1200),
(5, 2, 105, '2026-12-23', 1600),
(6, 3, 101, '2026-12-24', 2500),
(7, 3, 102, '2026-12-25', 2200),
(8, 3, 106, '2026-12-26', 1900),
(9, 4, 103, '2026-12-27', 1400),
(10, 4, 104, '2026-12-28', 1700),
(11, 1, 105, '2026-12-29', 2100),
(12, 2, 106, '2026-12-30', 1300);

select * from doctors;

select * from patients;

select * from appointments;

select 
a.appt_id,
p.patient_name,
d.doctor_name,
a.appt_date
from appointments a
join patients p on a.patient_id = p.patient_id
join doctors d on a.doctor_id = d.doctor_id;

select 
a.appt_id,
p.patient_name,
d.doctor_name,
d.specialty,
a.appt_date,
a.fee
from appointments a
join doctors d on a.doctor_id = d.doctor_id
join patients p on a.patient_id = p.patient_id
where d.specialty = 'cardiology';

select 
d.doctor_name,
count(a.appt_id) as total_appointments,
coalesce(sum(a.fee), 0) as total_fee
from doctors d
left join appointments a on d.doctor_id = a.doctor_id
group by d.doctor_id, d.doctor_name;

select 
d.doctor_name,
count(a.appt_id) as total_appointments
from doctors d
join appointments a on d.doctor_id = a.doctor_id
group by d.doctor_id, d.doctor_name
having count(a.appt_id) > 2;

select 
a.appt_id,
p.patient_name,
d.doctor_name,
a.fee
from appointments a
join patients p on a.patient_id = p.patient_id
join doctors d on a.doctor_id = d.doctor_id
order by a.fee desc
limit 3;