CREATE TABLE trips (

    trip_id BINARY(16) PRIMARY KEY,

    user_id BINARY(16) NOT NULL,

    trip_name VARCHAR(100) NOT NULL,

    source_city VARCHAR(100) NOT NULL,

    destination_city VARCHAR(100) NOT NULL,

    start_date DATE NOT NULL,

    end_date DATE NOT NULL,

    budget DECIMAL(10,2) NOT NULL,

    status VARCHAR(30) NOT NULL,

    created_at DATETIME(6),

    CONSTRAINT fk_trip_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)

);