DO
$$
    DECLARE
        -- ID chính
        v_test_id                INTEGER;

        -- IDs cho 3 kỹ năng
        v_section_listening_id   INTEGER;
        v_section_rw_id          INTEGER;
        v_section_speaking_id    INTEGER;

        -- IDs cho 5 phần Listening
        v_l_part1_id INTEGER;
        v_l_part2_id INTEGER;
        v_l_part3_id INTEGER;
        v_l_part4_id INTEGER;
        v_l_part5_id INTEGER;

        -- IDs cho 7 phần Reading & Writing
        v_rw_part1_id INTEGER;
        v_rw_part2_id INTEGER;
        v_rw_part3_id INTEGER;
        v_rw_part4_id INTEGER;
        v_rw_part5_id INTEGER;
        v_rw_part6_id INTEGER;
        v_rw_part7_id INTEGER;

        -- IDs cho 5 phần Speaking
        v_sp_part1_id INTEGER;
        v_sp_part2_id INTEGER;
        v_sp_part3_id INTEGER;
        v_sp_part4_id INTEGER;
        v_sp_part5_id INTEGER;

        -- Biến tạm dùng chung cho ID câu hỏi
        q_id INTEGER;
    BEGIN
        /*
        ====================================================================
        1. TẠO BÀI TEST CHÍNH (TEST)
        ====================================================================
        */
        INSERT INTO tests (name, attempt_count, test_label)
        VALUES ('Flyers test 6', 0, 'FLYER')
        RETURNING id INTO v_test_id;

        /*
        ====================================================================
        2. TẠO CÁC PHẦN KỸ NĂNG (SECTIONS)
        ====================================================================
        */
-- 2.1. Listening Section
        INSERT INTO flyer_sections (duration_minutes, name, attempt_count, skill, test_id)
        VALUES (20, 'Listening', 0, 'L', v_test_id)
        RETURNING id INTO v_section_listening_id;

-- 2.2. Reading & Writing Section
        INSERT INTO flyer_sections (duration_minutes, name, attempt_count, skill, test_id)
        VALUES (60, 'Reading & Writing', 0, 'RW', v_test_id)
        RETURNING id INTO v_section_rw_id;

-- 2.3. Speaking Section
        INSERT INTO flyer_sections (duration_minutes, name, attempt_count, skill, test_id)
        VALUES (15, 'Speaking', 0, 'S', v_test_id)
        RETURNING id INTO v_section_speaking_id;

        /*
        ====================================================================
        ====================================================================
        3. KỸ NĂNG NGHE (LISTENING)
        ====================================================================
        ====================================================================
        */

