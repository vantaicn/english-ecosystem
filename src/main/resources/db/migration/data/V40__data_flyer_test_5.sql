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
        VALUES ('Flyers test 5', 0, 'FLYER')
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
        VALUES ('1', 'uploads/audios/flyer_tests/test5/p1.MP3', 'MAN: What a great picture!
GIRL: Thank you, Mr Little! We had such a lot of fun on the mountain on Saturday. Look at my friend Frank!
MAN: The boy who''s snowboarding?
GIRL: With the yellow helmet. That''s right! He''s amazing!
MAN: Do you know the names of everyone in this picture?
GIRL: I know most of them. That girl is called Sophia.
MAN: The girl on the ice with a striped scarf around her neck?
GIRL: In front of the penguins. Yes!
MAN: How many times did she fall over?
GIRL: (laughs) I can''t remember!
GIRL: And that boy, the one who''s making another snowman... his name''s George.
MAN: Do you mean the one who''s touching the snowman''s face?
GIRL: No, the boy who''s wearing blue gloves. He''s only made the snowman''s body. He hasn''t finished it yet.
MAN: Right! OK.
GIRL: And there''s Harry. He''s really kind.
MAN: Which person are you talking about now?
GIRL: That boy! The one who''s pulling the girl on the sledge.
MAN: Do you mean the boy in the furry boots?
GIRL: Yes! I''d like some like that.
MAN: Me too!
MAN: And who''s that? She''s going so fast down the hill!
GIRL: That''s Emma. She''s really brave. She isn''t afraid of anything!
MAN: Oh! Why is she sitting on a pink cushion?
GIRL: I don''t know. I''ll ask her tomorrow.
MAN: I think I know that girl.
GIRL: The one in the green jacket?
MAN: Not her. The girl who''s fallen over. She''s only wearing one ski now. I hope she was OK. Her name''s Katy, isn''t it?
GIRL: Yes! How do you know her?
MAN: She sometimes plays chess with my daughter.', 'uploads/images/flyer_tests/listening/test5/p1.png', v_section_listening_id)
        RETURNING id INTO v_l_part1_id;

-- Câu hỏi P1 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(13,17)', 'Example: Frank the boy snowboarding with yellow helmet', 'uploads/images/flyer_tests/listening/test5/p1.png', 0, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Frank', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.1 (Sophia)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(18,7)', 'Sophia: the girl ice skating, wearing a striped scarf', 'uploads/images/flyer_tests/listening/test5/p1.png', 1, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Sophia', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.2 (George)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(1,6)', 'George: the boy wearing blue gloves, making the body of a snowman', 'uploads/images/flyer_tests/listening/test5/p1.png', 2, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'George', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.3 (Harry)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(13,12)', 'Harry: the boy pulling a sledge, wearing furry boots', 'uploads/images/flyer_tests/listening/test5/p1.png', 3, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Harry', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.4 (Emma)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(15,16)', 'Emma: the girl going fast downhill, sitting on a pink cushion', 'uploads/images/flyer_tests/listening/test5/p1.png', 4, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Emma', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.5 (Katy)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(14,1)', 'Katy: the girl lying on the ground, wearing one ski', 'uploads/images/flyer_tests/listening/test5/p1.png', 5, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Katy', v_l_part1_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractor) cho Part 1
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Helen', v_l_part1_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.2. Listening Part 2: Điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, transcript, image_url, audio_url, section_id)
        VALUES ('2',
                'SUMMER FESTIVAL
        Date: (0) .........................
        Most famous band: The (1) .........................
        In: park by the (2) .........................
        Competition prize: a pair of (3) .........................
        Phone number for more information: (4) .........................
        Take: an (5) .........................',
                'BOY: Hi, Miss Farmer. Can you tell me more about the summer festival?
        WOMAN: Of course. What do you want to know?
        BOY: The date! I know it''s on the fifteenth, but...
        WOMAN: It''ll be on the fifteenth of July. Wait a minute... yes, that''s right.
        BOY: Great. I''ll text that to my friends.
        BOY: Do you know which bands will be there yet?
        WOMAN: Well, I think the most famous one is called ''The Wolves''. Have you heard any of their music? They''re a rock band.
        BOY: I''m not sure. Do you spell that W-O-L-V-E-S?
        WOMAN: That''s right. They''re really great.
        BOY: And where is the festival this year?
        WOMAN: It''ll be in the park.
        BOY: Which one? The one by the river?
        WOMAN: No, that isn''t big enough. The one that''s next to the stadium.
        BOY: OK. Thanks. And there''s a competition, I think!
        WOMAN: Yes, for the best funny hat. The prize is a pair of...
        BOY: Let me guess! Roller skates? I''d love a pair of those!
        WOMAN: No! Sunglasses. Some really cool ones.
        BOY: Wow! Where can I find out some more information?
        WOMAN: You can call zero eight eight six one nine. There''s a message on that number with everything you need to know about tickets and the times that things start, for example.
        BOY: Right. Is there anything else that I should tell my parents?
        WOMAN: Oh! People shouldn''t take any food with them you can buy some there. But if you and your friends do go, take an umbrella! One year it rained and rained!
        BOY: We won''t forget! Thanks.',
                'uploads/images/flyer_tests/listening/test5/p2.png',
                'uploads/audios/flyer_tests/test5/p2.MP3',
                v_section_listening_id)
        RETURNING id INTO v_l_part2_id;

-- Câu hỏi P2 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Date: (0)', 'Example', NULL, 0, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, '15th July', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Most famous band: The (1)', NULL, NULL, 1, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Wolves', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('In: park by the (2)', NULL, NULL, 2, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'stadium', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Competition prize: a pair of (3)', NULL, NULL, 3, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, '(really cool) sunglasses / sun glasses', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Phone number for more information: (4)', NULL, NULL, 4, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, '088619', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Take: an (5)', NULL, NULL, 5, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'umbrella', v_l_part2_id, TRUE, 'L', q_id);

