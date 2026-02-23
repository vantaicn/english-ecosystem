-- ================================================================================= --
-- PHẦN 1: ĐỊNH NGHĨA CẤU TRÚC BẢNG (VỚI SỬA CHỮA)
-- Giả định các bảng users, tests, flyer_sections, flyer_questions đã tồn tại.
-- ================================================================================= --

-- Bảng các câu trả lời/lựa chọn cho câu hỏi Flyer
CREATE TABLE IF NOT EXISTS flyer_part_answers
(
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    image_url   VARCHAR(255),
    part_id     INTEGER NOT NULL,
    content     TEXT,
    is_correct  BOOLEAN,
    type        flyer_question_type_t,
    question_id INTEGER,
    CONSTRAINT fk_flyer_part_answers_questions FOREIGN KEY (question_id) REFERENCES flyer_questions (id)
);
COMMENT ON TABLE flyer_part_answers IS 'Lưu trữ các lựa chọn trả lời, thường là hình ảnh, cho các câu hỏi Flyer.';
COMMENT ON COLUMN flyer_part_answers.id IS 'ID định danh duy nhất.';
COMMENT ON COLUMN flyer_part_answers.image_url IS 'URL hình ảnh của một lựa chọn trả lời.';
COMMENT ON COLUMN flyer_part_answers.part_id IS 'ID của phần thi chứa lựa chọn này.';
COMMENT ON COLUMN flyer_part_answers.content IS 'Nội dung text của câu trả lời (ví dụ: "Richard" hoặc "stars").';
COMMENT ON COLUMN flyer_part_answers.is_correct IS 'Là đáp án đúng cho câu hỏi mà nó thuộc về.';
COMMENT ON COLUMN flyer_part_answers.type IS 'Loại câu hỏi (S, L, RW).';
COMMENT ON COLUMN flyer_part_answers.question_id IS 'ID của câu hỏi mà lựa chọn này thuộc về (có thể null nếu áp dụng cho cả phần).';

-- Lịch sử làm một bài thi VSTEP đầy đủ
CREATE TABLE IF NOT EXISTS full_flyer_test_histories
(
    id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    start_time TIMESTAMP,
    end_time   TIMESTAMP,
    score      NUMERIC,
    review     TEXT,
    status     test_status_t,
    user_id    INTEGER NOT NULL,
    test_id    INTEGER NOT NULL,
    CONSTRAINT fk_full_flyer_test_histories_users FOREIGN KEY (user_id) REFERENCES users (id),
    CONSTRAINT fk_full_flyer_test_histories_tests FOREIGN KEY (test_id) REFERENCES tests (id)
);
COMMENT ON TABLE full_flyer_test_histories IS 'Lưu lại lịch sử làm một bài thi FLYER đầy đủ của người dùng.';
COMMENT ON COLUMN full_flyer_test_histories.id IS 'ID định danh duy nhất cho mỗi lượt làm bài thi đầy đủ.';
COMMENT ON COLUMN full_flyer_test_histories.start_time IS 'Thời điểm bắt đầu.';
COMMENT ON COLUMN full_flyer_test_histories.end_time IS 'Thời điểm kết thúc.';
COMMENT ON COLUMN full_flyer_test_histories.score IS 'Tổng điểm của bài thi.';
COMMENT ON COLUMN full_flyer_test_histories.review IS 'Kết quả đạt được đánh giá chi tiết bởi AI.';
COMMENT ON COLUMN full_flyer_test_histories.status IS 'Trạng thái bài thi.';
COMMENT ON COLUMN full_flyer_test_histories.user_id IS 'ID của người làm bài.';
COMMENT ON COLUMN full_flyer_test_histories.test_id IS 'ID của đề thi đã làm.';

-- Lịch sử làm một phần thi Flyer
CREATE TABLE IF NOT EXISTS flyer_section_histories
(
    id                   INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    start_time           TIMESTAMP,
    end_time             TIMESTAMP,
    review               TEXT,
    score                NUMERIC,
    status               test_status_t,
    user_id              INTEGER NOT NULL,
    section_id           INTEGER NOT NULL,
    full_test_history_id INTEGER,
    CONSTRAINT fk_flyer_section_histories_users FOREIGN KEY (user_id) REFERENCES users (id),
    -- ĐÃ SỬA: Đổi tên constraint bị trùng lặp
    CONSTRAINT fk_flyer_section_histories_full_histories FOREIGN KEY (full_test_history_id) REFERENCES full_flyer_test_histories (id),
    CONSTRAINT fk_flyer_section_histories_sections FOREIGN KEY (section_id) REFERENCES flyer_sections (id)
);
COMMENT ON TABLE flyer_section_histories IS 'Lưu lại lịch sử làm các phần thi Flyer của người dùng.';
COMMENT ON COLUMN flyer_section_histories.id IS 'ID định danh duy nhất cho mỗi lượt làm bài.';
COMMENT ON COLUMN flyer_section_histories.start_time IS 'Thời điểm bắt đầu làm bài.';
COMMENT ON COLUMN flyer_section_histories.end_time IS 'Thời điểm nộp bài.';
COMMENT ON COLUMN flyer_section_histories.review IS 'Kết quả đạt được đánh giá chi tiết bởi AI.';
COMMENT ON COLUMN flyer_section_histories.score IS 'Điểm số đạt được.';
COMMENT ON COLUMN flyer_section_histories.status IS 'Trạng thái bài làm (ví dụ: COMPLETED).';
COMMENT ON COLUMN flyer_section_histories.user_id IS 'ID của người làm bài.';
COMMENT ON COLUMN flyer_section_histories.section_id IS 'ID của phần thi Flyer đã làm.';
-- ĐÃ THÊM COMMENT:
COMMENT ON COLUMN flyer_section_histories.full_test_history_id IS 'ID của lịch sử làm full test (nếu section này được làm trong khuôn khổ full test). NULL nếu luyện riêng.';