/*
--------------------------------------------------------------------
3.1. Listening Part 1: Nối tên
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES ('1', 'uploads/audios/flyer_tests/test6/p1.MP3', 'BOY: Where''s David? GIRL: He''s on the right. BOY: What''s he doing? GIRL: He''s walking down the hill. BOY: Oh yes, I can see him. BOY: What about Helen? I can''t see her. GIRL: She''s over there, making a snowman. BOY: But there are two girls. Which one''s Helen? GIRL: She''s the girl with the blue scarf. BOY: And who''s the boy over there? GIRL: Do you mean the boy pulling the sledge up the hill? BOY: Yes. GIRL: I think that''s Harry. BOY: Yes, you''re right. GIRL: Look, that girl has just hit her friend in the face with a snowball! BOY: The girl wearing the hat? Who is she? GIRL: Oh, it''s Emma. She''s a very strong girl. BOY: Where''s Sarah? I can''t see her. GIRL: Can you see the girl in the red trousers and green jacket? BOY: Is she helping to make the snowman? GIRL: Yes, that''s right! That''s Sarah. GIRL: Oh, that little boy has just fallen over. BOY: Where? GIRL: Behind the snowman. BOY: Oh, that''s Richard. Look, he''s crying. Let''s go and help him.', 'uploads/images/flyer_tests/listening/test6/p1.png', v_section_listening_id)
        RETURNING id INTO v_l_part1_id;

-- Câu hỏi P1 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(10,10)', 'Example: Helen - the girl with the blue scarf making a snowman', 'uploads/images/flyer_tests/listening/test6/p1.png', 0, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Helen', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.1 (Harry)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(11,11)', 'Harry - the boy pulling the sledge up the hill.', 'uploads/images/flyer_tests/listening/test6/p1.png', 1, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Harry', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.2 (Emma)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(12,12)', 'Emma - the girl who has thrown a snowball.', 'uploads/images/flyer_tests/listening/test6/p1.png', 2, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Emma', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.3 (Sarah)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(13,13)', 'Sarah - the girl in red trousers and green jacket by the snowman.', 'uploads/images/flyer_tests/listening/test6/p1.png', 3, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Sarah', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.4 (Richard)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(14,14)', 'Richard - the boy lying on the snow, crying.', 'uploads/images/flyer_tests/listening/test6/p1.png', 4, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Richard', v_l_part1_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractor) cho Part 1
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'David', v_l_part1_id, FALSE, 'L', NULL),
            (NULL, 'William', v_l_part1_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.2. Listening Part 2: Điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, transcript, image_url, audio_url, section_id)
        VALUES ('2',
                'TENNIS COMPETITION
        Full name: Betty Barratt
        1. Age: .........................
        2. Address: 17 ......................... Street
        3. Phone number: .........................
        4. Years of tennis: .........................
        5. Time preferred: .........................',
                'MAN: What''s your surname, Betty? GIRL: Barratt. MAN: Can you spell that please? GIRL: Yes, it''s BA double R-A double T. MAN: Now, you want to play in the tennis competition, don''t you? GIRL: Yes, please. MAN: Good. How old are you Betty? GIRL: I''m ten. It was my birthday last week. MAN: OK, that''s fine. And what''s your address? GIRL: It''s 17 Randall Street. MAN: Can you spell that for me, please? GIRL: Yes. R-A-N-DA double L. MAN: Right, and what''s your phone number? GIRL: It''s 810 double 3 4. MAN: OK, I''ve got that. Now, how long have you played tennis Betty? GIRL: Oh, I see. Four years. I started when I was six. MAN: That''s good. Now the last question. When do you prefer to play? GIRL: Do you mean which days? MAN: No, sorry. I mean which time of day, morning or afternoon? GIRL: Oh, I see. I prefer afternoons, please.',
                'uploads/images/flyer_tests/listening/test6/p2.png',
                'uploads/audios/flyer_tests/test6/p2.MP3',
                v_section_listening_id)
        RETURNING id INTO v_l_part2_id;

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('1. Age: .........................', NULL, NULL, 1, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, '10 / ten', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('2. Address: 17 ......................... Street', NULL, NULL, 2, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Randall', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('3. Phone number: .........................', NULL, NULL, 3, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, '810 334', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('4. Years of tennis: .........................', NULL, NULL, 4, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, '4 / four (years)', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('5. Time preferred: .........................', NULL, NULL, 5, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'afternoons', v_l_part2_id, TRUE, 'L', q_id);

/*
--------------------------------------------------------------------
3.3. Listening Part 3: Nối (Matching)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES (3,
                'uploads/audios/flyer_tests/test6/p3.MP3','BOY: What did you talk about at work today, Mum? WOMAN: Oh... lots of things. But at lunch, we talked about food. You know Bill? BOY: Yes. WOMAN: Well, he loves eating chips, like you! He eats them about three times a week. WOMAN: There''s someone called Mary at work who loves eating melon. There are lots of different kinds, but she likes them all... WOMAN: I like Alex. She goes to a pizza restaurant every Friday because she loves those. WOMAN: Ben doesn''t like eating very much. He''s more interested in other things... He prefers snacks, I think, but he loves eating chocolate. BOY: What about that woman who telephones you sometimes? What does she like? WOMAN: You mean Katy? She buys biscuits every morning on the way to work and eats them every day.',NULL,
                v_section_listening_id)
        RETURNING id INTO v_l_part3_id;

-- Câu hỏi P3 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Bill', 'Example', 'uploads/images/flyer_tests/listening/test6/p31.png', 0, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test6/p3D.png', 'D', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.1 (Mary -> E)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Mary', NULL, 'uploads/images/flyer_tests/listening/test6/p32.png', 1, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, part_id, is_correct, content, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test6/p3E.png', v_l_part3_id, TRUE,'E',  'L', q_id);

-- Câu hỏi P3.2 (Robert -> G)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Robert', NULL, 'uploads/images/flyer_tests/listening/test6/p33.png', 2, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test6/p3G.png', 'G', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.3 (Alex -> A)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Alex', NULL, 'uploads/images/flyer_tests/listening/test6/p34.png', 3, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test6/p3A.png', 'A', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.4 (Ben -> C)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Ben', NULL, 'uploads/images/flyer_tests/listening/test6/p35.png', 4, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test6/p3C.png', 'C', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.5 (Katy -> H)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Katy', NULL, 'uploads/images/flyer_tests/listening/test6/p36.png', 5, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test6/p3H.png', 'H', v_l_part3_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors) cho Part 3 (B, F)
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test6/p3B.png', 'B', v_l_part3_id, FALSE, 'L', NULL),
            ('uploads/images/flyer_tests/listening/test6/p3F.png', 'F', v_l_part3_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.4. Listening Part 4: Trắc nghiệm A/B/C
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, audio_url, transcript, image_url, section_id)
        VALUES ('4',
                'Listen and tick (✓) the box.',
                'uploads/audios/flyer_tests/test6/p4.MP3','GIRL: My brother has just started his first job. BOY: Really? What''s he doing? Is he a businessman? GIRL: No, he''s a mechanic. He wanted to work outside, not in an office. BOY: Where does your brother work? GIRL: Well, he wanted to work on a farm but he couldn''t find a job like that. He''s found a job in a big factory outside the town. It''s near the airport. BOY: How does he go to work every day? Is there a bus? GIRL: Well, there is a bus but it''s very slow. He doesn''t walk, does he? It''s too far. No. My Dad gave him a big new motorbike. It''s very fast. BOY: That''s good. What time does he have to start work in the morning? GIRL: He has to get up at half past six. Work starts at eight but he needs half an hour to get there. BOY: So does he come home at lunchtime? GIRL: No, he only has thirty minutes so he can''t come home. BOY: Is there a restaurant? GIRL: Yes, but he doesn''t like the food so my mum makes him some sandwiches. BOY: What did your brother do before this job? GIRL: Well, after he finished school he went to university. BOY: In a city? GIRL: No it was in the country. It was a very nice place just by a river.',NULL,
                v_section_listening_id)
        RETURNING id INTO v_l_part4_id;

-- Câu hỏi P4 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('What''s Sue''s brother''s job?', 'Example', NULL, 0, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test6/p4EA.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test6/p4EB.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test6/p4EC.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.1 (Answer C)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Where does her brother work?', NULL, NULL, 1, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test6/p41A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test6/p41B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test6/p41C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

-- Câu hỏi P4.2 (Answer A)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('How does he go to work?', NULL, NULL, 2, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test6/p42A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test6/p42B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test6/p42C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.3 (Answer B)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('When does he start work?', NULL, NULL, 3, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test6/p43A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test6/p43B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test6/p43C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.4 (Answer A)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('What does he do for lunch?', NULL, NULL, 4, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test6/p44A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test6/p44B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test6/p44C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.5 (Answer C)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('What did he do before he started this job?', NULL, NULL, 5, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test6/p45A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test6/p45B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test6/p45C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

/*
--------------------------------------------------------------------
3.5. Listening Part 5: Tô màu và Viết
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES ('5',
                'uploads/audios/flyer_tests/test6/p5.MP3','MAN: Do you want to help me with this picture? GIRL: All right. What can I do? MAN: Can you see the lovely dolphin? Colour it black. MAN: Can you see the boat? GIRL: Which one? The new one or the old, broken one? MAN: The nice, new one. Colour it red. MAN: Now look at the fish which are swimming under the water. Near the old boat. Can you colour the fish? GIRL: Shall I colour all of them? MAN: No. Why don''t you colour one fish? GIRL: OK. Yellow? MAN: No... blue. MAN: What can you see under the water near the rocks? GIRL: A shark and an octopus. MAN: Good, now colour the octopus a nice green. MAN: I think the sky looks empty, don''t you? GIRL: Yes. Shall I draw some birds? MAN: That would be nice. Draw two birds in the sky. Between the dolphin and the sailing boat. MAN: What else do we need in the picture? GIRL: Well, we haven''t got any clouds or sun. MAN: That''s right. Why don''t you draw a lovely sun and colour it yellow? On the right.','uploads/images/flyer_tests/listening/test6/p5.png',
                v_section_listening_id)
        RETURNING id INTO v_l_part5_id;

-- Câu hỏi P5.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(10,10)', 'Colour the lovely dolphin - black.', 0, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'black', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.1 
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(11,11)', 'Colour the sailing boat - red.', 1, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'red', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(12,12)', 'Colour one fish near the sunken wreck - blue.', 2, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'blue', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.3 
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(13,13)', 'Colour the octopus - green.', 3, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'green', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.4 
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(14,14)', 'Draw two birds in the sky between the dolphin and the boat.', 4, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'draw two birds', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.5 
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(15,15)', 'Draw a yellow sun in the sky on the right.', 5, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'yellow sun', v_l_part5_id, TRUE, 'L', q_id);


        /*
        ====================================================================
        ====================================================================
        4. KỸ NĂNG ĐỌC & VIẾT (READING & WRITING)
        ====================================================================
        ====================================================================
        */

