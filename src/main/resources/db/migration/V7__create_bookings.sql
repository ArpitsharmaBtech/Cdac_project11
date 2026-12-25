CREATE TABLE bookings (

    booking_id BINARY(16) PRIMARY KEY,

    trip_id BINARY(16) NOT NULL,

    trip_item_id BINARY(16),

    total_amount DECIMAL(10,2) NOT NULL,

    status VARCHAR(30) NOT NULL,

    booking_reference VARCHAR(100),

    booking_date DATETIME(6),

    created_at DATETIME(6),

    CONSTRAINT fk_booking_trip
        FOREIGN KEY (trip_id)
        REFERENCES trips(trip_id),

    CONSTRAINT fk_booking_trip_item
        FOREIGN KEY (trip_item_id)
        REFERENCES trip_items(trip_item_id),

    CONSTRAINT uk_booking_reference
        UNIQUE (booking_reference)

);