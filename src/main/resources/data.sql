
-- ============================================
-- TRIPNEST - COMPLETE DUMMY DATA
-- Total: 36 interconnected records
-- ============================================

-- ============================================
-- 1. USERS
-- ============================================

INSERT INTO users
(user_id, name, email, password_hash, profile_photo_url,
 email_verified, auth_provider, role, created_at, updated_at)
VALUES

(UUID_TO_BIN('11111111-1111-4111-8111-111111111111'),
'Arpit Kumar', 'arpit@gmail.com', '$2a$10$dummyHashArpit',
'https://example.com/arpit.jpg', TRUE, 'LOCAL', 'USER', NOW(), NOW()),

(UUID_TO_BIN('22222222-2222-4222-8222-222222222222'),
'Rahul Sharma', 'rahul@gmail.com', '$2a$10$dummyHashRahul',
'https://example.com/rahul.jpg', TRUE, 'LOCAL', 'USER', NOW(), NOW())

ON DUPLICATE KEY UPDATE name = VALUES(name);


-- ============================================
-- 2. EMAIL_OTPS
-- ============================================

INSERT INTO email_otps
(otp_id, user_id, email, otp_hash, expires_at, is_verified, created_at)
VALUES

(UUID_TO_BIN('aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa'),
UUID_TO_BIN('11111111-1111-4111-8111-111111111111'),
'arpit@gmail.com', 'dummy_otp_hash_1',
DATE_ADD(NOW(), INTERVAL 5 MINUTE), TRUE, NOW()),

(UUID_TO_BIN('bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb'),
UUID_TO_BIN('22222222-2222-4222-8222-222222222222'),
'rahul@gmail.com', 'dummy_otp_hash_2',
DATE_ADD(NOW(), INTERVAL 5 MINUTE), TRUE, NOW())

ON DUPLICATE KEY UPDATE email = VALUES(email);


-- ============================================
-- 3. TRAVEL_OPTIONS
-- ============================================

INSERT INTO travel_options
(option_id, category, name, description, location, price,
 rating, provider, external_id, details, is_dummy, is_active)
VALUES

(UUID_TO_BIN('33333333-3333-4333-8333-333333333333'),
'TRAIN', 'Rajdhani Express', 'Delhi to Chandigarh train',
'Delhi', 1800.00, 4.5, 'Indian Railways', 'TRAIN101',
'{"trainNumber":"12001","departure":"06:00"}', TRUE, TRUE),

(UUID_TO_BIN('44444444-4444-4444-8444-444444444444'),
'HOTEL', 'Snow View Hotel', 'Beautiful mountain view hotel',
'Manali', 5000.00, 4.6, 'Snow View Group', 'HOTEL101',
'{"roomType":"Deluxe","facilities":["WiFi","Parking","Breakfast"]}', TRUE, TRUE),

(UUID_TO_BIN('55555555-5555-4555-8555-555555555555'),
'FOOD', 'Punjabi Dhaba', 'Traditional Punjabi food',
'Manali', 500.00, 4.3, 'Punjabi Dhaba', 'FOOD101',
'{"cuisine":"North Indian","mealType":"Lunch"}', TRUE, TRUE),

(UUID_TO_BIN('66666666-6666-4666-8666-666666666666'),
'VEHICLE', 'Swift Dzire', 'Local sightseeing vehicle',
'Manali', 2500.00, 4.2, 'City Cabs', 'VEHICLE101',
'{"vehicleType":"Sedan","seats":4}', TRUE, TRUE),

(UUID_TO_BIN('77777777-7777-4777-8777-777777777777'),
'TRAIN', 'Konkan Express', 'Mumbai to Goa train',
'Mumbai', 1200.00, 4.1, 'Indian Railways', 'TRAIN102',
'{"trainNumber":"10111","departure":"07:30"}', TRUE, TRUE),

(UUID_TO_BIN('88888888-8888-4888-8888-888888888888'),
'HOTEL', 'Goa Beach Resort', 'Beachside luxury hotel',
'Goa', 4000.00, 4.7, 'Goa Resorts', 'HOTEL102',
'{"roomType":"Sea View","facilities":["Pool","WiFi"]}', TRUE, TRUE)

ON DUPLICATE KEY UPDATE name = VALUES(name);


-- ============================================
-- 4. TRIPS
-- ============================================

INSERT INTO trips
(trip_id, user_id, trip_name, source_city, destination_city,
 start_date, end_date, budget, status, created_at)
VALUES