/*
--------------------------------------------------------------------
4.1. R&W Part 1: Nối từ vựng (Vocabulary Match)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, content, topic_id, section_id)
        VALUES (1, NULL, NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part1_id;

-- Câu hỏi P1 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('You send this to a friend at Christmas.', 'Example',NULL, 0, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a card', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('You use these to cut paper.', NULL, 1, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'scissors', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('When you study this subject you learn about islands and jungles.', NULL, 2, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'geography', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('If you can''t spell a word you can use this to help you.', NULL, 3, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a dictionary', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('If you like drawing and painting you should study this subject.', NULL, 4, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'art', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('We need one of these to eat soup or fruit salad.', NULL, 5, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a spoon', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.6
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('When you are on holiday you send this to your friends.', NULL, 6, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a postcard', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.7
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('You use this to cut bread, cheese and meat.', NULL, 7, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a knife', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.8
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('You can study here after you leave school.', NULL, 8, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a university', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.9
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('We put a letter or a card in this before we post it.', NULL, 9, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'an envelope', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.10
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('You can buy this every day and read about things which have happened.', NULL, 10, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a newspaper', v_rw_part1_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors) cho Part 1
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'a fork', v_rw_part1_id, FALSE, 'RW', NULL),
            (NULL, 'a book', v_rw_part1_id, FALSE, 'RW', NULL),
            (NULL, 'history', v_rw_part1_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.2. R&W Part 2: Hội thoại (Dialogue Match)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (2,'uploads/images/flyer_tests/rw/test6/p2.png' ,'Tom is talking to Helen about food. What does Helen say to Tom? Read the conversation and choose the best answer. Write a letter (A-H) for each answer.', NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part2_id;

-- Câu hỏi P2 (Example)
        INSERT INTO flyer_questions (question_text,explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Tom: Hello, Helen. Oh! I''m so hungry. Helen:','Example', NULL, 0, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'F. Are you? I''m not. I had a big breakfast!', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Tom: I didn''t! What''s your favourite food, Helen? Helen:', NULL, 1, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'B. It''s cheese! Cheese on pizza and cheese on bread.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Tom: Mine''s pasta. Who cooks your lunch? Helen:', NULL, 2, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'E. My sister. She likes doing that.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Tom: Do you like cooking sometimes? Helen:', NULL, 3, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'G. Yes, but I only like making easy things.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Tom: Yes, that''s fun. When did you start cooking? Helen:', NULL, 4, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'C. I was about seven. It''s difficult to remember.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Tom: What time do you have your lunch? Helen:', NULL, 5, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'H. At about midday usually.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors) cho Part 2
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'A. My dad grew vegetables in our garden.', v_rw_part2_id, FALSE, 'RW', NULL),
            (NULL, 'D. No, it isn''t the same time as yours.', v_rw_part2_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.3. R&W Part 3: Điền từ vào truyện ngắn (Story Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (3,'uploads/images/flyer_tests/rw/test6/p3.png' ,'On his last holiday, Fred went to a beautiful (0) . His family swam and played a lot of tennis there and at the end of the holiday, Fred didn''t want to go home. But they had to! They went to the (1) to catch their plane. The plane was late and they had to (2) there for twelve hours. It was very boring for Fred and the room there was (3) and full of people. But at last they could leave. When the plane was near London, the pilot said, ''Sorry, everyone. The weather''s too (4) for the plane to stop here. We''ll fly to another city and you can catch a train to London.'' But Fred and his family arrived too late to catch the last train so they (5) in a hotel. They didn''t get home until the next afternoon, so Fred had one more day of holiday from school. He was very happy!', NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part3_id;

-- Câu hỏi P3 (Example 0)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('0', NULL, 0, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'island', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('1', NULL, 1, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'airport', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('2', NULL, 2, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'wait', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('3', NULL, 3, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'noisy', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('4', NULL, 4, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'foggy', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('5', NULL, 5, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'stayed', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.6 (Choose best name)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('6 Now choose the best name for the story. Tick one box.', NULL, 6, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'A longer holiday', v_rw_part3_id, TRUE, 'RW', q_id);
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'A fast plane', v_rw_part3_id, FALSE, 'RW', q_id);
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'A terrible place', v_rw_part3_id, FALSE, 'RW', q_id);

-- Đáp án nhiễu (distractors) cho Part 3
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'make', v_rw_part3_id, FALSE, 'RW', NULL),
            (NULL, 'rocks', v_rw_part3_id, FALSE, 'RW', NULL),
            (NULL, 'low', v_rw_part3_id, FALSE, 'RW', NULL),
            (NULL, 'excited', v_rw_part3_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.4. R&W Part 4: Trắc nghiệm điền từ (MCQ Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (4, 'uploads/images/flyer_tests/rw/test6/p4.png',
                'CIRCUS
        Last Saturday was a lovely day. Aunt Mary (0) Jill to the circus. It was a present for (1) tenth birthday. Jill liked the clowns very (2) and she laughed a lot. But there was a small problem (3) evening. One of the clowns (4) standing on a very tall elephant when suddenly he (5) . Everybody was afraid and Jill shouted, ''Be careful!'' But (6) was another small elephant which was standing (7) the big elephant. It (8) the clown and then put him very (9) down on the floor. The people in the circus tent were very happy and the clown found a big box (10) bananas and gave it to the small elephant.',
                NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part4_id;

-- Câu hỏi P4 (Example 0)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(0)', 'Example',NULL, 0, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'take', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'took', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'taking', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(1)', NULL, 1, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'hers', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'his', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'her', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(2)', NULL, 2, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'much', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'good', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'well', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(3)', NULL, 3, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'this', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'that', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'those', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(4)', NULL, 4, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'is', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'were', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'was', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(5)', NULL, 5, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'fell', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'fall', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'falling', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.6
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(6)', NULL, 6, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'it', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'they', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'there', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.7
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(7)', NULL, 7, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'near', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'next', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'over', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.8
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(8)', NULL, 8, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'catches', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'caught', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'catch', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.9
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(9)', NULL, 9, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'careful', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'clever', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'carefully', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.10
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(10)', NULL, 10, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'to', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'of', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'in', v_rw_part4_id, FALSE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.5. R&W Part 5: Đọc hiểu & điền từ (Reading Comprehension)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (5, 'uploads/images/flyer_tests/rw/test6/p5.png',
                'Robert, Harry and the clever dog!
        Last summer, Robert and Harry stayed at their grandparents'' house by the sea. One hot and sunny morning, Grandmother made a picnic and took the boys to the beach. After lunch, Grandmother lay down and opened her book. The boys played football on the beach and then made a little castle with some sand.
        Then Harry saw a strange cave which was near some big, grey rocks at the other end of the beach. The boys quickly ran to it and looked in, but they couldn''t see anything because it was very dark. Harry said, ''It looks big inside. Come on! I''ll go first.''
        Harry and Robert were playing inside the cave when suddenly Robert said, ''Oh no! I can hear the sea! It''s coming into the cave.'' They were very afraid, but then Harry felt something wet on his hand. It was a dog''s nose! The dog was very clever. It showed the boys another way out of the cave and back to the beach.
        When they told their grandmother about the dog, she gave him three biscuits and said, ''Well done!'' ''We''re hungry too!'' the boys said. ''Well,'' Grandmother answered, ''you must wait until dinner. It was naughty to go into a dangerous place like that.'' ''We''re very, very sorry, Grandma!'' they said. ''We won''t do it again.'''
                   , NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part5_id;

-- Câu hỏi P5 (Examples)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Robert and his brother went to their grandparents'' house last summer. The weather was hot and sunny when they went to the beach.', NULL, 0, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Example 1', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('The boys played with a (1)......................... and then made a castle with some sand.', NULL, 1, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'football', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('The cave at the end of the beach was near (2)......................... .', NULL, 2, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'some (big) (grey) rocks', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('The boys couldn''t see inside the cave because it was too (3)......................... there.', NULL, 3, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'dark', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(4)......................... was the first boy to go into the strange cave.', NULL, 4, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Harry', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('The brothers felt (5)......................... when they heard the sea in the cave.', NULL, 5, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, '(very) afraid', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.6
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Robert and Harry followed a very (6)......................... and went a different way back to the beach.', NULL, 6, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'clever dog', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.7
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('The dog had some (7)......................... to eat because he helped the boys.', NULL, 7, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'biscuits', v_rw_part5_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.6. R&W Part 6: Điền từ (Open Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (6,  'uploads/images/flyer_tests/rw/test6/p6.png',
                'Jim likes taking photographs. He wants to be a famous photographer like (0) his father. One day Jim was in the country. He (1) sitting on a bridge when suddenly a big, black car stopped and a beautiful woman got (2) . Jim looked (3) her and thought, ''That''s the Queen!'' He walked to the car and said to the Queen, ''Excuse (4) , may I take your photograph?'' The Queen said, ''You may,'' and smiled. Jim took the photo and ran home. He showed it (5) his father. It was a very good photo so Jim''s father put it in his newspaper.'
                   ,NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part6_id;

-- Câu hỏi P6 (Example 0: was)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(0)', NULL, 0, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'was', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(1)', NULL, 1, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'was', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(2)', NULL, 2, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'out', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(3)', NULL, 3, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'at', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(4)', NULL, 4, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'me', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(5)', NULL, 5, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'to', v_rw_part6_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.7. R&W Part 7: Viết truyện (Creative Writing)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, topic_id, section_id)
        VALUES ('7', '[
  "uploads/images/flyer_tests/rw/test6/p71.png",
  "uploads/images/flyer_tests/rw/test6/p72.png",
  "uploads/images/flyer_tests/rw/test6/p73.png"
]', NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part7_id;

-- Câu trả lời mẫu (Sample Answer)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('A boy and a girl are in the garden. They see a scared cat stuck high up in a tree. The boy goes to a public telephone box to call for help, while the girl holds a leaflet for the fire service. Soon, a fire engine arrives. Two brave firefighters use a long ladder to rescue the cat. The children are very happy and cheering!', v_rw_part7_id, TRUE, 'RW');


        /*
        ====================================================================
        ====================================================================
        5. KỸ NĂNG NÓI (SPEAKING)
        ====================================================================
        ====================================================================
        */