-- Câu trả lời của người dùng cho một phần thi Flyer
CREATE TABLE IF NOT EXISTS user_flyer_part_answers
(
    id              INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    answer          TEXT,
    score           NUMERIC(5, 2),
    review          TEXT,
    type            flyer_test_part_skill_t,
    section_history_id INTEGER NOT NULL,
    CONSTRAINT fk_user_answers_flyer_section_histories FOREIGN KEY (section_history_id) REFERENCES flyer_section_histories (id)
);
COMMENT ON TABLE user_flyer_part_answers IS 'Lưu các câu trả lời chi tiết của người dùng cho một lượt làm bài thi Flyer.';
COMMENT ON COLUMN user_flyer_part_answers.id IS 'ID định danh duy nhất cho mỗi câu trả lời.';
COMMENT ON COLUMN user_flyer_part_answers.answer IS 'Nội dung câu trả lời của người dùng.';
COMMENT ON COLUMN user_flyer_part_answers.score IS 'Kết quả đạt được với câu trả lời này(thang điểm 10).';
COMMENT ON COLUMN user_flyer_part_answers.review IS 'Kết quả đạt được đánh giá chi tiết bởi AI.';
COMMENT ON COLUMN user_flyer_part_answers.type IS 'Part này thuộc phần kỹ năng nào (S, L, RW).';
COMMENT ON COLUMN user_flyer_part_answers.section_history_id IS 'ID của lượt làm bài mà câu trả lời này thuộc về.';

-- ================================================================================= --
-- PHẦN 2: TẠO DỮ LIỆU LỊCH SỬ (ĐÃ CẬP NHẬT VÀ BỔ SUNG)
-- ================================================================================= --

