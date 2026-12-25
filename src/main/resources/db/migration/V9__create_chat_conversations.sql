CREATE TABLE chat_conversations (

    conversation_id BINARY(16) PRIMARY KEY,

    trip_id BINARY(16) NOT NULL,

    user_id BINARY(16) NOT NULL,

    created_at DATETIME(6),

    updated_at DATETIME(6),

    CONSTRAINT fk_chat_conversation_trip
        FOREIGN KEY (trip_id)
        REFERENCES trips(trip_id),

    CONSTRAINT fk_chat_conversation_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT uk_conversation_trip
        UNIQUE (trip_id)

);