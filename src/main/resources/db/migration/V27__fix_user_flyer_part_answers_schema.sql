-- ================================================================================= --
-- Migration: Fix user_flyer_part_answers schema
-- Version: V27
-- Description: 
--   1. Rename column part_history_id to section_history_id for clarity
--   2. Add new column part_id to track which specific part the answer belongs to
--   3. Update foreign key constraints and comments
--   This mirrors the fix applied to user_vstep_part_answers in V21
-- ================================================================================= --

-- Step 1: Rename the column for clarity
ALTER TABLE user_flyer_part_answers 
    RENAME COLUMN part_history_id TO section_history_id;

-- Step 2: Add the new part_id column (nullable)
-- This column will store the ID of the specific part (flyer_listening_parts, 
-- flyer_reading_writing_parts, or flyer_speaking_parts)
-- The 'type' column determines which table to join with
ALTER TABLE user_flyer_part_answers 
    ADD COLUMN part_id INTEGER;

-- Step 3: Drop the old foreign key constraint if exists
ALTER TABLE user_flyer_part_answers 
    DROP CONSTRAINT IF EXISTS fk_user_flyer_part_answers_section_histories;

-- Step 4: Add the updated foreign key constraint with new name
ALTER TABLE user_flyer_part_answers 
    ADD CONSTRAINT fk_user_flyer_part_answers_section_histories 
    FOREIGN KEY (section_history_id) REFERENCES flyer_section_histories (id);

-- Step 5: Update column comments for clarity
COMMENT ON COLUMN user_flyer_part_answers.section_history_id IS 
    'ID của lượt làm section mà câu trả lời này thuộc về (tham chiếu đến flyer_section_histories).';

COMMENT ON COLUMN user_flyer_part_answers.part_id IS 
    'ID của part cụ thể mà câu trả lời này thuộc về. 
    Kết hợp với cột type để xác định bảng part tương ứng:
    - type = ''L'' → flyer_listening_parts
    - type = ''RW'' → flyer_reading_writing_parts
    - type = ''S'' → flyer_speaking_parts
    Có thể NULL nếu answer không cần tham chiếu đến part cụ thể.';

-- Note: We do NOT add a foreign key constraint for part_id because it references
-- different tables based on the 'type' column (polymorphic relationship).
-- The application layer will handle this validation.

-- ================================================================================= --
-- DATA MIGRATION: Populate part_id for existing records
-- ================================================================================= --

-- This section populates the part_id column for existing user_flyer_part_answers records.
-- Logic: For each section_history, answers are inserted in order matching the part order.
-- We use ROW_NUMBER() to assign part_id based on insertion order within each section.

DO $$
DECLARE
    v_section_history RECORD;
    v_part RECORD;
    v_answer RECORD;
    v_part_counter INTEGER;
BEGIN
    -- Process each section history that has answers
    FOR v_section_history IN 
        SELECT DISTINCT fsh.id, fsh.section_id, fs.skill
        FROM flyer_section_histories fsh
        JOIN flyer_sections fs ON fsh.section_id = fs.id
        WHERE EXISTS (
            SELECT 1 FROM user_flyer_part_answers 
            WHERE section_history_id = fsh.id
        )
        ORDER BY fsh.id
    LOOP
        -- Get parts for this section ordered by id (insertion order)
        v_part_counter := 1;
        
        -- Update answers based on skill type
        IF v_section_history.skill = 'S' THEN
            -- Speaking: map to flyer_speaking_parts
            FOR v_part IN 
                SELECT id FROM flyer_speaking_parts 
                WHERE section_id = v_section_history.section_id 
                ORDER BY id
            LOOP
                UPDATE user_flyer_part_answers
                SET part_id = v_part.id
                WHERE section_history_id = v_section_history.id
                  AND type = 'S'
                  AND id IN (
                      SELECT id FROM user_flyer_part_answers
                      WHERE section_history_id = v_section_history.id
                        AND type = 'S'
                      ORDER BY id
                      LIMIT 1 OFFSET (v_part_counter - 1)
                  );
                v_part_counter := v_part_counter + 1;
            END LOOP;
            
        ELSIF v_section_history.skill = 'L' THEN
            -- Listening: map to flyer_listening_parts
            FOR v_part IN 
                SELECT id FROM flyer_listening_parts 
                WHERE section_id = v_section_history.section_id 
                ORDER BY part_number
            LOOP
                UPDATE user_flyer_part_answers
                SET part_id = v_part.id
                WHERE section_history_id = v_section_history.id
                  AND type = 'L'
                  AND id IN (
                      SELECT id FROM user_flyer_part_answers
                      WHERE section_history_id = v_section_history.id
                        AND type = 'L'
                      ORDER BY id
                      LIMIT 1 OFFSET (v_part_counter - 1)
                  );
                v_part_counter := v_part_counter + 1;
            END LOOP;
            
        ELSIF v_section_history.skill = 'RW' THEN
            -- Reading & Writing: map to flyer_reading_writing_parts
            FOR v_part IN 
                SELECT id FROM flyer_reading_writing_parts 
                WHERE section_id = v_section_history.section_id 
                ORDER BY part_number
            LOOP
                UPDATE user_flyer_part_answers
                SET part_id = v_part.id
                WHERE section_history_id = v_section_history.id
                  AND type = 'RW'
                  AND id IN (
                      SELECT id FROM user_flyer_part_answers
                      WHERE section_history_id = v_section_history.id
                        AND type = 'RW'
                      ORDER BY id
                      LIMIT 1 OFFSET (v_part_counter - 1)
                  );
                v_part_counter := v_part_counter + 1;
            END LOOP;
        END IF;
    END LOOP;
    
    RAISE NOTICE 'Successfully populated part_id for existing user_flyer_part_answers records';
END $$;

-- ================================================================================= --
-- VERIFICATION
-- ================================================================================= --

-- Run these queries to verify the migration:
-- SELECT section_history_id, part_id, type, COUNT(*) 
-- FROM user_flyer_part_answers 
-- GROUP BY section_history_id, part_id, type 
-- ORDER BY section_history_id;