DO
$$
    DECLARE
        -- ================================================================================= --
        -- BIẾN CHUNG (Dùng cho cả 2 user)
        -- ================================================================================= --
        v_test_id                   INTEGER;
        v_listening_section_id      INTEGER;
        v_rw_section_id             INTEGER;
        v_speaking_section_id       INTEGER;

        -- ================================================================================= --
        -- BIẾN CHO USER 1 (COMPLETED)
        -- ================================================================================= --
        u1_user_id                  INTEGER       := 1;
        u1_full_test_history_id     INTEGER;
        u1_listening_history_id     INTEGER;
        u1_rw_history_id            INTEGER;
        u1_speaking_history_id      INTEGER;
        u1_listening_score          NUMERIC(5, 2);
        u1_rw_score                 NUMERIC(5, 2);
        u1_speaking_score           NUMERIC(5, 2);
        u1_full_test_score          NUMERIC(5, 2);
        u1_full_test_review         TEXT;
        u1_listening_review         TEXT;
        u1_rw_review                TEXT;
        u1_speaking_review          TEXT;
        u1_l_p1_answer              TEXT;
        u1_l_p1_review              TEXT;
        u1_l_p2_answer              TEXT;
        u1_l_p2_review              TEXT;
        u1_l_p3_answer              TEXT;
        u1_l_p3_review              TEXT;
        u1_l_p4_answer              TEXT;
        u1_l_p4_review              TEXT;
        u1_l_p5_answer              TEXT;
        u1_l_p5_review              TEXT;
        u1_rw_p1_answer             TEXT;
        u1_rw_p1_review             TEXT;
        u1_rw_p2_answer             TEXT;
        u1_rw_p2_review             TEXT;
        u1_rw_p3_answer             TEXT;
        u1_rw_p3_review             TEXT;
        u1_rw_p4_answer             TEXT;
        u1_rw_p4_review             TEXT;
        u1_rw_p5_answer             TEXT;
        u1_rw_p5_review             TEXT;
        u1_rw_p6_answer             TEXT;
        u1_rw_p6_review             TEXT;
        u1_rw_p7_answer             TEXT;
        u1_rw_p7_review             TEXT;
        u1_s_p1_answer              TEXT;
        u1_s_p1_review              TEXT;
        u1_s_p2_answer              TEXT;
        u1_s_p2_review              TEXT;
        u1_s_p3_answer              TEXT;
        u1_s_p3_review              TEXT;
        u1_s_p4_answer              TEXT;
        u1_s_p4_review              TEXT;
        u1_s_p5_answer              TEXT;
        u1_s_p5_review              TEXT;

        -- ================================================================================= --
        -- BIẾN CHO USER 2 (IN_PROGRESS)
        -- ================================================================================= --
        u2_user_id                  INTEGER       := 2;
        u2_full_test_history_id     INTEGER;
        u2_listening_history_id     INTEGER;
        u2_rw_history_id            INTEGER;
        u2_listening_score          NUMERIC(5, 2) := 6.0;
        u2_listening_review         TEXT;
        u2_l_p1_answer              TEXT;
        u2_l_p1_review              TEXT;
        u2_l_p2_answer              TEXT;
        u2_l_p2_review              TEXT;
        u2_l_p3_answer              TEXT;
        u2_l_p3_review              TEXT;
        u2_l_p4_answer              TEXT;
        u2_l_p4_review              TEXT;
        u2_l_p5_answer              TEXT;
        u2_l_p5_review              TEXT;

        -- ================================================================================= --
        -- BIẾN CHO CÁC LƯỢT LUYỆN TẬP MỚI CỦA USER 1 (THEO YÊU CẦU MỚI)
        -- ================================================================================= --
        u1_full_test_history_id_2   INTEGER;
        u1_listening_history_id_2   INTEGER;
        u1_rw_history_id_2          INTEGER;
        u1_speaking_history_id_2    INTEGER;
        u1_full_test_history_id_3   INTEGER;
        u1_listening_history_id_3   INTEGER;
        u1_rw_history_id_3          INTEGER;
        u1_speaking_history_id_3    INTEGER;
        u1_rw_solo_history_id       INTEGER;
        u1_speaking_solo_history_id INTEGER;

    BEGIN
        -- ================================================================================= --
        -- BƯỚC 1: LẤY CÁC ID CẦN THIẾT TỪ DATABASE (Dùng chung)
        -- ================================================================================= --

        SELECT id
        INTO v_test_id
        FROM tests
        WHERE name = 'Flyer sample test (imported)'
        LIMIT 1;

        SELECT id
        INTO v_listening_section_id
        FROM flyer_sections
        WHERE test_id = v_test_id
          AND skill = 'L';

        SELECT id
        INTO v_rw_section_id
        FROM flyer_sections
        WHERE test_id = v_test_id
          AND skill = 'RW';

        SELECT id
        INTO v_speaking_section_id
        FROM flyer_sections
        WHERE test_id = v_test_id
          AND skill = 'S';

        IF v_test_id IS NULL OR v_listening_section_id IS NULL OR v_rw_section_id IS NULL OR
           v_speaking_section_id IS NULL THEN
            RAISE EXCEPTION 'Không tìm thấy Test hoặc Section ID. Hãy đảm bảo đã chạy script tạo đề thi "Flyer sample test (imported)" trước.';
        END IF;

        -- ################################################################################# --
        --
        -- KỊCH BẢN CHO USER 1 (COMPLETED)
        --
        -- ################################################################################# --

        -- ================================================================================= --
        -- BƯỚC 2 (U1): ĐỊNH NGHĨA KẾT QUẢ VÀ ĐIỂM SỐ
        -- ================================================================================= --

        -- 2.1. (U1) Listening (21/25 câu đúng -> 8.4/10)
        u1_listening_score := 8.40; -- (8.0 + 10.0 + 8.0 + 8.0 + 8.0) / 5
        u1_listening_review := 'Tổng quan (Điểm 8.4 - Tốt): Đạt 21/25 câu.
    **Điểm mạnh:** Part 2 (Điền từ) chính xác tuyệt đối. Kỹ năng nghe hiểu thông tin chi tiết (P1, P4) tốt.
    **Điểm yếu:** Sai 4 câu (P1.5, P3.5, P4.4, P5.5).
    - P1.5 (Harry): Nhầm lẫn, chọn tên gây nhiễu "Jane".
    - P3.5 (Gloves): Nhầm lẫn địa điểm (chọn A - airport thay vì D - factory).
    - P4.4 (Grandma''s job): Nghe nhầm công việc (chọn C - sell food thay vì A - explain).
    - P5.5 (Flag): Tô sai màu (chọn "red" thay vì "yellow").
    **Đề xuất:** Cần luyện tập cẩn thận hơn với các lựa chọn bẫy (distractors) và các chi tiết nhỏ (màu sắc, địa điểm) khi nghe.';

        -- 2.2. (U1) Reading & Writing (Score: 8.83)
        u1_rw_score := 8.83; -- (9.0 + 10.0 + 8.33 + 8.0 + 10.0 + 8.0 + 8.5) / 7
        u1_rw_review := 'Tổng quan (Điểm 8.83 - Rất Tốt):
    **Reading (Parts 1-6):** 8.84/10 (Đúng 38/43 câu). Kỹ năng đọc hiểu rất tốt. Nắm vững P2 (Hội thoại) và P5 (Đọc hiểu) tuyệt đối.
    **Writing (Part 7):** 8.5/10 (Tốt). Cốt truyện logic, bám sát 3 tranh, ngữ pháp cơ bản tốt.
    **Điểm yếu (Reading):** Sai 5 câu (P1.9, P3.6, P4.3, P4.9, P6.5). Các lỗi sai chủ yếu là từ vựng (P1.9 "sugar" -> "salt"), chọn tiêu đề (P3.6), và giới từ/liên từ (P4.3 "until" -> "for", P6.5 "because" -> "and").
    **Điểm yếu (Writing):** Câu chuyện hơi đơn giản, sử dụng câu đơn nhiều, thiếu từ vựng mô tả (tính từ) và các câu phức.
    **Đề xuất:** Mở rộng vốn từ vựng (P7) và ôn lại các liên từ/giới từ (P4, P6).';

        -- 2.3. (U1) Speaking (Score: 8.6)
        u1_speaking_score := 8.60; -- (9.0 + 8.5 + 8.5 + 9.0 + 8.0) / 5
        u1_speaking_review := 'Tổng quan (Điểm 8.6 - Tốt): Tự tin, phát âm rõ ràng, phản xạ nhanh.
    **Điểm mạnh:** Part 1 (Giới thiệu) và Part 4 (Kể chuyện) rất tốt, logic, trôi chảy. Part 2 (Tìm điểm khác biệt) tìm được 5/6 điểm, mô tả chính xác.
    **Điểm yếu:** Part 3 (Hỏi) có lỗi ngữ pháp nhỏ (What food she like? / What time it open?). Part 5 (Mở rộng) trả lời đúng nhưng hơi ngắn, chưa phát triển ý.
    **Đề xuất:** Luyện tập thêm cấu trúc câu hỏi (P3) và cố gắng mở rộng câu trả lời P5 thêm 1-2 ý (ví dụ: bơi ở đâu, với ai).';

        -- 2.4. (U1) Full Test
        u1_full_test_score :=
                (u1_listening_score + u1_rw_score + u1_speaking_score) / 3; -- (8.4 + 8.83 + 8.6) / 3 = 8.61
        u1_full_test_review := 'Kết quả tổng thể: Rất Tốt (Điểm 8.61).

    **Phân tích chi tiết:**
    - **Reading & Writing (8.83) & Speaking (8.6):** Đây là hai kỹ năng nổi bật nhất. Khả năng đọc hiểu và sản sinh ngôn ngữ (nói, viết) rất tốt.
    - **Listening (8.4):** Kỹ năng Nghe tốt, tuy nhiên đây là kỹ năng có điểm số thấp nhất.

    **Điểm yếu chung:**
    Các lỗi sai nhỏ chủ yếu tập trung ở kỹ năng Nghe, đặc biệt là các câu hỏi bẫy (distractors) và nghe chi tiết (màu sắc, địa điểm). Các lỗi ngữ pháp nhỏ xuất hiện ở phần Nói (đặt câu hỏi) và Viết (chọn liên từ).

    **Đề xuất:**
    Để tối ưu hóa điểm số, bạn nên tập trung luyện nghe cẩn thận hơn để tránh bẫy và ôn tập các liên từ, giới từ nâng cao.';

        -- ================================================================================= --
        -- BƯỚC 3 (U1): INSERT FULL TEST HISTORY
        -- ================================================================================= --

        INSERT INTO full_flyer_test_histories (start_time, end_time, score, status, user_id, test_id, review)
        VALUES (NOW() - INTERVAL '2 hours',
                NOW() - INTERVAL '30 minutes',
                u1_full_test_score,
                'COMPLETED',
                u1_user_id,
                v_test_id,
                u1_full_test_review)
        RETURNING id INTO u1_full_test_history_id;

        -- ================================================================================= --
