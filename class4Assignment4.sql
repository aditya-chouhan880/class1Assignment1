CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(50),
    floor INT
);

CREATE TABLE patients (
    patient_id SERIAL PRIMARY KEY,
    patient_name VARCHAR(50),
    age INT,
    gender VARCHAR(10)
);

CREATE TABLE doctors (
    doctor_id SERIAL PRIMARY KEY,
    doctor_name VARCHAR(50),
    department_id INT,
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);

CREATE TABLE appointments (
    appointment_id SERIAL PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    FOREIGN KEY (patient_id)
    REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id)
    REFERENCES doctors(doctor_id)
);

CREATE TABLE appointment_medicines (
    appointment_id INT,
    medicine_name VARCHAR(50),
    PRIMARY KEY (appointment_id, medicine_name),
    FOREIGN KEY (appointment_id)
    REFERENCES appointments(appointment_id)
);

INSERT INTO departments (department_name, floor) VALUES
('Cardiology', 2),
('Neurology', 3),
('Orthopedics', 4);

INSERT INTO patients (patient_name, age, gender) VALUES
('Aditya', 22, 'Male'),
('Rahul', 24, 'Male'),
('Karan', 23, 'Male'),
('Priya', 25, 'Female'),
('Neha', 21, 'Female');

INSERT INTO doctors (doctor_name, department_id) VALUES
('Dr. Sharma', 1),
('Dr. Verma', 2),
('Dr. Gupta', 3);

INSERT INTO appointments (patient_id, doctor_id, appointment_date) VALUES
(1, 1, '2026-12-20'),
(2, 2, '2026-12-21'),
(3, 3, '2026-12-22'),
(4, 1, '2026-12-23'),
(5, 2, '2026-12-24');

INSERT INTO appointment_medicines VALUES
(1, 'Aspirin'),
(1, 'Atorvastatin'),
(2, 'Paracetamol'),
(2, 'Gabapentin'),
(3, 'Ibuprofen'),
(4, 'Aspirin'),
(4, 'Metoprolol'),
(5, 'Gabapentin');

SELECT
    a.appointment_id,
    p.patient_name AS patient,
    d.doctor_name AS doctor,
    dep.department_name AS department,
    dep.floor,
    a.appointment_date,
    am.medicine_name AS medicine
FROM appointments a
JOIN patients p
ON a.patient_id = p.patient_id
JOIN doctors d
ON a.doctor_id = d.doctor_id
JOIN departments dep
ON d.department_id = dep.department_id
LEFT JOIN appointment_medicines am
ON a.appointment_id = am.appointment_id
ORDER BY a.appointment_id;

UPDATE departments
SET floor = 5
WHERE department_name = 'Cardiology';

SELECT
    a.appointment_id,
    p.patient_name AS patient,
    d.doctor_name AS doctor,
    dep.department_name AS department,
    dep.floor,
    a.appointment_date,
    am.medicine_name AS medicine
FROM appointments a
JOIN patients p
ON a.patient_id = p.patient_id
JOIN doctors d
ON a.doctor_id = d.doctor_id
JOIN departments dep
ON d.department_id = dep.department_id
LEFT JOIN appointment_medicines am
ON a.appointment_id = am.appointment_id
ORDER BY a.appointment_id;