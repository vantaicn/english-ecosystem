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
        1. TẠO BÀI TEST CHÍNH (TEST 7)
        ====================================================================
        */
        INSERT INTO tests (name, attempt_count, test_label)
        VALUES ('Flyers test 7', 0, 'FLYER')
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
        3. KỸ NĂNG NGHE (LISTENING)
        ====================================================================
        */

/*
--------------------------------------------------------------------
3.1. Listening Part 1: Nối tên
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES ('1', 'uploads/audios/flyer_tests/test7/p1.MP3', 'Hello. This is the Cambridge Flyers Practice Listening Test, Test 2.
Part 1 Listen and look. There is one example.
BOY: Where are all our friends? Where''s Daisy?
GIRL: She''s over there reading a book.
BOY: Do you mean the girl standing up?
GIRL: Oh yes, I can see her.
[pause]
Can you see the line? This is an example. Now you listen and draw lines.
[pause]
BOY: What about Michael? I can''t see him.
GIRL: He''s riding over there.
BOY: But there are two boys. Which one''s Michael?
GIRL: He''s riding a horse and he''s wearing a green shirt.
[pause]
BOY: And who''s that girl?
GIRL: Yes, she''s listening to a CD. That''s Katy. She thinks pyramids are boring.
BOY: She only likes music!
[pause]
BOY: Who''s that girl looking at the smallest pyramid?
GIRL: Do you mean the girl who''s carrying a camera?
BOY: Yes.
GIRL: That''s Helen, I think. She loves taking photos.
[pause]
GIRL: Oh, look at that boy!
BOY: Where?
GIRL: Next to the biggest pyramid. Where''s Jim? Can you see the boy in the red shorts and the blue shirt?
BOY: Is he climbing the pyramid?
GIRL: Yes, that''s right. That''s Jim.
[pause]
BOY: Oh, that''s William. Look, he''s riding a camel. Be careful William!', 'uploads/images/flyer_tests/listening/test7/p1.png', v_section_listening_id)
        RETURNING id INTO v_l_part1_id;

-- Câu hỏi P1.1 (Michael)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(4,8)', 'Michael: the boy riding a horse.', 'uploads/images/flyer_tests/listening/test7/p1.png', 1, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Michael', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.2 (Katy)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(14,10)', 'Katy: the girl with headphones listening to a CD.', 'uploads/images/flyer_tests/listening/test7/p1.png', 2, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Katy', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.3 (Helen)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(13,15)', 'Helen: the girl carrying a camera.', 'uploads/images/flyer_tests/listening/test7/p1.png', 3, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Helen', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.4 (Jim)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(4,18)', 'Jim: the boy wearing red shorts and a blue shirt.', 'uploads/images/flyer_tests/listening/test7/p1.png', 4, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Jim', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.5 (William)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(4,13)', 'William: the boy riding a camel.', 'uploads/images/flyer_tests/listening/test7/p1.png', 5, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('William', v_l_part1_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Daisy', v_l_part1_id, FALSE, 'L', NULL),
               ('Sarah', v_l_part1_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.2. Listening Part 2: Điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, transcript, image_url, audio_url, section_id)
        VALUES ('2',
                'DANCING CLASSES
        Full name: Sarah Greenall
        Age: (1) .........................
        Phone number: (2) .........................
        School: (3) .........................
        Days: (4) .........................
        Time of lesson: (5) .........................',
                'MAN: What''s your surname, Sarah?
GIRL: Greenall.
MAN: Can you spell that for me please?
GIRL: Yes, it''s G-R double E-N-A double L.
MAN: Thank you.
[pause]
MAN: Would you like to have dancing lessons here?
GIRL: Yes, please, I love dancing.
MAN: Good. How old are you, Sarah?
GIRL: I''m nine. I''m going to be ten in August.
MAN: Good. Can you tell me your phone number please?
GIRL: It''s 8490 double 3.
MAN: Right, and which school do you go to?
GIRL: Forest Hill.
MAN: Oh yes, I know that one. Now, which day would you like Sarah? Which day would you like to come for lessons, Monday, Wednesday or Friday?
GIRL: Oh, Friday is best I think.
MAN: That''s fine. Now the last question. How did you know about us? Who told you about this school?
GIRL: Oh, I see. My cousin.
MAN: OK. We''ll see you next Friday at five o''clock then.',
                'uploads/images/flyer_tests/listening/test7/p2.png',
                'uploads/audios/flyer_tests/test7/p2.MP3',
                v_section_listening_id)
        RETURNING id INTO v_l_part2_id;

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Age: (1)', 1, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('9', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Phone number: (2)', 2, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('849033', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('School: (3)', 3, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Forest Hill', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Days: (4)', 4, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Friday', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Time of lesson: (5)', 5, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('5 o''clock', v_l_part2_id, TRUE, 'L', q_id);

/*
--------------------------------------------------------------------
3.3. Listening Part 3: Nối (Matching)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES (3, 'uploads/audios/flyer_tests/test7/p3.MP3','MAN: Look, children! These are some of the postcards I got this summer. Come and see.
GIRL: Wow, Mr Hall. You got lots!
MAN: Yes, my family all went to different places. This one''s from my sister. She went to stay in a forest on her holiday. Can you see the bear on the picture?
GIRL: Oh, yes!
[pause]
MAN: This one''s good. It''s from my son. He went to stay in a beautiful village high up in the hills in the north of the country. They went on lots of walks there. It looks nice, doesn''t it?
GIRL: Yes, I''d like to go there one day.
[pause]
GIRL: Who is this postcard from?
MAN: Oh, Emma, my cousin, sent me that one. She went camping by a famous waterfall. She loves holidays in the countryside, but she doesn''t enjoy being on the beach. She says it''s boring.
[pause]
MAN: My wife sent me this one. She had to go away for work for three days. She was in a town that was near a lake. She had a great time. She worked in the day and went sailing each evening. We''ll go there together next year.
[pause]
GIRL: It looks good there, Mr Hall. What about this one?
MAN: That one is from my mother. She often goes away on holiday. Last year she went to London to see all the museums there, but this year she flew to another country far, far away. She bought this card of a plane. You can see it flying around the world.
[pause]
MAN: And here''s the last one. My uncle sent it to me in August. He went to a big city to go shopping there.
GIRL: That''s a strange kind of holiday!', NULL, v_section_listening_id)
        RETURNING id INTO v_l_part3_id;

-- Câu hỏi P3 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('Mr Hall''s sister', 'Example', 'uploads/images/flyer_tests/listening/test7/p3E.png', 0, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test7/p3E.png', 'E', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('Mr Hall''s mother', 'uploads/images/flyer_tests/listening/test7/p31.png', 1, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test7/p3B.png', 'B', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('Mr Hall''s cousin', 'uploads/images/flyer_tests/listening/test7/p32.png', 2, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test7/p3F.png', 'F', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('Mr Hall''s son', 'uploads/images/flyer_tests/listening/test7/p33.png', 3, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test7/p3C.png', 'C', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('Mr Hall''s uncle', 'uploads/images/flyer_tests/listening/test7/p34.png', 4, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test7/p3A.png', 'A', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('Mr Hall''s wife', 'uploads/images/flyer_tests/listening/test7/p35.png', 5, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test7/p3D.png', 'D', v_l_part3_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors) cho Part 3
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test7/p3G.png', 'G', v_l_part3_id, FALSE, 'L', NULL),
            ('uploads/images/flyer_tests/listening/test7/p3H.png', 'H', v_l_part3_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.4. Listening Part 4: Trắc nghiệm A/B/C
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, audio_url, transcript, image_url, section_id)
        VALUES ('4',
                'Listen and tick (✓) the box.',
                'uploads/audios/flyer_tests/test7/p4.MP3','BOY: How did Sally go to town?
GIRL: I''ve just been shopping with my mum.
BOY: Really? How did you get there, Sally? Did you go by car or bus?
GIRL: No, we decided to walk. It''s quicker.
BOY: Yes, but it''s a long way.
[pause]
BOY: Which shop did you look at first?
GIRL: Well, I wanted some new shoes.
BOY: Oh, so you went into the shoe shop first.
GIRL: No, Mum wanted a new dress, so we went to that expensive clothes shop next to the bookshop.
[pause]
BOY: Did you shop all morning?
GIRL: No, because there was a big fire in the supermarket in the High Street!
BOY: Were you in the supermarket when it started?
GIRL: No. We were looking in the chemist''s window across the street when we heard the noise. It was a very big fire. I was afraid.
[pause]
BOY: What did you do next? Did you come home?
GIRL: No, we went to have some lunch.
BOY: But weren''t the restaurants and cafés closed because of the fire?
GIRL: Yes, they were. So we had a sandwich in the park.
[pause]
BOY: Katy''s going to university soon, isn''t she?
GIRL: Yes, so we wanted to buy her something.
BOY: And have you bought her something to help her study, like a computer?
GIRL: She''s got a computer and a radio so we''ve bought her a very good camera.
[pause]
BOY: And when are you going to give it to Katy?
GIRL: Well, she''s going to leave tomorrow evening.
BOY: Are you going to give it to her in the morning?
GIRL: No. Mum''s going to cook her favourite food for lunch and we''ll give it to her then.
BOY: That''s nice.',NULL,
                v_section_listening_id)
        RETURNING id INTO v_l_part4_id;

-- Câu hỏi P4.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('How did Sally go to town?', 'Example', 0, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test7/p4EA.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test7/p4EB.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test7/p4EC.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

-- Câu hỏi P4.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where did she go first?', 1, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test7/p41A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test7/p41B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test7/p41C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

-- Câu hỏi P4.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What was she doing when the fire started?', 2, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test7/p42A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test7/p42B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test7/p42C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where did she have lunch?', 3, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test7/p43A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test7/p43B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test7/p43C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What has she bought for Katy?', 4, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test7/p44A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test7/p44B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test7/p44C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

-- Câu hỏi P4.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When is she going to give it to Katy?', 5, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test7/p45A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test7/p45B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test7/p45C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

/*
--------------------------------------------------------------------
3.5. Listening Part 5: Tô màu và Viết
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES ('5', 'uploads/audios/flyer_tests/test7/p5.MP3','GIRL: I''m drawing a picture of the park.
MAN: That''s nice. Can I help?
GIRL: Yes, if you like. Can you see the ball which the boy is kicking?
MAN: Yes.
MAN: Well, colour it black.
[pause]
MAN: Can you see the kite?
GIRL: Which one? The kite which the boy is flying?
MAN: No, the small kite which the girl is playing with. Colour it blue.
GIRL: OK.
[pause]
MAN: Now look at the two women.
GIRL: The women who are sitting down?
MAN: Yes, that''s right. Look at the one in the hat.
GIRL: Yes, I can see her.
MAN: Now, colour her dress red.
GIRL: OK.
[pause]
MAN: Can you see the two dogs?
GIRL: Yes, one is big and one is small.
MAN: That''s right. Now colour the bigger one brown and the smaller one black.
GIRL: OK. I like dogs.
[pause]
MAN: Now, what about the sky?
GIRL: Shall I draw something in it?
MAN: That''s nice. Draw a plane.
GIRL: Where shall I put it?
MAN: Above the tree.
GIRL: OK.
[pause]
MAN: Now look at the three men who are running.
GIRL: Yes, I can see them.
MAN: All right. Why don''t you colour one of their T-shirts?
GIRL: OK. Which one shall I colour?
MAN: What about the fattest man? Colour his T-shirt green.
GIRL: OK. That''s a good colour.','uploads/images/flyer_tests/listening/test7/p5.png', v_section_listening_id)
        RETURNING id INTO v_l_part5_id;

-- Câu hỏi P5.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(13,12)', 'Colour the ball which the boy is kicking - black.', 0, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('black', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.1
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(12,18)', 'Colour the small kite - blue.', 1, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('blue', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(3,8)', 'Colour the dress of the woman wearing a hat - red.', 2, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('red', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(18,10)', 'Colour the big dog - brown', 3, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('brown', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(5,15)', 'Draw a plane above the tree.', 4, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('plane', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(10,6)', 'Colour the fattest man''s T-shirt - green.', 5, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('green', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.6
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(14,10)', 'Colour the small dog - black.', 6, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('black', v_l_part5_id, TRUE, 'L', q_id);

        /*
        ====================================================================
        4. KỸ NĂNG ĐỌC & VIẾT (READING & WRITING)
        ====================================================================
        */