/*
--------------------------------------------------------------------
5.1. Speaking Part 1: Giới thiệu bản thân
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES ('1', NULL, 'Examiner: "Hello, my name''s Jane/Ms Smith. What''s your surname? How old are you?"
Candidate: "Fernandez. I''m eleven."', NULL, v_section_speaking_id)
        RETURNING id INTO v_sp_part1_id;

-- Câu hỏi S1.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s your surname?', 1, 'S', v_sp_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('My surname is Fernandez.', v_sp_part1_id, TRUE, 'S', q_id);

-- Câu hỏi S1.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How old are you?', 2, 'S', v_sp_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('I''m eleven.', v_sp_part1_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.2. Speaking Part 2: Tìm điểm khác biệt
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES ('2', NULL, 'Examiner: "Now, here are two pictures. My picture is nearly the same as yours, but some things are different. For example, in my picture there are two planes but in your picture there''s only one. OK? I''m going to say something about my picture. You tell me how your picture is different."', '[
  "uploads/images/flyer_tests/speaking/test6/p21.png",
  "uploads/images/flyer_tests/speaking/test6/p22.png"
]', v_section_speaking_id)
        RETURNING id INTO v_sp_part2_id;

-- Câu hỏi S2.1
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, it''s half past three.', 1, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, it''s three o''clock.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.2
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, there''s a man by the desk. He''s wearing black trousers.', 2, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the man''s wearing blue trousers.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.3
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, there''s a girl. She''s standing next to a table.', 3, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the girl''s sitting at the table.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.4
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, it''s a sunny day.', 4, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, It''s raining.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.5
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, there are four tables near the window.', 5, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, there are three tables.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.6
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, there''s a flower on every table.', 6, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, there aren''t any flowers.', v_sp_part2_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.3. Speaking Part 3: Hỏi & Đáp thông tin
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES (3, NULL, 'Examiner: "This is Mrs Green. I don''t know anything about Mrs Green, but you do. So I''m going to ask you some questions."', 'uploads/images/flyer_tests/speaking/test6/p3.png', v_section_speaking_id)
        RETURNING id INTO v_sp_part3_id;

-- Câu hỏi S3.1
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('How old is she?', 1, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('She''s 45.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.2
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('What''s her job?', 2, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('She''s a doctor.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.3
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('How many children has she got?', 3, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('She''s got 3.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.4
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('What are her hobbies?', 4, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Golf and cinema.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.5
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('Where does she live?', 5, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('She lives at 25 School Road.', v_sp_part3_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.4. Speaking Part 4: Kể chuyện theo tranh
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, image_url, transcript, section_id)
        VALUES (4, '[
  "uploads/images/flyer_tests/speaking/test6/p41.png",
  "uploads/images/flyer_tests/speaking/test6/p42.png",
  "uploads/images/flyer_tests/speaking/test6/p43.png",
  "uploads/images/flyer_tests/speaking/test6/p44.png",
  "uploads/images/flyer_tests/speaking/test6/p45.png"
]', 'Examiner: "These pictures tell a story. It''s called ''The birthday present''. Just look at the pictures first. This is Sue and Tom. It''s their father''s birthday tomorrow. They want to give him a present, but they don''t know what he wants. Now you tell the story."', v_section_speaking_id)
        RETURNING id INTO v_sp_part4_id;

-- Câu trả lời mẫu (Sample Answer)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('Candidate: "The children are looking at their father. He''s very wet because it''s raining and his umbrella is broken. The children and their mother feel sorry for their father. They are bringing him a hot drink and dry shoes. Now it''s Father''s birthday. Mother and the children are giving him presents. Father''s opening his presents. Mother has given him a black umbrella and the children have given him a red and yellow umbrella. Father is very happy!"', v_sp_part4_id, TRUE, 'S');

/*
--------------------------------------------------------------------
5.5. Speaking Part 5: Hỏi đáp mở rộng
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, section_id)
        VALUES (5, 'Examiner: "Now, let''s talk about films. Do you like going to the cinema?"', v_section_speaking_id)
        RETURNING id INTO v_sp_part5_id;

-- Câu hỏi 1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Do you like going to the cinema?', 1, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Yes.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How often do you go? Who do you go with? Which films do you like best?', 2, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Every week. Mum and Dad. Animal films.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Tell me about your favourite film.', 3, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s Jurassic Park. It''s about dinosaurs.', v_sp_part5_id, TRUE, 'S', q_id);

/*
====================================================================
KẾT THÚC KHỐI LỆNH
====================================================================
*/
    END
$$;