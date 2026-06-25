-- ===========================================
-- Hotel Booking Database
-- SQL Queries
-- ===========================================

USE hotel_booking_database;

-- ===========================================
-- BASIC QUERIES (1-10)
-- ===========================================

-- 1. Display all hotels
SELECT * FROM hotels;

-- 2. Display all rooms
SELECT * FROM rooms;

-- 3. Display all customers
SELECT * FROM customers;

-- 4. Display all bookings
SELECT * FROM bookings;

-- 5. Display all payments
SELECT * FROM payments;

-- 6. Display available rooms
SELECT *
FROM rooms
WHERE availability_status='Available';

-- 7. Display booked rooms
SELECT *
FROM rooms
WHERE availability_status='Booked';

-- 8. Display rooms costing more than ₹5000
SELECT *
FROM rooms
WHERE price_per_night>5000;

-- 9. Display hotels with rating above 4.5
SELECT *
FROM hotels
WHERE rating>4.5;

-- 10. Display confirmed bookings
SELECT *
FROM bookings
WHERE booking_status='Confirmed';

-- ===========================================
-- INTERMEDIATE QUERIES (11-20)
-- ===========================================

-- 11. Booking details with customer and room information
SELECT
    b.booking_id,
    c.customer_name,
    r.room_number,
    r.room_type,
    b.check_in,
    b.check_out
FROM bookings b
JOIN customers c
ON b.customer_id=c.customer_id
JOIN rooms r
ON b.room_id=r.room_id;

-- 12. Customer booking history
SELECT
    c.customer_name,
    b.booking_status,
    b.total_amount
FROM customers c
JOIN bookings b
ON c.customer_id=b.customer_id;

-- 13. Total bookings by each customer
SELECT
    c.customer_name,
    COUNT(*) AS total_bookings
FROM customers c
JOIN bookings b
ON c.customer_id=b.customer_id
GROUP BY c.customer_name;

-- 14. Average room price
SELECT
AVG(price_per_night) AS average_room_price
FROM rooms;

-- 15. Highest priced room
SELECT *
FROM rooms
ORDER BY price_per_night DESC
LIMIT 1;

-- 16. Revenue generated from completed bookings
SELECT
SUM(total_amount) AS total_revenue
FROM bookings
WHERE booking_status='Completed';

-- 17. Payment details with customer names
SELECT
    c.customer_name,
    p.payment_method,
    p.payment_status,
    p.amount_paid
FROM payments p
JOIN bookings b
ON p.booking_id=b.booking_id
JOIN customers c
ON b.customer_id=c.customer_id;

-- 18. Count bookings by status
SELECT
booking_status,
COUNT(*) AS total
FROM bookings
GROUP BY booking_status;

-- 19. Total payment received
SELECT
SUM(amount_paid) AS total_payment_received
FROM payments;

-- 20. Rooms currently under maintenance
SELECT *
FROM rooms
WHERE availability_status='Maintenance';

-- ===========================================
-- ADVANCED QUERIES (21-25)
-- ===========================================

-- 21. Hotel-wise revenue
SELECT
    h.hotel_name,
    SUM(b.total_amount) AS revenue
FROM hotels h
JOIN rooms r
ON h.hotel_id=r.hotel_id
JOIN bookings b
ON r.room_id=b.room_id
GROUP BY h.hotel_name;

-- 22. Customers spending more than ₹10000
SELECT
    c.customer_name,
    b.total_amount
FROM customers c
JOIN bookings b
ON c.customer_id=b.customer_id
WHERE b.total_amount>10000;

-- 23. Hotels having more than two rooms
SELECT
    h.hotel_name,
    COUNT(*) AS total_rooms
FROM hotels h
JOIN rooms r
ON h.hotel_id=r.hotel_id
GROUP BY h.hotel_name
HAVING COUNT(*)>2;

-- 24. Payment status summary
SELECT
payment_status,
COUNT(*) AS total
FROM payments
GROUP BY payment_status;

-- 25. Hotels sorted by rating
SELECT *
FROM hotels
ORDER BY rating DESC;