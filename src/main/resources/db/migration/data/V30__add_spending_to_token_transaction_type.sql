-- Thêm giá trị SPENDING vào enum token_transaction_type_t (dùng khi user tiêu token - giao dịch dùng tiền/token)
DO
$$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_enum e
        JOIN pg_type t ON e.enumtypid = t.oid
        WHERE t.typname = 'token_transaction_type_t' AND e.enumlabel = 'SPENDING'
    ) THEN
        ALTER TYPE token_transaction_type_t ADD VALUE 'SPENDING';
    END IF;
END
$$;

COMMENT ON TYPE token_transaction_type_t IS 'GIVE, REWARD, RECHARGE (nạp/thưởng), SPENDING (tiêu token)';