/*
--------------------------------------------------------------------
3.3. Listening Part 3: Nối (Matching)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES (3,
                'uploads/audios/flyer_tests/test5/p3.MP3','MAN: Hi, Holly! I tidied our home while you were at school today... inside and outside. I found something of yours on the balcony.
GIRL: What, Dad? Was it something that I lost?
MAN: Yes, your comb! The one your cousin gave you. Here you are!
GIRL: Wow! Thanks! I looked everywhere for that.
MAN: I''m very pleased that I found this old key.
GIRL: Oh! Where was that?
MAN: On the ground by the gate. I found it when I was cutting the grass.
GIRL: It''s lovely. It''s really old, isn''t it?
MAN: Yes. My grandfather always opened and closed his favourite cupboard with it.
GIRL: What about my trainers, Dad? Did you find those too? I don''t know where they are.
MAN: I''m sorry, Holly. No, I didn''t. But I found this by the swing. It''s your lucky bracelet!
GIRL: But it''s broken.
MAN: I can fix it. Don''t worry.
MAN: I''m lucky, too! I found this money.
GIRL: Where?
MAN: On the steps outside. I saw it when I went out to the post office this morning.
GIRL: And you didn''t use it to buy some more stamps?
MAN: No!
MAN: And look! These were under the cooker. I saw them when I was cleaning the floor.
GIRL: My little scissors! Excellent! I like to keep those with my glue for when I''m making my model dinosaurs. Perhaps I dropped them.
MAN: Yes. Perhaps you did. Well, wash and dry them carefully before you take them to your room.
MAN: And last... well, you asked me about getting some more stamps.... Look! Four of them. And they''re all the same! Guess where I found these!
GIRL: I don''t know...
MAN: In the basement. They were under a box down there. They''re very unusual. Come on. Let''s try to find a picture of them online. They might be really old.',NULL,
                v_section_listening_id)
        RETURNING id INTO v_l_part3_id;

-- Câu hỏi P3 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('balcony', 'Example', 'uploads/images/flyer_tests/listening/test5/p31.png', 0, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test5/p3A.png', 'A', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.1 (gate -> C)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('gate', NULL, 'uploads/images/flyer_tests/listening/test5/p32.png', 1, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, part_id, is_correct, content, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test5/p3C.png', v_l_part3_id, TRUE,'C',  'L', q_id);

-- Câu hỏi P3.2 (swing -> B)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('swing', NULL, 'uploads/images/flyer_tests/listening/test5/p33.png', 2, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test5/p3B.png', 'B', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.3 (steps -> F)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('steps', NULL, 'uploads/images/flyer_tests/listening/test5/p34.png', 3, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test5/p3F.png', 'F', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.4 (cooker -> H)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('cooker', NULL, 'uploads/images/flyer_tests/listening/test5/p35.png', 4, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test5/p3H.png', 'H', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.5 (basement -> G)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('basement', NULL, 'uploads/images/flyer_tests/listening/test5/p36.png', 5, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test5/p3G.png', 'G', v_l_part3_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors) cho Part 3 (D, E)
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test5/p3D.png', 'D', v_l_part3_id, FALSE, 'L', NULL),
            ('uploads/images/flyer_tests/listening/test5/p3E.png', 'E', v_l_part3_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.4. Listening Part 4: Trắc nghiệm A/B/C
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, audio_url, transcript, image_url, section_id)
        VALUES ('4',
                'Listen and tick (✓) the box.',
                'uploads/audios/flyer_tests/test5/p4.MP3','WOMAN: Hello, Mr Roberts. How''s your son?
MAN: Good morning, Mrs Day. Oh, you mean Michael? He''s very excited actually. He''s going to go to the theatre tonight. Some actors are going to come and talk about their work.
WOMAN: That sounds interesting. Is he going with you and your wife?
MAN: No. He''s going with his older sister. Zoe. She wants to be an actor one day.
WOMAN: How did Michael find out about this special evening with the actors?
MAN: He read about it in a magazine... No, it wasn''t. He phoned all his friends about it! I think quite a lot of them are going to go, too.
MAN: They wanted to travel to the theatre on the train this evening, but the station is too far away.
WOMAN: Well, could they go there on the bus?
MAN: That''s not easy. I told them to go in a taxi. They were happy about that.
WOMAN: Will Michael have to go before dinner?
MAN: No. We''ll eat early. He wants to leave home just before seven o''clock.
WOMAN: So what time will he arrive at the theatre?
MAN: It starts at half past seven. Michael says he wants to be there by a quarter past, so they''ll have enough time to find their seats.
WOMAN: How do actors remember all the things they have to say?
MAN: Ha! I don''t know, but Michael isn''t very interested in hearing about that. He''s much more interested in finding out about building the things you see on the stage.
WOMAN: Well, I''m always interested in the actors'' costumes.
MAN: But I''ve got to go now, Mrs Day. Michael''s just sent me a text. He can''t find the tickets! He''s looked in all his pockets.
WOMAN: Oh dear. I hope he didn''t drop them in the street!
MAN: No, don''t worry. I know where they are. I put them in my diary.',NULL,
                v_section_listening_id)
        RETURNING id INTO v_l_part4_id;

-- Câu hỏi P4 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Who is Michael going to go to the theatre with?', 'Example', NULL, 0, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test5/p4EA.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test5/p4EB.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test5/p4EC.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

-- Câu hỏi P4.1 (Answer C)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('How did Michael find out about the special evening at the theatre?', NULL, NULL, 1, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test5/p41A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test5/p41B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test5/p41C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

-- Câu hỏi P4.2 (Answer A)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('How will Michael travel to the theatre?', NULL, NULL, 2, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test5/p42A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test5/p42B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test5/p42C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.3 (Answer B)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('What time does Michael want to arrive at the theatre?', NULL, NULL, 3, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test5/p43A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test5/p43B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test5/p43C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.4 (Answer B)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('What will Michael be most interested in?', NULL, NULL, 4, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test5/p44A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test5/p44B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test5/p44C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.5 (Answer C)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Where are the theatre tickets?', NULL, NULL, 5, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test5/p45A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test5/p45B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test5/p45C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

/*
--------------------------------------------------------------------
3.5. Listening Part 5: Tô màu và Viết
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES ('5',
                'uploads/audios/flyer_tests/test5/p5.MP3','WOMAN: I''d like you to do some colouring and writing here.
BOY: Sure! What can I colour first?
WOMAN: How about the castle? The one on the hill. Make it pink, please.
BOY: No problem. There!
BOY: Can I colour something purple, next? That''s my favourite colour.
WOMAN: All right. Let me think. I know! Colour the newspaper that the older man is holding.
BOY: Fine. I''ll do that now.
WOMAN: We also need to write something on the board. The one that''s on the rock in the middle of the lake.
BOY: OK. Above the word ''water''?
WOMAN: Yes. Write DEEP there.
BOY: All right. So it''ll be difficult for that boy to get his football back?
WOMAN: Yes!
WOMAN: Now some more colouring. Find the colour green and use it to colour one of the swans.
BOY: The one that the girl is feeding? It looks very hungry.
WOMAN: No. I meant the other one, actually.
BOY: OK. But I''ve never seen one that colour!
WOMAN: (laughs) I know. It''s all right.
BOY: Those lights are unusual...
WOMAN: Would you like to colour one of them?
BOY: I''d prefer to colour the bin by the man who''s selling ice cream. It''ll be easier!
WOMAN: That''s a good idea. What colour? You choose.
BOY: I''ll make it red. That''ll look good.
WOMAN: And let''s add another word here. Are you good at spelling?
BOY: Not always! What should I write?
WOMAN: Can you write CENTRE after the word ''city''?
BOY: Oh! On the other board? Yes, I can. There!
WOMAN: Very good. This picture looks a bit more interesting now. Thank you!','uploads/images/flyer_tests/listening/test5/p5.png',
                v_section_listening_id)
        RETURNING id INTO v_l_part5_id;

-- Câu hỏi P5.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(2,18)', 'The one on the hill. Make it pink, please.', 0, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'pink', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.1 (Colour the newspaper purple)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(4,7)', 'Colour the newspaper in the man''s hands - purple.', 1, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'purple', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.2 (Write DEEP)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(16,10)', 'Write DEEP above ''water'' on the board.', 2, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'DEEP', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.3 (Colour swan green)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(18,7)', 'Colour the swan that''s not being fed - green.', 3, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'green', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.4 (Colour bin red)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(4,11)', 'Colour the bin by the man selling ice cream - red.', 4, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'red', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.5 (Write CENTRE)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(3,3)', 'Write CENTRE after ''city'' on the sign.', 5, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'CENTRE', v_l_part5_id, TRUE, 'L', q_id);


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
        VALUES ('You put these on when it is sunny outside, so you can see better.', 'Example',NULL, 0, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'sunglasses', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('This is a very tall building which often has apartments or offices in it.', NULL, 1, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a skyscraper', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Some people sleep in these clothes in bed at night to keep warm.', NULL, 2, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'pyjamas', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('These are often made of wool. People wear them on their hands when it''s cold.', NULL, 3, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'gloves', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('You go to this place when you want to catch a plane and fly somewhere.', NULL, 4, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'an airport', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('People sometimes eat this with milk or yoghurt. You eat it in a bowl.', NULL, 5, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'cereal', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.6
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('You should wear these on your feet when you go running or go to the gym.', NULL, 6, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'trainers', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.7
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('This is where important people like kings and queens live. It is often very old.', NULL, 7, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a castle', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.8
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('People put these on pizzas. They''re small and round and can be green or black.', NULL, 8, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'olives', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.9
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('These are a kind of fruit. They are red and they taste sweet.', NULL, 9, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'strawberries', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.10
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('This is where you go to have a nice meal. A waiter brings your food.', NULL, 10, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a restaurant', v_rw_part1_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors) cho Part 1
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'jam', v_rw_part1_id, FALSE, 'RW', NULL),
            (NULL, 'a uniform', v_rw_part1_id, FALSE, 'RW', NULL),
            (NULL, 'a police station', v_rw_part1_id, FALSE, 'RW', NULL),
            (NULL, 'cookies', v_rw_part1_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.2. R&W Part 2: Hội thoại (Dialogue Match)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (2,'uploads/images/flyer_tests/rw/test5/p2.png' ,'Robert is talking to his friend, Holly. What does Holly say? Read the conversation and choose the best answer. Write a letter (A-H) for each answer.', NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part2_id;

-- Câu hỏi P2 (Example)
        INSERT INTO flyer_questions (question_text,explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Robert: What''s your new school like? Holly:','Example', NULL, 0, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'D. It''s amazing! Everyone''s very friendly and the lessons are really interesting.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Robert: What time do you start school every day? Holly:', NULL, 1, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'C. At quarter past eight, and we finish at half past three.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Robert: Which teacher do you like best? Holly:', NULL, 2, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'A. Mr Black, because he''s kind and we have a lot of fun in his classes.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Robert: What''s your favourite subject? Holly:', NULL, 3, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'G. I like them all, but I think geography''s the most interesting.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Robert: Do you cycle to school? Holly:', NULL, 4, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'E. I''d like to, but it''s too far and there''s a lot of traffic.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Robert: Have you got lots of new friends? Holly:', NULL, 5, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'B. I''ve got a few! We have lunch together and chat when we have a break.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors) cho Part 2
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'F. Of course I can, but only after school.', v_rw_part2_id, FALSE, 'RW', NULL),
            (NULL, 'H. Sometimes I feel bored in Mrs Sugar''s science lessons.', v_rw_part2_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.3. R&W Part 3: Điền từ vào truyện ngắn (Story Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (3,'uploads/images/flyer_tests/rw/test5/p3.png' ,'Emma was watching a TV programme for children. It was about festivals in different countries. Before the programme (0) the man on TV said, ''OK, now I''m going to (1) how you can enter today''s competition! We''d like you to draw a picture of a festival that you''ve been to and send your picture to me.'' Emma sat and thought about the programme. ''I know! I''ll draw a picture of the music festival in our town last (2) ,'' she decided. She borrowed her brother''s pencils and found some paper. ''That''s a (3) picture! I like it very much,'' her mother said. ''I''m sure you''ll win the competition!'' ''I really (4) so,'' said Emma, and she went to post her picture to the man on TV. A week later, Emma''s mum shouted, ''Emma! Come downstairs. There''s a letter for you!'' Emma hurried downstairs and opened the envelope. ''I''ve won the competition, Mum!'' she said. ''The prize is two tickets for a big (5) next month in London!''', NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part3_id;

-- Câu hỏi P3 (Example 0)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('0', NULL, 0, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'ended', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('1', NULL, 1, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'explain', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('2', NULL, 2, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'summer', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('3', NULL, 3, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'lovely', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('4', NULL, 4, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'hope', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('5', NULL, 5, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'concert', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.6 (Choose best name)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('6 Now choose the best name for the story. Tick one box.', NULL, 6, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Emma gets some good news', v_rw_part3_id, TRUE, 'RW', q_id);
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Emma''s mum wins a competition', v_rw_part3_id, FALSE, 'RW', q_id);
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Emma plays music at a festival', v_rw_part3_id, FALSE, 'RW', q_id);

-- Đáp án nhiễu (distractors) cho Part 3
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'space', v_rw_part3_id, FALSE, 'RW', NULL),
            (NULL, 'late', v_rw_part3_id, FALSE, 'RW', NULL),
            (NULL, 'middle', v_rw_part3_id, FALSE, 'RW', NULL),
            (NULL, 'wish', v_rw_part3_id, FALSE, 'RW', NULL);


/*
--------------------------------------------------------------------
4.4. R&W Part 4: Trắc nghiệm điền từ (MCQ Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (4, 'uploads/images/flyer_tests/rw/test5/p4.png',
                'The history of golf
        Golf is a very popular game in (0) countries. The place where people play golf (1) called a ''golf course''. There are about 32,000 golf courses in the world and the (2) one is 400 years old. This is in Scotland, (3) has some of the best golf courses in the world. The kind of golf that people play today (4) in Scotland more than five hundred years (5) . Most big golf courses have 18 holes. Players try to hit a small ball into (6) hole on the golf course by only hitting the ball a few times. (7) there were golf courses, people played (8) beaches and hit stones into holes in the sand. Golf courses (9) to have lots of space and very green grass. In some countries where it doesn''t rain a lot, this can (10) a problem because they need to use a lot of water to keep the grass green.',
                NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part4_id;

-- Câu hỏi P4 (Example 0)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(0)', 'Example',NULL, 0, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'many', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'much', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'both', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(1)', NULL, 1, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'has', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'does', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'is', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(2)', NULL, 2, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'old', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'older', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'oldest', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(3)', NULL, 3, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'who', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'which', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'when', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(4)', NULL, 4, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'start', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'starts', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'started', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(5)', NULL, 5, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'already', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'ago', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'ever', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.6
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(6)', NULL, 6, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'each', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'another', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'such', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.7
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(7)', NULL, 7, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'If', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'So', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'Before', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.8
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(8)', NULL, 8, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'on', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'under', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'for', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.9
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(9)', NULL, 9, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'need', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'could', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'must', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.10
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(10)', NULL, 10, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'been', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'being', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'be', v_rw_part4_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.5. R&W Part 5: Đọc hiểu & điền từ (Reading Comprehension)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (5, 'uploads/images/flyer_tests/rw/test5/p5.png',
                'The lost racing car
        George was unhappy because he couldn''t find his new toy racing car. It was a silver car and George loved playing with it. But now it was missing. ''Perhaps I lost it while I was playing in my bedroom,'' he thought, and went to look for it there. He couldn''t see the car anywhere, so he went into the living room and looked under all the cushions on the sofa. Then he looked behind the sofa, but it wasn''t there.
        Then he rang his friend, William. He sometimes played at William''s house. ''Is my racing car there?'' he asked. ''No, it isn''t. Sorry, George,'' said William.
        ''What am I going to do?'' George thought. ''Have you seen my car?'' he asked his mum. ''No,'' she said. ''Go outside and look in the garden.'' He found a tennis ball in the grass, but his car wasn''t there. Then he went to look in the big tree in the middle of the garden. He could see a large nest in the tree. Suddenly, a beautiful black and white bird flew into the nest. It was carrying something silver. ''Perhaps the bird has taken my silver car!'' George thought.
        After the bird flew away again, George climbed the tree and looked inside the nest. His car was there. ''Wow! That''s lucky,'' George thought. ''What a strange place to find it!'''
                   , NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part5_id;

-- Câu hỏi P5 (Examples)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('George was sad because his new racing car was missing.', NULL, 0, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Example 1', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('In the living room, George looked (1)......................... and behind the sofa for his car.', NULL, 1, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'under (all) the cushions', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('George decided to phone (2)......................... but the racing car wasn''t at his house.', NULL, 2, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'William / his friend / his friend William', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('George''s mum wanted him to look (3)......................... .', NULL, 3, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, '(outside) in the garden', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('There was a (4)......................... in the grass, but not his car.', NULL, 4, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, '(tennis) ball', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('George saw that there was a big (5)......................... in the tree.', NULL, 5, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'nest', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.6
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('The black and white bird had (6)......................... in its mouth.', NULL, 6, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'something silver', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.7
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('When the bird (7)......................... , George found his car in the bird''s nest.', NULL, 7, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'flew away (again)', v_rw_part5_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.6. R&W Part 6: Điền từ (Open Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (6,  'uploads/images/flyer_tests/rw/test5/p6.png',
                'I (0) to the museum today with my friend, Sarah. We learned (1) extinct animals. First, a man gave us a tour of the museum and then we went to explore. On the top floor we found a model of a huge animal. It looked (2) an elephant but it had much more hair. This animal lived a long time ago and it (3) called a ''mammoth''. When Sarah touched the model, it moved and it (4) a frightening noise! We were really surprised and then we laughed (5) lot.'
                   ,NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part6_id;

-- Câu hỏi P6 (Example 0: went)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(0)', NULL, 0, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'went', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(1)', NULL, 1, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'about', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(2)', NULL, 2, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'like', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(3)', NULL, 3, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'was', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(4)', NULL, 4, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'made', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(5)', NULL, 5, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a', v_rw_part6_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.7. R&W Part 7: Viết truyện (Creative Writing)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, topic_id, section_id)
        VALUES ('7', '[
  "uploads/images/flyer_tests/rw/test5/p71.png",
  "uploads/images/flyer_tests/rw/test5/p72.png",
  "uploads/images/flyer_tests/rw/test5/p73.png"
]', NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part7_id;

-- Câu trả lời mẫu (Sample Answer)
        INSERT INTO flyer_part_answers ( content, part_id, is_correct, type)
        VALUES
            ( 'The family are going to go fishing. Mum and Dad are putting things on the boat. Now the family are leaving. But they have forgotten their dog! Dad starts the engine but the boy shouts and points at the dog. They get the dog and everyone is happy!', v_rw_part7_id, TRUE, 'RW');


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
        VALUES ('1', NULL, 'Examiner: "Hello. My name is [Examiner''s name]. What''s your name?"
Candidate: "My name is [Candidate''s name]."
Examiner: "And how old are you, [Candidate''s name]?"
Candidate: "I''m [Age] years old."', NULL, v_section_speaking_id)
        RETURNING id INTO v_sp_part1_id;

-- Câu hỏi S1.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s your name?', 1, 'S', v_sp_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('My name is Jenda.', v_sp_part1_id, TRUE, 'S', q_id);

-- Câu hỏi S1.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How old are you?', 2, 'S', v_sp_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('I''m ten years old.', v_sp_part1_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.2. Speaking Part 2: Tìm điểm khác biệt
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES ('2', NULL, 'Examiner: "Look at these pictures. They look the same, but some things are different. For example, in my picture, the weather is sunny, but in your picture, it''s cloudy. I''m going to say something about my picture. You tell me how your picture is different."', '[
  "uploads/images/flyer_tests/speaking/test5/p21.png",
  "uploads/images/flyer_tests/speaking/test5/p22.png"
]', v_section_speaking_id)
        RETURNING id INTO v_sp_part2_id;

-- Câu hỏi S2.1 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, there is a blue boat on the lake.', 1, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the boat is red.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.2 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, the boy is eating an apple.', 2, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the boy is eating a banana.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.3 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, there are three ducks near the water.', 3, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, there are only two ducks.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.4 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, the woman is reading a book.', 4, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the woman is sleeping.', v_sp_part2_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.3. Speaking Part 3: Hỏi & Đáp thông tin
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES (3, NULL, 'Examiner: "Now let''s talk about Sarah''s favorite restaurant and David''s favorite restaurant. I don''t know anything about Sarah''s favorite restaurant, but you do. So I''m going to ask you some questions."', 'uploads/images/flyer_tests/speaking/test5/p3.png', v_section_speaking_id)
        RETURNING id INTO v_sp_part3_id;

-- Câu hỏi S3.1
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('What is the name of Sarah''s favorite restaurant?', 1, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s called ''The Silver Fork''.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.2
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('What time does it open?', 2, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It opens at 12 o''clock.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.3
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('Is it cheap or expensive?', 3, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It is cheap.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.4
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('What is her favorite food there?', 4, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('She likes eating pizza.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.5
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('Where is it?', 5, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s in the city center.', v_sp_part3_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.4. Speaking Part 4: Kể chuyện theo tranh
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, image_url, transcript, section_id)
        VALUES (4, '[
  "uploads/images/flyer_tests/speaking/test5/p41.png",
  "uploads/images/flyer_tests/speaking/test5/p42.png",
  "uploads/images/flyer_tests/speaking/test5/p43.png",
  "uploads/images/flyer_tests/speaking/test5/p44.png",
  "uploads/images/flyer_tests/speaking/test5/p45.png"
]', 'Examiner: "These pictures tell a story. It''s called ''The broken window''. Just look at the pictures first. (Pause) Two boys are playing football in the garden. They kick the ball very hard. Now you tell the story."', v_section_speaking_id)
        RETURNING id INTO v_sp_part4_id;

-- Câu trả lời mẫu (Sample Answer)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('Candidate: "The ball flies into the house and breaks the window. The boys are very worried. An angry man comes out of the house holding the ball. The boys say sorry to the man. Later, the boys are helping the man clean the garden and fix the window. The man is smiling now."', v_sp_part4_id, TRUE, 'S');

/*
--------------------------------------------------------------------
5.5. Speaking Part 5: Hỏi đáp mở rộng
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, section_id)
        VALUES (5, 'Examiner: "Now let''s talk about your school holidays. When do you have your holidays?"', v_section_speaking_id)
        RETURNING id INTO v_sp_part5_id;

-- Câu hỏi 1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When do you have your holidays?', 1, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('I have my holidays in summer, in June and July.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where do you like to go on holiday?', 2, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('I like to go to the beach with my family.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What do you do when you are on holiday?', 3, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('I swim in the sea and play sandcastles with my brother.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Tell me about your best holiday.', 4, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('My best holiday was last year when we went to Nha Trang. We ate a lot of seafood and went on a boat trip. It was very fun.', v_sp_part5_id, TRUE, 'S', q_id);

/*
====================================================================
KẾT THÚC KHỐI LỆNH
====================================================================
*/
    END
$$;