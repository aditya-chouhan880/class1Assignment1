- ENTITIES:
-- routes: route_id, source_city, destination_city, distance
-- buses: bus_id, bus_number, capacity
-- trips: trip_id, route_id, bus_id, trip_date, fare
-- passengers: passenger_id, passenger_name, phone
-- tickets: ticket_id, trip_id, passenger_id, seat_no, booking_date

-- RELATIONSHIPS:
-- routes to trips: One-to-Many
-- buses to trips: One-to-Many
-- trips to tickets: One-to-Many
-- passengers to tickets: One-to-Many

CREATE TABLE routes (
    route_id SERIAL PRIMARY KEY,
    source_city VARCHAR(50) NOT NULL,
    destination_city VARCHAR(50) NOT NULL,
    distance INT CHECK (distance > 0),
    UNIQUE (source_city, destination_city)
);

CREATE TABLE buses (
    bus_id SERIAL PRIMARY KEY,
    bus_number VARCHAR(20) NOT NULL UNIQUE,
    capacity INT NOT NULL CHECK (capacity > 0)
);

CREATE TABLE trips (
    trip_id SERIAL PRIMARY KEY,
    route_id INT NOT NULL,
    bus_id INT NOT NULL,
    trip_date DATE NOT NULL,
    fare NUMERIC(10,2) NOT NULL CHECK (fare > 0),
    FOREIGN KEY (route_id) REFERENCES routes(route_id),
    FOREIGN KEY (bus_id) REFERENCES buses(bus_id)
);

CREATE TABLE passengers (
    passenger_id SERIAL PRIMARY KEY,
    passenger_name VARCHAR(50) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE tickets (
    ticket_id SERIAL PRIMARY KEY,
    trip_id INT NOT NULL,
    passenger_id INT NOT NULL,
    seat_no INT NOT NULL CHECK (seat_no > 0),
    booking_date DATE NOT NULL,
    FOREIGN KEY (trip_id) REFERENCES trips(trip_id),
    FOREIGN KEY (passenger_id) REFERENCES passengers(passenger_id),
    UNIQUE (trip_id, seat_no)
);

CREATE INDEX idx_trips_route_date
ON trips(route_id, trip_date);

INSERT INTO routes (source_city, destination_city, distance) VALUES
('Bhopal', 'Indore', 195),
('Bhopal', 'Delhi', 750);

INSERT INTO buses (bus_number, capacity) VALUES
('MP04AB1001', 40),
('MP04AB1002', 30);

INSERT INTO trips (route_id, bus_id, trip_date, fare) VALUES
(1, 1, '2027-01-05', 500),
(1, 2, '2027-01-06', 550),
(2, 1, '2027-01-07', 1200);

INSERT INTO passengers (passenger_name, phone) VALUES
('Aditya', '9876543210'),
('Rahul', '9876543211'),
('Karan', '9876543212'),
('Vishal', '9876543213'),
('Rajat', '9876543214'),
('Aman', '9876543215');

INSERT INTO tickets (trip_id, passenger_id, seat_no, booking_date) VALUES
(1, 1, 1, '2027-01-01'),
(1, 2, 2, '2027-01-01'),
(1, 3, 3, '2027-01-02'),
(2, 4, 1, '2027-01-02'),
(2, 5, 2, '2027-01-03'),
(3, 6, 1, '2027-01-03');

-- 1. ALL TICKETS OF ONE TRIP WITH PASSENGER NAMES

SELECT
    t.ticket_id,
    t.trip_id,
    p.passenger_name,
    t.seat_no,
    t.booking_date
FROM tickets t
JOIN passengers p
ON t.passenger_id = p.passenger_id
WHERE t.trip_id = 1
ORDER BY t.seat_no;

-- 2. FREE SEATS COUNT PER TRIP

SELECT
    tr.trip_id,
    r.source_city,
    r.destination_city,
    tr.trip_date,
    b.capacity,
    COUNT(t.ticket_id) AS booked_seats,
    b.capacity - COUNT(t.ticket_id) AS free_seats
FROM trips tr
JOIN routes r
ON tr.route_id = r.route_id
JOIN buses b
ON tr.bus_id = b.bus_id
LEFT JOIN tickets t
ON tr.trip_id = t.trip_id
GROUP BY
    tr.trip_id,
    r.source_city,
    r.destination_city,
    tr.trip_date,
    b.capacity
ORDER BY tr.trip_id;

-- 3. TOTAL FARE COLLECTED PER ROUTE

SELECT
    r.route_id,
    r.source_city,
    r.destination_city,
    COALESCE(SUM(tr.fare), 0) AS total_fare_collected
FROM routes r
LEFT JOIN trips tr
ON r.route_id = tr.route_id
LEFT JOIN tickets t
ON tr.trip_id = t.trip_id
GROUP BY
    r.route_id,
    r.source_city,
    r.destination_city
ORDER BY r.route_id;