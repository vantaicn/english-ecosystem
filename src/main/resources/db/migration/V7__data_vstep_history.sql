DO
$$
    DECLARE
        -- ================================================================================= --
        -- KHAI BÁO BIẾN CHO NỘI DUNG (REVIEW & ANSWER)
        -- ================================================================================= --

        -- Full Test & Section Reviews
        v_full_test_review            TEXT;
        v_speaking_section_review     TEXT;
        v_listening_section_review    TEXT;
        v_reading_section_review      TEXT;
        v_writing_section_review      TEXT;

        -- Listening Answers & Reviews
        v_listening_part1_json        TEXT;
        v_listening_review_p1         TEXT;
        v_listening_part2_json        TEXT;
        v_listening_review_p2         TEXT;
        v_listening_part3_json        TEXT;
        v_listening_review_p3         TEXT;

        -- Reading Answers & Reviews
        v_reading_passage1_json       TEXT;
        v_reading_review_p1           TEXT;
        v_reading_passage2_json       TEXT;
        v_reading_review_p2           TEXT;
        v_reading_passage3_json       TEXT;
        v_reading_review_p3           TEXT;
        v_reading_passage4_json       TEXT;
        v_reading_review_p4           TEXT;

        -- Writing Answers & Reviews
        v_writing_answers_part1_json  TEXT;
        v_writing_review_task1        TEXT;
        v_writing_answers_part2_json  TEXT;
        v_writing_review_task2        TEXT;

        -- Speaking Answers & Reviews
        v_speaking_answers_part1_json TEXT;
        v_speaking_review_part1       TEXT;
        v_speaking_answers_part2_json TEXT;
        v_speaking_review_part2       TEXT;
        v_speaking_answers_part3_json TEXT;
        v_speaking_review_part3       TEXT;

        -- ================================================================================= --
        -- CÁC BIẾN GIẢ LẬP (Assume đã biết)
        -- ================================================================================= --
        v_user_id                     INTEGER := 1;
        v_test_id                     INTEGER := 1; -- Giả sử 'VSTEP Sample Test 01' có ID = 1
        v_speaking_section_id         INTEGER := 1; -- Giả sử section Speaking của Test 1 có ID = 1
        v_listening_section_id        INTEGER := 2; -- Giả sử section Listening của Test 1 có ID = 2
        v_reading_section_id          INTEGER := 3; -- Giả sử section Reading của Test 1 có ID = 3
        v_writing_section_id          INTEGER := 4; -- Giả sử section Writing của Test 1 có ID = 4

    BEGIN
        -- ================================================================================= --
        -- SECTION 1: INSERT FULL TEST HISTORY (ID sẽ là 1)
        -- ================================================================================= --

        v_full_test_review := 'Kết quả tổng thể: Xuất sắc (Điểm 8.85 - Trình độ C1).

    **Phân tích chi tiết:**
    - **Writing (9.25) & Speaking (8.83):** Đây là hai kỹ năng nổi bật nhất. Bạn thể hiện khả năng sản sinh ngôn ngữ (productive skills) ở mức độ rất cao. Từ vựng C1 được sử dụng chính xác, lập luận logic, cấu trúc chặt chẽ.
    - **Reading (8.75):** Kỹ năng Đọc rất tốt. Bạn nắm bắt ý chính và chi tiết của 3/4 bài đọc gần như tuyệt đối (9/10).
    - **Listening (8.58):** Kỹ năng Nghe tốt, tuy nhiên đây là kỹ năng có điểm số thấp nhất.

    **Điểm yếu chung:**
    Các lỗi sai nhỏ chủ yếu tập trung ở hai kỹ năng tiếp nhận (receptive skills). Cụ thể là các câu hỏi Nghe và Đọc đòi hỏi suy luận (inference), hiểu thái độ, hoặc từ vựng khó, thay vì các câu hỏi tìm thông tin trực tiếp.

    **Đề xuất:**
    Để tối ưu hóa điểm số, bạn nên tập trung luyện tập các dạng câu hỏi suy luận (inference) trong bài Nghe và trau dồi thêm vốn từ vựng học thuật C1/C2 cho bài Đọc.';

        INSERT INTO full_vstep_test_histories (start_time, end_time, score, status, user_id, test_id, review)
        VALUES (NOW() - INTERVAL '4 hours', -- Bắt đầu thi
                NOW() - INTERVAL '50 minutes', -- Kết thúc phần thi cuối
                8.85, -- Điểm trung bình 4 kỹ năng
                'COMPLETED',
                v_user_id,
                v_test_id,
                v_full_test_review);

        -- ================================================================================= --
