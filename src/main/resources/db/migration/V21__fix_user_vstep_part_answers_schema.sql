-- ================================================================================= --
-- Migration: Fix user_vstep_part_answers schema
-- Version: V21
-- Description: 
--   1. Rename column part_history_id to section_history_id for clarity
--   2. Add new column part_id to track which specific part the answer belongs to
--   3. Update foreign key constraints and comments
-- ================================================================================= --

-- Step 1: Rename the column for clarity
ALTER TABLE user_vstep_part_answers 
    RENAME COLUMN part_history_id TO section_history_id;

-- Step 2: Add the new part_id column (nullable)
-- This column will store the ID of the specific part (vstep_listening_parts, 
-- vstep_reading_parts, vstep_writing_parts, or vstep_speaking_parts)
-- The 'type' column determines which table to join with
ALTER TABLE user_vstep_part_answers 
    ADD COLUMN part_id INTEGER;

-- Step 3: Drop the old foreign key constraint
ALTER TABLE user_vstep_part_answers 
    DROP CONSTRAINT IF EXISTS fk_user_answers_vstep_section_histories;

-- Step 4: Add the updated foreign key constraint with new name
ALTER TABLE user_vstep_part_answers 
    ADD CONSTRAINT fk_user_vstep_part_answers_section_histories 
    FOREIGN KEY (section_history_id) REFERENCES vstep_section_histories (id);

-- Step 5: Update column comments for clarity
COMMENT ON COLUMN user_vstep_part_answers.section_history_id IS 
    'ID của lượt làm section mà câu trả lời này thuộc về (tham chiếu đến vstep_section_histories).';

COMMENT ON COLUMN user_vstep_part_answers.part_id IS 
    'ID của part cụ thể mà câu trả lời này thuộc về. 
    Kết hợp với cột type để xác định bảng part tương ứng:
    - type = ''L'' → vstep_listening_parts
    - type = ''R'' → vstep_reading_parts
    - type = ''W'' → vstep_writing_parts
    - type = ''S'' → vstep_speaking_parts
    Có thể NULL nếu answer không cần tham chiếu đến part cụ thể.';

-- Note: We do NOT add a foreign key constraint for part_id because it references
-- different tables based on the 'type' column (polymorphic relationship).
-- The application layer will handle this validation.

-- ================================================================================= --
-- DATA MIGRATION: Populate part_id for existing records
-- ================================================================================= --

-- This section populates the part_id column for existing user_vstep_part_answers records.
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
        SELECT DISTINCT vsh.id, vsh.section_id, vs.skill
        FROM vstep_section_histories vsh
        JOIN vstep_sections vs ON vsh.section_id = vs.id
        WHERE EXISTS (
            SELECT 1 FROM user_vstep_part_answers 
            WHERE section_history_id = vsh.id
        )
        ORDER BY vsh.id
    LOOP
        -- Get parts for this section ordered by id (insertion order)
        v_part_counter := 1;
        
        -- Update answers based on skill type
        IF v_section_history.skill = 'S' THEN
            -- Speaking: map to vstep_speaking_parts
            FOR v_part IN 
                SELECT id FROM vstep_speaking_parts 
                WHERE section_id = v_section_history.section_id 
                ORDER BY id
            LOOP
                UPDATE user_vstep_part_answers
                SET part_id = v_part.id
                WHERE section_history_id = v_section_history.id
                  AND type = 'S'
                  AND id IN (
                      SELECT id FROM user_vstep_part_answers
                      WHERE section_history_id = v_section_history.id
                        AND type = 'S'
                      ORDER BY id
                      LIMIT 1 OFFSET (v_part_counter - 1)
                  );
                v_part_counter := v_part_counter + 1;
            END LOOP;
            
        ELSIF v_section_history.skill = 'L' THEN
            -- Listening: map to vstep_listening_parts
            FOR v_part IN 
                SELECT id FROM vstep_listening_parts 
                WHERE section_id = v_section_history.section_id 
                ORDER BY id
            LOOP
                UPDATE user_vstep_part_answers
                SET part_id = v_part.id
                WHERE section_history_id = v_section_history.id
                  AND type = 'L'
                  AND id IN (
                      SELECT id FROM user_vstep_part_answers
                      WHERE section_history_id = v_section_history.id
                        AND type = 'L'
                      ORDER BY id
                      LIMIT 1 OFFSET (v_part_counter - 1)
                  );
                v_part_counter := v_part_counter + 1;
            END LOOP;
            
        ELSIF v_section_history.skill = 'R' THEN
            -- Reading: map to vstep_reading_parts
            FOR v_part IN 
                SELECT id FROM vstep_reading_parts 
                WHERE section_id = v_section_history.section_id 
                ORDER BY id
            LOOP
                UPDATE user_vstep_part_answers
                SET part_id = v_part.id
                WHERE section_history_id = v_section_history.id
                  AND type = 'R'
                  AND id IN (
                      SELECT id FROM user_vstep_part_answers
                      WHERE section_history_id = v_section_history.id
                        AND type = 'R'
                      ORDER BY id
                      LIMIT 1 OFFSET (v_part_counter - 1)
                  );
                v_part_counter := v_part_counter + 1;
            END LOOP;
            
        ELSIF v_section_history.skill = 'W' THEN
            -- Writing: map to vstep_writing_parts
            FOR v_part IN 
                SELECT id FROM vstep_writing_parts 
                WHERE section_id = v_section_history.section_id 
                ORDER BY id
            LOOP
                UPDATE user_vstep_part_answers
                SET part_id = v_part.id
                WHERE section_history_id = v_section_history.id
                  AND type = 'W'
                  AND id IN (
                      SELECT id FROM user_vstep_part_answers
                      WHERE section_history_id = v_section_history.id
                        AND type = 'W'
                      ORDER BY id
                      LIMIT 1 OFFSET (v_part_counter - 1)
                  );
                v_part_counter := v_part_counter + 1;
            END LOOP;
        END IF;
        
        RAISE NOTICE 'Migrated answers for section_history_id: %, skill: %', 
            v_section_history.id, v_section_history.skill;
    END LOOP;
    
    RAISE NOTICE 'Data migration completed successfully';
END $$;
