CREATE TABLE email_otps (

    otp_id BINARY(16) PRIMARY KEY,

    user_id BINARY(16) NOT NULL,

    email VARCHAR(150) NOT NULL,

    otp_hash VARCHAR(255) NOT NULL,

    expires_at DATETIME(6) NOT NULL,

    is_verified BOOLEAN NOT NULL DEFAULT FALSE,

    created_at DATETIME(6),

    CONSTRAINT fk_email_otp_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
);CREATE TABLE email_otps (

      otp_id BINARY(16) PRIMARY KEY,

      user_id BINARY(16) NOT NULL,

      email VARCHAR(150) NOT NULL,

      otp_hash VARCHAR(255) NOT NULL,

      expires_at DATETIME(6) NOT NULL,

      is_verified BOOLEAN NOT NULL DEFAULT FALSE,

      created_at DATETIME(6),

      CONSTRAINT fk_email_otp_user
          FOREIGN KEY (user_id)
          REFERENCES users(user_id)
  );