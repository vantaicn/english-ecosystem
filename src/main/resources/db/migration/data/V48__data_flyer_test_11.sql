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
        1. TẠO BÀI TEST CHÍNH (TEST 11)
        ====================================================================
        */
        INSERT INTO tests (name, attempt_count, test_label)
        VALUES ('Flyers test 11', 0, 'FLYER')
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
        VALUES ('1', 'uploads/audios/flyer_tests/test11/p1.MP3', 'Hello. This is the Cambridge Flyers Practice Listening Test, Test 3.
Part 1 Listen and look. There is one example.
MAN: This is a good photo. Did you take it?
GIRL: Yes, I did. It''s a picture of my school friends on the river in London. We had an excellent day.
MAN: Is that woman in the boat your teacher? The one who''s wearing a hat.
GIRL: Yes. Her name''s Sarah.
[pause]
Can you see the line? This is an example. Now you listen and draw lines.
[pause]
MAN: Look at the swans! Aren''t they lovely? And that''s your friend, David, isn''t it?
GIRL: Yes. He''s giving them some bread.
MAN: He didn''t fall in the river, did he? It''s dangerous to stand up in a boat.
GIRL: No.
[pause]
GIRL: And can you see May?
MAN: Is she the girl next to your teacher?
GIRL: No. She''s in the other boat, sitting next to the boy.
MAN: Oh, I see her. Why does she look so unhappy?
GIRL: She had a stomach ache because she ate too much ice cream.
[pause]
MAN: And who''s that?
GIRL: The boy with the flag in his hand? That''s Richard.
MAN: Oh, has he got a rucksack on his back, too?
GIRL: That''s right.
[pause]
GIRL: And that''s Harry. He''s writing a postcard. It''s easy to see him.
MAN: Why?
GIRL: Because he always wears that red football shirt.
MAN: Every day?
GIRL: His mum washes it sometimes, I think!
[pause]
GIRL: And look, there''s Emma.
MAN: Where?
GIRL: Sitting on the grass. She''s putting the picnic things on the blanket.
MAN: Oh, yes. Was the picnic the best part?
GIRL: No. We all enjoyed everything!', 'uploads/images/flyer_tests/listening/test11/p1.png', v_section_listening_id)
        RETURNING id INTO v_l_part1_id;

-- Câu hỏi P1.1 (David)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(10,10)', 'David: the boy standing, throwing bread to the swans.', 'uploads/images/flyer_tests/listening/test11/p1.png', 1, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('David', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.2 (May)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(15,15)', 'May: the girl sitting next to a boy, holding her stomach.', 'uploads/images/flyer_tests/listening/test11/p1.png', 2, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('May', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.3 (Richard)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(20,20)', 'Richard: the boy holding a flag, a rucksack on his back.', 'uploads/images/flyer_tests/listening/test11/p1.png', 3, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Richard', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.4 (Harry)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(25,25)', 'Harry: the boy wearing the red shirt, writing a postcard.', 'uploads/images/flyer_tests/listening/test11/p1.png', 4, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Harry', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.5 (Emma)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(30,30)', 'Emma: the girl putting picnic things onto the blanket.', 'uploads/images/flyer_tests/listening/test11/p1.png', 5, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Emma', v_l_part1_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Betty', v_l_part1_id, FALSE, 'L', NULL),
               ('Sarah', v_l_part1_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.2. Listening Part 2: Điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, transcript, image_url, audio_url, section_id)
        VALUES ('2',
                'Dad''s birthday
        Have party on: Sunday
        1. Start: at (1) .........................
        2. Number of people: (2) .........................
        3. Colour of cake: (3) .........................
        4. Tidy: the (4) .........................
        5. Present: (5) .........................',
                'BOY: Mum, can we have a party for Dad''s birthday?
WOMAN: Oh, yes... that will be nice.
BOY: But it must be a secret.
WOMAN: All right. But when shall we have it? It''s his birthday on Tuesday, but that isn''t a good day for a party.
BOY: How about Sunday?
WOMAN: OK.
[pause]
BOY: We can have the party in the evening.
WOMAN: The afternoon will be better, Peter, because you have to go to school on Monday.
BOY: All right. What time can we have the party, then?
WOMAN: Half past three, I think.
BOY: OK. How many people can come? Twenty?
WOMAN: Not that many. Just the family and a few of Dad''s friends. I''ll make enough food for twelve people.
BOY: Can you make a big, square cake? And it must be green. That''s Dad''s favourite.
WOMAN: I''ll try! But you must help me, too. There will be a lot of things to do.
BOY: OK. Give me something to do now. Shall I tidy the dining room?
WOMAN: No. You don''t need to do that, because we can eat outside in this lovely weather. So can you please tidy the garden?
BOY: That sounds boring!
WOMAN: I know. But we want everything to look nice, don''t we?
BOY: Yes, you''re right. What present shall I get him?
WOMAN: How about some new gloves? He needs some for his golf and he''s lost his old ones.
BOY: But that will be expensive...
WOMAN: Well, I''ll give you some money. But you must cut the grass first!
BOY: OK.',
                'uploads/images/flyer_tests/listening/test11/p2.png',
                'uploads/audios/flyer_tests/test11/p2.MP3',
                v_section_listening_id)
        RETURNING id INTO v_l_part2_id;

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('1. Start: at (1)', 1, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('half past three / 3.30', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('2. Number of people: (2)', 2, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('12 / twelve', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('3. Colour of cake: (3)', 3, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('green', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('4. Tidy: the (4)', 4, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('garden', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('5. Present: (5)', 5, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('((some) new) gloves', v_l_part2_id, TRUE, 'L', q_id);

/*
--------------------------------------------------------------------
3.3. Listening Part 3: Nối (Matching)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES (3, 'uploads/audios/flyer_tests/test11/p3.MP3','GIRL: How was your day at college today, Dad?
MAN: Oh, I had so much to do, Lucy. I had to move all my things to my new office and everything was in the wrong place. I needed my phone to speak to one of the teachers and I looked everywhere for it.
GIRL: Where was it?
MAN: I found it under my chair!
[pause]
MAN: I couldn''t find my sandwiches, because someone put a heavy book on top of them.
GIRL: Oh dear!
MAN: Yes... I didn''t want to eat them after that so I had a pizza in the college café for my lunch.
[pause]
GIRL: What other problems did you have?
MAN: Well, some students came in and asked me for some glue, but I couldn''t find it in my desk. I found it later in my bin with some other things.
GIRL: That was good!
[pause]
MAN: I needed my scissors to cut some paper for a lesson in the afternoon, but I lost them too. Then someone found them in a big brown envelope with my address on it. Oh, what a day!
GIRL: It sounds terrible!
[pause]
MAN: And guess what?
GIRL: What?
MAN: I lost all the examination questions too! One of the teachers came in and asked me for them. I must be more careful in the future because they''re very important. They were under some magazines!
GIRL: Dad!
[pause]
MAN: By four o''clock, I had a bad headache.
GIRL: I''m not surprised!
MAN: I went to get some medicine, but it wasn''t in its place on the shelf. Then I found some in the cupboard with the tea and coffee. I took some and then left early and went swimming. I felt better after that.
GIRL: Good. It''s always difficult to find things in a new room. Now where''s my pen?', NULL, v_section_listening_id)
        RETURNING id INTO v_l_part3_id;

-- Câu hỏi P3 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('phone', 'Example', 'uploads/images/flyer_tests/listening/test11/p3E.png', 0, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test11/p3G.png', 'G', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('exam questions', 'uploads/images/flyer_tests/listening/test11/p31.png', 1, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test11/p3B.png', 'B', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('scissors', 'uploads/images/flyer_tests/listening/test11/p32.png', 2, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test11/p3D.png', 'D', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('medicine', 'uploads/images/flyer_tests/listening/test11/p33.png', 3, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test11/p3E.png', 'E', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('glue', 'uploads/images/flyer_tests/listening/test11/p34.png', 4, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test11/p3H.png', 'H', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('sandwiches', 'uploads/images/flyer_tests/listening/test11/p35.png', 5, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test11/p3C.png', 'C', v_l_part3_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors) cho Part 3
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test11/p3A.png', 'A', v_l_part3_id, FALSE, 'L', NULL),
            ('uploads/images/flyer_tests/listening/test11/p3F.png', 'F', v_l_part3_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.4. Listening Part 4: Trắc nghiệm A/B/C
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, audio_url, transcript, image_url, section_id)
        VALUES ('4',
                'Listen and tick (✓) the box.',
                'uploads/audios/flyer_tests/test11/p4.MP3','BOY: Is Dad going to take us in the car to the airport tomorrow, Mum?
WOMAN: It''s expensive to leave the car there. We''ll go in a taxi.
BOY: That''s a lot of money, too. Can''t we go on the bus?
WOMAN: No, we have too much to carry.
[pause]
BOY: Are we going to take all the suitcases?
WOMAN: No. I don''t want to take the big green one. It''s too heavy. You and I will have one each, and Dad will take two.
BOY: So that''s four?
WOMAN: No, five! Don''t forget your brother''s suitcase!
[pause]
BOY: And when does the plane leave? Did you say half past twelve?
WOMAN: Oh, you ask so many questions, Paul. No, a quarter past.
BOY: And we have to be there one hour before that, at eleven fifteen?
WOMAN: That''s right.
[pause]
BOY: Will they give us some lunch on the plane, Mum?
WOMAN: They don''t have lunches on this plane. We''ll take some sandwiches and eat them at the airport.
BOY: Can''t we have lunch at the hotel?
WOMAN: You''ll be hungry before that.
[pause]
BOY: And have you got the dictionary? And all the money we need?
WOMAN: Yes. Everything is ready, Paul.
BOY: How about the torch? We might need that at night. There might be snakes or spiders there!
WOMAN: Oh... I forgot that. I must remember to put one in my bag.
[pause]
WOMAN: So, Paul, are you all ready? How about your clothes? Are they all in your bag?
BOY: Yes, but not my jeans and best sweater. I''m going to wear them tomorrow.
WOMAN: You''ll be too hot in those. Wear your new shorts and T-shirt!
BOY: But they''re at the bottom of my bag! Oh, all right. I''ll get them. I can''t wait to leave.',NULL,
                v_section_listening_id)
        RETURNING id INTO v_l_part4_id;

-- Câu hỏi P4.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('How are they going to go to the airport?', 'Example', 0, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test11/p4EA.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test11/p4EB.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test11/p4EC.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How many suitcases will they take?', 1, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test11/p41A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test11/p41B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test11/p41C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What time does the plane leave?', 2, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test11/p42A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test11/p42B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test11/p42C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where will the family have lunch?', 3, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test11/p43A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test11/p43B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test11/p43C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What must Mum remember to put in her bag?', 4, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test11/p44A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test11/p44B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test11/p44C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What will Paul wear tomorrow?', 5, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test11/p45A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test11/p45B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test11/p45C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

/*
--------------------------------------------------------------------
3.5. Listening Part 5: Tô màu và Viết
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES ('5', 'uploads/audios/flyer_tests/test11/p5.MP3','MAN: Hello, Sally. Would you like to colour some of this picture now?
GIRL: Yes. Is this little girl dancing?
MAN: That''s right.
GIRL: What shall I do first?
MAN: How about her pocket? Colour it pink.
GIRL: That''s a nice colour! OK.
[pause]
GIRL: The baby looks happy. He''s laughing at his sister.
MAN: You''re right. Can you see his spoon?
GIRL: The one on the floor?
MAN: No, the one in his hand. Colour it blue.
GIRL: All right.
[pause]
GIRL: And can I draw something, too?
MAN: Yes. Can you see the dog behind the father''s chair?
GIRL: Mmm. I can just see his face.
MAN: Well, draw a bowl in front of him.
GIRL: For his dinner?
MAN: That''s right. Then colour it red.
GIRL: OK.
[pause]
GIRL: Their dad is reading. Can I colour his newspaper?
MAN: What colour will be best, do you think? Grey?
GIRL: No. I prefer yellow. That''s my favourite colour. Is that OK?
MAN: Yes. That''s fine.
GIRL: Good.
[pause]
MAN: Now, can you write something, please?
GIRL: All right. I''m ready. What do you want me to write?
MAN: Can you see the big box by the wall?
GIRL: Yes.
MAN: Please write ''toys'' on it.
GIRL: That''s easy. OK.
[pause]
GIRL: Can I use orange? I haven''t used that colour yet.
MAN: Yes, of course you can. Can you see the drum on the floor? Colour that.
GIRL: The cat''s sitting on it!
MAN: That''s right.
GIRL: OK. And have we finished now?
MAN: Yes, we have!
GIRL: Good!','uploads/images/flyer_tests/listening/test11/p5.png', v_section_listening_id)
        RETURNING id INTO v_l_part5_id;

-- Câu hỏi P5.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(10,10)', 'Colour the girl''s pocket - pink.', 0, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('pink', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.1
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(20,20)', 'Colour the spoon in the baby''s hand - blue.', 1, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('blue', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(30,30)', 'Draw a red bowl in front of the dog.', 2, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('draw a red bowl', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(40,40)', 'Colour the man''s newspaper - yellow.', 3, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('yellow', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(50,50)', 'Write ''TOYS'' on the big box.', 4, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('TOYS', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(60,60)', 'Colour the drum on the floor - orange.', 5, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('orange', v_l_part5_id, TRUE, 'L', q_id);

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
        VALUES ('This is a time of the year when the weather is hot and people often go to the beach or on holiday.', 'Example', 0, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('summer', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You can buy medicines, toothbrushes and combs from this shop.', 1, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a chemist''s', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('This comes from trees and we make tables and chairs with it.', 2, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('wood', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('There are doctors and nurses in this place. You go there if you are very ill.', 3, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a hospital', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You write this on an envelope. Then the postman can take it to the correct house.', 4, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('an address', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('This is a book with spaces to write in for each day of the year.', 5, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a diary', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('This begins in January and ends in December.', 6, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a year', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('These are things that you give to people who you like.', 7, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('presents', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('This is the time of the day which comes between morning and afternoon.', 8, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('midday', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You can buy these from post offices and you put them on letters before you post them.', 9, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('stamps', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('We use this for the windows of cars and houses. You can see through it.', 10, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('glass', v_rw_part1_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a pocket', v_rw_part1_id, FALSE, 'RW', NULL),
               ('a museum', v_rw_part1_id, FALSE, 'RW', NULL),
               ('an envelope', v_rw_part1_id, FALSE, 'RW', NULL),
               ('a handbag', v_rw_part1_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.2. R&W Part 2: Hội thoại
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (2, 'uploads/images/flyer_tests/rw/test11/p2.png', 'Michael is talking to his friend Tom about his school holidays. Read the conversation and choose the best answer. Write a letter (A-H) for each answer.', v_section_rw_id)
        RETURNING id INTO v_rw_part2_id;

-- Câu hỏi P2.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('Michael: Hi, Tom. Have you been on holiday?', 'Example', 0, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('E. Yes, I have. I arrived home yesterday.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Michael: Did you have fun on your holiday?', 1, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('B. Yes, I did. It was great, thanks.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Michael: Where did you go?', 2, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('H. To a place called Smalltown, near the sea.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Michael: What was the weather like there?', 3, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('F. It was sunny for most of the time.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Michael: What did you do there?', 4, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('C. Lots of different things but I sailed a lot.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Michael: Well, I stayed at home which is boring, isn''t it?', 5, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('G. Perhaps next year you''ll go away, too.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('A. I won''t enjoy going there.', v_rw_part2_id, FALSE, 'RW', NULL),
               ('D. It''s going to rain again tomorrow.', v_rw_part2_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.3. R&W Part 3: Điền từ vào truyện ngắn
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (3, 'uploads/images/flyer_tests/rw/test11/p3.png', 'My name''s David. I love taking pictures of fish and I''ve got a brilliant (0) . It''s heavy but I can use it under the water. Last year, my dad and I saw a shark. It was a small one and Dad said, ''Don''t be (1) . This kind isn''t dangerous.'' I took some excellent pictures of it. In one picture its mouth is (2) so you can see all its teeth. I''ve also taken a picture of an octopus. Sometimes I go swimming under the water at night. I have a (3) which helps me to see in the dark. I can use it under the water. I saw a strange fish last week. It had lots of black and yellow (4) on its back. It looked like a tiger! I asked my dad about it, but he didn''t know its name. I''m going again next Sunday during the day. I will take a photo of it if I can (5) it again.', v_section_rw_id)
        RETURNING id INTO v_rw_part3_id;

-- Câu hỏi P3.0
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('0', 0, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('camera', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('1', 1, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('afraid', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('2', 2, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('open', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('3', 3, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('torch', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('4', 4, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('stripes', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('5', 5, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('find', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.6 (Title)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('6 Now choose the best name for this story. Tick one box.', 6, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('David''s hobby', v_rw_part3_id, TRUE, 'RW', q_id),
               ('David catches a fish', v_rw_part3_id, FALSE, 'RW', q_id),
               ('David loses his camera', v_rw_part3_id, FALSE, 'RW', q_id);

-- Đáp án nhiễu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('dream', v_rw_part3_id, FALSE, 'RW', NULL),
               ('grow', v_rw_part3_id, FALSE, 'RW', NULL),
               ('brush', v_rw_part3_id, FALSE, 'RW', NULL),
               ('hungry', v_rw_part3_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.4. R&W Part 4: Đọc hiểu & điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (4, 'uploads/images/flyer_tests/rw/test11/p4.png',
                'The school rabbits
        My name''s Richard and I''m 11. At school, our class had a pet rabbit called Harry. His fur was brown and white. Every day I cleaned Harry''s cage and gave him water. We brought him carrots, which were his favourite food. Sometimes we took Harry''s box outside into the playground. We took him out of his cage and then he could smell clean air and hop on the grass. One day when we took Harry outside we left him there because it was sunny. But when we came out after the lessons, we couldn''t find Harry anywhere. We were very sad. ''Perhaps he went to the park to live with the other rabbits,'' said our teacher. The next day, she brought another rabbit to school. This one was black and we decided to call him Jim. Jim was a fat rabbit and he ate all the food we brought him. When we took him out of his cage, he just lay down. He did not hop or jump at all. Then, one morning, I saw six baby rabbits inside the cage! I ran to tell our teacher. Then all the children in the class went to look at the babies. We were all very surprised! ''Well!'' said our teacher. ''We''ll have to call our new rabbit Jane now!''',
                v_section_rw_id)
        RETURNING id INTO v_rw_part4_id;

-- Câu hỏi P4.01 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('The name of the rabbit in Richard''s class was ......................... .', 0, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Harry', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.02 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('The rabbit had ......................... fur.', 0, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('brown and white', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Richard cleaned (1)......................... every day.', 1, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Harry''s/the rabbit''s cage/the cage', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('The vegetables that the rabbit liked best were (2).........................', 2, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('carrots', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('The children carried Harry''s cage into (3)......................... sometimes.', 3, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('the playground', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When the children couldn''t (4)......................... , they felt very sad.', 4, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('find the rabbit/Harry (anywhere)', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Richard''s (5)......................... got a new rabbit for the class.', 5, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('teacher', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('The new rabbit was very fat and didn''t (6)......................... outside the cage.', 6, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('hop or jump (at all)', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Everyone was surprised when the new rabbit had (7)......................... !', 7, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('six babies/six baby rabbits', v_rw_part4_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.5. R&W Part 5: Trắc nghiệm điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (5, 'uploads/images/flyer_tests/rw/test11/p5.png',
                'Ducks and Swans
        There are many different kinds of ducks and swans and they (0) on the lakes and rivers of the world. They have short legs and feet which (1) good for moving in the water, but not very good for walking or running. Many of (2) have long necks which they use to get to their food under the water. They often fly to different places to find food. Ducks eat small frogs and (3) little water animals. Some people have ducks because (4) eggs and meat are good to eat. People also have some kinds of ducks because they like (5) at their beautiful colours. Swans are heavy birds, (6) they can fly, too. They fly to far places to find more food. They (7) places for their eggs out of grass, on the ground or on little islands. After (8) a month, baby swans come out of the eggs. Baby swans are called ''cygnets''. Sometimes the mother swan carries the cygnets on (9) back when she is in the water. The cygnets can fly (10) they are three months old.',
                v_section_rw_id)
        RETURNING id INTO v_rw_part5_id;

-- Câu hỏi P5.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(0)', 'Example', 0, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('live', v_rw_part5_id, TRUE, 'RW', q_id),
               ('lives', v_rw_part5_id, FALSE, 'RW', q_id),
               ('lived', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(1)', 1, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('is', v_rw_part5_id, FALSE, 'RW', q_id),
               ('are', v_rw_part5_id, TRUE, 'RW', q_id),
               ('be', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(2)', 2, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('they', v_rw_part5_id, FALSE, 'RW', q_id),
               ('them', v_rw_part5_id, TRUE, 'RW', q_id),
               ('their', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(3)', 3, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('other', v_rw_part5_id, TRUE, 'RW', q_id),
               ('another', v_rw_part5_id, FALSE, 'RW', q_id),
               ('every', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(4)', 4, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('his', v_rw_part5_id, FALSE, 'RW', q_id),
               ('their', v_rw_part5_id, TRUE, 'RW', q_id),
               ('our', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(5)', 5, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('looking', v_rw_part5_id, TRUE, 'RW', q_id),
               ('look', v_rw_part5_id, FALSE, 'RW', q_id),
               ('looked', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(6)', 6, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('if', v_rw_part5_id, FALSE, 'RW', q_id),
               ('but', v_rw_part5_id, TRUE, 'RW', q_id),
               ('because', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(7)', 7, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('make', v_rw_part5_id, TRUE, 'RW', q_id),
               ('makes', v_rw_part5_id, FALSE, 'RW', q_id),
               ('made', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(8)', 8, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('above', v_rw_part5_id, FALSE, 'RW', q_id),
               ('across', v_rw_part5_id, FALSE, 'RW', q_id),
               ('about', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(9)', 9, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('she', v_rw_part5_id, FALSE, 'RW', q_id),
               ('her', v_rw_part5_id, TRUE, 'RW', q_id),
               ('hers', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(10)', 10, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('then', v_rw_part5_id, FALSE, 'RW', q_id),
               ('than', v_rw_part5_id, FALSE, 'RW', q_id),
               ('when', v_rw_part5_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.6. R&W Part 6: Điền từ (Open Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (6, 'uploads/images/flyer_tests/rw/test11/p6.png',
                'Sunday August 9th
        Dear Aunt May,
        Thank you for the beautiful sweater you (0) me for my birthday. I wore (1) on my birthday and I like the colours very much. On my birthday, three (2) my friends came to my house and we (3) some games on the computer. Then we went to a restaurant to have pizza. (4) the afternoon we went to the cinema and (5) a film. It was a good birthday.
        Thanks again for the sweater.
        From Bill',
                v_section_rw_id)
        RETURNING id INTO v_rw_part6_id;

-- Câu hỏi P6.0 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(0)', 0, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('sent', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(1)', 1, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('it', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(2)', 2, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('of', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(3)', 3, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('played/found/downloaded', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(4)', 4, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In/During', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(5)', 5, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('saw/watched/enjoyed', v_rw_part6_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.7. R&W Part 7: Viết truyện (Creative Writing)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, section_id)
        VALUES ('7', '[
  "uploads/images/flyer_tests/rw/test11/p71.png",
  "uploads/images/flyer_tests/rw/test11/p72.png",
  "uploads/images/flyer_tests/rw/test11/p73.png"
]', v_section_rw_id)
        RETURNING id INTO v_rw_part7_id;

-- Câu trả lời mẫu (Sample Answer) cho hình ảnh mới (thả diều và chú chó)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('A little boy and his dog are playing in the park. The boy is flying a colourful kite. Suddenly, the kite gets stuck in a big tree. The boy is very worried and doesn''t know what to do. Then, his clever dog jumps up very high. The dog catches the string of the kite in its mouth and pulls it down. The boy is very happy and says "Good dog!".', v_rw_part7_id, TRUE, 'RW');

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
        VALUES ('2', 'Examiner: "Now, here are two pictures. My picture is nearly the same as yours, but some things are different. For example, there are three spoons in my picture, but in your picture there are two. OK? I''m going to say something about my picture. You tell me how your picture is different."', '[
  "uploads/images/flyer_tests/speaking/test11/p21.png",
  "uploads/images/flyer_tests/speaking/test11/p22.png"
]', v_section_speaking_id)
        RETURNING id INTO v_sp_part2_id;

-- Câu hỏi S2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, the girl is eating pizza.', 1, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the girl''s eating some cake.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, the woman is standing next to the fridge.', 2, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the woman''s standing next to the cooker.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, it''s half past nine.', 3, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, it''s quarter past ten.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, the cupboard door is open.', 4, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the cupboard door is closed.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, there are three bottles on the shelf.', 5, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the bottles are on the floor.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, the woman''s wearing black tights.', 6, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the woman''s wearing green tights.', v_sp_part2_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.3. Speaking Part 3: Hỏi & Đáp thông tin
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, image_url, section_id)
        VALUES (3, 'Examiner: "Emma and David like reading. I don''t know anything about Emma''s book, but you do. So I''m going to ask you some questions. Then you ask me questions about David''s favourite book."', 'uploads/images/flyer_tests/speaking/test11/p3.png', v_section_speaking_id)
        RETURNING id INTO v_sp_part3_id;

-- Câu hỏi S3.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s the name of Emma''s favourite book?', 1, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('The Chocolate Mouse.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Why does she like it?', 2, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s about animals.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Who gave it to her?', 3, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(her) grandfather.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How many pages has it got?', 4, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(It''s got) 54 (pages).', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where does she read it?', 5, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(in her) bedroom.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s the name of David''s favourite book?', 6, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('The Silver Planet.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How many pages has it got?', 7, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('120.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Who gave it to him?', 8, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('his aunt.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where does he read it?', 9, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('in the garden.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Why does he like it?', 10, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s about space.', v_sp_part3_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.4. Speaking Part 4: Kể chuyện theo tranh
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, image_url, transcript, section_id)
        VALUES (4, '[
  "uploads/images/flyer_tests/speaking/test11/p41.png",
  "uploads/images/flyer_tests/speaking/test11/p42.png",
  "uploads/images/flyer_tests/speaking/test11/p43.png",
  "uploads/images/flyer_tests/speaking/test11/p44.png",
  "uploads/images/flyer_tests/speaking/test11/p45.png"
]', 'Examiner: "These pictures tell a story. It''s called ''John wants to see a film''. Just look at the pictures first. John''s father is taking him to the city for the day. They are going by train. John wants to see a film, but his father wants to go to a museum. Now you tell the story."', v_section_speaking_id)
        RETURNING id INTO v_sp_part4_id;

-- Câu trả lời mẫu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('Candidate: "Now they are in the city. John''s father is walking to the museum. John is saying ''I want to go to the cinema.'' John and his father are going into the museum. John can see a very big dinosaur. John is watching a film about dinosaurs. Some children are climbing on a big dinosaur. John is very happy now because his father has bought him a toy dinosaur and a book about dinosaurs. He has had a good day."', v_sp_part4_id, TRUE, 'S');

/*
--------------------------------------------------------------------
5.5. Speaking Part 5: Hỏi đáp mở rộng
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, section_id)
        VALUES (5, 'Examiner: "Now let''s talk about shopping."', v_section_speaking_id)
        RETURNING id INTO v_sp_part5_id;

-- Câu hỏi 1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When do you go shopping?', 1, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('On Saturday.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Who do you go shopping with?', 2, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('my mum.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Which shops don''t you like?', 3, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('supermarkets.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What would you like to buy next weekend?', 4, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a CD player.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Tell me about your favourite shop.', 5, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s a clothes shop. It''s very big. It sells nice clothes.', v_sp_part5_id, TRUE, 'S', q_id);

    END
$$;