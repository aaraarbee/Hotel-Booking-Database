-- Hotels
INSERT INTO hotels (hotel_name, city, rating, contact_number)
VALUES
('Grand Palace', 'Delhi', 4.5, '9876500001'),
('Sea View Resort', 'Goa', 4.8, '9876500002'),
('Mountain Retreat', 'Manali', 4.6, '9876500003');

-- Rooms
INSERT INTO rooms (hotel_id, room_number, room_type, price_per_night, availability_status)
VALUES
(1, '101', 'Single', 2500.00, 'Available'),
(1, '102', 'Double', 4000.00, 'Booked'),
(1, '103', 'Suite', 7000.00, 'Available'),
(2, '201', 'Deluxe', 5500.00, 'Booked'),
(2, '202', 'Double', 4200.00, 'Available'),
(3, '301', 'Single', 2300.00, 'Booked'),
(3, '302', 'Suite', 6800.00, 'Maintenance');

-- Customers
INSERT INTO customers (customer_name, email, phone, address)
VALUES
('Raghav Raj Banga', 'raghav@example.com', '9876543210', 'New Delhi'),
('Aryan Sharma', 'aryan@example.com', '9876543211', 'Delhi'),
('Priya Verma', 'priya@example.com', '9876543212', 'Noida'),
('Aman Gupta', 'aman@example.com', '9876543213', 'Gurgaon'),
('Sneha Kapoor', 'sneha@example.com', '9876543214', 'Faridabad');

-- Bookings
INSERT INTO bookings (customer_id, room_id, check_in, check_out, booking_status, total_amount)
VALUES
(1, 2, '2025-06-01', '2025-06-03', 'Completed', 8000.00),
(2, 4, '2025-06-05', '2025-06-08', 'Completed', 16500.00),
(3, 6, '2025-06-10', '2025-06-12', 'Confirmed', 4600.00),
(4, 1, '2025-06-15', '2025-06-17', 'Cancelled', 5000.00),
(5, 5, '2025-06-20', '2025-06-23', 'Confirmed', 12600.00);

-- Payments
INSERT INTO payments (booking_id, payment_method, payment_date, payment_status, amount_paid)
VALUES
(1, 'Card', '2025-06-01', 'Completed', 8000.00),
(2, 'UPI', '2025-06-05', 'Completed', 16500.00),
(3, 'Cash', NULL, 'Pending', 0.00),
(4, 'Net Banking', '2025-06-14', 'Failed', 0.00),
(5, 'UPI', '2025-06-20', 'Completed', 12600.00);