(UUID_TO_BIN('99999999-9999-4999-8999-999999999999'),
UUID_TO_BIN('11111111-1111-4111-8111-111111111111'),
'Manali Adventure', 'Delhi', 'Manali',
'2027-01-10', '2027-01-15', 25000.00, 'PLANNING', NOW()),

(UUID_TO_BIN('aaaaaaaa-1111-4111-8111-111111111111'),
UUID_TO_BIN('22222222-2222-4222-8222-222222222222'),
'Goa Vacation', 'Mumbai', 'Goa',
'2027-02-05', '2027-02-09', 30000.00, 'PLANNING', NOW())

ON DUPLICATE KEY UPDATE trip_name = VALUES(trip_name);


-- ============================================
-- 5. TRIP_ITEMS
-- ============================================

INSERT INTO trip_items
(trip_item_id, trip_id, option_id, quantity, price_at_selection)
VALUES

(UUID_TO_BIN('a1111111-1111-4111-8111-111111111111'),
UUID_TO_BIN('99999999-9999-4999-8999-999999999999'),
UUID_TO_BIN('33333333-3333-4333-8333-333333333333'),
1, 1800.00),

(UUID_TO_BIN('a2222222-2222-4222-8222-222222222222'),
UUID_TO_BIN('99999999-9999-4999-8999-999999999999'),
UUID_TO_BIN('44444444-4444-4444-8444-444444444444'),
1, 5000.00),

(UUID_TO_BIN('a3333333-3333-4333-8333-333333333333'),
UUID_TO_BIN('99999999-9999-4999-8999-999999999999'),
UUID_TO_BIN('55555555-5555-4555-8555-555555555555'),
2, 500.00),

(UUID_TO_BIN('a4444444-4444-4444-8444-444444444444'),
UUID_TO_BIN('99999999-9999-4999-8999-999999999999'),
UUID_TO_BIN('66666666-6666-4666-8666-666666666666'),
1, 2500.00),

(UUID_TO_BIN('a5555555-5555-4555-8555-555555555555'),
UUID_TO_BIN('aaaaaaaa-1111-4111-8111-111111111111'),
UUID_TO_BIN('77777777-7777-4777-8777-777777777777'),
1, 1200.00),

(UUID_TO_BIN('a6666666-6666-4666-8666-666666666666'),
UUID_TO_BIN('aaaaaaaa-1111-4111-8111-111111111111'),
UUID_TO_BIN('88888888-8888-4888-8888-888888888888'),
1, 4000.00)

ON DUPLICATE KEY UPDATE quantity = VALUES(quantity);


-- ============================================
-- 6. SAVED_ITEMS
-- ============================================

INSERT INTO saved_items
(saved_item_id, user_id, option_id, created_at)
VALUES

(UUID_TO_BIN('b1111111-1111-4111-8111-111111111111'),
UUID_TO_BIN('11111111-1111-4111-8111-111111111111'),
UUID_TO_BIN('44444444-4444-4444-8444-444444444444'), NOW()),

(UUID_TO_BIN('b2222222-2222-4222-8222-222222222222'),
UUID_TO_BIN('22222222-2222-4222-8222-222222222222'),
UUID_TO_BIN('88888888-8888-4888-8888-888888888888'), NOW())

ON DUPLICATE KEY UPDATE option_id = VALUES(option_id);


-- ============================================
-- 7. BOOKINGS
-- ============================================

INSERT INTO bookings
(booking_id, trip_id, trip_item_id, total_amount,
 status, booking_reference, booking_date, created_at)
VALUES

(UUID_TO_BIN('c1111111-1111-4111-8111-111111111111'),
UUID_TO_BIN('99999999-9999-4999-8999-999999999999'),
UUID_TO_BIN('a2222222-2222-4222-8222-222222222222'),
5000.00, 'CONFIRMED', 'TN-MANALI-001', NOW(), NOW()),

(UUID_TO_BIN('c2222222-2222-4222-8222-222222222222'),
UUID_TO_BIN('aaaaaaaa-1111-4111-8111-111111111111'),
UUID_TO_BIN('a6666666-6666-4666-8666-666666666666'),
4000.00, 'CONFIRMED', 'TN-GOA-001', NOW(), NOW())

ON DUPLICATE KEY UPDATE status = VALUES(status);


-- ============================================
-- 8. PAYMENTS
-- ============================================

INSERT INTO payments
(payment_id, booking_id, amount, status, payment_method,
 transaction_id, payment_date, created_at)
VALUES

