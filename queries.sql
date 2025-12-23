-- -- 1. Create Users Table
-- CREATE TABLE users (
--   id int,
--   name varchar(255),
--   email varchar(255) UNIQUE, 
--   password varchar(255),
--   phone varchar(50),
--   role varchar(20),
--   PRIMARY KEY (id) -- Removed the comma here
-- );

-- -- 2. Create Vehicles Table
-- CREATE TABLE vehicles (
--   id int,
--   vehicle_name varchar(255),
--   type varchar(20),
--   registration_number varchar(255) UNIQUE,
--   daily_rent_price numeric,
--   availability_status varchar(20),
--   PRIMARY KEY (id) -- Removed the comma here
-- );

-- -- 3. Create Bookings Table
-- CREATE TABLE bookings (
--   id int,
--   customer_id int,
--   vehicle_id int,
--   rent_start_date date,
--   rent_end_date date,
--   total_price numeric,
--   status varchar(20),
--   PRIMARY KEY (id),
--   FOREIGN KEY (customer_id) REFERENCES users(id),
--   FOREIGN KEY (vehicle_id) REFERENCES vehicles(id)
-- );

-- -- 4. Insert Data
-- INSERT INTO users (id, name, email, password, phone, role) VALUES
-- (1, 'Alice', 'alice@example.com', 'password123', '1234567890', 'Customer'),
-- (2, 'Bob', 'bob@example.com', 'admin789', '0987654321', 'Admin'),
-- (3, 'Charlie', 'charlie@example.com', 'charlie_pass', '1122334455', 'Customer');

-- INSERT INTO vehicles (id, vehicle_name, type, registration_number, daily_rent_price, availability_status) VALUES
-- (1, 'Toyota Corolla 2022', 'car', 'ABC-123', 50.00, 'available'),
-- (2, 'Honda Civic 2021', 'car', 'DEF-456', 60.00, 'rented'),
-- (3, 'Yamaha R15 2023', 'bike', 'GHI-789', 30.00, 'available'),
-- (4, 'Ford F-150 2020', 'truck', 'JKL-012', 100.00, 'maintenance');

-- INSERT INTO bookings (id, customer_id, vehicle_id, rent_start_date, rent_end_date, total_price, status) VALUES
-- (1, 1, 2, '2023-10-01', '2023-10-05', 240.00, 'completed'),
-- (2, 1, 2, '2023-11-01', '2023-11-03', 120.00, 'completed'),
-- (3, 3, 2, '2023-12-01', '2023-12-02', 60.00, 'confirmed'),
-- (4, 1, 1, '2023-12-10', '2023-12-12', 100.00, 'pending');



SELECT 
    b.id AS booking_id, 
    u.name AS customer_name, 
    v.vehicle_name, 
    b.rent_start_date AS start_date, 
    b.rent_end_date AS end_date, 
    b.status
FROM bookings b
INNER JOIN users u ON b.customer_id = u.id
INNER JOIN vehicles v ON b.vehicle_id = v.id
ORDER BY b.id ASC;



SELECT 
    id AS vehicle_id, 
    vehicle_name AS name, 
    type, 
    registration_number, 
    daily_rent_price AS rental_price, 
    availability_status AS status
FROM vehicles v
WHERE NOT EXISTS (
    SELECT 1 
    FROM bookings b 
    WHERE b.vehicle_id = v.id
);

SELECT 
    id AS vehicle_id, 
    vehicle_name AS name, 
    type, 
    registration_number, 
    daily_rent_price AS rental_price, 
    availability_status AS status
FROM vehicles
WHERE type = 'car' 
  AND availability_status = 'available';


SELECT 
    v.vehicle_name, 
    COUNT(b.id) AS total_bookings
FROM vehicles v
JOIN bookings b ON v.id = b.vehicle_id
GROUP BY v.vehicle_name
HAVING COUNT(b.id) > 2;

