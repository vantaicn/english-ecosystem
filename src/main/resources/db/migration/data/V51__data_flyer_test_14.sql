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
        1. TẠO BÀI TEST CHÍNH (TEST 14)
        ====================================================================
        */
        INSERT INTO tests (name, attempt_count, test_label)
        VALUES ('Flyers test 14', 0, 'FLYER')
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
        VALUES ('1', 'uploads/audios/flyer_tests/test14/p1.MP3', 'Hello. This is the Cambridge Flyers Practice Listening Test, Test 3.
Part 1 Listen and look. There is one example.
WOMAN: Hello. I know some of these people. Well, what''s the name of that boy?
GIRL: Which boy?
WOMAN: The one who''s looking up at the sky.
GIRL: That''s David. He comes here every day to watch the planes.
[pause]
Can you see the line? This is an example. Now you listen and draw lines.
[pause]
WOMAN: Do you see that woman with short hair? She''s called Helen. I can''t remember her last name.
GIRL: Yes, she''s wearing a skirt with red stripes.
WOMAN: That''s right. She works here at the airport.
GIRL: Oh! What''s her name?
WOMAN: Helen.
[pause]
WOMAN: And that''s William. What''s he doing?
GIRL: Which one?
WOMAN: The young man in the blue jacket.
GIRL: Oh, he''s pointing to his suitcase.
WOMAN: But why is he doing that?
GIRL: I don''t know. Perhaps they''re going to open it.
[pause]
WOMAN: Is that Fred? The man who''s reading a newspaper?
GIRL: Yes, that''s him. He''s wearing shorts today.
WOMAN: Is that strange?
GIRL: Well, he usually wears jeans.
[pause]
WOMAN: That little girl looks unhappy.
GIRL: Yes, she''s pulling her mother''s hand.
WOMAN: No, not her. I mean the girl with the bear.
GIRL: Oh, that''s Betty. She''s tired. She wants to get on the plane.
[pause]
WOMAN: Michael looks nice in his uniform.
GIRL: Is he the man with the moustache?
WOMAN: No, he''s the man who''s standing near the doors.
GIRL: Oh, yes, I see him.', 'uploads/images/flyer_tests/listening/test14/p1.png', v_section_listening_id)
        RETURNING id INTO v_l_part1_id;

-- Câu hỏi P1.1 (Helen)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(10,10)', 'Helen: the woman with short hair, wearing a skirt with red stripes.', 'uploads/images/flyer_tests/listening/test14/p1.png', 1, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Helen', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.2 (William)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(15,15)', 'William: the young man in the blue jacket, pointing to the suitcase.', 'uploads/images/flyer_tests/listening/test14/p1.png', 2, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('William', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.3 (Fred)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(20,20)', 'Fred: the man reading a newspaper, wearing shorts.', 'uploads/images/flyer_tests/listening/test14/p1.png', 3, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Fred', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.4 (Betty)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(25,25)', 'Betty: the little girl holding a bear.', 'uploads/images/flyer_tests/listening/test14/p1.png', 4, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Betty', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.5 (Michael)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(30,30)', 'Michael: the man in uniform, standing near the doors.', 'uploads/images/flyer_tests/listening/test14/p1.png', 5, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Michael', v_l_part1_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('David', v_l_part1_id, FALSE, 'L', NULL),
               ('Emma', v_l_part1_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.2. Listening Part 2: Điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, transcript, image_url, audio_url, section_id)
        VALUES ('2',
                'English Homework: Television
        Anna watched: 3 programmes
        Name of best programme: (1) .........................
        Started at: (2) .........................
        Name of actor: (3) ......................... Macdonald
        Her job in the film: (4) .........................
        The actors were: (5) .........................',
                'BOY: Hello, Anna. Did you watch television yesterday?
WOMAN: Yes, I did, in the evening after work.
BOY: Good. Can I ask you some questions, please? I have to write something about television for my English homework.
WOMAN: Yes, of course.
BOY: How many programmes did you watch?
WOMAN: Three.
[pause]
Can you see the answer? Now you listen and write.
[pause]
BOY: Which was the best programme that you watched last night?
WOMAN: It was a film called ''Chopsticks''. It was very old, but I enjoyed it.
BOY: Mmm. I didn''t see that. What time did it start?
WOMAN: At 6 o''clock. And it finished at half past seven. Then I had dinner, after that.
BOY: Were there any famous actors in the film?
WOMAN: Yes. Margie MacDonald. I love her films!
BOY: Oh. Can you spell her first name for me?
WOMAN: Yes. It''s M-A-R-G-I-E.
BOY: And what is she in the film? I mean, what kind of person?
WOMAN: She''s a cook. In the story she wants to be a singer but she hasn''t got any money, so she has to work in a restaurant.
BOY: Oh, it sounds good. I''d like to see it now.
WOMAN: Yes. The actors were all excellent, and it''s an interesting story too.',
                'uploads/images/flyer_tests/listening/test14/p2.png',
                'uploads/audios/flyer_tests/test14/p2.MP3',
                v_section_listening_id)
        RETURNING id INTO v_l_part2_id;

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Name of best programme: (1)', 1, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Chopsticks', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Started at: (2)', 2, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('6 / six (o''clock) (pm) // 6.00 // 18.00', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Name of actor: (3)', 3, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Margie', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Her job in the film: (4)', 4, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(a) cook // she is/''s a cook', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('The actors were: (5)', 5, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(all) excellent', v_l_part2_id, TRUE, 'L', q_id);

/*
--------------------------------------------------------------------
3.3. Listening Part 3: Nối (Matching)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES (3, 'uploads/audios/flyer_tests/test14/p3.MP3','MAN: All my friends went to different places last summer. I''ve got one friend who''s a journalist. He writes for an important newspaper and he works very hard. For his holidays last year, he stayed in a hotel near the beach and he didn''t do any work!
WOMAN: That''s good, Peter!
[pause]
MAN: Another of my friends wanted a quiet holiday because she''s got a busy job. She''s a nurse in a big hospital. She stayed on a farm, but she didn''t stay in the farmer''s house because it was full. She slept in a tent in one of the fields there.
WOMAN: That''s nice.
[pause]
WOMAN: What about your other friends?
MAN: Well, one of them sailed to a beautiful island. There were no hotels there so she slept on the boat. She''s an artist and she paints pictures of the sea. She sells them for a lot of money.
[pause]
MAN: My best friend had a great holiday too. He''s a dentist. He stayed in a forest and there were lots of birds and animals there, but only a few people. He slept each night in a little house made of wood.
WOMAN: And he wasn''t afraid?
MAN: No!
[pause]
MAN: And I''ve got another friend who''s a tennis player. She likes holidays in the mountains and she usually goes skiing, but last summer she wanted something different. She stayed in an old castle on top of a hill.
WOMAN: Did she show you some photos?
MAN: Yes. It looked lovely.
[pause]
WOMAN: And, oh, one more friend... What does he do?
MAN: He''s a teacher, and he loves visiting museums and going to the theatre, so he went to stay with his sister last summer because she''s got an apartment in London. He enjoyed it a lot.
WOMAN: I''m not surprised. I''d like to do that too.', NULL, v_section_listening_id)
        RETURNING id INTO v_l_part3_id;

-- Câu hỏi P3 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('journalist', 'Example', 'uploads/images/flyer_tests/listening/test14/p3E.png', 0, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test14/p3A.png', 'A', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('nurse', 'uploads/images/flyer_tests/listening/test14/p31.png', 1, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test14/p3C.png', 'C', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('artist', 'uploads/images/flyer_tests/listening/test14/p32.png', 2, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test14/p3G.png', 'G', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('dentist', 'uploads/images/flyer_tests/listening/test14/p33.png', 3, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test14/p3F.png', 'F', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('tennis player', 'uploads/images/flyer_tests/listening/test14/p34.png', 4, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test14/p3D.png', 'D', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('teacher', 'uploads/images/flyer_tests/listening/test14/p35.png', 5, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test14/p3B.png', 'B', v_l_part3_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors) cho Part 3
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test14/p3E.png', 'E', v_l_part3_id, FALSE, 'L', NULL),
            ('uploads/images/flyer_tests/listening/test14/p3H.png', 'H', v_l_part3_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.4. Listening Part 4: Trắc nghiệm A/B/C
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, audio_url, transcript, image_url, section_id)
        VALUES ('4',
                'Listen and tick (✓) the box.',
                'uploads/audios/flyer_tests/test14/p4.MP3','WOMAN: What do you like best at Century Park, John?
BOY: Well, the lake is beautiful, with all the swans on it.
WOMAN: The pirate ship is good too.
BOY: Mmm... but it''s only made of plastic. My favourite thing here is the little zoo.
[pause]
WOMAN: Shall I buy this T-shirt for you, John?
BOY: Thanks, but I don''t like the dinosaurs on the front.
WOMAN: Well, would you like this one with the different flags on it?
BOY: Yes, that''s nice. I''d like that.
WOMAN: Or there''s this blue and yellow one here.
BOY: Oh, no. I hate spots.
[pause]
BOY: Close your eyes and taste this fruit. What is it? Can you guess?
WOMAN: Mmm. It doesn''t taste like pineapple. Is it mango, perhaps?
BOY: Wrong! Guess again.
WOMAN: It could be watermelon.
BOY: Right! Clever Mum!
[pause]
WOMAN: We mustn''t forget to meet Aunt Emma here this afternoon.
BOY: What time? Three o''clock? Or half past three. I''m not sure. We mustn''t be late.
WOMAN: Wait, I wrote it in my diary. Here it is: ''a quarter to four''.
[pause]
BOY: Where are we going to meet her? In the restaurant, on the other side of the park.
WOMAN: Is it near the swings?
BOY: No, you go past them and over the bridge. Then it''s straight on for half a kilometre.
[pause]
BOY: How is Aunt Emma going to get here? She''ll come by bicycle.
WOMAN: But it''s too far. She could take a taxi.
BOY: Not Aunt Emma! She could catch a bus.
WOMAN: There are no buses to Century Park today.',NULL,
                v_section_listening_id)
        RETURNING id INTO v_l_part4_id;

-- Câu hỏi P4.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('What does John like best at Century Park?', 'Example', 0, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test14/p4EA.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test14/p4EB.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test14/p4EC.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

-- Câu hỏi P4.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Which T-shirt does John want?', 1, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test14/p41A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test14/p41B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test14/p41C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What fruit is Mum eating?', 2, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test14/p42A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test14/p42B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test14/p42C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What time are they going to meet Aunt Emma?', 3, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test14/p43A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test14/p43B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test14/p43C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where are they going to meet Aunt Emma?', 4, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test14/p44A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test14/p44B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test14/p44C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

-- Câu hỏi P4.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How is Aunt Emma going to get to Century Park?', 5, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test14/p45A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test14/p45B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test14/p45C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

/*
--------------------------------------------------------------------
3.5. Listening Part 5: Tô màu và Viết
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES ('5', 'uploads/audios/flyer_tests/test14/p5.MP3','MAN: Look at this picture.
GIRL: Yes. These two girls are in the kitchen.
MAN: Can you see the older one?
GIRL: Yes. She''s writing a letter, isn''t she?
MAN: That''s right. Can you colour her hair brown?
GIRL: OK.
[pause]
MAN: Now can you colour the glass on the table?
GIRL: Which one?
MAN: The empty one.
GIRL: OK. Can I colour it orange?
MAN: Yes, that''s fine.
[pause]
GIRL: Look, the children have done some drawings.
MAN: Yes, and someone has put them on the fridge door.
GIRL: Can I colour the octopus red?
MAN: No, I think green is better.
GIRL: OK.
[pause]
MAN: I''d like you to write something now. Can you see the date on the wall?
GIRL: Yes. It''s the fifteenth.
MAN: Well, can you write the month under the number?
GIRL: All right. What shall I write?
MAN: Write ''April''.
[pause]
GIRL: Can I draw something now?
MAN: Yes, of course. Do you see the shelf?
GIRL: Which one - the higher one?
MAN: That''s right. Draw a plate next to the bowl.
GIRL: On the right?
MAN: Yes, please. And colour it yellow.
[pause]
GIRL: Now can I colour the telephone on the wall?
MAN: No. I''d like you to colour one of the bins.
GIRL: Which one?
MAN: The metal one, near the cooker. Colour it blue.
GIRL: OK. I''ve finished now.','uploads/images/flyer_tests/listening/test14/p5.png', v_section_listening_id)
        RETURNING id INTO v_l_part5_id;

-- Câu hỏi P5.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(10,10)', 'Colour the hair of the woman writing - brown.', 0, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('brown', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.1
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(20,20)', 'Colour the empty glass on the table (on the right) - orange.', 1, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('orange', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(30,30)', 'Colour the octopus in the picture on the fridge - green.', 2, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('green', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(40,40)', 'Write ''April'' under ''15th'' on the calendar on the wall.', 3, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('April', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(50,50)', 'Draw a plate on the upper shelf to the right of the bowl and colour it - yellow.', 4, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('draw a plate / yellow', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(60,60)', 'Colour the metal pedal bin near the cooker - blue.', 5, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('blue', v_l_part5_id, TRUE, 'L', q_id);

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
        VALUES ('You can watch this person in a film or in the theatre.', 'Example', 0, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('an actor', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('If you eat in a restaurant, this person usually brings the food to your table.', 1, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a waiter', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Beans, peas and carrots are examples of these. They are very good for you.', 2, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('vegetables', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('This is often made from fruit and sugar and some people eat it on bread.', 3, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('jam', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Women usually wear these on their feet and legs under a skirt or a dress.', 4, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('tights', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('This is white. Some people put it on their food before they eat it.', 5, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('salt', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You can study a lot of subjects in this place. It has classrooms, and teachers work there.', 6, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a college', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You can wear this round the top of your trousers.', 7, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a belt', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In this place, toys and televisions are made, for example.', 8, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a factory', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('These are often made of wool and people wear them on their hands in cold weather.', 9, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('gloves', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('This person works in an office and uses a computer.', 10, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a secretary', v_rw_part1_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a hotel', v_rw_part1_id, FALSE, 'RW', NULL),
               ('pockets', v_rw_part1_id, FALSE, 'RW', NULL),
               ('a dentist', v_rw_part1_id, FALSE, 'RW', NULL),
               ('sweets', v_rw_part1_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.2. R&W Part 2: Hội thoại
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (2, 'uploads/images/flyer_tests/rw/test14/p2.png', 'Sarah is talking to her grandmother. What does her grandmother say? Read the conversation and choose the best answer. Write a letter (A-H) for each answer.', v_section_rw_id)
        RETURNING id INTO v_rw_part2_id;

-- Câu hỏi P2.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('Sarah: Have you got any photographs of Mum when she was a child?', 'Example', 0, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('C. Yes, let''s look at them.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Sarah: At school what was Mum good at?', 1, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('F. Her best subject was maths.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Sarah: Did she ever have short hair?', 2, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('H. No, she never wanted anyone to cut it.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Sarah: Mum looks great here. What a beautiful dress.', 3, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('B. Yes, I made that for her.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Sarah: How old was she in this photo?', 4, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('E. About the same age that you are now.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Sarah: Can I have this photo, please?', 5, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('A. Of course. Here you are.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('D. It grows in the garden.', v_rw_part2_id, FALSE, 'RW', NULL),
               ('G. Her favourite was the tall one.', v_rw_part2_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.3. R&W Part 3: Điền từ vào truyện ngắn
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (3, 'uploads/images/flyer_tests/rw/test14/p3.png', 'I live near the sea and I love going to the beach (0) day with my dog. He''s called Fly. I throw a ball into the sea and Fly loves (1) into the water to get the ball and bring it back to me. It was a (2) day on Saturday and Mum came with us when we went to the beach. I threw the ball into the sea and Fly went to fetch it. But when he came out of the water he didn''t have the ball. He had a plastic bottle in his (3) . He put the bottle down by my feet. ''Look,'' said Mum, ''there''s something in the bottle.'' It was a (4) of paper. I took it out. It was a letter. It said, ''Hello, my name is Daisy. If you find this letter please write to me.'' Her (5) was at the top of the letter. I wrote to Daisy when I got home and two weeks later I got a letter from Daisy. We are good friends now.', v_section_rw_id)
        RETURNING id INTO v_rw_part3_id;

-- Câu hỏi P3.0
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('0', 0, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('every', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('1', 1, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('running', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('2', 2, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('lovely', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('3', 3, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('mouth', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('4', 4, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('piece', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('5', 5, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('address', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.6 (Title)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('6 Now choose the best name for the story. Tick one box.', 6, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Fly and the bottle', v_rw_part3_id, TRUE, 'RW', q_id),
               ('Daisy and her dog', v_rw_part3_id, FALSE, 'RW', q_id),
               ('Mum goes swimming', v_rw_part3_id, FALSE, 'RW', q_id);

-- Đáp án nhiễu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('high', v_rw_part3_id, FALSE, 'RW', NULL),
               ('shoulder', v_rw_part3_id, FALSE, 'RW', NULL),
               ('postcard', v_rw_part3_id, FALSE, 'RW', NULL),
               ('sitting', v_rw_part3_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.4. R&W Part 4: Đọc hiểu & điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (4, 'uploads/images/flyer_tests/rw/test14/p4.png',
                'The family in the tree
        William loves going to stay with Grandma and Grandpa. They live on a farm in the countryside. Last summer when he was there, his grandpa helped him to make a house in one of the trees. They put a little chair into it and William played in his tree house every day. William and his parents went to the farm again last weekend. William ran to the tree to see his house. It was full of leaves so he had to get a brush and clean the floor. When William looked in the corner of the house he saw five small eggs, which were on some dry grass on a little chair. He climbed down the tree and ran to get his grandpa. ''Come and see,'' he shouted. Grandpa came to see the eggs. ''Can I take them back to your house?'' asked William. ''No,'' Grandpa said. ''Let''s wait for the mother bird.'' William and his grandpa sat quietly in the tree house and waited. Then a grey and white bird came back to the eggs. William had to go home the next day, but three days later his grandma phoned him, ''Come back to the farm quickly!'' she said. William''s mum took him to the farm in the car after school. They climbed the tree very quietly and they looked into the tree house very carefully. There were five little baby birds on the chair.',
                v_section_rw_id)
        RETURNING id INTO v_rw_part4_id;

-- Câu hỏi P4.01 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('William''s grandparents live on a ......................... .', 0, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('farm', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.02 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When William visited his grandparents, he made a tree house with his ......................... .', 0, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('grandpa', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Last weekend William had to brush a lot of (1)......................... off the floor.', 1, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('leaves', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('After William cleaned the tree house, he saw some (2)......................... on the dry grass on the chair.', 2, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(small) eggs', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(3)......................... didn''t let William take them home.', 3, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Grandpa / (William''s/his) Grandfather / Grandad', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('The bird that came back to the eggs was (4)......................... .', 4, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('grey and white / white and grey', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(5)......................... phoned William a few days after he went home.', 5, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Grandma / (William''s/his) Grandmother / Grannie / Granny', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('William and his mum went to the farm by (6)......................... .', 6, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('car', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When William went to the farm again, he saw (7)......................... in the tree house.', 7, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(five / some) (little) (baby) birds', v_rw_part4_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.5. R&W Part 5: Trắc nghiệm điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (5, 'uploads/images/flyer_tests/rw/test14/p5.png',
                'Planets
        We live on one (0) nine planets. The name of our planet (1) is Earth. The other eight planets are Mars, Mercury, Venus, Neptune, Uranus, Pluto, Jupiter and Saturn. The planets are like big balls of rock and metal and they (2) go round the sun. The sun is not a planet, it is a very big star. Jupiter is bigger (3) the other planets and it has got 16 moons. Pluto is the smallest planet, and it is the coldest one because it is very far from the hot sun. Pluto has (4) got one moon. Mercury is the nearest planet to the sun and it is very hot. Our planet Earth is (5) Venus and Mars but they are very far from us. Rockets take (6) very long time to go from one planet to another. Earth is the only planet (7) things grow and people and animals live. Some people think that there are people (8) animals on some of the other planets. No one has (9) been to the other planets. Perhaps people (10) go to visit the other planets in the future.',
                v_section_rw_id)
        RETURNING id INTO v_rw_part5_id;

-- Câu hỏi P5.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(0)', 'Example', 0, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('at', v_rw_part5_id, FALSE, 'RW', q_id),
               ('of', v_rw_part5_id, TRUE, 'RW', q_id),
               ('from', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(1)', 1, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('call', v_rw_part5_id, FALSE, 'RW', q_id),
               ('called', v_rw_part5_id, TRUE, 'RW', q_id),
               ('calling', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(2)', 2, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('any', v_rw_part5_id, FALSE, 'RW', q_id),
               ('all', v_rw_part5_id, TRUE, 'RW', q_id),
               ('every', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(3)', 3, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('then', v_rw_part5_id, FALSE, 'RW', q_id),
               ('than', v_rw_part5_id, TRUE, 'RW', q_id),
               ('that', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(4)', 4, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('ever', v_rw_part5_id, FALSE, 'RW', q_id),
               ('only', v_rw_part5_id, TRUE, 'RW', q_id),
               ('once', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(5)', 5, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('into', v_rw_part5_id, FALSE, 'RW', q_id),
               ('between', v_rw_part5_id, TRUE, 'RW', q_id),
               ('until', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(6)', 6, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('the', v_rw_part5_id, FALSE, 'RW', q_id),
               ('a', v_rw_part5_id, TRUE, 'RW', q_id),
               ('an', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(7)', 7, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('which', v_rw_part5_id, FALSE, 'RW', q_id),
               ('where', v_rw_part5_id, TRUE, 'RW', q_id),
               ('when', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(8)', 8, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('but', v_rw_part5_id, FALSE, 'RW', q_id),
               ('or', v_rw_part5_id, TRUE, 'RW', q_id),
               ('if', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(9)', 9, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('be', v_rw_part5_id, FALSE, 'RW', q_id),
               ('been', v_rw_part5_id, TRUE, 'RW', q_id),
               ('being', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(10)', 10, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('have', v_rw_part5_id, FALSE, 'RW', q_id),
               ('will', v_rw_part5_id, TRUE, 'RW', q_id),
               ('do', v_rw_part5_id, FALSE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.6. R&W Part 6: Điền từ (Open Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (6, 'uploads/images/flyer_tests/rw/test14/p6.png',
                'Monday
        There (0) a new girl in my class today. She has just moved (1) London to our town. Her name is Helen. Her dad has got a job at the university. She sat next (2) me in class. She likes music and (3) the guitar very well. She''s very friendly, she lives very near us and she likes football too. I''m (4) to invite her to our house tomorrow after school. I asked Mum and she (5) ''Good idea!''',
                v_section_rw_id)
        RETURNING id INTO v_rw_part6_id;

-- Câu hỏi P6.0 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(0)', 0, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('was', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(1)', 1, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('from', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(2)', 2, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('to', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(3)', 3, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('plays', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(4)', 4, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('going/planning', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(5)', 5, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('said', v_rw_part6_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.7. R&W Part 7: Viết truyện (Creative Writing)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, section_id)
        VALUES ('7', '[
  "uploads/images/flyer_tests/rw/test14/p71.png",
  "uploads/images/flyer_tests/rw/test14/p72.png",
  "uploads/images/flyer_tests/rw/test14/p73.png"
]', v_section_rw_id)
        RETURNING id INTO v_rw_part7_id;

-- Câu trả lời mẫu (Sample Answer)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('A police officer found a tortoise lying on its back in the park. The tortoise couldn''t get up so the police officer picked it up. Then, he took it home with him and gave it some water. The tortoise was happy with his new family.', v_rw_part7_id, TRUE, 'RW');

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
        VALUES ('1', 'Examiner: "Hello. My name''s Jane/Ms Smith. What''s your surname? How old are you?"
Candidate: "Silver. ten."', v_section_speaking_id)
        RETURNING id INTO v_sp_part1_id;

-- Câu hỏi S1.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s your surname?', 1, 'S', v_sp_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Silver.', v_sp_part1_id, TRUE, 'S', q_id);

-- Câu hỏi S1.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How old are you?', 2, 'S', v_sp_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('ten.', v_sp_part1_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.2. Speaking Part 2: Tìm điểm khác biệt
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, image_url, section_id)
        VALUES ('2', 'Examiner: "Now, here are two pictures. My picture is nearly the same as yours, but some things are different. For example, in my picture there are three plants, but in your picture there are four plants. OK? I''m going to say something about my picture. You tell me how your picture is different."', '[
  "uploads/images/flyer_tests/speaking/test14/p21.png",
  "uploads/images/flyer_tests/speaking/test14/p22.png"
]', v_section_speaking_id)
        RETURNING id INTO v_sp_part2_id;

-- Câu hỏi S2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, the boy is drinking.', 1, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the boy''s eating.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, it''s half past four.', 2, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, it''s quarter past five.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, the doctor has got a blue torch in his pocket.', 3, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, he''s got an orange torch.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, I can see a computer on the desk.', 4, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, I can''t see a computer on the desk.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, there''s a girl with a broken arm. A woman is giving her a book.', 5, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, she''s giving her a comic.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, the toy truck is bigger than the toy train.', 6, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the train is bigger.', v_sp_part2_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.3. Speaking Part 3: Hỏi & Đáp thông tin
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, image_url, section_id)
        VALUES (3, 'Examiner: "Paul and Vicky have both been to the cinema to see a film. I don''t know anything about Paul''s film, but you do. So I''m going to ask you some questions. Then you ask me some questions about Vicky''s film."', 'uploads/images/flyer_tests/speaking/test14/p3.png', v_section_speaking_id)
        RETURNING id INTO v_sp_part3_id;

-- Câu hỏi S3.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When did Paul see the film?', 1, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(on) Saturday.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where is the cinema?', 2, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(It''s in) Market Street.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Who did he go with?', 3, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(his) uncle.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s the name of the film?', 4, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('''The Black Pirate''.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Is the film funny or sad?', 5, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(It''s) funny.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s the name of the film?', 6, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s called ''The Blue Dolphin''.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Is the film funny or sad?', 7, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s sad.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When did Vicky see the film?', 8, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('on Friday.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Who did she go with?', 9, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('She went with her grandmother.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where is the cinema?', 10, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s in Castle Road.', v_sp_part3_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.4. Speaking Part 4: Kể chuyện theo tranh
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, image_url, transcript, section_id)
        VALUES (4, '[
  "uploads/images/flyer_tests/speaking/test14/p41.png",
  "uploads/images/flyer_tests/speaking/test14/p42.png",
  "uploads/images/flyer_tests/speaking/test14/p43.png",
  "uploads/images/flyer_tests/speaking/test14/p44.png",
  "uploads/images/flyer_tests/speaking/test14/p45.png"
]', 'Examiner: "These pictures tell a story. It''s called ''Sam finds some treasure''. Just look at the pictures first. It''s Sam''s birthday today. His parents are giving him a present. Sam wants a drum. Now you tell the story."', v_section_speaking_id)
        RETURNING id INTO v_sp_part4_id;

-- Câu trả lời mẫu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('Candidate: "Sam''s opening his present. It''s a rucksack. Sam isn''t very happy. Sam is taking a map out of the rucksack. There''s a red cross on it. Sam is walking round the garden. He''s looking at the map. He''s looking under a tree. There''s a big drum. Sam is very happy."', v_sp_part4_id, TRUE, 'S');

/*
--------------------------------------------------------------------
5.5. Speaking Part 5: Hỏi đáp mở rộng
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, section_id)
        VALUES (5, 'Examiner: "Now let''s talk about your best friend."', v_section_speaking_id)
        RETURNING id INTO v_sp_part5_id;

-- Câu hỏi 1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s your best friend''s name?', 1, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s [Friend''s Name].', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How old is he/she?', 2, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(He/she''s) 12.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where does he/she live?', 3, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(He/she lives in) my street.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Is he/she tall or short?', 4, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(He/she''s) tall.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Tell me about the things you do with your best friend.', 5, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('We go to school together. We play computer games. We go to the park.', v_sp_part5_id, TRUE, 'S', q_id);

    END
$$;