-- BƯỚC 4 (U1): INSERT SECTION HISTORIES (ĐÃ CẬP NHẬT)
-- ================================================================================= --

        INSERT INTO flyer_section_histories (start_time, end_time, score, status, user_id, section_id, review,
                                             full_test_history_id)
        VALUES (NOW() - INTERVAL '2 hours',
                NOW() - INTERVAL '1 hour 40 minutes',
                u1_listening_score,
                'COMPLETED',
                u1_user_id,
                v_listening_section_id,
                u1_listening_review,
                u1_full_test_history_id) -- ĐÃ THÊM
        RETURNING id INTO u1_listening_history_id;

        INSERT INTO flyer_section_histories (start_time, end_time, score, status, user_id, section_id, review,
                                             full_test_history_id)
        VALUES (NOW() - INTERVAL '1 hour 35 minutes',
                NOW() - INTERVAL '55 minutes',
                u1_rw_score,
                'COMPLETED',
                u1_user_id,
                v_rw_section_id,
                u1_rw_review,
                u1_full_test_history_id) -- ĐÃ THÊM
        RETURNING id INTO u1_rw_history_id;

        INSERT INTO flyer_section_histories (start_time, end_time, score, status, user_id, section_id, review,
                                             full_test_history_id)
        VALUES (NOW() - INTERVAL '50 minutes',
                NOW() - INTERVAL '30 minutes',
                u1_speaking_score,
                'COMPLETED',
                u1_user_id,
                v_speaking_section_id,
                u1_speaking_review,
                u1_full_test_history_id) -- ĐÃ THÊM
        RETURNING id INTO u1_speaking_history_id;


        -- ================================================================================= --
-- BƯỚC 5 (U1): INSERT USER ANSWERS & PART REVIEWS
-- ================================================================================= --

