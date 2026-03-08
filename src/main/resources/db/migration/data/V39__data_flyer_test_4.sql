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
        VALUES ('Flyers test 4', 0, 'FLYER')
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
        VALUES ('1', 'uploads/audios/flyer_tests/test4/p1.MP3', 'BOY: Is that your friend Michael with a brush in his hand?
MAN: Yes, that''s right. He''s not afraid of climbing up buildings!
BOY: What are all these people doing, Grandpa?
MAN: This is an old railway station that people haven''t used for a long time. These are my friends. They want trains to stop here again.
BOY: That''s great! Who''s that man? He''s wearing a baseball cap and he''s cleaning the windows.
MAN: Yes, they were really dirty! His name''s Harry.
BOY: What''s that woman doing with that big bag?
MAN: The woman who''s standing on the platform?
BOY: No, she''s got lots of papers in her hands.
MAN: Oh, yes. They were all over the ground, so she''s collecting them all together and then she''s going to take them away.
BOY: Is her name Helen?
MAN: Yes, that''s right.
BOY: Was the station roof broken?
MAN: Yes. Some parts of it were missing.
BOY: And who''s that who''s fixing it?
MAN: That''s Sarah. She''s good at that.
BOY: I''m glad she''s wearing a helmet. It could be dangerous up there.
BOY: Those plants look lovely, don''t they?
MAN: Yes. Betty bought those and she''s looking after them.
BOY: Does she have to water them a lot?
MAN: Yes, every day when it''s hot weather.
BOY: And who''s that with the light?
MAN: That woman who''s reading something?
BOY: No, the man who''s standing on the seat.
MAN: That''s George.', 'uploads/images/flyer_tests/listening/test4/p1.png', v_section_listening_id)
        RETURNING id INTO v_l_part1_id;

-- Câu hỏi P1 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(5,9)', 'Example: Harry cleaning the windows', 'uploads/images/flyer_tests/listening/test4/p1.png', 0, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Harry', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.1 (Michael)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(13,14)', 'Michael: the man on the ladder, with a brush in his hand', 'uploads/images/flyer_tests/listening/test4/p1.png', 1, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Michael', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.2 (Helen)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(15,4)', 'Helen: the woman putting paper into a big bag', 'uploads/images/flyer_tests/listening/test4/p1.png', 2, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Helen', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.3 (Sarah)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(5,13)', 'Sarah: the woman fixing the roof, wearing a helmet', 'uploads/images/flyer_tests/listening/test4/p1.png', 3, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Sarah', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.4 (Betty)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(1,9)', 'Betty: the woman next to the plants, watering them', 'uploads/images/flyer_tests/listening/test4/p1.png', 4, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Betty', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.5 (George)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(19,9)', 'George: the man standing on a seat, fixing the light', 'uploads/images/flyer_tests/listening/test4/p1.png', 5, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'George', v_l_part1_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractor) cho Part 1
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Holly', v_l_part1_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.2. Listening Part 2: Điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, transcript, image_url, audio_url, section_id)
        VALUES ('2',
                'VISITING DAISY
        Friday to Sunday
        Sophia can visit Daisy from: (0) Friday
        Travel by: (1) .........................
        Journey time: (2) ......................... minutes
        Going to see rock band called: The (3) ......................... Boys
        Sunday picnic near: a (4) .........................
        Take for Daisy''s mum: a (5) ......................... made of shells',
                'WOMAN: Sophia, there''s an email here from your friend Daisy''s mom. They''re inviting you to visit them.
        GIRL: That''s really cool, Mom... When can I go there?
        WOMAN: They''d like you to arrive on Friday and come home on Sunday evening.
        GIRL: I''ve never been to Daisy''s before. How can I get there? On the train?
        WOMAN: I can give you a ride in the car on my way to work.
        GIRL: Thanks, Mom. Is it a long way?
        WOMAN: No, not really. If the traffic''s OK, it takes about forty-five minutes.
        GIRL: That''s great. Are Daisy and I going to do anything special?
        WOMAN: Yes, you are. You''re going to go to a concert.
        GIRL: Will that be boring?
        WOMAN: I don''t think so, Sophia. You''re going to see a rock band!
        GIRL: Really? What''s their name?
        WOMAN: Let me look in the email. They''re called, um The Birthday Boys.
        GIRL: What?! Oh, Mom. That''s great. They''re fantastic!
        WOMAN: And on Sunday, you''re going to go for a picnic by a river. Oh no, sorry, it''s going to be by a lake.
        GIRL: That sounds great.
        WOMAN: I think you should take a present for Daisy''s mom.
        GIRL: You''re right. What can we buy her? How about a nice necklace?
        WOMAN: I''ve got a better idea... I''m going to make a lovely bracelet for her with those little shells.',
                'uploads/images/flyer_tests/listening/test4/p2.png',
                'uploads/audios/flyer_tests/test4/p2.MP3',
                v_section_listening_id)
        RETURNING id INTO v_l_part2_id;

-- Câu hỏi P2 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Sophia can visit Daisy from: (0)', 'Example', NULL, 0, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Friday', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Travel by: (1)', NULL, NULL, 1, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'car', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Journey time: (2)', NULL, NULL, 2, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, '45', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Going to see rock band called: The (3)', NULL, NULL, 3, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Birthday', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Sunday picnic near: a (4)', NULL, NULL, 4, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'lake', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Take for Daisy''s mum: a (5)', NULL, NULL, 5, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'bracelet/present', v_l_part2_id, TRUE, 'L', q_id);

