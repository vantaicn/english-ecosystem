CREATE TABLE IF NOT EXISTS user_fcm_tokens
(
    id              INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id         INTEGER      NOT NULL,
    fcm_token       VARCHAR(512) NOT NULL,
    device_type     VARCHAR(50),
    last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_user_fcm_tokens_users FOREIGN KEY (user_id) REFERENCES users (id),
    CONSTRAINT uq_user_fcm_token UNIQUE (user_id, fcm_token)
);

CREATE INDEX IF NOT EXISTS idx_user_fcm_tokens_user_id ON user_fcm_tokens (user_id);
