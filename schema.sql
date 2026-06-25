-- Hotels Table
CREATE TABLE hotels (
    hotel_id INT AUTO_INCREMENT PRIMARY KEY,
    hotel_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    rating DECIMAL(2,1),
    contact_number VARCHAR(15)
);

-- Rooms Table
CREATE TABLE rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    hotel_id INT NOT NULL,
    room_number VARCHAR(10) NOT NULL,
    room_type ENUM('Single', 'Double', 'Deluxe', 'Suite') NOT NULL,
    price_per_night DECIMAL(10,2) NOT NULL,
    availability_status ENUM('Available', 'Booked', 'Maintenance') DEFAULT 'Available',

    FOREIGN KEY (hotel_id)
    REFERENCES hotels(hotel_id)
);

-- Customers Table
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    address VARCHAR(200)
);

-- Bookings Table
CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    room_id INT NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    booking_status ENUM('Confirmed', 'Completed', 'Cancelled') DEFAULT 'Confirmed',
    total_amount DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),

    FOREIGN KEY (room_id)
    REFERENCES rooms(room_id)
);

-- Payments Table
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT NOT NULL,
    payment_method ENUM('Cash', 'Card', 'UPI', 'Net Banking') NOT NULL,
    payment_date DATE,
    payment_status ENUM('Pending', 'Completed', 'Failed') DEFAULT 'Pending',
    amount_paid DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (booking_id)
    REFERENCES bookings(booking_id)
);