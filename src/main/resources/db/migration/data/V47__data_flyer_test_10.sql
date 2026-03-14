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
        1. TẠO BÀI TEST CHÍNH (TEST 10)
        ====================================================================
        */
        INSERT INTO tests (name, attempt_count, test_label)
        VALUES ('Flyers test 10', 0, 'FLYER')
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
        VALUES ('1', 'uploads/audios/flyer_tests/test10/p1.MP3', 'Hello. This is the Cambridge Flyers Practice Listening Test, Test 2.
Part 1 Listen and look. There is one example.
MAN: There are a lot of people in the market today!
GIRL: Yes, that''s because the food is cheaper here.
GIRL: Are we going to buy something?
MAN: Perhaps. Look, there''s David!
GIRL: Where?
MAN: There. He''s wearing a blue jacket. He''s buying some onions, I think.
GIRL: And there''s Michael!
MAN: Oh. I don''t know him. Who is he?
GIRL: He''s standing next to that tree.
MAN: Oh. Is he the policeman?
GIRL: No. He''s a boy in my class. The policeman is his dad.
[pause]
Can you see the line? This is an example. Now you listen and draw lines.
[pause]
GIRL: Where''s Emma? She''s usually here on Saturdays.
MAN: She''s got a red car, hasn''t she?
GIRL: Yes. Why?
MAN: I can see her. She''s standing by it. Look!
[pause]
WOMAN: And do you remember your dad''s friend, Paul? He''s here, too.
BOY: No. Which one is he?
WOMAN: He works here in the market. He sells fruit. Look, there he is.
BOY: Is he the man with the beard?
WOMAN: That''s right.
[pause]
MAN: Look, there''s Daisy.
GIRL: Is that the girl in the red skirt?
MAN: No, the girl with the dog. She''s wearing jeans.
GIRL: Oh, I know her. She came to my party last year.
[pause]
GIRL: And look. Is that your friend Sally in the street, too?
MAN: Where? I haven''t seen her for a long time.
GIRL: Look. She''s picking up the apples. They''ve fallen out of her bag.
MAN: Oh, yes. Let''s go and help her.', 'uploads/images/flyer_tests/listening/test10/p1.png', v_section_listening_id)
        RETURNING id INTO v_l_part1_id;

-- Câu hỏi P1.1 (Emma)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(10,10)', 'Emma: the girl standing next to the red car.', 'uploads/images/flyer_tests/listening/test10/p1.png', 1, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Emma', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.2 (Michael)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(15,15)', 'Michael: the boy talking to the policeman.', 'uploads/images/flyer_tests/listening/test10/p1.png', 2, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Michael', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.3 (Paul)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(20,20)', 'Paul: the man with the beard, selling fruit.', 'uploads/images/flyer_tests/listening/test10/p1.png', 3, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Paul', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.4 (Daisy)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(25,25)', 'Daisy: the girl with a dog on a lead.', 'uploads/images/flyer_tests/listening/test10/p1.png', 4, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Daisy', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.5 (Sally)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(30,30)', 'Sally: the girl who''s dropped apples.', 'uploads/images/flyer_tests/listening/test10/p1.png', 5, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Sally', v_l_part1_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Betty', v_l_part1_id, FALSE, 'L', NULL),
               ('David', v_l_part1_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.2. Listening Part 2: Điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, transcript, image_url, audio_url, section_id)
        VALUES ('2',
                'Our new teacher
        Will start on: Tuesday
        Will teach us: (1) .........................
        Name: Mrs (2) .........................
        Classroom number: (3) .........................
        Classroom is next to: school (4) .........................
        Colour of teacher''s car: (5) .........................',
                'MAN: Right, please be quiet, everyone. I want to tell you about your new teacher.
BOY: When is the new teacher going to start teaching us, Miss Brown?
WOMAN: Next week, Harry.
BOY: Which day?
WOMAN: On Tuesday.
[pause]
BOY: Which subject will she teach us?
WOMAN: You ask a lot of questions, Harry.
BOY: Sorry, Miss Brown, but I just want to know.
WOMAN: All right. Well, she usually teaches maths, but she''s going to teach your class science.
BOY: And what''s her name?
WOMAN: Yes, that''s important! It''s Mrs Shaker.
BOY: Can you spell that for us? Is it S-H-A-K-E-R?
WOMAN: That''s right, Harry. Excellent.
BOY: And which classroom will she teach in?
WOMAN: She''ll be in classroom fifteen. And where is that, Harry?
BOY: It''s next to the school kitchen.
WOMAN: Good. Now, this is her first job, so please be kind to her.
BOY: I''ll meet her in the car park and carry all her bags and books. What colour is her car? Do you know?
WOMAN: Blue, I think. No, sorry, it''s black. The new secretary''s car is blue.
BOY: And can we ...?
WOMAN: That''s enough questions, Harry. Now we must start some work.',
                'uploads/images/flyer_tests/listening/test10/p2.png',
                'uploads/audios/flyer_tests/test10/p2.MP3',
                v_section_listening_id)
        RETURNING id INTO v_l_part2_id;

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Will teach us: (1)', 1, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('science', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Name: Mrs (2)', 2, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Shaker', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Classroom number: (3)', 3, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('15 / fifteen', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Classroom is next to: school (4)', 4, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('kitchen', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Colour of teacher''s car: (5)', 5, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('black', v_l_part2_id, TRUE, 'L', q_id);

/*
--------------------------------------------------------------------
3.3. Listening Part 3: Nối (Matching)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES (3, 'uploads/audios/flyer_tests/test10/p3.MP3','GIRL: Did you have a good day at work, Mum?
WOMAN: Oh Helen... I had a horrible day! I love my job but I left a lot of things at home this morning. I made some sandwiches last night for my lunch. I put them in the fridge and forgot to take them out.
[pause]
WOMAN: I didn''t have my umbrella with me so I got all wet when it started to rain. My umbrella was in the shower. I put it in there last night because it was wet.
GIRL: Oh dear! I hate bad weather.
WOMAN: Me too.
[pause]
WOMAN: And I didn''t have my comb with me.
GIRL: Did you forget to take that with you too?
WOMAN: Yes. It was in one of the pockets of my old coat, the one I wear in the garden. My hair was very untidy all day.
[pause]
WOMAN: And later on, I had to write a difficult letter and I couldn''t spell some of the words. I needed my dictionary to help me with that...
GIRL: But where was it?
WOMAN: On top of the television at home. I made some mistakes, I think!
[pause]
WOMAN: I needed to read about an important meeting too. The writing was very small. I couldn''t see the words.
GIRL: What was the problem?
WOMAN: I didn''t have my new glasses with me. I had them in the car yesterday, but then I left them on the table in the living room!
GIRL: You can read about it tomorrow, can''t you?
[pause]
WOMAN: And at the end of the day, I got to the station late because I forgot my watch too. I left it on the shelf by the mirror here. I didn''t know the time because there was no clock in the office, so I just guessed.
GIRL: Why didn''t you ask someone?
WOMAN: Oh, I was too busy. Tomorrow will be a better day!', NULL, v_section_listening_id)
        RETURNING id INTO v_l_part3_id;

-- Câu hỏi P3 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('sandwiches', 'Example', 'uploads/images/flyer_tests/listening/test10/p3E.png', 0, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test10/p3C.png', 'C', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('umbrella', 'uploads/images/flyer_tests/listening/test10/p31.png', 1, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test10/p3H.png', 'H', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('comb', 'uploads/images/flyer_tests/listening/test10/p32.png', 2, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test10/p3D.png', 'D', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('dictionary', 'uploads/images/flyer_tests/listening/test10/p33.png', 3, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test10/p3E.png', 'E', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('glasses', 'uploads/images/flyer_tests/listening/test10/p34.png', 4, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test10/p3G.png', 'G', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('watch', 'uploads/images/flyer_tests/listening/test10/p35.png', 5, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test10/p3A.png', 'A', v_l_part3_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors) cho Part 3
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test10/p3B.png', 'B', v_l_part3_id, FALSE, 'L', NULL),
            ('uploads/images/flyer_tests/listening/test10/p3F.png', 'F', v_l_part3_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.4. Listening Part 4: Trắc nghiệm A/B/C
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, audio_url, transcript, image_url, section_id)
        VALUES ('4',
                'Listen and tick (✓) the box.',
                'uploads/audios/flyer_tests/test10/p4.MP3','GIRL: Dad, my friends are going to see a film after school today. Can I go with them?
MAN: Well, what about your homework? And you''ve got your music lesson today, haven''t you?
GIRL: Yes, but the music teacher''s ill, and I can do my history homework tomorrow.
MAN: All right. But don''t be late.
[pause]
MAN: Shall I take you in the car?
GIRL: No, thanks. We''ll walk. It''s not far.
MAN: Well, take your gloves - it''s going to snow this evening.
GIRL: I''ve already got them, but could you give me some money?
MAN: Yes, OK!
GIRL: Oh Mum!
[pause]
MAN: Who''s going to go with you?
GIRL: Three of my friends, Betty, Sally and Kim.
MAN: Isn''t Emma going to go with you? You two are always together.
GIRL: No, she can''t come tonight.
[pause]
MAN: And what''s the name of the film?
GIRL: It''s called ''The Beach Party'' but it isn''t about beaches or parties.
MAN: I don''t understand.
GIRL: Well, it''s about a group of famous singers.
[pause]
MAN: Will you have dinner at home? We''re going to have fish tonight.
GIRL: No, I won''t have time. Can I take a sandwich with me?
MAN: No. Buy a burger in town. That will be better.
GIRL: OK.
[pause]
GIRL: I''ll be home at nine o''clock. Betty''s mum is going to bring us home in her car.
MAN: All right. Not a minute later. What''s her telephone number? It''s four five double six five, isn''t it?
GIRL: No. It''s four five double six one.
MAN: OK. Well, have a great time. And don''t be late. Nine, remember!',NULL,
                v_section_listening_id)
        RETURNING id INTO v_l_part4_id;

-- Câu hỏi P4.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('What does Sarah want to do after school?', 'Example', 0, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test10/p4EA.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test10/p4EB.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test10/p4EC.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

-- Câu hỏi P4.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What is Sarah''s dad going to give her?', 1, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test10/p41A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test10/p41B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test10/p41C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How many friends is Sarah going to go out with?', 2, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test10/p42A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test10/p42B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test10/p42C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s the film about?', 3, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test10/p43A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test10/p43B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test10/p43C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What will Sarah have for dinner?', 4, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test10/p44A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test10/p44B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test10/p44C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

-- Câu hỏi P4.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s Betty''s phone number?', 5, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test10/p45A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test10/p45B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test10/p45C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

/*
--------------------------------------------------------------------
3.5. Listening Part 5: Tô màu và Viết
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES ('5', 'uploads/audios/flyer_tests/test10/p5.MP3','WOMAN: Right, let''s do some colouring now.
BOY: OK. It''s a great picture. Can I colour the snake, the one in the tree?
WOMAN: Of course you can. Which colour shall we use?
BOY: How about blue?
WOMAN: Great!
[pause]
BOY: The river looks dangerous! Where are the children going, do you think?
WOMAN: I don''t know. Perhaps they''re going fishing. Would you like to colour the flag? The one in the river?
BOY: Not that one. The one on the boat.
WOMAN: OK. I''ll do it red, shall I?
BOY: Yes.
[pause]
BOY: And can I draw something, too?
WOMAN: Yes. Draw a fish in the water. Put it at the front of the picture, behind the frog.
BOY: OK.
WOMAN: And then colour it yellow.
BOY: All right.
[pause]
BOY: The children are camping. I can see their tents. Can I colour them, too?
WOMAN: Yes, but just colour one. The bigger one.
BOY: How about grey?
WOMAN: I don''t like that colour. Can I do it orange? That''s my favourite.
WOMAN: Yes, if you like.
[pause]
WOMAN: Can you write something in the picture now?
BOY: OK. What shall I write?
WOMAN: Let''s give the boat in the river a name. Write ''Storm'' on it.
BOY: That''s a strange name!
WOMAN: I know, but I like it.
[pause]
WOMAN: Now, the last thing to colour. You choose!
BOY: Can I colour the butterfly? The one next to the spider?
WOMAN: Of course you can. Colour it purple, please.
BOY: All right. Now it looks great!','uploads/images/flyer_tests/listening/test10/p5.png', v_section_listening_id)
        RETURNING id INTO v_l_part5_id;

-- Câu hỏi P5.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(10,10)', 'Colour the snake in the tree - blue.', 0, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('blue', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.1
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(20,20)', 'Colour the flag on the boat - red.', 1, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('red', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(30,30)', 'Draw one fish behind the frog, at the front of the picture, and colour fish - yellow.', 2, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('draw a fish / yellow', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(40,40)', 'Colour the larger tent - orange.', 3, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('orange', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(50,50)', 'Write a name on the boat on the river - Storm.', 4, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Storm', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(60,60)', 'Colour the butterfly next to the spider - purple.', 5, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('purple', v_l_part5_id, TRUE, 'L', q_id);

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
        VALUES ('This comes from sheep and people make warm clothes and blankets with it.', 'Example', 0, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('wool', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('If you want to post a letter you usually have to put this on the envelope.', 1, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a stamp', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('This comes from trees and people make a lot of things with it, for example, tables, chairs and shelves.', 2, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('wood', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('This can take a lot of people from one place to another. You wait at stations for it.', 3, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a train', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You use this to draw straight lines. It is made of plastic.', 4, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a ruler', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You ride on this and you have to use your legs to make it go.', 5, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a bicycle', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('This yellow metal comes from rocks in the ground and it is very expensive and very beautiful.', 6, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('gold', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('This usually smells nice and people use it when they wash their hands.', 7, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('soap', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('If someone is ill, this can take them quickly through the traffic to the hospital.', 8, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('an ambulance', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('People usually write on these and send them to their friends and family when they are on holiday.', 9, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('postcards', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Windows are made of this because you can see through it, but it is easy to break.', 10, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('glass', v_rw_part1_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('newspapers', v_rw_part1_id, FALSE, 'RW', NULL),
               ('scissors', v_rw_part1_id, FALSE, 'RW', NULL),
               ('a lorry', v_rw_part1_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.2. R&W Part 2: Hội thoại
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (2, 'uploads/images/flyer_tests/rw/test10/p2.png', 'Alex is talking to her mum about going out. Read the conversation and choose the best answer. Write a letter (A-H) for each answer.', v_section_rw_id)
        RETURNING id INTO v_rw_part2_id;

-- Câu hỏi P2.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('Mum: There''s a new swimming pool in the city. Would you like to go?', 'Example', 0, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('C. Yes, I would. What a great idea!', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Alex: When can we go? This morning?', 1, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('E. No, not until after lunch.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Alex: Where is the swimming pool?', 2, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('H. It''s over the bridge near the station.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Alex: How are we going to get there, Mum?', 3, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('A. By bus, I think. That''s quickest.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Alex: What shall I take with me?', 4, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('F. Just put all your swimming things in your sports bag.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Alex: Can I bring my friend, Jane? She loves swimming, too.', 5, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('B. Yes. Call her now.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('D. Because we walked all the way!', v_rw_part2_id, FALSE, 'RW', NULL),
               ('G. Come on! Let''s do that now.', v_rw_part2_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.3. R&W Part 3: Điền từ vào truyện ngắn
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (3, 'uploads/images/flyer_tests/rw/test10/p3.png', 'Last Saturday afternoon, Mr Brown said to his children, Betty and William, ''I''m going to (0) the dinner today. There''s a lot of food in the fridge so we don''t need to go to the (1) . Don''t eat anything before dinner.'' Mr Brown made a cake first. He broke some chocolate into pieces and put it in a (2) on the table. The chocolate looked nice. He put one piece in his mouth, then another and then some more. Then he made a pizza. He found some cheese for the top. He (3) the cheese into pieces with a knife. He ate a piece then he ate some more. Then he made soup. He tried it with a spoon. Then he tried it again. The dinner was (4) , but Mr Brown couldn''t eat it. ''Are you ill?'' asked Betty. ''No. I''m fine,'' said Mr Brown. ''But I''m not (5) because I ate too much in the kitchen!''', v_section_rw_id)
        RETURNING id INTO v_rw_part3_id;

-- Câu hỏi P3.0
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('0', 0, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('cook', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('1', 1, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('store', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('2', 2, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('bowl', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('3', 3, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('cut', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('4', 4, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('ready', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('5', 5, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('hungry', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.6 (Title)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('6 Now choose the best name for this story. Tick one box.', 6, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Mr Brown eats too much', v_rw_part3_id, TRUE, 'RW', q_id),
               ('Mr Brown buys too much food', v_rw_part3_id, FALSE, 'RW', q_id),
               ('Mr Brown is ill', v_rw_part3_id, FALSE, 'RW', q_id);

-- Đáp án nhiễu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('high', v_rw_part3_id, FALSE, 'RW', NULL),
               ('ticket', v_rw_part3_id, FALSE, 'RW', NULL),
               ('grew', v_rw_part3_id, FALSE, 'RW', NULL),
               ('spend', v_rw_part3_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.4. R&W Part 4: Đọc hiểu & điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (4, 'uploads/images/flyer_tests/rw/test10/p4.png',
                'David''s busy morning
        It was Saturday morning and David''s mother had lots of work to do. David''s baby sister, Katy, was only two and a half, and David''s father, who was a fireman, always worked at the fire station until midnight. David was fourteen. He liked reading books about animals, reading magazines about computers and watching football on the television. At 11 o''clock, he was lying on the sofa in the living room when his mother came in. ''I want to get some medicine from the chemist''s and some fruit and vegetables from the supermarket. Katy is sleeping so I can''t take her with me. You can stay here with her, or go to the shops for me. Which job do you want to do?'' It was a hot day and David didn''t want to go out. ''I''ll stay with Katy,'' he said. ''That will be easier.'' David''s mother left, but Katy only slept for five more minutes, and then she woke up. ''David play with Katy!'' she shouted. David gave her some toys, then read her a story. Then he found some paints for her and she painted a picture. After that, he had to tidy Katy''s room. When his mother came home, he said, ''I''ve been very busy and I''m very tired now! I chose the wrong job, Mum!!''',
                v_section_rw_id)
        RETURNING id INTO v_rw_part4_id;

-- Câu hỏi P4.01 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('David''s mother had to do ......................... .', 0, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('lots of work', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.02 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('David''s baby sister was ......................... years old.', 0, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('two and a half', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('David''s dad wasn''t at home because he didn''t finish work until (1).........................', 1, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('midnight / 12 / twelve (o''clock) (am)', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('David liked reading about (2)......................... and computers.', 2, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('animals', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('David was in (3)......................... when his mum came to talk to him.', 3, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('the living room', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('David''s mum needed to go to the supermarket to get some (4).........................', 4, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('fruit (and) vegetables', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('David decided to stay (5)......................... because he didn''t want to go into the town.', 5, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('at home / (at home) with Katy / his sister', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When Katy woke up she said, ''(6).........................''', 6, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('David play with Katy', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('The job that David chose made him feel (7).........................', 7, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(very) tired', v_rw_part4_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.5. R&W Part 5: Trắc nghiệm điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (5, 'uploads/images/flyer_tests/rw/test10/p5.png',
                'Whales
        Whales are sea animals that look like very big fish. But whales are different from fish because their babies (0) with their mothers and drink their mother''s milk (1) a year or more. Whales are also different from fish because they (2) to swim up to the top of the water (3) take air in every 30 or 40 minutes. (4) are two different kinds of whales: whales with teeth and whales without teeth. One kind of whale that (5) have teeth is the Blue Whale. Blue Whales are the (6) animals in the world, but they only eat very small sea animals. These are (7) ''krill''. Dolphins are a kind of whale with teeth. They eat fish and live in family groups. They learn quickly and people (8) swim with dolphins never (9) them because they are very clever, friendly and beautiful. Whales have strange songs which they whistle or sing under the water. These songs are very loud. The whale is noisier (10) all other animals.',
                v_section_rw_id)
        RETURNING id INTO v_rw_part5_id;

-- Câu hỏi P5.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(0)', 'Example', 0, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('stay', v_rw_part5_id, TRUE, 'RW', q_id),
               ('stays', v_rw_part5_id, FALSE, 'RW', q_id),
               ('staying', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(1)', 1, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('of', v_rw_part5_id, FALSE, 'RW', q_id),
               ('since', v_rw_part5_id, FALSE, 'RW', q_id),
               ('for', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(2)', 2, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('has', v_rw_part5_id, FALSE, 'RW', q_id),
               ('have', v_rw_part5_id, TRUE, 'RW', q_id),
               ('had', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(3)', 3, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('at', v_rw_part5_id, FALSE, 'RW', q_id),
               ('by', v_rw_part5_id, FALSE, 'RW', q_id),
               ('to', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(4)', 4, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('There', v_rw_part5_id, TRUE, 'RW', q_id),
               ('They', v_rw_part5_id, FALSE, 'RW', q_id),
               ('Those', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(5)', 5, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('doesn''t', v_rw_part5_id, TRUE, 'RW', q_id),
               ('don''t', v_rw_part5_id, FALSE, 'RW', q_id),
               ('didn''t', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(6)', 6, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('big', v_rw_part5_id, FALSE, 'RW', q_id),
               ('bigger', v_rw_part5_id, FALSE, 'RW', q_id),
               ('biggest', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(7)', 7, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('called', v_rw_part5_id, TRUE, 'RW', q_id),
               ('calling', v_rw_part5_id, FALSE, 'RW', q_id),
               ('call', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(8)', 8, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('which', v_rw_part5_id, FALSE, 'RW', q_id),
               ('who', v_rw_part5_id, TRUE, 'RW', q_id),
               ('when', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(9)', 9, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('forget', v_rw_part5_id, TRUE, 'RW', q_id),
               ('forgot', v_rw_part5_id, FALSE, 'RW', q_id),
               ('forgotten', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(10)', 10, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('or', v_rw_part5_id, FALSE, 'RW', q_id),
               ('from', v_rw_part5_id, FALSE, 'RW', q_id),
               ('than', v_rw_part5_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.6. R&W Part 6: Điền từ (Open Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (6, 'uploads/images/flyer_tests/rw/test10/p6.png',
                'Saturday December 29
        I (0) a great time in the snow today with my friends. We took our sledges to the (1) of the hill and raced them down to the bottom. After a few hours it was too dangerous (2) go up there because the snow on the hill was like ice. But it will snow again tonight, Mum says, so we are (3) to do it again tomorrow. This (4) when I came home for my dinner, my fingers (5) blue, so I''ve got some warmer gloves for tomorrow.',
                v_section_rw_id)
        RETURNING id INTO v_rw_part6_id;

-- Câu hỏi P6.0 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(0)', 0, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('had', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(1)', 1, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('top', v_rw_part6_id, TRUE, 'RW', q_id);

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
        VALUES ('going', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(4)', 4, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('evening/afternoon', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(5)', 5, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('were', v_rw_part6_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.7. R&W Part 7: Viết truyện (Creative Writing)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, section_id)
        VALUES ('7', '[
  "uploads/images/flyer_tests/rw/test10/p71.png",
  "uploads/images/flyer_tests/rw/test10/p72.png",
  "uploads/images/flyer_tests/rw/test10/p73.png"
]', v_section_rw_id)
        RETURNING id INTO v_rw_part7_id;

-- Câu trả lời mẫu (Sample Answer) cho hình ảnh vừa cung cấp
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('Two boys are playing football in the garden. One boy kicks the ball very hard. Oh no! The ball hits the window of a house and breaks the glass. The boys are very worried. An old woman comes out of the house. The boys are very sorry and they hold up signs saying ''Sorry!''. The old woman smiles and forgives them.', v_rw_part7_id, TRUE, 'RW');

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
        VALUES ('2', 'Examiner: "Now, here are two pictures. My picture is nearly the same as yours, but some things are different. For example, there are three parrots in my picture, but in your picture there are five. OK? I''m going to say something about my picture. You tell me how your picture is different."', '[
  "uploads/images/flyer_tests/speaking/test10/p21.png",
  "uploads/images/flyer_tests/speaking/test10/p22.png"
]', v_section_speaking_id)
        RETURNING id INTO v_sp_part2_id;

-- Câu hỏi S2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, a girl is running down the stairs.', 1, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, she''s running up the stairs.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, there''s a banana tree.', 2, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, there''s an orange tree.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, the clock is on the left.', 3, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the clock is on the right.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, the man with a purple jacket has got a rucksack.', 4, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the man has got a suitcase.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, the tables are round.', 5, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the tables are square.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, there are some glasses on the tables.', 6, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, there aren''t any glasses on the tables.', v_sp_part2_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.3. Speaking Part 3: Hỏi & Đáp thông tin
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, image_url, section_id)
        VALUES (3, 'Examiner: "This is David and Betty. They have got computers. I don''t know anything about David''s computer, but you do. So I''m going to ask you some questions. Then you ask me questions about Betty''s computer."', 'uploads/images/flyer_tests/speaking/test10/p3.png', v_section_speaking_id)
        RETURNING id INTO v_sp_part3_id;

-- Câu hỏi S3.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How old is David''s computer?', 1, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(It''s) 2 years old.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When does he use his computer?', 2, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(at) weekends.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Does he like computer games?', 3, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Yes, space games.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where is his computer?', 4, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(It''s in) the living room.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Who gave him his computer?', 5, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(his) grandmother.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where is Betty''s computer?', 6, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s in her bedroom.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How old is Betty''s computer?', 7, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s 6 months old.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Who gave Betty her computer?', 8, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Uncle Harry.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When does she use her computer?', 9, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('after school.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Does she like computer games?', 10, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Yes, monster games.', v_sp_part3_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.4. Speaking Part 4: Kể chuyện theo tranh
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, image_url, transcript, section_id)
        VALUES (4, '[
  "uploads/images/flyer_tests/speaking/test10/p41.png",
  "uploads/images/flyer_tests/speaking/test10/p42.png",
  "uploads/images/flyer_tests/speaking/test10/p43.png",
  "uploads/images/flyer_tests/speaking/test10/p44.png",
  "uploads/images/flyer_tests/speaking/test10/p45.png"
]', 'Examiner: "These pictures tell a story. It''s called ''Robert helps a man''. Just look at the pictures first. Robert has got a new bicycle. He''s very happy because he likes riding in the countryside. It''s a cold day so he is wearing a long scarf. Now you tell the story."', v_section_speaking_id)
        RETURNING id INTO v_sp_part4_id;

-- Câu trả lời mẫu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('Candidate: "Robert''s riding his bike by the river. He can see a boat. A man''s sleeping in the boat. It''s dangerous because the boat''s near a waterfall. Robert''s shouting. The man has woken up. Robert''s throwing him his scarf. Robert is pulling the boat with his scarf. Now the boat''s on the grass. The man''s very happy. He''s saying ''Thank you'' to Robert."', v_sp_part4_id, TRUE, 'S');

/*
--------------------------------------------------------------------
5.5. Speaking Part 5: Hỏi đáp mở rộng
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, section_id)
        VALUES (5, 'Examiner: "Now, let''s talk about your school."', v_section_speaking_id)
        RETURNING id INTO v_sp_part5_id;

-- Câu hỏi 1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s your favourite lesson?', 1, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('English.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Who is your best friend at school?', 2, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Mario.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What sports can you play at school?', 3, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('football.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What time do lessons start?', 4, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('8 o''clock.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Tell me about your teacher.', 5, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Her name''s Miss Brown. She''s tall. She''s very kind.', v_sp_part5_id, TRUE, 'S', q_id);

    END
$$;