(UUID_TO_BIN('d1111111-1111-4111-8111-111111111111'),
UUID_TO_BIN('c1111111-1111-4111-8111-111111111111'),
5000.00, 'SUCCESS', 'UPI', 'TXN-MANALI-001', NOW(), NOW()),

(UUID_TO_BIN('d2222222-2222-4222-8222-222222222222'),
UUID_TO_BIN('c2222222-2222-4222-8222-222222222222'),
4000.00, 'SUCCESS', 'CARD', 'TXN-GOA-001', NOW(), NOW())

ON DUPLICATE KEY UPDATE status = VALUES(status);


-- ============================================
-- 9. CHAT_CONVERSATIONS
-- ============================================

INSERT INTO chat_conversations
(conversation_id, trip_id, user_id, created_at, updated_at)
VALUES

(UUID_TO_BIN('e1111111-1111-4111-8111-111111111111'),
UUID_TO_BIN('99999999-9999-4999-8999-999999999999'),
UUID_TO_BIN('11111111-1111-4111-8111-111111111111'),
NOW(), NOW()),

(UUID_TO_BIN('e2222222-2222-4222-8222-222222222222'),
UUID_TO_BIN('aaaaaaaa-1111-4111-8111-111111111111'),
UUID_TO_BIN('22222222-2222-4222-8222-222222222222'),
NOW(), NOW())

ON DUPLICATE KEY UPDATE user_id = VALUES(user_id);


-- ============================================
-- 10. CHAT_MESSAGES
-- ============================================

INSERT INTO chat_messages
(message_id, conversation_id, sender, message, sent_at)
VALUES

(UUID_TO_BIN('f1111111-1111-4111-8111-111111111111'),
UUID_TO_BIN('e1111111-1111-4111-8111-111111111111'),
'USER', 'Suggest a 5 day Manali trip plan.', NOW()),

(UUID_TO_BIN('f2222222-2222-4222-8222-222222222222'),
UUID_TO_BIN('e1111111-1111-4111-8111-111111111111'),
'AI', 'Explore Mall Road, Solang Valley and Old Manali.', NOW()),

(UUID_TO_BIN('f3333333-3333-4333-8333-333333333333'),
UUID_TO_BIN('e1111111-1111-4111-8111-111111111111'),
'USER', 'Suggest hotels under 5000 rupees.', NOW()),

(UUID_TO_BIN('f4444444-4444-4444-8444-444444444444'),
UUID_TO_BIN('e2222222-2222-4222-8222-222222222222'),
'USER', 'Suggest a Goa vacation plan.', NOW()),

(UUID_TO_BIN('f5555555-5555-4555-8555-555555555555'),
UUID_TO_BIN('e2222222-2222-4222-8222-222222222222'),
'AI', 'Visit Baga Beach, Calangute Beach and Fort Aguada.', NOW()),

(UUID_TO_BIN('f6666666-6666-4666-8666-666666666666'),
UUID_TO_BIN('e2222222-2222-4222-8222-222222222222'),
'USER', 'Suggest a good beachside hotel.', NOW())

ON DUPLICATE KEY UPDATE message = VALUES(message);


-- ============================================
-- 11. NOTIFICATIONS
-- ============================================

INSERT INTO notifications
(notification_id, user_id, type, title, message, is_read, created_at)
VALUES

(UUID_TO_BIN('10111111-1111-4111-8111-111111111111'),
UUID_TO_BIN('11111111-1111-4111-8111-111111111111'),
'BOOKING', 'Booking Confirmed',
'Your Manali hotel booking is confirmed.', FALSE, NOW()),

(UUID_TO_BIN('10222222-2222-4222-8222-222222222222'),
UUID_TO_BIN('11111111-1111-4111-8111-111111111111'),
'PAYMENT', 'Payment Successful',
'Your payment of Rs. 5000 was successful.', FALSE, NOW()),

(UUID_TO_BIN('10333333-3333-4333-8333-333333333333'),
UUID_TO_BIN('22222222-2222-4222-8222-222222222222'),
'BOOKING', 'Booking Confirmed',
'Your Goa hotel booking is confirmed.', FALSE, NOW()),

(UUID_TO_BIN('10444444-4444-4444-8444-444444444444'),
UUID_TO_BIN('22222222-2222-4222-8222-222222222222'),
'PAYMENT', 'Payment Successful',
'Your payment of Rs. 4000 was successful.', TRUE, NOW())

ON DUPLICATE KEY UPDATE title = VALUES(title);