/*
--------------------------------------------------------------------
4.1. R&W Part 1: Nối từ vựng
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, content, section_id)
        VALUES (1, NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part1_id;

-- Câu hỏi P1.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('You can cross a river or a road on one of these.', 'Example', 0, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a bridge', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You can carry food and warm clothes in this when you go climbing.', 1, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a rucksack', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You go to this place if you want to see tigers and clowns.', 2, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a circus', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('People can ride on this when there is a lot of snow.', 3, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a sledge', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You can have a room in this place when you are on holiday.', 4, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a hotel', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('If you are very ill, you go to hospital in one of these.', 5, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('an ambulance', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You go to this place if you want to see a dinosaur.', 6, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a museum', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('It is difficult to see when there is a lot of this.', 7, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('fog', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When it snows, children make one of these and throw it.', 8, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a snowball', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('One of these brings a lot of wind and rain.', 9, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a storm', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('People make things like cars or televisions here.', 10, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a factory', v_rw_part1_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a suitcase', v_rw_part1_id, FALSE, 'RW', NULL),
               ('a snowman', v_rw_part1_id, FALSE, 'RW', NULL),
               ('a tent', v_rw_part1_id, FALSE, 'RW', NULL),
               ('a theatre', v_rw_part1_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.2. R&W Part 2: Hội thoại
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (2, 'uploads/images/flyer_tests/rw/test7/p2.png', 'Mr West works in a shop and is talking to Emma. What does Emma say to Mr West? Read the conversation and choose the best answer. Write a letter (A-H) for each answer.', v_section_rw_id)
        RETURNING id INTO v_rw_part2_id;

-- Câu hỏi P2.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('Mr West: Hello. Can I help you?', 'Example', 0, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('D. Yes, please. I''m looking for a book.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Mr West: What kind of book?', 1, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('B. One which has pictures of animals in it.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Mr West: That''s easy. We''ve got lots of those. Who''s it for?', 2, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('G. My mother. It''s her birthday soon.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Mr West: Well, books are always good presents.', 3, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('H. Yes, my family reads a lot. We all love books.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Mr West: So do I. Will your mum like this one?', 4, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('F. She might, but it''s too expensive.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Mr West: This one''s cheaper, and the pictures are lovely.', 5, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('E. Yes, they are. I''d like to buy it please.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('A. It''s on Saturday at half past three.', v_rw_part2_id, FALSE, 'RW', NULL),
               ('C. I was about five I think, but it''s difficult to remember.', v_rw_part2_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.3. R&W Part 3: Điền từ vào truyện ngắn
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (3, 'uploads/images/flyer_tests/rw/test7/p3.png', 'John''s parents gave him a red drum for his eighth birthday. When John (0) his present early that morning, he was very (1) to see a drum inside! He started to play it very loudly. He played it all morning and then after lunch he wanted to play it again. But his mum felt ill. She had a bad (2) because John and his drum were so noisy. His dad said, ''John, if you want to play your drum, go outside please.'' John went into the garden and played his drum there. After five minutes, he (3) some lovely music. He went out into the street and saw lots of people there. It was the circus! They drove into town in their lorries and trucks. The (4) of the first truck stopped when he saw John. John jumped on the back of the truck and (5) into town with them. He played his drum all the way there!', v_section_rw_id)
        RETURNING id INTO v_rw_part3_id;

-- Câu hỏi P3.0
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('0', 0, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('opened', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('1', 1, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('excited', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('2', 2, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('headache', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('3', 3, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('heard', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('4', 4, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('driver', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('5', 5, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('rode', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.6 (Title)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('6 Now choose the best name for this story. Tick one box.', 6, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('John''s new drum', v_rw_part3_id, TRUE, 'RW', q_id),
               ('A boring birthday', v_rw_part3_id, FALSE, 'RW', q_id),
               ('John''s best friend', v_rw_part3_id, FALSE, 'RW', q_id);

-- Đáp án nhiễu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('spoke', v_rw_part3_id, FALSE, 'RW', NULL),
               ('woman', v_rw_part3_id, FALSE, 'RW', NULL),
               ('fun', v_rw_part3_id, FALSE, 'RW', NULL),
               ('invited', v_rw_part3_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.4. R&W Part 4: Trắc nghiệm điền từ (BATS)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (4, 'uploads/images/flyer_tests/rw/test7/p4.png',
                'BATS
        Bats are very interesting animals. They (0) in caves or in trees. They sleep (1) the day and only wake up in (2) evening. (3) it is dark, they fly out of their caves and (4) insects, which are their food. Some bats (5) eat fruit in the jungle. Most bats can''t see very well but (6) have big ears and hear everything. Many young and old people are afraid (7) bats because they think they (8) fall in their hair or on their faces. (9) bats are cleverer (10) people think, and they fly very well and very fast.',
                v_section_rw_id)
        RETURNING id INTO v_rw_part4_id;

-- Câu hỏi P4.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(0)', 'Example', 0, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('lives', v_rw_part4_id, FALSE, 'RW', q_id),
               ('live', v_rw_part4_id, TRUE, 'RW', q_id),
               ('lived', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(1)', 1, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('during', v_rw_part4_id, TRUE, 'RW', q_id),
               ('at', v_rw_part4_id, FALSE, 'RW', q_id),
               ('until', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(2)', 2, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('one', v_rw_part4_id, FALSE, 'RW', q_id),
               ('the', v_rw_part4_id, TRUE, 'RW', q_id),
               ('some', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(3)', 3, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Already', v_rw_part4_id, FALSE, 'RW', q_id),
               ('Soon', v_rw_part4_id, FALSE, 'RW', q_id),
               ('When', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(4)', 4, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('catch', v_rw_part4_id, TRUE, 'RW', q_id),
               ('catches', v_rw_part4_id, FALSE, 'RW', q_id),
               ('caught', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(5)', 5, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('so', v_rw_part4_id, FALSE, 'RW', q_id),
               ('also', v_rw_part4_id, TRUE, 'RW', q_id),
               ('to', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(6)', 6, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('they', v_rw_part4_id, TRUE, 'RW', q_id),
               ('it', v_rw_part4_id, FALSE, 'RW', q_id),
               ('you', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(7)', 7, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('for', v_rw_part4_id, FALSE, 'RW', q_id),
               ('in', v_rw_part4_id, FALSE, 'RW', q_id),
               ('of', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(8)', 8, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('do', v_rw_part4_id, FALSE, 'RW', q_id),
               ('might', v_rw_part4_id, TRUE, 'RW', q_id),
               ('should', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(9)', 9, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('But', v_rw_part4_id, TRUE, 'RW', q_id),
               ('And', v_rw_part4_id, FALSE, 'RW', q_id),
               ('If', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(10)', 10, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('that', v_rw_part4_id, FALSE, 'RW', q_id),
               ('than', v_rw_part4_id, TRUE, 'RW', q_id),
               ('then', v_rw_part4_id, FALSE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.5. R&W Part 5: Đọc hiểu & điền từ (Vicky & Jack)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (5, 'uploads/images/flyer_tests/rw/test7/p5.png',
                'Vicky and Jack and their exciting presents!
        Mrs Green wanted her children, Vicky and Jack, to have good, strong teeth. Every night, she said, ''You must clean your teeth very well. It''s important. And you shouldn''t eat chocolate or sweets!'' But Vicky and Jack didn''t like cleaning their teeth. It was boring. And they loved chocolate and sweets! One day, Mrs Green said, ''Next week, we are going to go and see the dentist. If you have very good teeth, I''ll give you both something very nice.'' Vicky and Jack were very excited when she said that. They cleaned their teeth very carefully after breakfast, lunch and dinner every day. ''Perhaps she''ll give me a new bicycle,'' said Vicky to her brother. ''Perhaps I''ll have a new kite,'' said Jack to his sister. They talked about their presents every night when they went to bed. When they each sat in the dentist''s chair, he looked into their mouths and said, ''Everything is fine. Your teeth look very strong and white. Excellent!'' The children felt excited. ''What will our presents be?'' they whispered in the back of the car on the way home. When they arrived, Mrs Green smiled and said, ''You''ve been very good.'' Then she opened the cupboard and gave them new pink toothbrushes. Vicky and Jack weren''t very happy!',
                v_section_rw_id)
        RETURNING id INTO v_rw_part5_id;

-- Câu hỏi P5.01 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Mrs Green''s children were called ......................... .', 0, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Vicky and Jack', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.02 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Mrs Green thinks it''s important to clean teeth very ......................... .', 0, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('well', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Vicky and Jack liked eating (1)......................... very much.', 1, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('chocolate (and sweets)', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('The children had to visit the (2)......................... next week.', 2, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('dentist', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Vicky and Jack felt (3)......................... about getting presents.', 3, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('excited', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('The children carefully (4)......................... after each meal.', 4, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('cleaned their teeth', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When they went to bed every evening, Vicky and Jack talked about (5).........................', 5, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('their presents', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Their teeth looked (6)......................... at the dentist''s.', 6, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(very) strong (and white)', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('But their exciting presents were only two new (7).........................!!!', 7, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(pink) toothbrushes', v_rw_part5_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.6. R&W Part 6: Điền từ (Open Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (6, 'uploads/images/flyer_tests/rw/test7/p6.png',
                'Dear Emma,
        I am having a lovely time on holiday. Mummy, Daddy and I went to a castle yesterday. In the gardens (1) saw some beautiful flowers, (2) we wanted to look inside the castle too. Dad told me about (3) flag on the castle. This always flies (4) the Queen is in the castle. We waited for a long time but we never saw her. I (5) very sad.
        See you soon.
        Love, Jane',
                v_section_rw_id)
        RETURNING id INTO v_rw_part6_id;

-- Câu hỏi P6.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(1)', 1, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('we/I/they', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(2)', 2, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('and/but', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(3)', 3, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('the/a', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(4)', 4, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('when/if', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(5)', 5, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('was', v_rw_part6_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.7. R&W Part 7: Viết truyện (Creative Writing)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, section_id)
        VALUES ('7', '[
  "uploads/images/flyer_tests/rw/test7/p71.png",
  "uploads/images/flyer_tests/rw/test7/p72.png",
  "uploads/images/flyer_tests/rw/test7/p73.png"
]', v_section_rw_id)
        RETURNING id INTO v_rw_part7_id;

-- Câu trả lời mẫu (Sample Answer)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('A boy is visiting the zoo. He sees many animals like an elephant, a lion, and a giraffe. Then, he sees a monkey hanging upside down from a tree. He gives a banana to the monkey. Later, the boy is holding a big bunch of bananas and laughing. The monkey is eating the banana, and two other monkeys are swinging on the branches.', v_rw_part7_id, TRUE, 'RW');

        /*
        ====================================================================
        5. KỸ NĂNG NÓI (SPEAKING)
        ====================================================================
        */

