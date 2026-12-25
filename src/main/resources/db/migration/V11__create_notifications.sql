CREATE TABLE notifications (

    notification_id BINARY(16) PRIMARY KEY,

    user_id BINARY(16) NOT NULL,

    type VARCHAR(30) NOT NULL,

    title VARCHAR(200) NOT NULL,

    message TEXT NOT NULL,

    is_read BOOLEAN DEFAULT FALSE,

    created_at DATETIME(6),

    CONSTRAINT fk_notification_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)

);