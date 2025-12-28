-- ================================================
-- Migration: V23__add_linebreaks_vstep_speaking.sql
-- Purpose: Add line breaks to VSTEP speaking section description
--          so each question appears on a separate line in frontend
-- ================================================

-- Part 1: Social Interaction
-- Original: "Let's talk about: Games and Sports. Which indoor games..."
-- Updated:  "Let's talk about: Games and Sports.\n- Which indoor games..."

UPDATE vstep_speaking_parts
SET description = 
    'Let''s talk about: Games and Sports.
    - Which indoor games do you play regularly?
    - Which indoor games are common in your hometown?
    - Do you take part in any outdoor sports regularly? (Which?).

    Now, let''s talk about: Keeping Fit.
    - How often do you do any exercise?
    - Do you prefer to exercise alone or in a class? Why?
    - What do you think is the best type of exercise? Why?'
WHERE part_number = '1' 
  AND name = 'Social Interaction'
  AND section_id IN (SELECT id FROM vstep_sections WHERE skill = 'S');
