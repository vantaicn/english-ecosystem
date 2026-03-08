ALTER TABLE flyer_speaking_parts
    ALTER COLUMN image_url TYPE VARCHAR(5000);


DO
$$
    DECLARE
        v_test_id INTEGER;
        v_sp_part5_id INTEGER;
        q_id INTEGER;
    BEGIN
        -- =========================================================================
        -- 1. TÌM BÀI TEST CẦN UPDATE
        -- =========================================================================
        SELECT id INTO v_test_id
        FROM tests
        WHERE name = 'Flyer sample test (imported)'
        LIMIT 1;

        -- Nếu không tìm thấy, dừng lại luôn để tránh lỗi
        IF v_test_id IS NULL THEN
            RAISE NOTICE 'Không tìm thấy bài test "Flyer sample test (imported)". Có thể đã được đổi tên từ trước.';
            RETURN;
        END IF;

        -- =========================================================================
        -- 2. CẬP NHẬT TÊN BÀI TEST
        -- =========================================================================
        UPDATE tests
        SET name = 'Flyers test 1'
        WHERE id = v_test_id;

        -- =========================================================================
        -- 3. CẬP NHẬT TOÀN BỘ ĐƯỜNG DẪN ẢNH (Thêm thư mục /test1/)
        -- =========================================================================

        -- 3.1. Bảng flyer_listening_parts
        UPDATE flyer_listening_parts
        SET image_url = REPLACE(image_url::text, 'uploads/images/flyer_tests/listening/p', 'uploads/images/flyer_tests/listening/test1/p')
        WHERE section_id IN (SELECT id FROM flyer_sections WHERE test_id = v_test_id AND skill = 'L')
          AND image_url IS NOT NULL;

        -- 3.2. Bảng flyer_reading_writing_parts (Bao gồm cả mảng JSON ở Part 7)
        UPDATE flyer_reading_writing_parts
        SET image_url = REPLACE(image_url::text, 'uploads/images/flyer_tests/rw/p', 'uploads/images/flyer_tests/rw/test1/p')
        WHERE section_id IN (SELECT id FROM flyer_sections WHERE test_id = v_test_id AND skill = 'RW')
          AND image_url IS NOT NULL;

        -- 3.3. Bảng flyer_speaking_parts (Bao gồm cả mảng JSON ở Part 2, 4)
        UPDATE flyer_speaking_parts
        SET image_url = REPLACE(image_url::text, 'uploads/images/flyer_tests/speaking/p', 'uploads/images/flyer_tests/speaking/test1/p')
        WHERE section_id IN (SELECT id FROM flyer_sections WHERE test_id = v_test_id AND skill = 'S')
          AND image_url IS NOT NULL;

        -- 3.4. Bảng flyer_questions (Quét qua cả 3 kỹ năng)
        UPDATE flyer_questions
        SET image_url = REPLACE(REPLACE(REPLACE(image_url::text,
                                                'uploads/images/flyer_tests/listening/p', 'uploads/images/flyer_tests/listening/test1/p'),
                                        'uploads/images/flyer_tests/rw/p', 'uploads/images/flyer_tests/rw/test1/p'),
                                'uploads/images/flyer_tests/speaking/p', 'uploads/images/flyer_tests/speaking/test1/p')
        WHERE part_id IN (
            SELECT id FROM flyer_listening_parts WHERE section_id IN (SELECT id FROM flyer_sections WHERE test_id = v_test_id)
            UNION
            SELECT id FROM flyer_reading_writing_parts WHERE section_id IN (SELECT id FROM flyer_sections WHERE test_id = v_test_id)
            UNION
            SELECT id FROM flyer_speaking_parts WHERE section_id IN (SELECT id FROM flyer_sections WHERE test_id = v_test_id)
        ) AND image_url IS NOT NULL;

        -- 3.5. Bảng flyer_part_answers (Quét qua cả 3 kỹ năng)
        UPDATE flyer_part_answers
        SET image_url = REPLACE(REPLACE(REPLACE(image_url::text,
                                                'uploads/images/flyer_tests/listening/p', 'uploads/images/flyer_tests/listening/test1/p'),
                                        'uploads/images/flyer_tests/rw/p', 'uploads/images/flyer_tests/rw/test1/p'),
                                'uploads/images/flyer_tests/speaking/p', 'uploads/images/flyer_tests/speaking/test1/p')
        WHERE part_id IN (
            SELECT id FROM flyer_listening_parts WHERE section_id IN (SELECT id FROM flyer_sections WHERE test_id = v_test_id)
            UNION
            SELECT id FROM flyer_reading_writing_parts WHERE section_id IN (SELECT id FROM flyer_sections WHERE test_id = v_test_id)
            UNION
            SELECT id FROM flyer_speaking_parts WHERE section_id IN (SELECT id FROM flyer_sections WHERE test_id = v_test_id)
        ) AND image_url IS NOT NULL;

        -- =========================================================================
        -- 4. TÁI CẤU TRÚC SPEAKING PART 5
        -- =========================================================================

        -- Lấy ID của Speaking Part 5 thuộc bài test này
        SELECT p.id INTO v_sp_part5_id
        FROM flyer_speaking_parts p
                 JOIN flyer_sections s ON p.section_id = s.id
        WHERE s.test_id = v_test_id AND s.skill = 'S' AND p.part_number = '5'
        LIMIT 1;

        IF v_sp_part5_id IS NOT NULL THEN
            -- 4.1. Sửa lại đoạn transcript (loại bỏ câu hỏi bị dính vào phần dẫn)
            UPDATE flyer_speaking_parts
            SET transcript = 'Now let’s talk about some different months of the year.'
            WHERE id = v_sp_part5_id;

            -- 4.2. Xóa sạch các câu trả lời/câu hỏi cũ thuộc Part 5 này (Ver 1 chỉ có 1 câu trả lời trôi nổi)
            DELETE FROM flyer_part_answers WHERE part_id = v_sp_part5_id;
            DELETE FROM flyer_questions WHERE part_id = v_sp_part5_id;

            -- 4.3. Chèn chuẩn cấu trúc mới: 4 câu hỏi + 4 câu trả lời

            -- Câu 1
            INSERT INTO flyer_questions (question_text, question_number, type, part_id)
            VALUES ('What’s the best month at school?', 1, 'S', v_sp_part5_id) RETURNING id INTO q_id;

            INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
            VALUES ('Oh, I think the best month is December. We have a Christmas party, and we sing songs. We also get holidays.', v_sp_part5_id, TRUE, 'S', q_id);

            -- Câu 2
            INSERT INTO flyer_questions (question_text, question_number, type, part_id)
            VALUES ('Which month is your birthday?', 2, 'S', v_sp_part5_id) RETURNING id INTO q_id;

            INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
            VALUES ('My birthday is in August. I usually have a big cake and invite my friends to my house.', v_sp_part5_id, TRUE, 'S', q_id);

            -- Câu 3
            INSERT INTO flyer_questions (question_text, question_number, type, part_id)
            VALUES ('What is the hottest month in your country?', 3, 'S', v_sp_part5_id) RETURNING id INTO q_id;

            INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
            VALUES ('I think it’s June. It’s very hot, so I often go swimming in the pool with my brother.', v_sp_part5_id, TRUE, 'S', q_id);

            -- Câu 4
            INSERT INTO flyer_questions (question_text, question_number, type, part_id)
            VALUES ('Tell me about what you like doing in the summer holidays.', 4, 'S', v_sp_part5_id) RETURNING id INTO q_id;

            INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
            VALUES ('In the summer holidays, I don’t go to school. I like going to the beach with my family, eating lots of ice cream, and playing outside all day.', v_sp_part5_id, TRUE, 'S', q_id);

        END IF;

        RAISE NOTICE 'Hoàn tất quá trình đồng bộ từ Ver 1 sang Ver 2!';
    END
$$;