-- SECTION 2: INSERT SECTION HISTORIES (ID sẽ là 1, 2, 3, 4)
-- ================================================================================= --

-- Speaking Section History (ID = 1)
        v_speaking_section_review := 'Tổng quan (Điểm 8.83 - C1): Phần thi Nói rất ấn tượng.

    **Điểm mạnh:**
    - **Part 1 & 2 (8.5):** Trả lời tự nhiên, luôn mở rộng ý và cung cấp lý do. Lập luận (Part 2) logic, dễ theo dõi.
    - **Part 3 (9.5):** Xuất sắc. Khả năng phát triển chủ đề có chiều sâu, sử dụng từ vựng C1 (critical thinking, perseverance, shaped my career path) rất chính xác và hiệu quả.

    **Điểm yếu (Dựa trên nội dung):**
    - Không có điểm yếu rõ rệt về nội dung, từ vựng hay ngữ pháp.

    **Đề xuất:**
    Điểm số thực tế sẽ phụ thuộc vào Phát âm và Độ trôi chảy. Nếu bạn duy trì được sự trôi chảy và phát âm rõ ràng, đây là phần thi đạt điểm rất cao.';

        INSERT INTO vstep_section_histories (start_time, end_time, score, status, user_id, section_id, review)
        VALUES (NOW() - INTERVAL '4 hours', -- Thi đầu tiên
                NOW() - INTERVAL '3 hours 45 minutes',
                8.83, -- (8.5 + 8.5 + 9.5) / 3
                'COMPLETED',
                v_user_id,
                v_speaking_section_id,
                v_speaking_section_review);

-- Listening Section History (ID = 2)
        v_listening_section_review := 'Tổng quan (Điểm 8.58 - B2/C1): Kỹ năng Nghe tốt, đạt 30/35 câu.

    **Điểm mạnh:**
    - **Part 1 (8.75):** Nắm bắt thông tin chi tiết (thời gian, địa điểm) trong các hội thoại ngắn rất tốt.
    - **Part 3 (8.67):** Khả năng theo dõi các bài giảng (monologues) dài và nắm bắt ý chính tốt.

    **Điểm yếu:**
    - Tổng cộng 5 lỗi sai (Q5, Q10, Q18, Q25, Q30).
    - Các lỗi sai tập trung vào việc nghe hiểu lý do chi tiết (Q18, Q25) và suy luận thái độ của người nói (Q10). Đây là những dạng câu hỏi bẫy phổ biến.

    **Đề xuất:**
    Cần luyện tập thêm các dạng câu hỏi suy luận (inference) và chú ý đến các từ/cụm từ đồng nghĩa (paraphrasing) mà bài nói sử dụng thay vì lặp lại từ trong câu hỏi.';

        INSERT INTO vstep_section_histories (start_time, end_time, score, status, user_id, section_id, review)
        VALUES (NOW() - INTERVAL '3 hours 40 minutes', -- Thi tiếp theo
                NOW() - INTERVAL '3 hours',
                8.58, -- (8.75 + 8.33 + 8.67) / 3
                'COMPLETED',
                v_user_id,
                v_listening_section_id,
                v_listening_section_review);

