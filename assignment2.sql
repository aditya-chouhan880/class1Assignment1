create table patients
(
     patient_id int,
	 patient_name varchar(20),
	 gender char(1),
	 age SMALLINT,
	 blood_group varchar(5),
	 phone varchar(15),
	 weight_kg decimal(5,2),
	 bill_amount numeric(10,2),
	 admit_date date,
	 admit_time time,
	 discharget_at timestamp,
	 is_insured boolean,
	 medical_history text	 
);



select column_name,data_type from information_schema.columns where table_name = 'patients'