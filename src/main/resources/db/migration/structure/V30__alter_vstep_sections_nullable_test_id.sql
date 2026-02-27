-- Make vstep_sections.test_id nullable to support standalone sections
ALTER TABLE vstep_sections ALTER COLUMN test_id DROP NOT NULL;

-- Drop the unique constraint on (skill, test_id) since NULL test_id makes it problematic
-- Multiple standalone sections with the same skill should be allowed
ALTER TABLE vstep_sections DROP CONSTRAINT IF EXISTS uq_vstep_sections_test;
