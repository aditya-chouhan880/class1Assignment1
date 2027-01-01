create table bookings(
booking_id serial primary key,
guest_name varchar(50) not null,
room_no int not null

);

alter table bookings
add guests int not null default 1

ALTER TABLE bookings
ADD COLUMN status VARCHAR(20) NOT NULL DEFAULT 'Booked',
ADD COLUMN is_paid BOOLEAN DEFAULT FALSE,
ADD COLUMN booked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;


alter table bookings
add column meal_plan varchar(20) 

alter table bookings
alter column meal_plan set default 'breakfast'

SELECT column_name, column_default, is_nullable FROM information_schema.columns WHERE table_name = 'bookings';