-- Reading Section History (ID = 3)
        v_reading_section_review := 'Tổng quan (Điểm 8.75 - C1): Kỹ năng Đọc xuất sắc, đạt 35/40 câu.

    **Điểm mạnh:**
    - **Passage 2, 3, 4 (9.0):** Khả năng đọc hiểu các văn bản học thuật rất vững vàng, chỉ sai 1 lỗi ở mỗi bài.
    - Nắm bắt cấu trúc bài và theo dõi lập luận của tác giả tốt.

    **Điểm yếu:**
    - Tổng cộng 5 lỗi sai (Q5, Q10, Q19, Q27, Q38).
    - **Passage 1 (8.0):** Là bài đọc yếu nhất.
    - Các lỗi sai rải rác ở các dạng câu hỏi khó: từ vựng (Q19), suy luận (Q10), diễn giải (Q27) và loại trừ (Q38).

    **Đề xuất:**
    Trau dồi thêm vốn từ vựng học thuật C1/C2 trong ngữ cảnh và luyện tập kỹ các dạng câu hỏi "NOT/EXCEPT" và "inference".';

        INSERT INTO vstep_section_histories (start_time, end_time, score, status, user_id, section_id, review)
        VALUES (NOW() - INTERVAL '2 hours 55 minutes', -- Thi tiếp theo
                NOW() - INTERVAL '1 hour 55 minutes',
                8.75, -- (8.0 + 9.0 + 9.0 + 9.0) / 4
                'COMPLETED',
                v_user_id,
                v_reading_section_id,
                v_reading_section_review);

-- Writing Section History (ID = 4)
        v_writing_section_review := 'Tổng quan (Điểm 9.25 - C1): Kỹ năng Viết vượt trội.

    **Điểm mạnh:**
    - **Task 1 (9.5):** Hoàn thành xuất sắc 3/3 yêu cầu. Văn phong email rất tự nhiên, từ vựng/ngữ pháp chính xác tuyệt đối.
    - **Task 2 (9.0):** Bố cục bài luận chặt chẽ, logic. Lập luận cân bằng, thuyết phục. Đặc biệt xuất sắc trong việc sử dụng từ vựng học thuật (significant opportunities, major drawback, traffic congestion).

    **Điểm yếu:**
    - Không có điểm yếu rõ rệt. Bài viết thể hiện rõ trình độ C1.

    **Đề xuất:**
    Tiếp tục phát huy. Bạn có thể thử thách bản thân với các cấu trúc câu đảo ngữ hoặc câu phức tạp hơn nữa để đạt điểm tối đa.';

        INSERT INTO vstep_section_histories (start_time, end_time, score, status, user_id, section_id, review)
        VALUES (NOW() - INTERVAL '1 hour 50 minutes', -- Thi cuối cùng
                NOW() - INTERVAL '50 minutes',
                9.25, -- (9.5 + 9.0) / 2
                'COMPLETED',
                v_user_id,
                v_writing_section_id,
                v_writing_section_review);

        -- ================================================================================= --
-- SECTION 3: INSERT USER ANSWERS (Tham chiếu đến ID 1, 2, 3, 4)
-- ================================================================================= --

-- -------------------------
-- Speaking Answers (part_history_id = 1)
-- -------------------------
        v_speaking_answers_part1_json :=
                'For indoor games, I regularly play chess. It''s very common in my hometown. For outdoor sports, I often play basketball with my friends on weekends. To keep fit, I exercise about three times a week. I prefer exercising alone because I can focus better. I think jogging is the best exercise because it is simple and good for the heart.';
        v_speaking_review_part1 := 'Part 1 (Social Interaction):
- Đánh giá: Rất tốt (8.5/10).
- Điểm mạnh: Luôn mở rộng câu trả lời, không chỉ trả lời "Yes/No". Cung cấp lý do (e.g., "because I can focus better") và ví dụ cụ thể, giúp câu trả lời tự nhiên và đầy đủ thông tin. Từ vựng/ngữ pháp chính xác.
- Điểm yếu: (Không thể đánh giá dựa trên transcript). Cần được đánh giá thêm về Phát âm và Độ trôi chảy (fluency) khi nói trực tiếp.';
        INSERT INTO user_vstep_part_answers (answer, score, review, type, part_history_id)
        VALUES (v_speaking_answers_part1_json, 8.5, v_speaking_review_part1, 'S', 1);

        v_speaking_answers_part2_json :=
                'In my opinion, learning English at a foreign center could be better. The main reason is the opportunity to learn with native speakers, which helps improve pronunciation and listening skills naturally. They often use modern teaching methods that are very engaging.';
        v_speaking_review_part2 := 'Part 2 (Solution Discussion):
