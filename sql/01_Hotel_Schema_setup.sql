-- Create Users Table
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15),
    city VARCHAR(50)
);


-- Create Rooms Table
CREATE TABLE rooms (
    room_id INT PRIMARY KEY,
    room_type VARCHAR(50),
    price_per_night DECIMAL(10,2),
    status VARCHAR(20)
);


-- Create Bookings Table
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    room_id INT,
    check_in DATE,
    check_out DATE,
    total_amount DECIMAL(10,2),

    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);


-- Create Payments Table
CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    booking_id INT,
    payment_date DATE,
    payment_method VARCHAR(50),
    amount DECIMAL(10,2),

    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);


-- Create Services Table
CREATE TABLE services (
    service_id INT PRIMARY KEY,
    service_name VARCHAR(100),
    service_cost DECIMAL(10,2)
);


-- Create Booking_Services Table
CREATE TABLE booking_services (
    booking_service_id INT PRIMARY KEY,
    booking_id INT,
    service_id INT,

    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (service_id) REFERENCES services(service_id)
);

-- Insert Users
INSERT INTO users VALUES
(1, 'Ravi Kumar', 'ravi@gmail.com', '9876543210', 'Bangalore'),
(2, 'Sneha Reddy', 'sneha@gmail.com', '9123456780', 'Hyderabad'),
(3, 'Amit Sharma', 'amit@gmail.com', '9988776655', 'Delhi');


-- Insert Rooms
INSERT INTO rooms VALUES
(101, 'Single', 1500, 'Available'),
(102, 'Double', 2500, 'Occupied'),
(103, 'Suite', 5000, 'Available');


-- Insert Bookings
INSERT INTO bookings VALUES
(1, 1, 102, '2024-04-01', '2024-04-03', 5000),
(2, 2, 101, '2024-04-02', '2024-04-04', 3000),
(3, 3, 103, '2024-04-05', '2024-04-06', 5000);


-- Insert Payments
INSERT INTO payments VALUES
(1, 1, '2024-04-01', 'Credit Card', 5000),
(2, 2, '2024-04-02', 'UPI', 3000),
(3, 3, '2024-04-05', 'Cash', 5000);


-- Insert Services
INSERT INTO services VALUES
(1, 'Laundry', 500),
(2, 'Food Service', 800),
(3, 'Airport Pickup', 1200);


-- Insert Booking Services
INSERT INTO booking_services VALUES
(1, 1, 1),
(2, 1, 2),
(3, 2, 3);