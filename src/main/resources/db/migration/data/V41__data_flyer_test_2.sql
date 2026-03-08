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
        VALUES ('Flyers test 2', 0, 'FLYER')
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
        VALUES ('1', 'uploads/audios/flyer_tests/test2/p1.MP3', 'R: Hello. This is the Cambridge Flyers Listening test.
Part 1. Listen and look. There is one example.
F: Do you know some of these people at the beach?
Mch: Yes, I do. Can you see the man under the umbrella?
F: Do you mean the one who''s holding the magazine?
Mch: Yes, him. That''s my cousin, David.
R: Can you see the line? This is an example. Now you listen and draw lines.
F: Do you know the girls who are playing volleyball?
Mch: I know one of them - the girl in the pink skirt.
F: What''s her name?
Mch: Emma. Her brother''s a friend of mine. We go skateboarding together sometimes.
F: That man doesn''t look very happy!
Mch: Oh, you mean William? Well, he was asleep, but he woke up when the volleyball hit him on the head!
F: What''s he saying?
Mch: Please be more careful next time, I think!
F: Can you see that boy?
Mch: The one who''s falling into the water?
F: No the other one who''s just pushed him. The boy in the blue shorts. That''s my cousin, Oliver.
Mch: Well he isn''t very kind.
F: Oh, it''s OK. They''re only playing.
Mch: And look. Daisy''s here too.
F: She''s trying to make those flies go away I think. They like ice cream!
Mch: I didn''t mean the girl in the swimsuit. I meant the one who''s holding the net.
F: Oh, her. Right. I see.
Mch: I think she''s going to go fishing.
F: And what''s that boy''s name?
Mch: Which boy?
F: The boy with the shell. Is he collecting them?
Mch: Perhaps. He''s got a big smile on his face. He''s called Jack.
F: Right. Let''s go and talk to him.
Mch: OK.
R: That is the end of Part 1.', 'uploads/images/flyer_tests/listening/test2/p1.png', v_section_listening_id)
        RETURNING id INTO v_l_part1_id;

        -- Câu hỏi P1 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(2,6)', 'David: man reading magazine under umbrella', 'uploads/images/flyer_tests/listening/test2/p1.png', 0, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'David', v_l_part1_id, TRUE, 'L', q_id);

        -- Câu hỏi P1.1 (Emma)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(11,10)', 'Emma: girl in pink skirt playing volleyball', 'uploads/images/flyer_tests/listening/test2/p1.png', 1, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Emma', v_l_part1_id, TRUE, 'L', q_id);

        -- Câu hỏi P1.2 (William)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(5,8)', 'William: man looking angry, pointing to ball', 'uploads/images/flyer_tests/listening/test2/p1.png', 2, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'William', v_l_part1_id, TRUE, 'L', q_id);

        -- Câu hỏi P1.3 (Oliver)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(5,16)', 'Oliver: boy pushing other boy into the sea', 'uploads/images/flyer_tests/listening/test2/p1.png', 3, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Oliver', v_l_part1_id, TRUE, 'L', q_id);

        -- Câu hỏi P1.4 (Daisy)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(18,6)', 'Daisy: girl wearing hat holding fishing net', 'uploads/images/flyer_tests/listening/test2/p1.png', 4, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Daisy', v_l_part1_id, TRUE, 'L', q_id);

        -- Câu hỏi P1.5 (Jack)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(15,6)', 'Jack: boy in blue shorts holding shell', 'uploads/images/flyer_tests/listening/test2/p1.png', 5, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Jack', v_l_part1_id, TRUE, 'L', q_id);

        -- Đáp án nhiễu (distractor) cho Part 1
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Sophia', v_l_part1_id, FALSE, 'L', NULL);

        /*
        --------------------------------------------------------------------
        3.2. Listening Part 2: Điền từ
        --------------------------------------------------------------------
        */
        INSERT INTO flyer_listening_parts (part_number, content, transcript, image_url, audio_url, section_id)
        VALUES ('2',
                'About a: new house',
                'R: Part 2. Listen and look. There is one example.
Fch: Dad. The man from the ''New Homes'' office phoned today. He wanted to speak to you.
M: Oh, yes. Was it about a house which someone wants to sell?
Fch: Yes, that''s right. And it sounds really cool!
M: Well, we might buy it.
R: Can you see the answer? Now you listen and write.
M: Where is the house? I mean, what''s the address?
Fch: It''s number 12 Princes Street.
M: How do you spell the name of the street? I want to write it down.
Fch: It''s P-R-I-N-C-E-S.
M: I don''t know that street. Is it near the train station? That''s important for me.
Fch: No, it isn''t. It''s near the library. It''s a nice quiet street, he said. My friend Jane lives near there and she likes it very much.
M: How many bedrooms has it got?
Fch: It''s got three. And - listen to this! - there are two bathrooms: a big one upstairs and a smaller one downstairs.
M: Well, that''s good for us. Is there a garden?
Fch: Yes, there is.
M: And is there a swimming pool in the garden?
Fch: No, Dad. There''s a swing in it.
M: Mm. It sounds nice. How much is it?
Fch: The man didn''t tell me. But my friend Jane says...
M: He didn''t tell you? But that''s the most important thing. Well, is it expensive?
Fch: Sorry, Dad, I don''t know. But there''s something else, something great...
M: What?
Fch: The house has got a music room!
M: Has it? Well, that''s something different. Where is it?
Fch: It''s in the basement. I could play my pop music and drums really loudly!
M: Yes, you could. Mm... well, let''s go and look at this house, shall we?',
                'uploads/images/flyer_tests/listening/test2/p2',
                'uploads/audios/flyer_tests/test2/p2.MP3',
                v_section_listening_id)
        RETURNING id INTO v_l_part2_id;

        -- Câu hỏi P2 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('About a: new (0)', 'Example: house', NULL, 0, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;

        -- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Address: 12 (1) Street', NULL, NULL, 1, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Princes', v_l_part2_id, TRUE, 'L', q_id);

        -- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('It''s near the: (2)', NULL, NULL, 2, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'library', v_l_part2_id, TRUE, 'L', q_id);

        -- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Smaller bathroom is: (3)', NULL, NULL, 3, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'downstairs', v_l_part2_id, TRUE, 'L', q_id);

        -- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Garden has: a (4)', NULL, NULL, 4, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'swing', v_l_part2_id, TRUE, 'L', q_id);

        -- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('There''s a music room in: the (5)', NULL, NULL, 5, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'basement', v_l_part2_id, TRUE, 'L', q_id);

        /*
        --------------------------------------------------------------------
        3.3. Listening Part 3: Nối (Matching)
        --------------------------------------------------------------------
        */
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES (3,
                'uploads/audios/flyer_tests/test2/p3.MP3','R: Part 3. Listen and look. There is one example.
Peter teaches an art class for grown-ups. They have had a competition and Peter is talking about the paintings. Which picture did each person paint?
F: Can you tell me something about the art competition, Peter?
M: Yes, of course. There were 25 paintings when we started, and I''ve chosen six. They''re all excellent, so it''s very difficult to choose just one.
F: What about this picture?
M: The table with the bowl of fruit in the middle of it? That''s Mr Green''s. I could eat that large piece of cheese, it looks so good. The light in the painting is excellent too, isn''t it?
F: Yes.
R: Can you see the letter B? Now you listen and write a letter in each box.
F: I like this picture of the old castle. Whose is this?
M: Ah... let me see... That''s one of Mrs Cook''s. She started painting it in the morning but then it began to rain.
F: So she had to finish it later...
M: That''s right. In her hotel room.
F: Tell me about this picture, here. The fields look lovely in the summer sun, don''t they?
M: Yes! It looks like a brilliant place for a picnic... no houses or streets. I think that''s one of the best pictures by Mrs West that I''ve ever seen.
F: And what do you think of this one? What''s it called?
M: A Day at the Races. The artist, Miss Richards, has a lot of dogs at home which she enjoys painting... but this is the first time she''s tried painting horses.
F: Well I think it''s really good.
M: So do I.
F: This one is a favourite.
M: I can understand that. But snow isn''t easy to paint. Mountains are really difficult too.
F: Yes, but Mr Bridges didn''t have to worry about that, here.
M: No. And the kids are having lots of fun. Look!
F: Yes!
M: Oh... I''m very interested in this one.
F: Yes me too. Mrs Hill''s very good at painting water.
M: Who''s the person in the lake?
F: Her husband! It looks wonderful there. Thanks for showing me all the paintings. Well done to everyone.',NULL,
                v_section_listening_id)
        RETURNING id INTO v_l_part3_id;

        -- Câu hỏi P3 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Mr Green', 'Example', 'uploads/images/flyer_tests/listening/test2/p31.png', 0, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test2/p3B.png', 'B', v_l_part3_id, TRUE, 'L', q_id);

        -- Câu hỏi P3.1 (Mrs Cook -> H)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Mrs Cook', NULL, 'uploads/images/flyer_tests/listening/test2/p32.png', 1, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, part_id, is_correct, content, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test2/p3H.png', v_l_part3_id, TRUE,'H',  'L', q_id);

        -- Câu hỏi P3.2 (Mrs West -> C)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Mrs West', NULL, 'uploads/images/flyer_tests/listening/test2/p33.png', 2, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test2/p3C.png', 'C', v_l_part3_id, TRUE, 'L', q_id);

        -- Câu hỏi P3.3 (Miss Richards -> A)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Miss Richards', NULL, 'uploads/images/flyer_tests/listening/test2/p34.png', 3, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test2/p3A.png', 'A', v_l_part3_id, TRUE, 'L', q_id);

        -- Câu hỏi P3.4 (Mr Bridges -> D)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Mr Bridges', NULL, 'uploads/images/flyer_tests/listening/test2/p35.png', 4, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test2/p3D.png', 'D', v_l_part3_id, TRUE, 'L', q_id);

        -- Câu hỏi P3.5 (Mrs Hill -> E)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Mrs Hill', NULL, 'uploads/images/flyer_tests/listening/test2/p36.png', 5, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test2/p3E.png', 'E', v_l_part3_id, TRUE, 'L', q_id);

        -- Đáp án nhiễu (distractors) cho Part 3 (F, G)
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test2/p3F.png', 'F', v_l_part3_id, FALSE, 'L', NULL),
            ('uploads/images/flyer_tests/listening/test2/p3G.png', 'G', v_l_part3_id, FALSE, 'L', NULL);

        /*
        --------------------------------------------------------------------
        3.4. Listening Part 4: Trắc nghiệm A/B/C
        --------------------------------------------------------------------
        */
        INSERT INTO flyer_listening_parts (part_number, content, audio_url, transcript, image_url, section_id)
        VALUES ('4',
                'Listen and tick (V) the box.',
                'uploads/audios/flyer_tests/test2/p4.MP3','R: Part 4. Listen and look. There is one example.
What is Frank doing?
F: Frank! What are you doing? Are you playing video games again?
Mch: No, Mum. I''m tidying the living room.
F: Oh. Are you? Well, that''s great, but please come upstairs and help me.
Mch: Why?
F: I''m putting your clothes in the suitcase. Have you forgotten? We''re going to go on holiday today!
R: Can you see the tick? Now you listen and tick the box.
R: One. Which shirt does Frank want to take on holiday?
F: Which shirt do you want to take on holiday?
Mch: Well, I don''t want that striped one - it''s too small now.
F: Mm. You''re right. What about this one with the butterflies on it?
Mch: No, thanks. I hate that shirt. I want to take that black one.
F: For a holiday in the sun? Oh, Frank!
R: Two. Where are the tickets?
F: Have you seen the plane tickets, Frank? I can''t find them.
Mch: I saw them this morning. They were on the shelf in your room, I think.
F: Well, they''re not there now.
Mch: Have you looked in your handbag?
F: Yes, of course I have. Oh, here they are - on the desk, next to this book!
R: Three. What time do they have to arrive at the airport?
F: What time is it now?
Mch: It''s quarter past ten.
F: We have to meet Dad at the airport at 1.30. No later.
Mch: Are we going to take a taxi there?
F: Yes. It will arrive here at 12 o''clock. We must be ready then.
R: Four. Who is going to look after their pets?
F: Mrs Hill will be here soon. We have to talk about the pets.
Mch: She is going to look after them?
F: No, her son, Michael, is going to do it.
Mch: Why can''t Grandpa do it?
F: Oh, Frank, he can''t come here every day. It''s too far.
R: Five. Where are they going to have lunch?
Mch: Are we going to have lunch here, Mum?
F: No, it''s too early. We can have it on the plane.
Mch: Can''t we buy something at the airport? We''ll be very hungry.
F: We won''t have time, Frank. You''ll be OK - you had a lot to eat this morning!',NULL,
                v_section_listening_id)
        RETURNING id INTO v_l_part4_id;

        -- Câu hỏi P4 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('What is Frank doing?', 'Example', NULL, 0, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test2/p4EA.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test2/p4EB.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test2/p4EC.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

        -- Câu hỏi P4.1 (Answer C)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Which shirt does Frank want to take on holiday?', NULL, NULL, 1, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test2/p41A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test2/p41B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test2/p41C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

        -- Câu hỏi P4.2 (Answer A)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Where are the tickets?', NULL, NULL, 2, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test2/p42A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test2/p42B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test2/p42C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

        -- Câu hỏi P4.3 (Answer C)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('What time do they have to arrive at the airport?', NULL, NULL, 3, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test2/p43A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test2/p43B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test2/p43C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

        -- Câu hỏi P4.4 (Answer C)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Who is going to look after their pets?', NULL, NULL, 4, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test2/p44A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test2/p44B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test2/p44C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

        -- Câu hỏi P4.5 (Answer B)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Where are they going to have lunch?', NULL, NULL, 5, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test2/p45A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test2/p45B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test2/p45C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

        /*
        --------------------------------------------------------------------
        3.5. Listening Part 5: Tô màu và Viết
        --------------------------------------------------------------------
        */
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES ('5',
                'uploads/audios/flyer_tests/test2/p5.MP3','R: Part 5. Listen and look at the picture. There is one example.
Fch: Can I colour this picture, please?
M: Yes, of course, Betty. Can you see the cloud?
Fch: The one that''s in front of the sun?
M: That''s right. Colour that yellow.
Fch: OK.
R: Can you see the yellow cloud? This is an example. Now you listen and colour and write.
R: One
M: The man''s looking at the penguins, I think.
Fch: They''re so funny. Can I colour one of those next?
M: Yes. Colour the one that''s standing on the top of the rock. Use grey for that.
Fch: All right. There! I think it''s waving with its wings!
R: Two
Fch: I think the octopus looks scary!
M: Do you? Perhaps the larger one does. Well let''s colour the smaller one.
Fch: Cool! Green?
M: No, let''s make it pink, this time.
Fch: All right. I''ve got that colour here.
M: Brilliant.
R: Three
M: How about some writing now? Look at the boat.
Fch: OK. One word is missing there, isn''t it?
M: Yes! Above the words ''of the Sea'' there''s a space. In that space, write the word QUEEN. Can you do that?
Fch: Sure! That''s a good name for a boat.
R: Four
Fch: Can I write something else, too?
M: Yes. What would you like to write?
Fch: Well, I''d like to write something on the treasure box... in that square.
M: GOLD?
Fch: Yes! I was thinking the same as you! Do you think they''ll find it?
M: I don''t know.
R: Five
M: And now for some more colouring.
Fch: Can I colour the spotted fish? The little one. It looks really sweet.
M: I agree, but colour the striped one for me please, instead.
Fch: No problem. Can I use purple?
M: Yes. Good idea. Thank you. Fantastic.
R: That is the end of the Flyers Listening test.',
                'uploads/images/flyer_tests/listening/test2/p5.png',
                v_section_listening_id)
        RETURNING id INTO v_l_part5_id;

        -- Câu hỏi P5.1 (Colour penguin grey)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(15,13)', 'Colour penguin on top of rock waving wings - grey', 1, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'grey', v_l_part5_id, TRUE, 'L', q_id);

        -- Câu hỏi P5.2 (Colour smaller octopus pink)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(3,5)', 'Colour smaller of the two octopuses - pink', 2, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'pink', v_l_part5_id, TRUE, 'L', q_id);

        -- Câu hỏi P5.3 (Write QUEEN on boat)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(8,13)', 'Write QUEEN on side of boat above ''of the Sea''', 3, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'QUEEN', v_l_part5_id, TRUE, 'L', q_id);

        -- Câu hỏi P5.4 (Write GOLD on treasure box)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(13,2)', 'Write GOLD in square on treasure box', 4, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'GOLD', v_l_part5_id, TRUE, 'L', q_id);

        -- Câu hỏi P5.5 (Colour striped fish purple)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(4,10)', 'Colour striped fish - purple', 5, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'purple', v_l_part5_id, TRUE, 'L', q_id);

        -- Đáp án nhiễu (distractors) cho Part 5
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type)
        VALUES
            (NULL, 'green', v_l_part5_id, FALSE, 'L'),
            (NULL, 'STAR', v_l_part5_id, FALSE, 'L'),
            (NULL, 'red', v_l_part5_id, FALSE, 'L');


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
        VALUES ('Some people write in this at the end of every day.', 'Example',NULL, 0, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a diary', v_rw_part1_id, TRUE, 'RW', q_id);

        -- Câu hỏi P1.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('These are dark, cold places inside mountains, and sometimes bats live in them.', NULL, 1, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'caves', v_rw_part1_id, TRUE, 'RW', q_id);

        -- Câu hỏi P1.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('A driver takes people who are very ill to see doctors in hospital in this.', NULL, 2, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'an ambulance', v_rw_part1_id, TRUE, 'RW', q_id);

        -- Câu hỏi P1.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('If you can''t spell a word, you can look for the meanings and spellings of different words in this.', NULL, 3, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a dictionary', v_rw_part1_id, TRUE, 'RW', q_id);

        -- Câu hỏi P1.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('This person carries meals on plates to people in restaurants.', NULL, 4, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a waiter', v_rw_part1_id, TRUE, 'RW', q_id);

        -- Câu hỏi P1.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('This is a very dry place where there is usually sand on the ground.', NULL, 5, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a desert', v_rw_part1_id, TRUE, 'RW', q_id);

        -- Câu hỏi P1.6
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('If you go for a walk in these, you see some trees and perhaps birds, too.', NULL, 6, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'woods', v_rw_part1_id, TRUE, 'RW', q_id);

        -- Câu hỏi P1.7
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('You go and see this person if you have a hole in your tooth.', NULL, 7, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a dentist', v_rw_part1_id, TRUE, 'RW', q_id);

        -- Câu hỏi P1.8
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('This is something you write on and send to a friend when you are on holiday.', NULL, 8, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a postcard', v_rw_part1_id, TRUE, 'RW', q_id);

        -- Câu hỏi P1.9
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('This is a kind of road where you can travel very quickly from city to city.', NULL, 9, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a motorway', v_rw_part1_id, TRUE, 'RW', q_id);

        -- Câu hỏi P1.10
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('You find this round and black thing on the wheels of cars and motorbikes.', NULL, 10, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a tyre', v_rw_part1_id, TRUE, 'RW', q_id);

        -- Đáp án nhiễu (distractors) cho Part 1
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'a calendar', v_rw_part1_id, FALSE, 'RW', NULL),
            (NULL, 'a businessman', v_rw_part1_id, FALSE, 'RW', NULL),
            (NULL, 'an ocean', v_rw_part1_id, FALSE, 'RW', NULL),
            (NULL, 'an engine', v_rw_part1_id, FALSE, 'RW', NULL);

        /*
        --------------------------------------------------------------------
        4.2. R&W Part 2: Hội thoại (Dialogue Match)
        --------------------------------------------------------------------
        */
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (2,'uploads/images/flyer_tests/rw/test2/p2.png' ,'Michael is talking to Sally. What does Sally say?
Read the conversation and choose the best answer. Write a letter (A-H) for each answer.', NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part2_id;

        -- Câu hỏi P2 (Example)
        INSERT INTO flyer_questions (question_text,explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Michael: Hello Sally. Why weren''t you at school yesterday? Sally:','Example', NULL, 0, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'B Hello Michael, I was feeling sick so I stayed in bed.', v_rw_part2_id, TRUE, 'RW', q_id);

        -- Câu hỏi P2.1 (Answer E)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Michael: What was the matter? Did you have a sore head? Sally:', NULL, 1, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'E No. I had a terrible cold but it''s better now.', v_rw_part2_id, TRUE, 'RW', q_id);

        -- Câu hỏi P2.2 (Answer A)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Michael: I hate being ill. Sally:', NULL, 2, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'A So do I! It''s horrible!', v_rw_part2_id, TRUE, 'RW', q_id);

        -- Câu hỏi P2.3 (Answer C)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Michael: In our English lesson, we had to answer some questions about a story. Sally:', NULL, 3, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'C Did you? I just watched TV all day.', v_rw_part2_id, TRUE, 'RW', q_id);

        -- Câu hỏi P2.4 (Answer H)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Michael: I can come to your house after school if you like. Sally:', NULL, 4, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'H This afternoon? OK! I could show you my new computer then too!', v_rw_part2_id, TRUE, 'RW', q_id);

        -- Câu hỏi P2.5 (Answer F)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Michael: Have you got any games that we can play? Sally:', NULL, 5, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'F A few, I hope you''ll enjoy them.', v_rw_part2_id, TRUE, 'RW', q_id);

        -- Đáp án nhiễu (distractors) cho Part 2
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'D Yes, they have. Thank you very much.', v_rw_part2_id, FALSE, 'RW', NULL),
            (NULL, 'G Would you like to play it soon?', v_rw_part2_id, FALSE, 'RW', NULL);

        /*
        --------------------------------------------------------------------
        4.3. R&W Part 3: Điền từ vào truyện ngắn (Story Cloze)
        --------------------------------------------------------------------
        */
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (3,'uploads/images/flyer_tests/rw/test2/p3.png' ,'David''s parents (0) to move to a new house. But David didn''t want to live in another town and he (1) sad about leaving all his friends. Last Tuesday, David''s family drove to their new house. David was unhappy. He just sat quietly and looked out of the window.
When they arrived at the house, David''s dad gave him a (2). ''Go and open the front door with this, David,'' he said. ''Mum and I will bring in some of the boxes.''
David went inside. The house was much (3) than their old one and from a window upstairs he could see some boys in a park. He could see a forest too and a (4) across a river.
''I can play football in that park and go for great walks in that forest, and perhaps I can fish in that river,'' he thought. There was no park, forest or river near his old house.
David began to smile. ''I''m (5) I''m going to be happy here!''', NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part3_id;

        -- Câu hỏi P3 (Example 0: decided)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('0', NULL, 0, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'decided', v_rw_part3_id, TRUE, 'RW', q_id);

        -- Câu hỏi P3.1 (felt)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('1', NULL, 1, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'felt', v_rw_part3_id, TRUE, 'RW', q_id);

        -- Câu hỏi P3.2 (key)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('2', NULL, 2, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'key', v_rw_part3_id, TRUE, 'RW', q_id);

        -- Câu hỏi P3.3 (nicer)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('3', NULL, 3, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'nicer', v_rw_part3_id, TRUE, 'RW', q_id);

        -- Câu hỏi P3.4 (bridge)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('4', NULL, 4, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'bridge', v_rw_part3_id, TRUE, 'RW', q_id);

        -- Câu hỏi P3.5 (sure)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('5', NULL, 5, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'sure', v_rw_part3_id, TRUE, 'RW', q_id);

        -- Câu hỏi P3.6 (Choose best name)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('6 Now choose the best name for the story. Tick one box.', NULL, 6, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'David''s dad gets a new job', v_rw_part3_id, FALSE, 'RW', q_id);
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'David''s first day in his new school', v_rw_part3_id, FALSE, 'RW', q_id);
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'A new home for David', v_rw_part3_id, TRUE, 'RW', q_id);

        -- Đáp án nhiễu (distractors) cho Part 3
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'piece', v_rw_part3_id, FALSE, 'RW', NULL),
            (NULL, 'air', v_rw_part3_id, FALSE, 'RW', NULL),
            (NULL, 'built', v_rw_part3_id, FALSE, 'RW', NULL),
            (NULL, 'ready', v_rw_part3_id, FALSE, 'RW', NULL);

        /*
        --------------------------------------------------------------------
        4.4. R&W Part 4: Trắc nghiệm điền từ (MCQ Cloze)
        --------------------------------------------------------------------
        */
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (4, 'uploads/images/flyer_tests/rw/test2/p4.png',
                'The hippo
        This kind of animal has (0) interesting name. We call it a hippo, but its long name is ''hippopotamus''. Hippopotamus (1) ''river horse''. It has that name because hippos spend lots (2) time in the water and their ears look like horses'' ears. They like (3) grass too. But hippos are much bigger (4) horses. The only animal in the world that (5) a bigger mouth is a whale! A hippo is sometimes a dangerous animal but it is not always brave. It will often run to the water (6) hide. When it''s swimming, its nose, eyes and ears are above the water (7) it can still smell, see and hear. When a hippo decides to go under the water, it closes its nose and walks on the bottom of the river (8) it can find plants to eat. It''s easy for a hippo to stay under the water (9) eight minutes! Hippos (10) not eat meat. Their favourite food is river plants and different kinds of grass, and they usually only eat at night.',
                NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part4_id;

        -- Câu hỏi P4 (Example 0: an)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(0)', 'Example',NULL, 0, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'the', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'an', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'a', v_rw_part4_id, FALSE, 'RW', q_id);

        -- Câu hỏi P4.1 (means)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(1)', NULL, 1, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'mean', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'means', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'meaning', v_rw_part4_id, FALSE, 'RW', q_id);

        -- Câu hỏi P4.2 (of)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(2)', NULL, 2, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'off', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'from', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'of', v_rw_part4_id, TRUE, 'RW', q_id);

        -- Câu hỏi P4.3 (eating)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(3)', NULL, 3, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'eating', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'eats', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'eat', v_rw_part4_id, FALSE, 'RW', q_id);

        -- Câu hỏi P4.4 (than)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(4)', NULL, 4, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'then', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'after', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'than', v_rw_part4_id, TRUE, 'RW', q_id);

        -- Câu hỏi P4.5 (has)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(5)', NULL, 5, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'have', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'has', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'having', v_rw_part4_id, FALSE, 'RW', q_id);

        -- Câu hỏi P4.6 (to)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(6)', NULL, 6, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'to', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'into', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'on', v_rw_part4_id, FALSE, 'RW', q_id);

        -- Câu hỏi P4.7 (so)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(7)', NULL, 7, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'if', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'so', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'or', v_rw_part4_id, FALSE, 'RW', q_id);

        -- Câu hỏi P4.8 (where)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(8)', NULL, 8, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'where', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'how', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'why', v_rw_part4_id, FALSE, 'RW', q_id);

        -- Câu hỏi P4.9 (for)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(9)', NULL, 9, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'across', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'by', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'for', v_rw_part4_id, TRUE, 'RW', q_id);

        -- Câu hỏi P4.10 (do)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(10)', NULL, 10, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'do', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'shall', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'are', v_rw_part4_id, FALSE, 'RW', q_id);

        /*
        --------------------------------------------------------------------
        4.5. R&W Part 5: Đọc hiểu & điền từ (Reading Comprehension)
        --------------------------------------------------------------------
        */
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (5, 'uploads/images/flyer_tests/rw/test2/p5.png',
                'Sarah''s new friend!
        Sarah and her parents and two younger brothers live in the jungle. Early every morning, she runs to her favourite mango tree and climbs it, so she can bring five mangoes from the top of the tree for her family to eat for breakfast.
        One morning, she was sitting in the tree when she saw an enormous tiger below her. ''Go away!'' she called. ''I can''t come down until you go!'' But the tiger didn''t go away. It looked up at her and said, ''Why?''
        Sarah was very surprised! ''Tigers don''t speak!'' she said. ''Well, I do,'' the tiger answered. ''I''m not dangerous. Climb down. Those mangoes look heavy. I''ll help you get home. You can ride on my back.''
        Very slowly and very carefully, Sarah climbed down the tree. When she was on the ground again and looked into the tiger''s kind eyes, Sarah didn''t feel frightened.
        It was fun to ride on the tiger''s back. It stopped just outside the village. ''I shouldn''t come near the houses,'' it said. ''People are afraid of me!''
        Sarah understood. She thanked the tiger and said goodbye.
        ''You''re back quickly!'' her father said.
        ''Yes!'' Sarah smiled. ''I rode a tiger home!''
        No-one believed Sarah but she didn''t mind! She knew she had an exciting and really kind new friend, the tiger, and that made her very happy.'
                   , NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part5_id;

        -- Câu hỏi P5 (Example 1)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Sarah''s family lives in a (0).', NULL, 0, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'jungle', v_rw_part5_id, TRUE, 'RW', q_id);

        -- Câu hỏi P5 (Example 2)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Sarah climbs (0) early every morning.', NULL, 0, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a mango tree', v_rw_part5_id, TRUE, 'RW', q_id);

        -- Câu hỏi P5.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Sarah''s parents and brothers have mangoes for their (1).', NULL, 1, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'breakfast', v_rw_part5_id, TRUE, 'RW', q_id);

        -- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('When Sarah was in the tree one morning, she saw a (2) on the ground.', NULL, 2, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'big tiger', v_rw_part5_id, TRUE, 'RW', q_id);

        -- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Sarah didn''t want to (3) from the tree until the tiger went away.', NULL, 3, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'climb down', v_rw_part5_id, TRUE, 'RW', q_id);

        -- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Sarah was (4) when the tiger spoke to her.', NULL, 4, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'very surprised', v_rw_part5_id, TRUE, 'RW', q_id);

        -- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Sarah rode the tiger until they were (5) and then the tiger stopped.', NULL, 5, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'just outside the village', v_rw_part5_id, TRUE, 'RW', q_id);

        -- Câu hỏi P5.6
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('The tiger said the village people were (6) it.', NULL, 6, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'afraid of', v_rw_part5_id, TRUE, 'RW', q_id);

        -- Câu hỏi P5.7
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Sarah thought her new friend, the tiger, was (7).', NULL, 7, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'exciting and kind', v_rw_part5_id, TRUE, 'RW', q_id);

        /*
        --------------------------------------------------------------------
        4.6. R&W Part 6: Điền từ (Open Cloze)
        --------------------------------------------------------------------
        */
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (6,  'uploads/images/flyer_tests/rw/test2/p6.png',
                'Friday
        Today (0) very interesting.
        Peter Face, the famous actor, came to talk to us (1) our school!
        Peter is in some great television programmes. Mum and I always like (2) him on TV.
        He has (3) an actor since he was about 17. He talked about his new film, ''Pirate Gold'', too. It will be in cinemas (4) month.
        He was very friendly. When he left, he gave our teacher three DVDs of his films (5) our teacher is going to show in film club.'
                   ,NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part6_id;

        -- Câu hỏi P6 (Example 0: was)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(0)', NULL, 0, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'was', v_rw_part6_id, TRUE, 'RW', q_id);

        -- Câu hỏi P6.1 (at)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(1)', NULL, 1, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'at', v_rw_part6_id, TRUE, 'RW', q_id);

        -- Câu hỏi P6.2 (watching)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(2)', NULL, 2, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'watching', v_rw_part6_id, TRUE, 'RW', q_id);

        -- Câu hỏi P6.3 (been)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(3)', NULL, 3, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'been', v_rw_part6_id, TRUE, 'RW', q_id);

        -- Câu hỏi P6.4 (next)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(4)', NULL, 4, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'next', v_rw_part6_id, TRUE, 'RW', q_id);

        -- Câu hỏi P6.5 (which)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(5)', NULL, 5, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'which', v_rw_part6_id, TRUE, 'RW', q_id);

        /*
        --------------------------------------------------------------------
        4.7. R&W Part 7: Viết truyện (Creative Writing)
        --------------------------------------------------------------------
        */
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, topic_id, section_id)
        VALUES ('7', '[
  "uploads/images/flyer_tests/rw/test2/p71.png",
  "uploads/images/flyer_tests/rw/test2/p72.png",
  "uploads/images/flyer_tests/rw/test2/p73.png"
]', NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part7_id;

        -- Câu trả lời mẫu (Sample Answer)
        INSERT INTO flyer_part_answers ( content, part_id, is_correct, type)
        VALUES
            ( 'Sophia went with her friend Oliver to the circus. They saw a clown with a lot of balloons outside the tent. Then they saw the clown on his bike in the tent. There was another bike that no-one was riding. The clown asked Sophia to ride the bike. He gave her his hat to wear too. Everyone thought Sophia and the clown were very funny.', v_rw_part7_id, TRUE, 'RW');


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
        VALUES ('1', NULL, NULL, NULL, v_section_speaking_id)
        RETURNING id INTO v_sp_part1_id;

        -- Câu hỏi S1.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s your name?', 1, 'S', v_sp_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('My name is Tony.', v_sp_part1_id, TRUE, 'S', q_id);

        -- Câu hỏi S1.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How old are you?', 2, 'S', v_sp_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('I''m eleven years old.', v_sp_part1_id, TRUE, 'S', q_id);

        /*
        --------------------------------------------------------------------
        5.2. Speaking Part 2: Tìm điểm khác biệt
        --------------------------------------------------------------------
        */
        INSERT INTO flyer_speaking_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES ('2', NULL, NULL, '[
  "uploads/images/flyer_tests/speaking/test2/p21.png",
  "uploads/images/flyer_tests/speaking/test2/p22.png"
]', v_section_speaking_id)
        RETURNING id INTO v_sp_part2_id;

        -- Câu hỏi S2.1 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, the helicopter is on the left.', 1, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        -- Câu trả lời mẫu S2.1
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the helicopter is on the right.', v_sp_part2_id, TRUE, 'S', q_id);

        -- Câu hỏi S2.2 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, there is a whale jumping out of the water.', 2, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        -- Câu trả lời mẫu S2.2
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, there is a dolphin jumping out of the water.', v_sp_part2_id, TRUE, 'S', q_id);

        -- Câu hỏi S2.3 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, the man is taking a photo with his phone.', 3, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        -- Câu trả lời mẫu S2.3
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the man is taking a photo with a camera.', v_sp_part2_id, TRUE, 'S', q_id);

        -- Câu hỏi S2.4 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, the boy in the boat is playing the drum.', 4, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        -- Câu trả lời mẫu S2.4
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the boy is playing with a toy train.', v_sp_part2_id, TRUE, 'S', q_id);

        -- Câu hỏi S2.5 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, the woman wearing a spotted shirt is looking at the sea.', 5, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        -- Câu trả lời mẫu S2.5
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the woman is wearing a striped shirt.', v_sp_part2_id, TRUE, 'S', q_id);

        -- Câu hỏi S2.6 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, the old man has a white hat.', 6, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        -- Câu trả lời mẫu S2.6
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the old man has a red hat on his face and he is sleeping.', v_sp_part2_id, TRUE, 'S', q_id);

        /*
        --------------------------------------------------------------------
        5.3. Speaking Part 3: Hỏi & Đáp thông tin
        --------------------------------------------------------------------
        */
        INSERT INTO flyer_speaking_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES (3, NULL, NULL, 'uploads/images/flyer_tests/speaking/test2/p3.png', v_section_speaking_id)
        RETURNING id INTO v_sp_part3_id;

        -- (GEORGE'S CASTLE - Examiner asks Candidate)
        -- Câu hỏi S3.1
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('Where is George''s castle?', 1, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s in the mountain.', v_sp_part3_id, TRUE, 'S', q_id);

        -- Câu hỏi S3.2
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('What''s the name of George''s castle?', 2, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s called Black Castle.', v_sp_part3_id, TRUE, 'S', q_id);

        -- Câu hỏi S3.3
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('Who lives in George''s castle?', 3, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('A queen lives there.', v_sp_part3_id, TRUE, 'S', q_id);

        -- Câu hỏi S3.4
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('How old is George''s castle?', 4, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s 500 years old.', v_sp_part3_id, TRUE, 'S', q_id);

        -- Câu hỏi S3.5
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('Is George''s castle interesting?', 5, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Yes, it is.', v_sp_part3_id, TRUE, 'S', q_id);

        -- (GRACE'S CASTLE - Candidate asks Examiner)
        -- Câu hỏi S3.6
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('Where is Grace''s castle?', 6, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s in the forest.', v_sp_part3_id, TRUE, 'S', q_id);

        -- Câu hỏi S3.7
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('What''s the name of Grace''s castle?', 7, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s called Silver Castle.', v_sp_part3_id, TRUE, 'S', q_id);

        -- Câu hỏi S3.8
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('Who lives in Grace''s castle?', 8, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('An artist lives there.', v_sp_part3_id, TRUE, 'S', q_id);

        -- Câu hỏi S3.9
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('How old is Grace''s castle?', 9, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s 1000 years old.', v_sp_part3_id, TRUE, 'S', q_id);

        -- Câu hỏi S3.10
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('Is Grace''s castle interesting?', 10, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('No, it isn''t.', v_sp_part3_id, TRUE, 'S', q_id);

        /*
        --------------------------------------------------------------------
        5.4. Speaking Part 4: Kể chuyện theo tranh
        --------------------------------------------------------------------
        */
        INSERT INTO flyer_speaking_parts (part_number, image_url, transcript, section_id)
        VALUES (4, '[
  "uploads/images/flyer_tests/speaking/test2/p41.png",
  "uploads/images/flyer_tests/speaking/test2/p42.png",
  "uploads/images/flyer_tests/speaking/test2/p43.png",
  "uploads/images/flyer_tests/speaking/test2/p44.png",
  "uploads/images/flyer_tests/speaking/test2/p45.png"
]', 'These pictures tell a story. It''s called "Grandma''s busy day". Just look at the pictures first. Paul''s parents are going out for the day. Paul is going to spend the day with Grandma. Paul''s mum is saying, "Be good and don''t make Grandma tired!" Now you tell the story.', v_section_speaking_id)
        RETURNING id INTO v_sp_part4_id;

        -- Câu trả lời mẫu (Sample Answer)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('Paul and his Grandma are playing tennis in the park. Grandma is hitting the ball and Paul is falling down. Then they are running together in the park, but Paul looks tired. In the next picture, they are riding horses on the beach. Grandma is riding fast and she looks happy. Finally, they are at home. Paul is playing a video game, but Grandma is sleeping on the sofa because she is very tired!', v_sp_part4_id, TRUE, 'S');

        /*
        --------------------------------------------------------------------
        5.5. Speaking Part 5: Hỏi đáp mở rộng
        --------------------------------------------------------------------
        */
        INSERT INTO flyer_speaking_parts (part_number, transcript, section_id)
        VALUES (5, 'Examiner: "Now let''s talk about films."', v_section_speaking_id)
        RETURNING id INTO v_sp_part5_id;

-- Câu hỏi 1 (Khai thác từ ý gốc: Thời gian xem)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When do you watch films?', 1, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('I usually watch films at the weekend when I don''t have to go to school.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 2 (Khai thác từ ý gốc: Thể loại phim yêu thích)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What kind of films do you like?', 2, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('My favourite films are about animals and super heroes. I think they are very exciting.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 3 (Thêm mới: Người xem cùng hoặc địa điểm)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Who do you usually watch films with?', 3, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('I usually watch films with my family in the living room, or sometimes with my friends at the cinema.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 4 (Thêm mới: Yêu cầu kể chuyện mở rộng - Dạng câu bắt buộc ở cuối Part 5)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Tell me about a film you watched recently.', 4, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Last week, I watched a funny film about a clever dog. It could talk and drive a car! I laughed a lot.', v_sp_part5_id, TRUE, 'S', q_id);
        /*
        ====================================================================
        KẾT THÚC KHỐI LỆNH
        ====================================================================
        */
    END
$$;