-- 5.1. (U1) Listening
        u1_l_p1_answer := '{"1": "Richard", "2": "Sally", "3": "David", "4": "Sarah", "5": "Jane"}';
        u1_l_p1_review := 'Part 1: Tốt (4/5 câu). Sai câu 5 (Harry), chọn nhầm tên gây nhiễu "Jane".';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u1_l_p1_answer, 8.0, u1_l_p1_review, 'L', u1_listening_history_id);

        u1_l_p2_answer := '{"1": "stars", "2": "moon", "3": "torch", "4": "DVDs", "5": "Bailey"}';
        u1_l_p2_review := 'Part 2: Xuất sắc (5/5 câu). Nghe điền từ chính xác tuyệt đối.';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u1_l_p2_answer, 10.0, u1_l_p2_review, 'L', u1_listening_history_id);

        u1_l_p3_answer := '{"1": "B", "2": "G", "3": "H", "4": "F", "5": "A"}';
        u1_l_p3_review := 'Part 3: Tốt (4/5 câu). Sai câu 5 (Gloves), chọn nhầm A (airport) thay vì D (factory).';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u1_l_p3_answer, 8.0, u1_l_p3_review, 'L', u1_listening_history_id);

        u1_l_p4_answer := '{"1": "C", "2": "B", "3": "B", "4": "C", "5": "C"}';
        u1_l_p4_review := 'Part 4: Tốt (4/5 câu). Sai câu 4 (Job), chọn nhầm C (sell food) thay vì A (explain).';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u1_l_p4_answer, 8.0, u1_l_p4_review, 'L', u1_listening_history_id);

        u1_l_p5_answer := '{"1": "blue", "2": "SUNNY", "3": "orange", "4": "STAR", "5": "red"}';
        u1_l_p5_review := 'Part 5: Tốt (4/5 câu). Sai câu 5 (Flag), tô nhầm "red" thay vì "yellow".';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u1_l_p5_answer, 8.0, u1_l_p5_review, 'L', u1_listening_history_id);

-- 5.2. (U1) Reading & Writing
        u1_rw_p1_answer :=
                '{"1": "jam", "2": "baseball", "3": "postcards", "4": "a journalist", "5": "stamps", "6": "a pilot", "7": "magazines", "8": "hockey", "9": "salt", "10": "golf"}';
        u1_rw_p1_review := 'Part 1 (Vocab): Tốt (9/10 câu). Sai câu 9, nhầm "sugar" (đáp án) thành "salt".';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u1_rw_p1_answer, 9.0, u1_rw_p1_review, 'RW', u1_rw_history_id);

        u1_rw_p2_answer := '{"1": "G", "2": "H", "3": "A", "4": "C", "5": "F"}';
        u1_rw_p2_review := 'Part 2 (Dialogue): Xuất sắc (5/5 câu). Hiểu hội thoại rất tốt.';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u1_rw_p2_answer, 10.0, u1_rw_p2_review, 'RW', u1_rw_history_id);

        u1_rw_p3_answer :=
                '{"1": "storm", "2": "restaurant", "3": "ready", "4": "fridge", "5": "cut", "6": "Lunch on a boat"}';
        u1_rw_p3_review :=
                'Part 3 (Story Cloze): Tốt (5/6 câu). Điền từ đúng, nhưng chọn sai tên truyện (đáp án "The new cooks").';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u1_rw_p3_answer, 8.33, u1_rw_p3_review, 'RW', u1_rw_history_id);

        u1_rw_p4_answer :=
                '{"1": "Each", "2": "begins", "3": "for", "4": "lose", "5": "when", "6": "in", "7": "short", "8": "again", "9": "both", "10": "of"}';
        u1_rw_p4_review :=
                'Part 4 (MCQ Cloze): Khá (8/10 câu). Sai 2 câu ngữ pháp: câu 3 (dùng "for" thay vì "until") và câu 9 (dùng "both" thay vì "same").';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u1_rw_p4_answer, 8.0, u1_rw_p4_review, 'RW', u1_rw_history_id);

        u1_rw_p5_answer :=
                '{"1": "bus", "2": "the sea", "3": "some juice", "4": "different parts", "5": "a race", "6": "hurt his leg", "7": "big brown horse"}';
        u1_rw_p5_review := 'Part 5 (Reading Comp): Xuất sắc (7/7 câu). Kỹ năng đọc quét (scan) thông tin rất tốt.';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u1_rw_p5_answer, 10.0, u1_rw_p5_review, 'RW', u1_rw_history_id);

        u1_rw_p6_answer := '{"1": "to", "2": "lesson", "3": "than", "4": "took", "5": "and"}';
        u1_rw_p6_review :=
                'Part 6 (Open Cloze): Tốt (4/5 câu). Sai câu 5, dùng liên từ "and" thay vì "because" (chỉ lý do).';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u1_rw_p6_answer, 8.0, u1_rw_p6_review, 'RW', u1_rw_history_id);

        u1_rw_p7_answer :=
                'The astronaut flew to space. He saw an alien. The alien was friendly. They ate food at the alien''s house. The astronaut was happy and went home.';
        u1_rw_p7_review := 'Part 7 (Writing): Tốt (8.5/10).
    - Task Fulfillment: Bám sát 3 bức tranh, cốt truyện logic.
    - Grammar & Vocab: Ngữ pháp (thì quá khứ) chính xác, nhưng vốn từ vựng còn đơn giản, dùng nhiều câu đơn.
    - Đề xuất: Cần dùng thêm tính từ và câu phức (e.g., "The astronaut met a friendly alien, *who* invited him...").';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u1_rw_p7_answer, 8.5, u1_rw_p7_review, 'RW', u1_rw_history_id);

