CREATE TABLE users (

    user_id BINARY(16) PRIMARY KEY,

    name VARCHAR(100) NOT NULL,

    email VARCHAR(150) NOT NULL UNIQUE,

    password_hash VARCHAR(255) NOT NULL,

    profile_photo_url VARCHAR(255),

    email_verified BOOLEAN NOT NULL DEFAULT FALSE,

    auth_provider VARCHAR(20) NOT NULL,

    role VARCHAR(20) NOT NULL,

    created_at DATETIME(6),

    updated_at DATETIME(6)

);