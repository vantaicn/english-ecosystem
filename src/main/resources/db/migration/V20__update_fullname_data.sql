-- Migration to update existing username data to fullname
-- This migration updates the sample data after renaming the column

UPDATE users SET fullname = 'Admin User' WHERE fullname = 'admin_user';
UPDATE users SET fullname = 'User Two' WHERE fullname = 'user2';
UPDATE users SET fullname = 'User Three' WHERE fullname = 'user3';
UPDATE users SET fullname = 'User Four' WHERE fullname = 'user4';
UPDATE users SET fullname = 'User Five' WHERE fullname = 'user5';
UPDATE users SET fullname = 'User Six' WHERE fullname = 'user6';
UPDATE users SET fullname = 'User Seven' WHERE fullname = 'user7';
UPDATE users SET fullname = 'User Eight' WHERE fullname = 'user8';
UPDATE users SET fullname = 'User Nine' WHERE fullname = 'user9';
UPDATE users SET fullname = 'User Ten' WHERE fullname = 'user10';