-- 5.3. (U1) Speaking
        u1_s_p1_answer := '{"1": "My name is Hieu.", "2": "I am 11 years old."}';
        u1_s_p1_review := 'Part 1 (Intro): Rất tốt (9.0/10). Trả lời rõ ràng, tự tin.';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u1_s_p1_answer, 9.0, u1_s_p1_review, 'S', u1_speaking_history_id);

        u1_s_p2_answer :=
                '{"diff1": "In my picture, the man has fruit, not juice.", "diff2": "In my picture, the clock is 10 o''clock.", "diff3": "...", "diff4": "The woman has scissors.", "diff5": "The box has toys."}';
        u1_s_p2_review :=
                'Part 2 (Differences): Tốt (8.5/10). Tìm được 5/6 điểm khác biệt, mô tả chính xác. Bỏ lỡ 1 chi tiết (áo của weatherman).';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u1_s_p2_answer, 8.5, u1_s_p2_review, 'S', u1_speaking_history_id);

        u1_s_p3_answer :=
                '{"q1": "What is name of Helen''s restaurant?", "q2": "What food she like?", "q3": "Where is it?", "q4": "What time it open?", "q5": "Is it cheap or expensive?"}';
        u1_s_p3_review :=
                'Part 3 (Info Exchange): Tốt (8.5/10). Hoàn thành nhiệm vụ hỏi 5 thông tin. Có lỗi ngữ pháp nhỏ ("What food she like?" -> "does she like"; "What time it open?" -> "does it open").';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u1_s_p3_answer, 8.5, u1_s_p3_review, 'S', u1_speaking_history_id);

        u1_s_p4_answer :=
                'Anna sees a cat in the tree. The teacher goes outside. She climbs the tree to get the cat. She is very brave. The teacher gives the cat to the children. They are happy.';
        u1_s_p4_review :=
                'Part 4 (Story): Rất tốt (9.0/10). Kể chuyện logic, trôi chảy, bám sát tranh, sử dụng thì quá khứ (dù transcript mẫu là hiện tại) và hiện tại đơn hợp lý.';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u1_s_p4_answer, 9.0, u1_s_p4_review, 'S', u1_speaking_history_id);

        u1_s_p5_answer := 'My favorite month is June. Because it is summer. I can go swimming.';
        u1_s_p5_review :=
                'Part 5 (Open Qs): Tốt (8.0/10). Trả lời đúng câu hỏi, có giải thích. Tuy nhiên câu trả lời hơi ngắn, có thể mở rộng thêm (e.g., "I can go swimming *with my family at the beach*.").';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u1_s_p5_answer, 8.0, u1_s_p5_review, 'S', u1_speaking_history_id);


        -- ################################################################################# --
--
-- KỊCH BẢN CHO USER 2 (IN_PROGRESS)
--
-- ################################################################################# --

-- ================================================================================= --
-- BƯỚC 2 (U2): ĐỊNH NGHĨA KẾT QUẢ
-- ================================================================================= --

-- 2.1. (U2) Listening (15/25 câu đúng -> 6.0/10)
        u2_listening_review := 'Tổng quan (Điểm 6.0 - Trung bình): Đạt 15/25 câu. Kỹ năng nghe ở mức trung bình, còn nhiều lỗi.
    **Điểm yếu:** Sai 10 câu, rải đều ở tất cả các phần. Các lỗi sai chủ yếu do: (1) Nghe sót thông tin chi tiết (P2), (2) Nhầm lẫn giữa các lựa chọn (P1, P3), (3) Nghe nhầm màu sắc/hướng dẫn (P5).
    **Đề xuất:** Cần luyện nghe chép chính tả (P2, P5) và tập trung hơn vào các từ khóa để phân biệt các lựa chọn (P1, P3, P4).';

        -- ================================================================================= --
        -- BƯỚC 3 (U2): INSERT FULL TEST HISTORY (IN_PROGRESS)
        -- ================================================================================= --

        INSERT INTO full_flyer_test_histories (start_time, end_time, score, status, user_id, test_id, review)
        VALUES (NOW() - INTERVAL '1 hour',
                NULL,
                NULL,
                'IN_PROGRESS',
                u2_user_id,
                v_test_id,
                NULL)
        RETURNING id INTO u2_full_test_history_id;

        -- ================================================================================= --
-- BƯỚC 4 (U2): INSERT SECTION HISTORIES (1 COMPLETED, 1 IN_PROGRESS) (ĐÃ CẬP NHẬT)
-- ================================================================================= --

        INSERT INTO flyer_section_histories (start_time, end_time, score, status, user_id, section_id, review,
                                             full_test_history_id)
        VALUES (NOW() - INTERVAL '1 hour',
                NOW() - INTERVAL '40 minutes',
                u2_listening_score,
                'COMPLETED',
                u2_user_id,
                v_listening_section_id,
                u2_listening_review,
                u2_full_test_history_id) -- ĐÃ THÊM
        RETURNING id INTO u2_listening_history_id;

        INSERT INTO flyer_section_histories (start_time, end_time, score, status, user_id, section_id, review,
                                             full_test_history_id)
        VALUES (NOW() - INTERVAL '35 minutes',
                NULL,
                NULL,
                'IN_PROGRESS',
                u2_user_id,
                v_rw_section_id,
                NULL,
                u2_full_test_history_id) -- ĐÃ THÊM
        RETURNING id INTO u2_rw_history_id;

        -- ================================================================================= --
