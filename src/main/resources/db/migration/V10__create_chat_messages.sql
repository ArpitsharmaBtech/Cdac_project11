CREATE TABLE chat_messages (

    message_id BINARY(16) PRIMARY KEY,

    conversation_id BINARY(16) NOT NULL,

    sender VARCHAR(20) NOT NULL,

    message TEXT NOT NULL,

    sent_at DATETIME(6),

    CONSTRAINT fk_chat_message_conversation
        FOREIGN KEY (conversation_id)
        REFERENCES chat_conversations(conversation_id)

);