- Đánh giá: Tốt (8.5/10).
- Điểm mạnh: Lập luận rất logic. Chọn 1 giải pháp rõ ràng và đưa ra 2 lý do thuyết phục (native speakers -> improve pronunciation; modern methods -> engaging) để hỗ trợ. Cấu trúc câu trả lời mạch lạc.
- Điểm yếu: (Không thể đánh giá dựa trên transcript). Cần được đánh giá thêm về Phát âm và Độ trôi chảy.';
        INSERT INTO user_vstep_part_answers (answer, score, review, type, part_history_id)
        VALUES (v_speaking_answers_part2_json, 8.5, v_speaking_review_part2, 'S', 1);

        v_speaking_answers_part3_json :=
                'A person who has strongly influenced me is my university professor. He not only taught me about his subject but also about the importance of critical thinking and perseverance. He was always patient and encouraged me to pursue my goals, no matter how difficult they seemed. His guidance shaped my career path and my approach to solving problems.';
        v_speaking_review_part3 := 'Part 3 (Topic):
- Đánh giá: Xuất sắc (9.5/10) (Nội dung).
- Điểm mạnh:
  1. Nội dung: Xuất sắc. Phát triển chủ đề rất sâu sắc, thay vì chỉ mô tả, bạn đã giải thích *tác động* của người đó.
  2. Từ vựng: Sử dụng từ vựng C1 rất ấn tượng và chính xác (critical thinking, perseverance, pursue my goals, shaped my career path).
  3. Ngữ pháp: Dùng cấu trúc phức (not only... but also) hiệu quả.
- Điểm yếu: (Không thể đánh giá dựa trên transcript). Cần được đánh giá thêm về Phát âm và Độ trôi chảy.';
        INSERT INTO user_vstep_part_answers (answer, score, review, type, part_history_id)
        VALUES (v_speaking_answers_part3_json, 9.5, v_speaking_review_part3, 'S', 1);

        -- -------------------------
-- Listening Answers (part_history_id = 2)
-- -------------------------
        v_listening_part1_json := '{"1": "B", "2": "C", "3": "C", "4": "C", "5": "A", "6": "B", "7": "C", "8": "A"}';
        v_listening_review_p1 := 'Part 1: Đúng 7/8 câu.
- Điểm mạnh: Nghe hiểu rất tốt thông tin chi tiết, cụ thể (như thời gian, đồ vật, địa điểm) trong các đoạn hội thoại ngắn.
- Điểm yếu: Sai câu 5 (Đáp án đúng: C / Bạn chọn: A). Có thể do nhầm lẫn giữa các mốc thời gian được nhắc đến trong bài.';
        INSERT INTO user_vstep_part_answers (answer, score, review, type, part_history_id)
        VALUES (v_listening_part1_json, 8.75, v_listening_review_p1, 'L', 2);

        v_listening_part2_json :=
                '{"9": "A", "10": "C", "11": "C", "12": "D", "13": "A", "14": "B", "15": "C", "16": "D", "17": "A", "18": "D", "19": "C", "20": "D"}';
        v_listening_review_p2 := 'Part 2: Đúng 10/12 câu.