-- BƯỚC 5 (U2): INSERT USER ANSWERS (Chỉ cho phần Listening)
-- ================================================================================= --

        u2_l_p1_answer := '{"1": "David", "2": "Sally", "3": "David", "4": "Sarah", "5": "Jane"}';
        u2_l_p1_review :=
                'Part 1: Trung bình (3/5 câu). Sai 2 câu (Q1, Q5). Nhầm lẫn giữa các nhân vật (chọn "David" cho Q1, "Jane" cho Q5).';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u2_l_p1_answer, 6.0, u2_l_p1_review, 'L', u2_listening_history_id);

        u2_l_p2_answer := '{"1": "stars", "2": "moon", "3": "pen", "4": "DVDs", "5": "Bay"}';
        u2_l_p2_review :=
                'Part 2: Trung bình (3/5 câu). Sai 2 câu (Q3, Q5). Nghe nhầm từ (Q3 "torch" -> "pen") và sai chính tả tên riêng (Q5 "Bailey" -> "Bay").';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u2_l_p2_answer, 6.0, u2_l_p2_review, 'L', u2_listening_history_id);

        u2_l_p3_answer := '{"1": "C", "2": "G", "3": "A", "4": "F", "5": "D"}';
        u2_l_p3_review := 'Part 3: Trung bình (3/5 câu). Sai 2 câu (Q1, Q3). Nhầm lẫn địa điểm (chọn C và A).';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u2_l_p3_answer, 6.0, u2_l_p3_review, 'L', u2_listening_history_id);

        u2_l_p4_answer := '{"1": "C", "2": "A", "3": "B", "4": "B", "5": "C"}';
        u2_l_p4_review :=
                'Part 4: Trung bình (3/5 câu). Sai 2 câu (Q2, Q4). Chưa nghe hiểu rõ ý chính (Q2) và chi tiết công việc (Q4).';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u2_l_p4_answer, 6.0, u2_l_p4_review, 'L', u2_listening_history_id);

        u2_l_p5_answer := '{"1": "green", "2": "SUNNY", "3": "orange", "4": "STAR", "5": "red"}';
        u2_l_p5_review :=
                'Part 5: Trung bình (3/5 câu). Sai 2/5 yêu cầu (Q1, Q5). Viết đúng 2 từ nhưng tô sai màu (chọn "green", "red").';
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES (u2_l_p5_answer, 6.0, u2_l_p5_review, 'L', u2_listening_history_id);


        -- ################################################################################# --
--
-- KỊCH BẢN MỚI: THÊM LỊCH SỬ LUYỆN TẬP CHO USER 1 (THEO YÊU CẦU MỚI)
--
-- ################################################################################# --

-- ================================================================================= --
-- KỊCH BẢN MỚI 1: LÀM FULL TEST LẦN 2 (1 ngày trước, User 1)
-- ================================================================================= --

        INSERT INTO full_flyer_test_histories (start_time, end_time, score, status, user_id, test_id, review)
        VALUES (NOW() - INTERVAL '1 day' - INTERVAL '2 hours',
                NOW() - INTERVAL '1 day' - INTERVAL '30 minutes',
                7.50,
                'COMPLETED',
                u1_user_id,
                v_test_id,
                'Kết quả tổng thể: Khá (Điểm 7.50). Kỹ năng RW tốt, Listening và Speaking cần cải thiện thêm.')
        RETURNING id INTO u1_full_test_history_id_2;

-- Section Histories cho Full Test 2
        INSERT INTO flyer_section_histories (start_time, end_time, score, status, user_id, section_id, review,
                                             full_test_history_id)
        VALUES (NOW() - INTERVAL '1 day' - INTERVAL '2 hours',
                NOW() - INTERVAL '1 day' - INTERVAL '1 hour 40 minutes',
                7.0,
                'COMPLETED',
                u1_user_id,
                v_listening_section_id,
                'Listening (7.0): Nghe ở mức khá, sai 8 câu.',
                u1_full_test_history_id_2)
        RETURNING id INTO u1_listening_history_id_2;

        INSERT INTO flyer_section_histories (start_time, end_time, score, status, user_id, section_id, review,
                                             full_test_history_id)
        VALUES (NOW() - INTERVAL '1 day' - INTERVAL '1 hour 35 minutes',
                NOW() - INTERVAL '1 day' - INTERVAL '55 minutes',
                8.0,
                'COMPLETED',
                u1_user_id,
                v_rw_section_id,
                'R&W (8.0): Đọc hiểu tốt, viết còn sai ngữ pháp.',
                u1_full_test_history_id_2)
        RETURNING id INTO u1_rw_history_id_2;

        INSERT INTO flyer_section_histories (start_time, end_time, score, status, user_id, section_id, review,
                                             full_test_history_id)
        VALUES (NOW() - INTERVAL '1 day' - INTERVAL '50 minutes',
                NOW() - INTERVAL '1 day' - INTERVAL '30 minutes',
                7.5,
                'COMPLETED',
                u1_user_id,
                v_speaking_section_id,
                'Speaking (7.5): Nói khá trôi chảy nhưng còn vấp.',
                u1_full_test_history_id_2)
        RETURNING id INTO u1_speaking_history_id_2;

-- Part Answers mẫu cho Full Test 2 (chỉ 1-2 part cho minh họa)
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES ('{"1": "Richard", "2": "Sally", "3": "David", "4": "Jane", "5": "Paul"}', 6.0,
                'Part 1: Sai 2 câu (4, 5)', 'L', u1_listening_history_id_2);
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES ('{"1": "jam", "2": "baseball", "3": "postcards", "4": "a journalist", "5": "stamps", "6": "a pilot", "7": "magazines", "8": "hockey", "9": "sugar", "10": "golf"}',
                10.0, 'Part 1 (Vocab): Xuất sắc', 'RW', u1_rw_history_id_2);


        -- ================================================================================= --
