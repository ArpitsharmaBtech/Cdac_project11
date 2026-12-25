CREATE TABLE trip_items (

    trip_item_id BINARY(16) PRIMARY KEY,

    trip_id BINARY(16) NOT NULL,

    option_id BINARY(16) NOT NULL,

    quantity INT NOT NULL DEFAULT 1,

    price_at_selection DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_trip_item_trip
        FOREIGN KEY (trip_id)
        REFERENCES trips(trip_id),

    CONSTRAINT fk_trip_item_option
        FOREIGN KEY (option_id)
        REFERENCES travel_options(option_id)

);