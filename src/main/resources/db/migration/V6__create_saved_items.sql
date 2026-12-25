CREATE TABLE saved_items (

    saved_item_id BINARY(16) PRIMARY KEY,

    user_id BINARY(16) NOT NULL,

    option_id BINARY(16) NOT NULL,

    created_at DATETIME(6),

    CONSTRAINT fk_saved_item_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_saved_item_option
        FOREIGN KEY (option_id)
        REFERENCES travel_options(option_id),

    CONSTRAINT uk_user_saved_option
        UNIQUE (user_id, option_id)

);