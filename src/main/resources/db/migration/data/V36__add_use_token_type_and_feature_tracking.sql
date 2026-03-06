-- ============================================================
-- V36: Add feature tracking to token_transactions
-- ============================================================

-- Add feature_code column to token_transactions for per-feature usage statistics
ALTER TABLE token_transactions ADD COLUMN IF NOT EXISTS feature_code VARCHAR(100);

COMMENT ON COLUMN token_transactions.feature_code IS 'Mã tính năng đã tiêu token (chỉ áp dụng khi transaction_type = GIVE). Tham chiếu đến feature_list.code.';
