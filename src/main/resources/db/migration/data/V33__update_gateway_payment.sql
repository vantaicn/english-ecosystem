UPDATE settings
SET value = '{"sepay": true, "payos": true}'::jsonb,
    updated_at = CURRENT_TIMESTAMP
WHERE name = 'gateway_payment';
