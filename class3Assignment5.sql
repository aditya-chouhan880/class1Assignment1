create table patients (
    patient_id serial primary key,
    name varchar(50),
    gender char(1),
    age int,
    ward varchar(20),
    doctor varchar(40),
    insurance_no varchar(20),
    admitted_on date
);

insert into patients (name, gender, age, ward, doctor, insurance_no, admitted_on)
values
('suresh', 'M', 65, 'ICU', 'dr. sharma', 'INS101', '2026-12-26'),
('sunita', 'F', 70, 'General', 'dr. verma', null, '2026-12-27'),
('rahul', 'M', 35, 'ICU', 'dr. sharma', 'INS102', '2026-12-28'),
('seema', 'F', 45, 'General', 'dr. gupta', 'INS103', '2026-12-29'),
('amit', 'M', 75, 'Private', 'dr. singh', null, '2026-12-30'),
('sakshi', 'F', 62, 'ICU', 'dr. verma', 'INS104', '2026-12-31'),
('rohit', 'M', 55, 'General', 'dr. gupta', null, '2027-01-01'),
('simran', 'F', 28, 'Private', 'dr. singh', 'INS105', '2027-01-02'),
('mohan', 'M', 80, 'ICU', 'dr. sharma', 'INS106', '2027-01-03'),
('shweta', 'F', 68, 'General', 'dr. verma', null, '2027-01-04'),
('karan', 'M', 40, 'Private', 'dr. gupta', 'INS107', '2027-01-05'),
('sanjay', 'M', 72, 'ICU', 'dr. singh', null, '2027-01-06');

select * from patients;

select count(*) as total_patients
from patients;

select count(insurance_no) as insured
from patients;

select count(distinct doctor) as total_doctors
from patients;

select count(*) as icu_patients
from patients
where ward = 'ICU';

select count(*) as patients_age_60_to_80
from patients
where age between 60 and 80;

select count(*) as female_patients
from patients
where gender = 'F'
and ward in ('General', 'ICU');

select count(*) as patients_starting_with_s
from patients
where name ilike 's%';

select count(*) as patients_last_7_days
from patients
where admitted_on between '2026-12-31' and '2027-01-06';