/*
--------------------------------------------------------------------
3.3. Listening Part 3: Nối (Matching)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES (3,
                'uploads/audios/flyer_tests/test4/p3.MP3','WOMAN: Are you enjoying your new school, Lucy?
GIRL: Yes thanks, Aunt Emma. Our teachers took us to different places in town last month.
WOMAN: Did you go somewhere with the sports teacher?
GIRL: Yes. He wanted us to practise running faster...
WOMAN: So, did you go to the stadium?
GIRL: Yes, we did. It''s very big!
GIRL: That new factory in Long Road.
WOMAN: Who took you there?
GIRL: Our science teacher. They''re making some really amazing computers there.
GIRL: Guess where we went with the geography teacher.
WOMAN: Er... the airport?
GIRL: Yes. We''re learning about all the countries in the world. So we went to see where you can travel to from there.
WOMAN: Who''s your favourite teacher?
GIRL: Mr Black. He teaches us art.
WOMAN: And I think he took you to the museum to see some paintings!
GIRL: Wrong again! There''s a big restaurant in the square. Some artists are showing their paintings there this week. So we went there.
WOMAN: What about the history teacher?
GIRL: We went out with her last Thursday.
WOMAN: Did you go to the museum?
GIRL: No, we didn''t. We went to the hotel in the High Street... Because they built it three hundred years ago.
GIRL: My favourite day was with our maths teacher.
WOMAN: Did you go to the bank and count the money?
GIRL: (laughs) No, we didn''t. We went to the castle.',NULL,
                v_section_listening_id)
        RETURNING id INTO v_l_part3_id;

-- Câu hỏi P3 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('sports teacher', 'Example', 'uploads/images/flyer_tests/listening/test4/p31.png', 0, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test4/p3B.png', 'B', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.1 (maths teacher -> A)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('maths teacher', NULL, 'uploads/images/flyer_tests/listening/test4/p32.png', 1, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, part_id, is_correct, content, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test4/p3A.png', v_l_part3_id, TRUE,'A',  'L', q_id);

-- Câu hỏi P3.2 (art teacher -> E)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('art teacher', NULL, 'uploads/images/flyer_tests/listening/test4/p33.png', 2, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test4/p3E.png', 'E', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.3 (science teacher -> F)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('science teacher', NULL, 'uploads/images/flyer_tests/listening/test4/p34.png', 3, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test4/p3F.png', 'F', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.4 (geography teacher -> D)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('geography teacher', NULL, 'uploads/images/flyer_tests/listening/test4/p35.png', 4, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test4/p3D.png', 'D', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.5 (history teacher -> G)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('history teacher', NULL, 'uploads/images/flyer_tests/listening/test4/p36.png', 5, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test4/p3G.png', 'G', v_l_part3_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors) cho Part 3 (C, H)
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test4/p3C.png', 'C', v_l_part3_id, FALSE, 'L', NULL),
            ('uploads/images/flyer_tests/listening/test4/p3H.png', 'H', v_l_part3_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.4. Listening Part 4: Trắc nghiệm A/B/C
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, audio_url, transcript, image_url, section_id)
        VALUES ('4',
                'Listen and tick (✓) the box.',
                'uploads/audios/flyer_tests/test4/p4.MP3','GIRL: Uncle Robert! Why is your living room so untidy?
MAN: My friends came round yesterday evening... They came to watch a football game.
GIRL: Can I help you to tidy the living room, Uncle Robert? ... Where shall I put these clean glasses? In the kitchen cupboard?
MAN: They''re not mine... Put them by the oven. I don''t want anyone to fall over them.
GIRL: Did you and your friends eat pizza last night?
MAN: We just had pasta because it''s quick and easy to cook.
GIRL: Who won the game last night?
MAN: My team!
GIRL: Great. Who''s the best player? That one with long hair? He always wears orange shoes.
MAN: Not now. Their new player''s the best. He wears black shoes.
GIRL: Has he got blond, curly hair?
MAN: Well, it is curly but it''s dark.
GIRL: Are you good at football, Uncle Robert?
MAN: I was, but I do most of my sports in the mountains now.
GIRL: So, what are you best at?
MAN: Well, when I first went there, I always skied. But I won a snowboarding competition last winter, so I think I''m best at that now.
GIRL: Did you get a prize for winning the competition?
MAN: Yes, but I didn''t get a cup. Just a delicious dinner... But I do have a video of me winning the race. Shall I show it to you?',NULL,
                v_section_listening_id)
        RETURNING id INTO v_l_part4_id;

-- Câu hỏi P4 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('What did Uncle Robert do with his friends last night?', 'Example', NULL, 0, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test4/p4EA.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test4/p4EB.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test4/p4EC.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.1 (Answer C)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Where should Katy put the clean glasses?', NULL, NULL, 1, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test4/p41A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test4/p41B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test4/p41C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

-- Câu hỏi P4.2 (Answer B)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('What did Uncle Robert and his friends eat?', NULL, NULL, 2, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test4/p42A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test4/p42B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test4/p42C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.3 (Answer A)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Who is the best player in the football team?', NULL, NULL, 3, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test4/p43A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test4/p43B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test4/p43C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.4 (Answer C)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Which sport is Uncle Robert best at?', NULL, NULL, 4, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test4/p44A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test4/p44B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test4/p44C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

-- Câu hỏi P4.5 (Answer A)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('What does Uncle Robert want to show Katy later?', NULL, NULL, 5, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test4/p45A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test4/p45B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test4/p45C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

/*
--------------------------------------------------------------------
3.5. Listening Part 5: Tô màu và Viết
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES ('5',
                'uploads/audios/flyer_tests/test4/p5.MP3','WOMAN: What''s that picture, William?
BOY: It''s cool, isn''t it? It''s from a really funny story that I''m reading about space.
WOMAN: OK. Let''s start with the astronaut then. He''s just flying around.
BOY: Right. I''m going to make his clothes yellow.
WOMAN: How about an alien?
BOY: Which one? The one with some tea?
WOMAN: Yes, OK. I didn''t know that aliens drink from cups... Colour his head green.
BOY: And some more writing now, I think.
WOMAN: Can you see that board with ''stop'' on it?
BOY: Shall I write ROCKET on it?
WOMAN: The planets look interesting.
BOY: Yes, I''m going to colour one of them red.
WOMAN: Which one? The one with rings round it?
BOY: No, the other one. It''s got lots of holes in it.
WOMAN: What about colouring a star now? You could make it purple.
BOY: OK. I''m going to do the one on the left.
WOMAN: But the one on the right has a more friendly face.
BOY: Yes, it does. I''ll colour that one.
WOMAN: Why don''t you write a name on that spaceship?
BOY: OK. What shall I write?
WOMAN: Well, it''s in the sky. Can you think of another word about the sky?
BOY: RAINBOW?
WOMAN: Yes, great idea. Let''s call it that.','uploads/images/flyer_tests/listening/test4/p5.png',
                v_section_listening_id)
        RETURNING id INTO v_l_part5_id;

-- Câu hỏi P5.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(14,10)', 'Colour the astronaut''s clothes yellow.', 0, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'yellow', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.1 (Colour the head of the alien green)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(16,6)', 'Colour the head of the alien with the cup of tea green.', 1, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'green', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.2 (Write ROCKET)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(1,6)', 'Write ROCKET above ''stop'' on the board.', 2, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'ROCKET', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.3 (Colour planet red)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(8,10)', 'Colour the planet with holes in it - red.', 3, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'red', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.4 (Colour star purple)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(9,3)', 'Colour the star on the right, with the friendly face - purple.', 4, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'purple', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.5 (Write RAINBOW)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(11,14)', 'Write RAINBOW on the side of the spaceship.', 5, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'RAINBOW', v_l_part5_id, TRUE, 'L', q_id);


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
        VALUES ('In stories, kings and queens usually live in these old buildings.', 'Example',NULL, 0, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'castles', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('If you want to cut some paper you can use these.', NULL, 1, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'scissors', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('You use this to repair things when they are broken.', NULL, 2, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'glue', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('You can wear this around your trousers if they are too big.', NULL, 3, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a belt', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('These are usually large. People work in them and make things like cars.', NULL, 4, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'factories', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Students look at this to find out when their lessons start and end.', NULL, 5, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a timetable', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.6
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Police officers and nurses have to put this on before they start work.', NULL, 6, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a uniform', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.7
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Actors work on a stage in this place.', NULL, 7, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a theatre', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.8
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('You can use this to help you understand and spell words.', NULL, 8, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a dictionary', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.9
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('People go here to watch football matches or sometimes to see a pop concert.', NULL, 9, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a stadium', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.10
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('When you are on holiday you might stay in one of these.', NULL, 10, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a hotel', v_rw_part1_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors) cho Part 1
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'a shelf', v_rw_part1_id, FALSE, 'RW', NULL),
            (NULL, 'a subject', v_rw_part1_id, FALSE, 'RW', NULL),
            (NULL, 'a necklace', v_rw_part1_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.2. R&W Part 2: Hội thoại (Dialogue Match)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (2,'uploads/images/flyer_tests/rw/test4/p2.png' ,'Helen is talking to her new friend Michael. Helen is asking Michael about his hobby, cooking. What does Michael say? Read the conversation and choose the best answer. Write a letter (A-H) for each answer.', NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part2_id;

-- Câu hỏi P2 (Example)
        INSERT INTO flyer_questions (question_text,explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Helen: Who taught you to cook, Michael? Michael:','Example', NULL, 0, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'B. My grandma did. She makes great cakes.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Helen: Why do you like cooking? Michael:', NULL, 1, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'D. It''s fun, and I enjoy eating all the things I make.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Helen: Where do you get ideas about new things to cook? Michael:', NULL, 2, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'A. From the videos that I watch online.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Helen: Do your parents help you cook? Michael:', NULL, 3, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'H. Sometimes, but I do a lot by myself.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Helen: What''s your favourite thing to cook? Michael:', NULL, 4, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'F. Biscuits. They''re easy to make and they always taste good.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Helen: Can you teach me to make a cake? Michael:', NULL, 5, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'C. Of course. Why don''t you come to my house tomorrow?', v_rw_part2_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors) cho Part 2
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'E. Perhaps. I burnt them all!', v_rw_part2_id, FALSE, 'RW', NULL),
            (NULL, 'G. Yes. It tasted like pizza.', v_rw_part2_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.3. R&W Part 3: Điền từ vào truyện ngắn (Story Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (3,'uploads/images/flyer_tests/rw/test4/p3.png' ,'Harry and his family went to the beach last week. In the morning, Harry and his sister Katy (0) sand castles. After lunch, Mum said, ''There are some caves on this beach. Would you like to explore them?'' ''Yes,'' said Harry, but Katy decided to stay with her father. ''We''re going to (1) some shells,'' she said. After a short walk, Mum and Harry found the (2) to the caves. They climbed over the rocks and went inside. ''I can''t see anything because it''s so dark,'' said Harry. ''Don''t worry,'' said Mum. ''I''ve got a (3) '' She turned it on. Suddenly Harry shouted ''What are all those (4) creatures flying around?'' Mum started laughing. ''They''re bats!'' she said. ''They won''t hurt you. They''re amazing!'' They (5) back to Dad and Katy. ''We saw a hundred bats!'' shouted Harry. ''Well, we''ve got two hundred wonderful shells!'' said Katy.', NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part3_id;

-- Câu hỏi P3 (Example 0: built)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('0', NULL, 0, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'built', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('1', NULL, 1, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'collect', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('2', NULL, 2, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'entrance', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('3', NULL, 3, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'torch', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('4', NULL, 4, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'furry', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('5', NULL, 5, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'hurried', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.6 (Choose best name)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('6 Now choose the best name for the story. Tick one box.', NULL, 6, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Harry and Mum get lost', v_rw_part3_id, FALSE, 'RW', q_id);
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Lunch in a cave', v_rw_part3_id, FALSE, 'RW', q_id);
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Bats and shells at the beach', v_rw_part3_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors) cho Part 3
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'keeping', v_rw_part3_id, FALSE, 'RW', NULL),
            (NULL, 'missing', v_rw_part3_id, FALSE, 'RW', NULL),
            (NULL, 'interested', v_rw_part3_id, FALSE, 'RW', NULL),
            (NULL, 'sound', v_rw_part3_id, FALSE, 'RW', NULL);


/*
--------------------------------------------------------------------
4.4. R&W Part 4: Trắc nghiệm điền từ (MCQ Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (4, 'uploads/images/flyer_tests/rw/test4/p4.png',
                'Swans
        A swan is a bird (0) always lives near water. It is like a duck, but much (1) with a very long neck. Swans have heavy bodies, but their wings are very strong (2) they can fly well. Swans can sleep in or out of the water, and they can (3) go to sleep when they are standing on one leg! Swans live in several different countries. They are (4) white, but in some places there are black ones too. Most swans fly to warmer countries (5) the winter starts. This is called ''migration''. A baby swan is called a ''cygnet''. Cygnets are grey and can swim as (6) as they come out of their eggs. A mother swan often carries her young cygnets (7) her back when she''s swimming. She does this to keep (8) safe. Swans are clever birds. If a person does something unkind to a swan, it will (9) that person. You shouldn''t go too near to a swan they can sometimes (10) dangerous.',
                NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part4_id;

-- Câu hỏi P4 (Example 0)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(0)', 'Example',NULL, 0, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'which', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'it', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'where', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(1)', NULL, 1, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'large', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'larger', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'largest', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(2)', NULL, 2, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'so', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'while', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'after', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(3)', NULL, 3, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'ever', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'instead', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'also', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(4)', NULL, 4, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'later', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'usually', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'yet', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(5)', NULL, 5, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'before', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'during', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'since', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.6
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(6)', NULL, 6, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'far', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'soon', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'much', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.7
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(7)', NULL, 7, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'on', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'in', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'by', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.8
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(8)', NULL, 8, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'it', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'us', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'them', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.9
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(9)', NULL, 9, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'remembered', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'remember', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'remembers', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.10
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(10)', NULL, 10, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'being', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'be', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'been', v_rw_part4_id, FALSE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.5. R&W Part 5: Đọc hiểu & điền từ (Reading Comprehension)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (5, 'uploads/images/flyer_tests/rw/test4/p5.png',
                'Emma wins a competition
        Emma was bored. It was Saturday afternoon and all her friends were busy. Then her mum showed her the newspaper. ''Look!'' she said. There was some information about an art competition. The post office wanted children to design a new stamp. ''It says you should send them your best picture of an insect,'' said Mum. Emma decided to enter the competition. ''I''ll do a picture of a butterfly,'' she said. She used lots of different colours and some special silver paint in her picture. She felt pleased with it. When she finished, Mum gave her a huge brown envelope. Emma put the picture inside. ''I''ll send it tomorrow,'' said Mum.
        During the next week, Emma had lots of things to do, and she forgot about the competition. Then one day, when she came home from school, Mum said, ''There''s a letter for you.'' Emma didn''t often get letters. She sat down, opened the envelope and read the letter. Then she jumped up and shouted ''I''ve won the competition!'' She was very excited.
        A few days later, a journalist came to Emma''s house. She asked Emma some questions about her picture. There was a photographer with the journalist. He took some photos of Emma and her design. Emma''s prize for winning the competition was some beautiful pencils, and she thinks it is amazing to see her stamp on everyone''s letters.'
                   , NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part5_id;

-- Câu hỏi P5 (Examples)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Emma was feeling bored because her friends were busy.', NULL, 0, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Example 1', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('To enter the competition, children needed to design a stamp with an (1)......................... on it.', NULL, 1, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'insect', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Emma decided to draw a (2)......................... for her design.', NULL, 2, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'butterfly', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Emma liked the colours and the (3)......................... in her picture.', NULL, 3, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'special silver paint', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Emma (4)......................... because she had a very busy week with lots to do.', NULL, 4, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'forgot about the competition/it', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('When she read the letter about winning the competition, Emma felt (5).........................', NULL, 5, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, '(very) excited', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.6
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('A journalist and a (6)......................... visited Emma at her house.', NULL, 6, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'photographer', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.7
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Emma won (7)......................... in the competition, and loves seeing her stamp on letters.', NULL, 7, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, '(some) beautiful pencils / (the) first prize', v_rw_part5_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.6. R&W Part 6: Điền từ (Open Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (6,  'uploads/images/flyer_tests/rw/test4/p6.png',
                'Today I played football for my school team. I have (0) played for the team since the school year started. There (1) five of us in the football team. The match was at another school and we went there (2) bus. I felt (3) bit worried, but the other players on the team helped me feel better. We played really well. I (4) over in the middle of the match, but it didn''t hurt. Then I scored a (5) and my friend Sarah scored two more. It was a great match.'
                   ,NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part6_id;

-- Câu hỏi P6 (Example 0: have)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(0)', NULL, 0, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'have', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(1)', NULL, 1, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'are/were', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(2)', NULL, 2, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'by', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(3)', NULL, 3, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(4)', NULL, 4, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'fell', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(5)', NULL, 5, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'goal', v_rw_part6_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.7. R&W Part 7: Viết truyện (Creative Writing)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, topic_id, section_id)
        VALUES ('7', '[
  "uploads/images/flyer_tests/rw/test4/p71.png",
  "uploads/images/flyer_tests/rw/test4/p72.png",
  "uploads/images/flyer_tests/rw/test4/p73.png"
]', NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part7_id;

-- Câu trả lời mẫu (Sample Answer)
        INSERT INTO flyer_part_answers ( content, part_id, is_correct, type)
        VALUES
            ( 'A family were walking up a hill in the countryside, and then they stopped for a picnic. The dad was bored. He found a stone and pushed it. Suddenly a hole opened in the ground, and the family saw treasure in it. They were excited.', v_rw_part7_id, TRUE, 'RW');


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
Examiner: "And how old are you?"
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
        VALUES ('2', NULL, 'Examiner: "Hello. Here are two pictures. My picture is nearly the same as yours, but some things are different. For example, in my picture, the hat on the stand is yellow. But in your picture, the hat is green. I''m going to say something about my picture. You tell me how your picture is different."', '[
  "uploads/images/flyer_tests/speaking/test4/p21.png",
  "uploads/images/flyer_tests/speaking/test4/p22.png"
]', v_section_speaking_id)
        RETURNING id INTO v_sp_part2_id;

-- Câu hỏi S2.1 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, there is a poster of a camel and some pyramids on the wall.', 1, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('But in my picture, the poster on the wall shows mountains and birds.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.2 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, the boy''s bed cover has red stars on it.', 2, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the bed cover has red moons on it.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.3 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, you can see a castle through the window.', 3, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('But in my picture, you can see a bridge and a city outside the window.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.4 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, the computer screen is showing some text or an email.', 4, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the computer screen is showing a picture of a family.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.5 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, there is a turtle on the red rug.', 5, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('But in my picture, the turtle is under the desk.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.6 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, the chair on the right side of the room is purple.', 6, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, that chair is red.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.7 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, the wastebin is next to the guitar.', 7, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('But in my picture, the wastebin is next to the green bag.', v_sp_part2_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.3. Speaking Part 3: Hỏi & Đáp thông tin
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES (3, NULL, 'Examiner: "Now, let''s talk about Robert. I don''t know anything about Robert''s present, but you do. So I''m going to ask you some questions."', 'uploads/images/flyer_tests/speaking/test4/p3.png', v_section_speaking_id)
        RETURNING id INTO v_sp_part3_id;

-- Câu hỏi S3.1
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('What is Robert''s present?', 1, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s a computer.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.2
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('Who gave it to him?', 2, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('His uncle gave it to him.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.3
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('Where did he put it?', 3, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('He put it in the living room.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.4
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('When did he get it?', 4, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('He got it this morning.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.5
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('What colour is it?', 5, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s grey.', v_sp_part3_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.4. Speaking Part 4: Kể chuyện theo tranh
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, image_url, transcript, section_id)
        VALUES (4, '[
  "uploads/images/flyer_tests/speaking/test4/p41.png",
  "uploads/images/flyer_tests/speaking/test4/p42.png",
  "uploads/images/flyer_tests/speaking/test4/p43.png",
  "uploads/images/flyer_tests/speaking/test4/p44.png",
  "uploads/images/flyer_tests/speaking/test4/p45.png"
]', 'These pictures tell a story. It''s called ''Peter and Charlie get lost''. Just look at the pictures first. Peter and Charlie are on a camping trip. They are leaving their red tent to go for a walk in the jungle. Now you tell the story."', v_section_speaking_id)
        RETURNING id INTO v_sp_part4_id;

-- Câu trả lời mẫu (Sample Answer)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('"The boys are walking in the jungle. They see a monkey in a tree. The monkey is friendly and it is giving a banana to the boys. Later, they are sitting on a big tree trunk. Charlie is looking at a map. They don''t know where their tent is. They are lost and look sad. The monkey is watching them. The monkey climbs up to the top of the tree. It is looking around for the tent. It can see the red tent far away. The monkey shows the boys the way back. Now, they are back at their tent. The boys and the monkey are waving. They are very happy."', v_sp_part4_id, TRUE, 'S');

/*
--------------------------------------------------------------------
5.5. Speaking Part 5: Hỏi đáp mở rộng
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, section_id)
        VALUES (5, 'Examiner: "Now let''s talk about your hobbies and weekends. What do you usually do on Saturday?"', v_section_speaking_id)
        RETURNING id INTO v_sp_part5_id;

-- Câu hỏi 1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What do you usually do on Saturday?', 1, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('I usually play football with my friends and watch TV.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Who do you play with?', 2, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('I play with my brothers and my friends from school.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where do you go on Sunday?', 3, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('I usually go to the park or visit my grandparents.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Tell me more about what you like doing at home.', 4, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('I like playing computer games and reading comic books in my bedroom.', v_sp_part5_id, TRUE, 'S', q_id);

/*
====================================================================
KẾT THÚC KHỐI LỆNH
====================================================================
*/
    END
$$;