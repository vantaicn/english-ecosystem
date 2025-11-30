-- Migration to rename username column to fullname
-- Users will now login with email instead of username

ALTER TABLE users RENAME COLUMN username TO fullname;

-- Update comment for the renamed column
COMMENT ON COLUMN users.fullname IS 'Họ và tên đầy đủ của người dùng.';