-- KỊCH BẢN MỚI 2: LÀM FULL TEST LẦN 3 (3 ngày trước, User 1)
-- ================================================================================= --

        INSERT INTO full_flyer_test_histories (start_time, end_time, score, status, user_id, test_id, review)
        VALUES (NOW() - INTERVAL '3 day' - INTERVAL '2 hours',
                NOW() - INTERVAL '3 day' - INTERVAL '30 minutes',
                6.20,
                'COMPLETED',
                u1_user_id,
                v_test_id,
                'Kết quả tổng thể: Trung bình (Điểm 6.20). Cần ôn tập lại toàn bộ kỹ năng.')
        RETURNING id INTO u1_full_test_history_id_3;

-- Section Histories cho Full Test 3
        INSERT INTO flyer_section_histories (start_time, end_time, score, status, user_id, section_id, review,
                                             full_test_history_id)
        VALUES (NOW() - INTERVAL '3 day' - INTERVAL '2 hours',
                NOW() - INTERVAL '3D' - INTERVAL '1 hour 40 minutes',
                6.0,
                'COMPLETED',
                u1_user_id,
                v_listening_section_id,
                'Listening (6.0): Trung bình, sai 10 câu.',
                u1_full_test_history_id_3);

        INSERT INTO flyer_section_histories (start_time, end_time, score, status, user_id, section_id, review,
                                             full_test_history_id)
        VALUES (NOW() - INTERVAL '3 day' - INTERVAL '1 hour 35 minutes',
                NOW() - INTERVAL '3 day' - INTERVAL '55 minutes',
                6.5,
                'COMPLETED',
                u1_user_id,
                v_rw_section_id,
                'R&W (6.5): Đọc hiểu tạm, viết yếu.',
                u1_full_test_history_id_3);

        INSERT INTO flyer_section_histories (start_time, end_time, score, status, user_id, section_id, review,
                                             full_test_history_id)
        VALUES (NOW() - INTERVAL '3 day' - INTERVAL '50 minutes',
                NOW() - INTERVAL '3 day' - INTERVAL '30 minutes',
                6.1,
                'COMPLETED',
                u1_user_id,
                v_speaking_section_id,
                'Speaking (6.1): Ngập ngừng, phát âm sai nhiều.',
                u1_full_test_history_id_3);

        -- ================================================================================= --
-- KỊCH BẢN MỚI 3: LUYỆN RIÊNG SECTION READING (5 giờ trước, User 1)
-- ================================================================================= --

        INSERT INTO flyer_section_histories (start_time, end_time, score, status, user_id, section_id, review,
                                             full_test_history_id)
        VALUES (NOW() - INTERVAL '5 hours',
                NOW() - INTERVAL '4 hours',
                9.0,
                'COMPLETED',
                u1_user_id,
                v_rw_section_id,
                'R&W (9.0): Luyện tập riêng. Kết quả rất tốt.',
                NULL) -- full_test_history_id là NULL
        RETURNING id INTO u1_rw_solo_history_id;

-- Part Answer mẫu cho Luyện riêng Reading
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES ('{"1": "jam", "2": "baseball", "3": "postcards", "4": "a journalist", "5": "stamps", "6": "a pilot", "7": "magazines", "8": "hockey", "9": "sugar", "10": "golf"}',
                10.0, 'Part 1 (Vocab): Xuất sắc', 'RW', u1_rw_solo_history_id);
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES ('{"1": "G", "2": "H", "3": "A", "4": "C", "5": "F"}', 10.0, 'Part 2 (Dialogue): Xuất sắc', 'RW',
                u1_rw_solo_history_id);
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES ('The astronaut... (câu chuyện tốt)', 8.5, 'Part 7 (Writing): Tốt', 'RW', u1_rw_solo_history_id);

        -- ================================================================================= --
-- KỊCH BẢN MỚI 4: LUYỆN RIÊNG SECTION SPEAKING (2 giờ trước, User 1)
-- ================================================================================= --

        INSERT INTO flyer_section_histories (start_time, end_time, score, status, user_id, section_id, review,
                                             full_test_history_id)
        VALUES (NOW() - INTERVAL '2 hours 15 minutes',
                NOW() - INTERVAL '2 hours',
                8.0,
                'COMPLETED',
                u1_user_id,
                v_speaking_section_id,
                'Speaking (8.0): Luyện tập riêng. Tự tin, trôi chảy.',
                NULL) -- full_test_history_id là NULL
        RETURNING id INTO u1_speaking_solo_history_id;

-- Part Answer mẫu cho Luyện riêng Speaking
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES ('{"1": "My name is Hieu.", "2": "I am 11 years old."}', 9.0, 'Part 1 (Intro): Rất tốt', 'S',
                u1_speaking_solo_history_id);
        INSERT INTO user_flyer_part_answers (answer, score, review, type, section_history_id)
        VALUES ('In my picture, the man has fruit... (tìm 4/6 điểm)', 7.0, 'Part 2 (Differences): Khá', 'S',
                u1_speaking_solo_history_id);

    END
$$;