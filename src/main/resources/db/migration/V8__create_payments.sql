CREATE TABLE payments (

    payment_id BINARY(16) PRIMARY KEY,

    booking_id BINARY(16) NOT NULL,

    amount DECIMAL(10,2) NOT NULL,

    status VARCHAR(30) NOT NULL,

    payment_method VARCHAR(50),

    transaction_id VARCHAR(150),

    payment_date DATETIME(6),

    created_at DATETIME(6),

    CONSTRAINT fk_payment_booking
        FOREIGN KEY (booking_id)
        REFERENCES bookings(booking_id),

    CONSTRAINT uk_transaction_id
        UNIQUE (transaction_id)

);