/*
--------------------------------------------------------------------
5.1. Speaking Part 1: Giới thiệu bản thân
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, section_id)
        VALUES ('1', 'Examiner: "Hello, my name''s Jane/Ms Smith. What''s your surname? How old are you?"
Candidate: "Fernandez. I''m eleven."', v_section_speaking_id)
        RETURNING id INTO v_sp_part1_id;

-- Câu hỏi S1.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s your surname?', 1, 'S', v_sp_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Fernandez.', v_sp_part1_id, TRUE, 'S', q_id);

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
        INSERT INTO flyer_speaking_parts (part_number, transcript, image_url, section_id)
        VALUES ('2', 'Examiner: "Now, here are two pictures. My picture is nearly the same as yours, but some things are different. For example, in my picture, it''s raining but in your picture it''s a sunny day. OK? I''m going to say something about my picture. You tell me how your picture is different."', '[
  "uploads/images/flyer_tests/speaking/test7/p21.png",
  "uploads/images/flyer_tests/speaking/test7/p22.png"
]', v_section_speaking_id)
        RETURNING id INTO v_sp_part2_id;

-- Câu hỏi S2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, there''s a man in a red jacket. He''s drinking coffee.', 1, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the man''s eating some cake.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, there are 6 cups on the table.', 2, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, there are four cups on the table.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, the desks are brown.', 3, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the desks are white.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, it''s ten o''clock.', 4, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, it''s half past ten.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, there''s a computer. A woman is using it.', 5, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, a man is using the computer.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, there''s a bin under the coffee table.', 6, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the bin is next to the coffee table.', v_sp_part2_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.3. Speaking Part 3: Hỏi & Đáp thông tin
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, image_url, section_id)
        VALUES (3, 'Examiner: "This is Betty. She''s cooking something. I don''t know what she''s cooking, but you do. So I''m going to ask you some questions. What''s she cooking?"', 'uploads/images/flyer_tests/speaking/test7/p3.png', v_section_speaking_id)
        RETURNING id INTO v_sp_part3_id;

-- Câu hỏi S3.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s she cooking?', 1, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(a) cake.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Why is she cooking it?', 2, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(because) It''s her mother''s birthday.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s she using?', 3, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('chocolate and flour.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How long will she cook it?', 4, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('45 minutes.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When will they eat it?', 5, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('tomorrow.', v_sp_part3_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.4. Speaking Part 4: Kể chuyện theo tranh
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, image_url, transcript, section_id)
        VALUES (4, '[
  "uploads/images/flyer_tests/speaking/test7/p41.png",
  "uploads/images/flyer_tests/speaking/test7/p42.png",
  "uploads/images/flyer_tests/speaking/test7/p43.png",
  "uploads/images/flyer_tests/speaking/test7/p44.png",
  "uploads/images/flyer_tests/speaking/test7/p45.png"
]', 'Examiner: "These pictures tell a story. It''s called ''Peter''s birthday present''. Just look at the pictures first. This is Peter. It''s his birthday. He has a lot of presents. His favourite present is some skates. Now you tell the story."', v_section_speaking_id)
        RETURNING id INTO v_sp_part4_id;

-- Câu trả lời mẫu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('Candidate: "It''s a cold day. Peter and his dog are going to the lake. There''s ice on the lake and some people are skating. Now Peter''s skating. His dog''s watching him. The ice has broken! Peter has fallen into the cold water. He shouts ''Help!'' but only his dog hears him. His dog is pulling Peter out of the water. Peter is saying ''Good dog, thank you!''"', v_sp_part4_id, TRUE, 'S');

/*
--------------------------------------------------------------------
5.5. Speaking Part 5: Hỏi đáp mở rộng
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, section_id)
        VALUES (5, 'Examiner: "Now, let''s talk about birthdays. When is your birthday?"', v_section_speaking_id)
        RETURNING id INTO v_sp_part5_id;

-- Câu hỏi 1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When is your birthday?', 1, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('April.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How old will you be next April?', 2, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('twelve.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What do you usually do on your birthday?', 3, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Have a party.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What do you usually eat on your birthday?', 4, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Birthday cake.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Tell me about the presents you had on your last birthday?', 5, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('My parents gave me a bicycle. My brother gave me a book.', v_sp_part5_id, TRUE, 'S', q_id);

    END
$$;