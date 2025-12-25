-- Fix end_time constraint to allow NULL for in-progress sessions
-- This allows users to start practice sessions without immediately having an end_time

-- Fix vstep_section_histories table
ALTER TABLE vstep_section_histories 
    ALTER COLUMN end_time DROP NOT NULL;

-- Fix full_vstep_test_histories table  
ALTER TABLE full_vstep_test_histories 
    ALTER COLUMN end_time DROP NOT NULL;

COMMENT ON COLUMN vstep_section_histories.end_time IS 'Thời điểm kết thúc (NULL nếu session đang IN_PROGRESS).';
COMMENT ON COLUMN full_vstep_test_histories.end_time IS 'Thời điểm kết thúc (NULL nếu test đang IN_PROGRESS).';
