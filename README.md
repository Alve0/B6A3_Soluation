# Vehicle Rental System Database

## Overview

This project implements a simple **Vehicle Rental System** database using PostgreSQL. The system manages users, vehicles, and bookings, allowing for efficient tracking of vehicle availability and customer reservations.

The project includes:

- **Users Table:** Stores customer and admin information.
- **Vehicles Table:** Stores vehicle details, including type, registration, rental price, and availability.
- **Bookings Table:** Records rental transactions and booking statuses.

## Database Tables

### 1. Users Table

Stores information about users, including customers and admins.
**Columns:**

- `id` (int, Primary Key)
- `name` (varchar)
- `email` (varchar, unique)
- `password` (varchar)
- `phone` (varchar)
- `role` (varchar, e.g., 'Customer' or 'Admin')

**Example:**

```sql
INSERT INTO users (id, name, email, password, phone, role) VALUES
(1, 'Alice', 'alice@example.com', 'password123', '1234567890', 'Customer'),
(2, 'Bob', 'bob@example.com', 'admin789', '0987654321', 'Admin');
```

---

### 2. Vehicles Table

Stores details about vehicles available for rent.
**Columns:**

- `id` (int, Primary Key)
- `vehicle_name` (varchar)
- `type` (varchar, e.g., car, bike, truck)
- `registration_number` (varchar, unique)
- `daily_rent_price` (numeric)
- `availability_status` (varchar, e.g., available, rented, maintenance)

**Example:**

```sql
INSERT INTO vehicles (id, vehicle_name, type, registration_number, daily_rent_price, availability_status) VALUES
(1, 'Toyota Corolla 2022', 'car', 'ABC-123', 50.00, 'available'),
(2, 'Honda Civic 2021', 'car', 'DEF-456', 60.00, 'rented');
```

---

### 3. Bookings Table

Tracks all rental transactions.
**Columns:**

- `id` (int, Primary Key)
- `customer_id` (int, FK → users.id)
- `vehicle_id` (int, FK → vehicles.id)
- `rent_start_date` (date)
- `rent_end_date` (date)
- `total_price` (numeric)
- `status` (varchar, e.g., pending, confirmed, completed)

**Example:**

```sql
INSERT INTO bookings (id, customer_id, vehicle_id, rent_start_date, rent_end_date, total_price, status) VALUES
(1, 1, 2, '2023-10-01', '2023-10-05', 240.00, 'completed'),
(4, 1, 1, '2023-12-10', '2023-12-12', 100.00, 'pending');
```

---

## Sample Queries

### 1. List All Bookings with Customer and Vehicle Details

```sql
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
```

### 2. List Vehicles with No Bookings

```sql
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
```

### 3. List Available Cars Only

```sql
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
```

### 4. Vehicles with More Than 2 Bookings

```sql
SELECT
    v.vehicle_name,
    COUNT(b.id) AS total_bookings
FROM vehicles v
JOIN bookings b ON v.id = b.vehicle_id
GROUP BY v.vehicle_name
HAVING COUNT(b.id) > 2;
```

---

## Features

- **User Management:** Separate roles for customers and admins.
- **Vehicle Tracking:** Monitor vehicle availability and rental history.
- **Booking System:** Record rental transactions, calculate total price, and track status.
- **SQL Queries:** Predefined queries for reports and data retrieval.

---

## Requirements

- PostgreSQL 12 or higher
- SQL client (e.g., pgAdmin, DBeaver, or command-line psql)

---

## Setup Instructions

1. Create a new PostgreSQL database.
2. Execute the SQL script (`queries.sql`) to create tables and insert sample data.
3. Run sample queries to verify functionality.
