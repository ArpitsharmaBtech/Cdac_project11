CREATE TABLE travel_options (

    option_id BINARY(16) PRIMARY KEY,

    category VARCHAR(30) NOT NULL,

    name VARCHAR(150) NOT NULL,

    description TEXT,

    location VARCHAR(255),

    price DECIMAL(10,2) NOT NULL,

    rating DOUBLE,

    provider VARCHAR(150),

    external_id VARCHAR(255),

    details JSON,

    is_dummy BOOLEAN DEFAULT TRUE,

    is_active BOOLEAN DEFAULT TRUE

);