- Điểm mạnh: Khả năng theo dõi và nắm bắt ý chính của các đoạn hội thoại dài tốt.
- Điểm yếu: Sai 2 câu (Q10, Q18). Các lỗi sai này liên quan đến việc suy luận thái độ, cảm xúc của người nói (Q10) và nghe hiểu lý do chi tiết (Q18). Cần cẩn thận hơn với các câu hỏi "why" và "how does... feel".';
        INSERT INTO user_vstep_part_answers (answer, score, review, type, part_history_id)
        VALUES (v_listening_part2_json, 8.33, v_listening_review_p2, 'L', 2);

        v_listening_part3_json :=
                '{"21": "B", "22": "C", "23": "C", "24": "A", "25": "A", "26": "D", "27": "C", "28": "B", "29": "A", "30": "C", "31": "B", "32": "D", "33": "D", "34": "D", "35": "C"}';
        v_listening_review_p3 := 'Part 3: Đúng 13/15 câu.
- Điểm mạnh: Kỹ năng nghe hiểu các bài giảng, bài nói (monologue) tốt. Có thể nắm bắt ý chính và các chi tiết học thuật.
- Điểm yếu: Sai 2 câu (Q25, Q30). Lỗi sai liên quan đến việc nghe hiểu lý do (Q25) và xác định thông tin cụ thể (Q30) khi thông tin bị nhiễu hoặc được diễn giải (paraphrase).';
        INSERT INTO user_vstep_part_answers (answer, score, review, type, part_history_id)
        VALUES (v_listening_part3_json, 8.67, v_listening_review_p3, 'L', 2);

        -- -------------------------
-- Reading Answers (part_history_id = 3)
-- -------------------------
        v_reading_passage1_json :=
                '{"1": "B", "2": "A", "3": "B", "4": "B", "5": "C", "6": "B", "7": "C", "8": "D", "9": "C", "10": "A"}';
        v_reading_review_p1 := 'Passage 1: Đúng 8/10 câu.
- Điểm mạnh: Khả năng đọc hiểu tốt, nắm bắt ý chính (main idea) và thông tin chi tiết (scanning for details) hiệu quả.
- Điểm yếu: Sai 2 câu (Q5, Q10). Lỗi sai liên quan đến việc tìm thông tin chi tiết (Q5 - "one-fourth") và câu hỏi suy luận (inference) về thái độ/hàm ý của tác giả (Q10).';
        INSERT INTO user_vstep_part_answers (answer, score, review, type, part_history_id)
        VALUES (v_reading_passage1_json, 8.0, v_reading_review_p1, 'R', 3);

        v_reading_passage2_json :=
                '{"11": "A", "12": "D", "13": "A", "14": "B", "15": "C", "16": "A", "17": "D", "18": "C", "19": "B", "20": "D"}';
        v_reading_review_p2 := 'Passage 2: Đúng 9/10 câu.
- Điểm mạnh: Đọc hiểu chi tiết và cấu trúc bài tốt, trả lời đúng các câu hỏi về mục đích, tham chiếu (referencing).
- Điểm yếu: Sai câu 19 (Đáp án đúng: A / Bạn chọn: B). Đây là câu hỏi từ vựng (sequestering). Cần trau dồi thêm từ vựng học thuật trong ngữ cảnh.';
        INSERT INTO user_vstep_part_answers (answer, score, review, type, part_history_id)
        VALUES (v_reading_passage2_json, 9.0, v_reading_review_p2, 'R', 3);

        v_reading_passage3_json :=
                '{"21": "A", "22": "C", "23": "D", "24": "B", "25": "C", "26": "D", "27": "A", "28": "A", "29": "C", "30": "D"}';
        v_reading_review_p3 := 'Passage 3: Đúng 9/10 câu.
- Điểm mạnh: Hiểu rõ bài đọc về chủ đề trừu tượng (nghệ thuật), trả lời tốt các câu hỏi suy luận (Q28, Q30).
- Điểm yếu: Sai câu 27 (Đáp án đúng: B / Bạn chọn: A). Đây là câu hỏi diễn giải lại thông tin (paraphrasing). Cần đọc kỹ và so sánh các lựa chọn cẩn thận hơn.';
        INSERT INTO user_vstep_part_answers (answer, score, review, type, part_history_id)
        VALUES (v_reading_passage3_json, 9.0, v_reading_review_p3, 'R', 3);

        v_reading_passage4_json :=
                '{"31": "A", "32": "B", "33": "A", "34": "B", "35": "A", "36": "C", "37": "D", "38": "A", "39": "D", "40": "B"}';
        v_reading_review_p4 := 'Passage 4: Đúng 9/10 câu.
- Điểm mạnh: Theo dõi lập luận của tác giả trong bài viết khoa học tốt, trả lời đúng các câu hỏi về nguyên nhân - kết quả.
- Điểm yếu: Sai câu 38 (Đáp án đúng: C / Bạn chọn: A). Đây là câu hỏi loại trừ (EXCEPT). Có thể đã đọc lướt hoặc hiểu nhầm ý của lựa chọn A.';
        INSERT INTO user_vstep_part_answers (answer, score, review, type, part_history_id)
        VALUES (v_reading_passage4_json, 9.0, v_reading_review_p4, 'R', 3);

        -- -------------------------
-- Writing Answers (part_history_id = 4)
-- -------------------------
        v_writing_answers_part1_json :=
                'Dear Susan,\n\nI am writing to you to say sorry because I cannot make our meeting next Sunday. I have an unexpected business trip that I cannot postpone. I feel very bad about this.\n\nHow about we meet on the Sunday after that? I will be back by then. We could go to the new coffee shop near your place. Please let me know if that works for you.\n\nLooking forward to seeing you soon.\n\nBest,\nUser';
        v_writing_review_task1 := 'Task 1 (Email):
- Điểm mạnh:
  1. Task Fulfillment: Hoàn thành xuất sắc 3/3 yêu cầu (xin lỗi, giải thích lý do, đề xuất hẹn lại).
  2. Organization: Bố cục email rõ ràng, văn phong thân mật, phù hợp, rất mạch lạc.
  3. Vocabulary & Grammar: Sử dụng từ vựng chính xác, tự nhiên (e.g., "cannot make our meeting", "unexpected business trip", "if that works for you"). Ngữ pháp chắc chắn, không có lỗi.
- Điểm yếu: Không có điểm yếu rõ ràng. Bài viết rất tốt.';
        INSERT INTO user_vstep_part_answers (answer, score, review, type, part_history_id)
        VALUES (v_writing_answers_part1_json, 9.5, v_writing_review_task1, 'W', 4);

        v_writing_answers_part2_json :=
                'Living in a big city offers both significant opportunities and considerable challenges. This essay will discuss both the advantages and disadvantages of urban life.\n\nOn the one hand, cities are centers of economic activity, providing more job opportunities and higher salaries. They also offer better education and healthcare services. Furthermore, city dwellers can enjoy a wide variety of entertainment options, such as museums, theaters, and restaurants.\n\nOn the other hand, the high cost of living is a major drawback. Housing, in particular, can be very expensive. Cities are also often crowded, noisy, and suffer from pollution and traffic congestion, which can negatively affect people''s health and well-being.\n\nIn conclusion, while living in a big city has clear benefits like career opportunities and entertainment, it also comes with downsides such as high costs and environmental issues. The decision to live in a city depends on an individual''s priorities and what they value most in life.';
        v_writing_review_task2 := 'Task 2 (Essay):
- Điểm mạnh:
  1. Organization: Cấu trúc bài luận 4 đoạn chặt chẽ, rất logic. Sử dụng từ nối (On the one hand, Furthermore, In conclusion) rất hiệu quả.
  2. Task Fulfillment: Phân tích sâu sắc và cân bằng cả hai mặt ưu/nhược điểm.
  3. Vocabulary: Từ vựng học thuật phong phú và dùng chính xác (significant opportunities, considerable challenges, city dwellers, major drawback, traffic congestion).
- Điểm yếu: Không có điểm yếu rõ ràng. Bài viết thể hiện trình độ B2-C1.';
        INSERT INTO user_vstep_part_answers (answer, score, review, type, part_history_id)
        VALUES (v_writing_answers_part2_json, 9.0, v_writing_review_task2, 'W', 4);

    END
$$;