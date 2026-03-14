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
        1. TẠO BÀI TEST CHÍNH (TEST 9)
        ====================================================================
        */
        INSERT INTO tests (name, attempt_count, test_label)
        VALUES ('Flyers test 9', 0, 'FLYER')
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
        VALUES ('1', 'uploads/audios/flyer_tests/test9/p1.MP3', 'Hello. This is the Cambridge Flyers Practice Listening Test, Test 1.
Part 1 Listen and look. There is one example.
MAN: This is a photo of my holiday, Betty. It was very hot.
GIRL: Who are all these people, uncle?
MAN: Well, you know Richard. He''s sitting in the car.
GIRL: Oh, yes. With the white hat on?
MAN: That''s right.
[pause]
Can you see the line? This is an example. Now you listen and draw lines.
[pause]
GIRL: Who''s the man with the camera? The one taking a photo of the giraffe?
MAN: No. The other one, standing by the tent in the yellow jacket.
GIRL: Oh, that''s Tom. He works in the office.
[pause]
MAN: And can you see what Katy''s doing?
GIRL: Who''s she?
MAN: The woman who''s working on the car. She''s a mechanic!
GIRL: Oh, yes.
[pause]
GIRL: And what''s the name of that person there?
MAN: The boy who''s looking at the map?
GIRL: Yes. His face looks very pink.
MAN: That''s David. He stayed in the sun too long.
[pause]
GIRL: And is that Sally? I remember her face.
MAN: Yes, she''s got lovely long red hair, hasn''t she?
GIRL: Mmm. Why has she only got one shoe on?
MAN: I don''t know. Perhaps a lion ate the other one!
[pause]
MAN: And look, there''s her husband, William.
GIRL: The man who''s looking out of the tent?
MAN: No, I mean the man sitting by the fire.
GIRL: What''s he writing?
MAN: His diary. He wrote about everything we did every day.', 'uploads/images/flyer_tests/listening/test9/p1.png', v_section_listening_id)
        RETURNING id INTO v_l_part1_id;

-- Câu hỏi P1.1 (Tom)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(10,10)', 'Tom: the man in the yellow jacket standing near the tent.', 'uploads/images/flyer_tests/listening/test9/p1.png', 1, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Tom', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.2 (Katy)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(15,15)', 'Katy: the woman working on the car engine.', 'uploads/images/flyer_tests/listening/test9/p1.png', 2, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Katy', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.3 (David)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(20,20)', 'David: the boy with a pink face, looking at a map.', 'uploads/images/flyer_tests/listening/test9/p1.png', 3, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('David', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.4 (Sally)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(25,25)', 'Sally: the woman with long red hair and one shoe.', 'uploads/images/flyer_tests/listening/test9/p1.png', 4, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Sally', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.5 (William)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(30,30)', 'William: the man sitting by the fire and writing.', 'uploads/images/flyer_tests/listening/test9/p1.png', 5, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('William', v_l_part1_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Sarah', v_l_part1_id, FALSE, 'L', NULL),
               ('Richard', v_l_part1_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.2. Listening Part 2: Điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, transcript, image_url, audio_url, section_id)
        VALUES ('2',
                'PARTY INVITATION
        Hello!! Please come to my party on Saturday
        at (1) ......................... Regent Street
        It will start at (2) .........................
        Please bring (3) .........................
        and please wear (4) .........................
        (Ask your mum or dad to (5) ......................... my dad)',
                'GIRL: Dad, can I have a party for me and seven other girls at school?
MAN: Why? It isn''t your birthday.
GIRL: I know, but the school exams are over.
MAN: All right. When do you want to have the party? On Saturday?
GIRL: OK.
[pause]
GIRL: Could we have the party at Grandmother''s house?
MAN: I think so, but why there?
GIRL: Because her house is bigger. What''s the number of her house? I can''t remember.
MAN: It''s thirty-one. And it''s in Regent Street.
GIRL: I remember the name of the street, Dad!
MAN: And when you ask your friends to come, you must put the time too.
GIRL: Can we start at half past three in the afternoon?
MAN: That''s too early, I think. Put half past four.
GIRL: OK. I''m going to ask my friends to bring some things so Mum won''t have to do everything. And I can help too.
MAN: What kind of things?
GIRL: How about cakes and some games?
MAN: All right. And tell your friends to wear jeans.
GIRL: Why, Dad?
MAN: Well, then you can play in the garden if the weather''s nice.
GIRL: Oh, yes... excellent. I love climbing the trees in the garden.
MAN: I know. And ask your friends'' parents to phone me, please.
GIRL: Why?
MAN: Because it''s good to have everyone''s address.
GIRL: OK. Thanks, Dad. Oh... it will be great!',
                'uploads/images/flyer_tests/listening/test9/p2.png',
                'uploads/audios/flyer_tests/test9/p2.MP3',
                v_section_listening_id)
        RETURNING id INTO v_l_part2_id;

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('at (1)', 1, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('31 / thirty-one', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('It will start at (2)', 2, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('half past four / 4.30', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Please bring (3)', 3, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('cakes, (some) games', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('and please wear (4)', 4, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('jeans', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Ask your mum or dad to (5)', 5, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('phone', v_l_part2_id, TRUE, 'L', q_id);

/*
--------------------------------------------------------------------
3.3. Listening Part 3: Nối (Matching)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES (3, 'uploads/audios/flyer_tests/test9/p3.MP3','WOMAN: Did you have a good day at the zoo?
MAN: Yes, but a new man started work today and he gave the animals all the wrong food.
WOMAN: What did each kind of animal eat today?
MAN: The monkeys were very happy. He gave them sweets for their lunch!
WOMAN: Oh no!
[pause]
MAN: We''ve got some new camels at the zoo too. The new man decided to give them chocolate biscuits to eat. That wasn''t a very good idea but they loved them!
WOMAN: Did they eat them all?
MAN: Yes!
[pause]
WOMAN: The insects at the zoo usually eat leaves. I know they do. They love those.
MAN: Mmm. But the new man gave them fruit today ... some old bananas. He cut them into pieces and put them in their cages. They didn''t eat much ...
[pause]
WOMAN: What else did he do wrong?
MAN: Well, the bears eat lots of food, but one of them had stomach ache today. I think it''s because they had pizza for their lunch ... cheese and tomato ones. It was better later on ...
[pause]
MAN: But the dolphins were all very happy. I bought some ice cream this morning because it was so hot, and put it in the fridge. I went to get it later and ... what happened?
WOMAN: Well ... it was missing! The new man gave it all to them!
[pause]
MAN: And the lions looked happy too. Guess what? He gave them jam sandwiches.
WOMAN: But do they like that kind of food?
MAN: Not usually. They like to eat meat, of course. He doesn''t know anything about animals. He can''t do the job. He''s going to work in the café tomorrow...
WOMAN: Well, it''s better for him to work there!', NULL, v_section_listening_id)
        RETURNING id INTO v_l_part3_id;

-- Câu hỏi P3 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('the monkeys', 'Example', 'uploads/images/flyer_tests/listening/test9/p3E.png', 0, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test9/p3G.png', 'G', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('the lions', 'uploads/images/flyer_tests/listening/test9/p31.png', 1, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test9/p3D.png', 'D', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('the camels', 'uploads/images/flyer_tests/listening/test9/p32.png', 2, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test9/p3H.png', 'H', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('the bears', 'uploads/images/flyer_tests/listening/test9/p33.png', 3, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test9/p3E.png', 'E', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('the insects', 'uploads/images/flyer_tests/listening/test9/p34.png', 4, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test9/p3C.png', 'C', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('the dolphins', 'uploads/images/flyer_tests/listening/test9/p35.png', 5, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test9/p3B.png', 'B', v_l_part3_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors) cho Part 3
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test9/p3A.png', 'A', v_l_part3_id, FALSE, 'L', NULL),
            ('uploads/images/flyer_tests/listening/test9/p3F.png', 'F', v_l_part3_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.4. Listening Part 4: Trắc nghiệm A/B/C
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, audio_url, transcript, image_url, section_id)
        VALUES ('4',
                'Listen and tick (✓) the box.',
                'uploads/audios/flyer_tests/test9/p4.MP3','BOY: Hello, Aunt May. Do you want to play volleyball with us this evening?
WOMAN: Where are you going to play? At the beach?
BOY: It will be too cold there. We''re going to play inside at the club.
WOMAN: Not in the school playground? It''s good there.
BOY: No.
[pause]
BOY: Who''s going with you?
WOMAN: Your mum''s going to play, too!
BOY: Oh! What about Dad?
WOMAN: No. He doesn''t like volleyball. He''s going to watch football on TV with your little cousin.
[pause]
BOY: What are you going to wear? Oh... just shorts and a T-shirt.
WOMAN: I always wear a hat when I''m playing. My hair gets in my eyes. I know. I usually wear one too but I can''t find mine today. I lost it at the beach, I think.
[pause]
BOY: When are you going to play, Aunt May? After dinner?
WOMAN: Yes. We''re going to meet the others at about eight and we''ll start the game at about quarter past.
BOY: That''s too late for me. I have to be home by nine thirty if I''ve got school the next day.
WOMAN: But it''s Friday today.
BOY: Oh, yes. No school tomorrow.
[pause]
WOMAN: Last week I forgot to take the ball and my towel!
BOY: Why do you take a towel? Do you go swimming, too?
WOMAN: No. I always take one because we have a shower after the game.
BOY: Oh, so you need to take some soap, too.
WOMAN: Oh... I''ve forgotten that this time. I must remember to put some in my bag.
[pause]
WOMAN: So, Tom ... will you play volleyball with us this evening?
BOY: Well, no thank you, Aunt May. My friends are going to the circus so I''ll go with them.
WOMAN: OK. Well, I''ll see you in the café tomorrow, then. Have a good time tonight.
BOY: You too. Bye.',NULL,
                v_section_listening_id)
        RETURNING id INTO v_l_part4_id;

-- Câu hỏi P4.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('Where is Aunt May going to play volleyball?', 'Example', 0, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test9/p4EA.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test9/p4EB.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test9/p4C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Who else is going with Aunt May?', 1, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test9/p41A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test9/p41B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test9/p41C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What has Aunt May lost?', 2, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test9/p42A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test9/p42B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test9/p42C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What time will the game start?', 3, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test9/p43A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test9/p43B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test9/p43C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What has Aunt May forgotten today?', 4, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test9/p44A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test9/p44B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test9/p44C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What will Tom do this evening?', 5, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test9/p45A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test9/p45B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test9/p45C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

/*
--------------------------------------------------------------------
3.5. Listening Part 5: Tô màu và Viết
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES ('5', 'uploads/audios/flyer_tests/test9/p5.MP3','WOMAN: Hello, Peter. Would you like to colour some of this picture now?
BOY: Yes. It''s snowing, isn''t it? What shall I do first?
WOMAN: How about one of the snowmen? Colour the bigger one pink.
BOY: That''s a strange colour! OK.
[pause]
WOMAN: The girl who''s sitting in the snow looks like my sister.
BOY: Does she? Well, colour her gloves.
WOMAN: OK. But I can only see one of them. Can I do it yellow?
BOY: Of course you can.
WOMAN: That looks good now.
[pause]
BOY: And can I draw something, too?
WOMAN: Yes. Can you see the boy who''s throwing the ball?
BOY: Mmm.
WOMAN: Well, draw a dog behind him.
BOY: That''s very difficult.
WOMAN: It doesn''t matter. Just do your best. Then colour it green.
[pause]
BOY: There''s a little house on the top of the hill. Can I colour that?
WOMAN: Yes. Perhaps that''s where the children live. Do you want to colour it brown?
BOY: No. I prefer blue. That''s my favourite colour. Is that OK?
WOMAN: Yes. That''s fine.
[pause]
WOMAN: Now, I want you to write something, please.
BOY: All right. I''m ready. What shall I write?
WOMAN: Can you see the little picture on the board in the snow?
BOY: It''s the village ... yes.
WOMAN: Well, write ''Shop'' under the picture.
BOY: That''s easy. OK.
[pause]
BOY: Can I use purple? I haven''t used that colour yet.
WOMAN: Yes. Can you see the boy? The one on the sledge or the one playing with the ball?
BOY: On the sledge. Colour his coat.
WOMAN: OK. And have we finished now?
BOY: Yes, we have!
WOMAN: Good!','uploads/images/flyer_tests/listening/test9/p5.png', v_section_listening_id)
        RETURNING id INTO v_l_part5_id;

-- Câu hỏi P5.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(10,10)', 'Colour the bigger snowman - pink.', 0, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('pink', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.1
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(20,20)', 'Colour the glove of the girl sitting in the snow - yellow.', 1, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('yellow', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(30,30)', 'Draw a dog behind the boy throwing a ball - colour it green.', 2, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('draw a dog / green', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(40,E)', 'Colour the house on top of the hill - blue.', 3, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('blue', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(50,50)', 'Write ''Shop'' on the signpost board.', 4, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Shop', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(60,60)', 'Colour the coat of the boy on the sledge - purple.', 5, 'L', v_l_part5_id)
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
        VALUES ('Businessmen, businesswomen and secretaries work at their desks in these places.', 'Example', 0, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('offices', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('This person works outside in fields in the countryside, with animals and plants.', 1, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a farmer', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('This person, who usually wears a uniform, works with people who are ill in hospital or at home.', 2, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a nurse', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('People make a lot of different things in these places, for example radios, clothes and toys.', 3, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('factories', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Children study this subject at school because everyone needs to use numbers.', 4, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('maths', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You should go and see this person if your teeth hurt.', 5, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a dentist', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You can read books or study in these places because they are usually very quiet.', 6, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('libraries', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('If you study this subject, you look at maps and learn about different countries and people in the world.', 7, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('geography', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('People go to these places when they want to get some money.', 8, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('banks', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('People who are good at this subject are good at drawing and painting pictures.', 9, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('art', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('It is this person''s job to write in newspapers about things that happen in the world.', 10, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a journalist', v_rw_part1_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('an engineer', v_rw_part1_id, FALSE, 'RW', NULL),
               ('history', v_rw_part1_id, FALSE, 'RW', NULL),
               ('English', v_rw_part1_id, FALSE, 'RW', NULL),
               ('airports', v_rw_part1_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.2. R&W Part 2: Hội thoại
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (2, 'uploads/images/flyer_tests/rw/test9/p2.png', 'Sarah is talking to her teacher, Mrs Brown, about a museum which they are visiting. Read the conversation and choose the best answer. Write a letter (A-H) for each answer.', v_section_rw_id)
        RETURNING id INTO v_rw_part2_id;

-- Câu hỏi P2.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('Sarah: Have you ever been here before, Mrs Brown?', 'Example', 0, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('B. Yes, I have, Sarah.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Sarah: Is it your favourite museum, Mrs Brown?', 1, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('H. Yes it is, because there are lots of interesting things to learn here.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Sarah: What do you like looking at most?', 2, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('C. The old plates - I think they''re beautiful.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Sarah: Where are the dinosaurs because I''d like to see them first?', 3, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('F. They''re on the first floor. Turn right at the top of the stairs.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Sarah: I''ve got my camera here. Can we take pictures?', 4, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('D. Yes, if you like. That''s fine.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Sarah: When are we going to leave, Mrs Brown? I''m tired already!', 5, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('G. I don''t know yet, but before half past two.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('A. So do I. Let''s meet in the café.', v_rw_part2_id, FALSE, 'RW', NULL),
               ('E. Another person from school, I think.', v_rw_part2_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.3. R&W Part 3: Điền từ vào truyện ngắn
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (3, 'uploads/images/flyer_tests/rw/test9/p3.png', 'Mum and Michael arrived home at midnight after a visit to Grandmother''s. There was no (0) , and there were no stars in the sky, so it was a dark night, and there were no lights on in the house. Mum looked in her bag for her (1) to open the door, but it wasn''t there. And it wasn''t in the (2) of her coat. But Michael had a small torch in his bag. He (3) it on and they looked everywhere again. ''What are we going to do?'' whispered Mum. ''Dad''s at Uncle John''s house tonight and all the windows downstairs are (4) . I don''t want to camp outside all night!'' Suddenly, they heard a man. He opened the door. ''Who''s there?'' he asked. It was Dad! ''It''s only us!'' laughed Mum. ''Oh,'' said Dad. ''I came home early from Uncle John''s. I was in bed. Come in. It''s (5) and dark outside.'' ''We know!'' said Michael and laughed.', v_section_rw_id)
        RETURNING id INTO v_rw_part3_id;

-- Câu hỏi P3.0
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('0', 0, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('moon', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('1', 1, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('key', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('2', 2, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('pocket(s)', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('3', 3, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('turned', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('4', 4, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('closed', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('5', 5, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('cold', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.6 (Title)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('6 Now choose the best name for this story. Tick one box.', 6, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Michael and Mum get Dad out of bed', v_rw_part3_id, TRUE, 'RW', q_id),
               ('Michael''s family camp in the garden', v_rw_part3_id, FALSE, 'RW', q_id),
               ('Michael''s dad comes home late', v_rw_part3_id, FALSE, 'RW', q_id);

-- Đáp án nhiễu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('brave', v_rw_part3_id, FALSE, 'RW', NULL),
               ('dream', v_rw_part3_id, FALSE, 'RW', NULL),
               ('excited', v_rw_part3_id, FALSE, 'RW', NULL),
               ('pulled', v_rw_part3_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.4. R&W Part 4: Trắc nghiệm điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (4, 'uploads/images/flyer_tests/rw/test9/p4.png',
                'Wood
        Wood comes from trees and also from a few other, smaller plants. It is strong, easy to cut, and you can find it in (0) places in the world. We burn it (1) we are cold, and we make thousands (2) different things with it. (3) are two kinds of wood, ''hardwood'' and ''softwood'', but these are only names. They are not hard or soft. The difference is this: (4) wood is good for different things. Most hardwood comes from trees with leaves which (5) in the autumn. These trees are (6) ''deciduous'' trees. Hardwood is good for tables and chairs, for example, because it is more beautiful (7) softwood. Most softwood comes from trees which have leaves in summer and in winter (8) . Softwood is good for big things, for example, bridges, and we can make paper, paints and plastics from it. Wood is not very expensive or difficult to get, but we must be careful. We are (9) the wood from the world''s jungles and forests very (10) .',
                v_section_rw_id)
        RETURNING id INTO v_rw_part4_id;

-- Câu hỏi P4.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(0)', 'Example', 0, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('much', v_rw_part4_id, FALSE, 'RW', q_id),
               ('every', v_rw_part4_id, FALSE, 'RW', q_id),
               ('many', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(1)', 1, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('when', v_rw_part4_id, TRUE, 'RW', q_id),
               ('so', v_rw_part4_id, FALSE, 'RW', q_id),
               ('then', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(2)', 2, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('from', v_rw_part4_id, FALSE, 'RW', q_id),
               ('for', v_rw_part4_id, FALSE, 'RW', q_id),
               ('of', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(3)', 3, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('There', v_rw_part4_id, TRUE, 'RW', q_id),
               ('Those', v_rw_part4_id, FALSE, 'RW', q_id),
               ('They', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(4)', 4, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('their', v_rw_part4_id, TRUE, 'RW', q_id),
               ('our', v_rw_part4_id, FALSE, 'RW', q_id),
               ('his', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(5)', 5, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('fall', v_rw_part4_id, TRUE, 'RW', q_id),
               ('fell', v_rw_part4_id, FALSE, 'RW', q_id),
               ('fallen', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(6)', 6, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('calls', v_rw_part4_id, FALSE, 'RW', q_id),
               ('called', v_rw_part4_id, TRUE, 'RW', q_id),
               ('calling', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(7)', 7, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('if', v_rw_part4_id, FALSE, 'RW', q_id),
               ('than', v_rw_part4_id, TRUE, 'RW', q_id),
               ('but', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(8)', 8, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('to', v_rw_part4_id, FALSE, 'RW', q_id),
               ('two', v_rw_part4_id, FALSE, 'RW', q_id),
               ('too', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(9)', 9, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('use', v_rw_part4_id, FALSE, 'RW', q_id),
               ('used', v_rw_part4_id, FALSE, 'RW', q_id),
               ('using', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(10)', 10, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('quickly', v_rw_part4_id, TRUE, 'RW', q_id),
               ('quicker', v_rw_part4_id, FALSE, 'RW', q_id),
               ('quick', v_rw_part4_id, FALSE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.5. R&W Part 5: Đọc hiểu & điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (5, 'uploads/images/flyer_tests/rw/test9/p5.png',
                'William''s dad loses his new car
        One evening after work, William''s dad was going home in his old blue and white car when suddenly it stopped. He couldn''t start it again. There was a lot of traffic behind him on the road. A policeman came and, together, they pushed the car off the road. ''That''s enough!'' William''s dad thought. ''I must have a new car. I''m going to buy the silver one that I saw yesterday.'' So on Saturday, he bought a new car. William and his dad wanted to try it so they drove into the town. After half an hour, they decided to stop because they were hungry. They found a place for the car in a small, quiet street and left it there. They had a snack in a café and then they decided to drive home again. Outside in the street, William''s dad said, ''Where''s the car? Which road is it in?'' ''I don''t know!'' said William. They spent fifteen minutes looking for it. Then they found a policeman and said, ''We can''t find our car!'' The policeman looked at them and said, ''I''ll help you find the car, but is it a blue and white one?'' ''No,'' said William''s dad. ''Good!'' said the policeman, ''because I remember you and your old car!'' They looked in all the roads near the café and soon found the new silver one!',
                v_section_rw_id)
        RETURNING id INTO v_rw_part5_id;

-- Câu hỏi P5.01 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('William''s dad was going home when his ......................... stopped.', 0, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('old car', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.02 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('The colours of the old car were ......................... .', 0, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('blue and white', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('On the road behind the old car there was (1).........................', 1, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(a lot/lots of) traffic', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(2)......................... and a policeman pushed the old car off the road.', 2, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('William''s father/dad', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('William''s father decided he had to get a (3).........................', 3, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('new (silver) car', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('William and his father went into (4)......................... in the new silver car.', 4, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(the) town', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('They left the new car in a (5)......................... and walked to a café.', 5, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(small) (quiet) street', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('After their snack, they looked for the new car for (6).........................', 6, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('fifteen/15 minutes', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('The (7)......................... who helped them find the car was the one who helped Dad before.', 7, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('policeman', v_rw_part5_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.6. R&W Part 6: Điền từ (Open Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (6, 'uploads/images/flyer_tests/rw/test9/p6.png',
                'Tuesday September 4
        This morning, when I was (0) my breakfast, the postman came with a present for me. But my birthday''s (1) November! Well, I opened it and there (2) a beautiful new camera in it, and a letter which said, ''You have (3) our competition!'' I couldn''t understand it. I showed it to Mum and she said, ''Last summer you (4) an excellent photo of a circus. I sent it to a competition in one of my magazines.'' Now I want (5) be a photographer when I''m older!',
                v_section_rw_id)
        RETURNING id INTO v_rw_part6_id;

-- Câu hỏi P6.0 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(0)', 0, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('eating', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(1)', 1, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('in/next', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(2)', 2, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('was', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(3)', 3, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('won', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(4)', 4, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('took', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(5)', 5, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('to', v_rw_part6_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.7. R&W Part 7: Viết truyện (Creative Writing)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, section_id)
        VALUES ('7', '[
  "uploads/images/flyer_tests/rw/test9/p71.png",
  "uploads/images/flyer_tests/rw/test9/p72.png",
  "uploads/images/flyer_tests/rw/test9/p73.png"
]', v_section_rw_id)
        RETURNING id INTO v_rw_part7_id;

-- Câu trả lời mẫu (Sample Answer)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('Three students and their teacher are wearing helmets and firefighter''s jackets at the fire station. But then they have to take them off just as the firefighter spays the water in the fire engine, so they get wet. But they have a lot of fun. After that, they say goodbye to him to come back to school.', v_rw_part7_id, TRUE, 'RW');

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
        VALUES ('2', 'Examiner: "Now, here are two pictures. My picture is nearly the same as yours, but some things are different. For example, in my picture there are four trees by the lake, but in your picture there are only two trees. OK? I''m going to say something about my picture. You tell me how your picture is different."', '[
  "uploads/images/flyer_tests/speaking/test9/p21.png",
  "uploads/images/flyer_tests/speaking/test9/p22.png"
]', v_section_speaking_id)
        RETURNING id INTO v_sp_part2_id;

-- Câu hỏi S2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, the girl isn''t wearing gloves.', 1, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the girl is wearing gloves.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, the snowman is sad.', 2, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the snowman is happy.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, two people are going down the hill on a sledge.', 3, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, two people are going up the hill.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, the boy''s jacket is red.', 4, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the boy''s jacket is blue.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, there is a horse in front of the house.', 5, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, there is a car in front of the house.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, some boys are skating on the lake.', 6, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, some girls are skating on the lake.', v_sp_part2_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.3. Speaking Part 3: Hỏi & Đáp thông tin
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, image_url, section_id)
        VALUES (3, 'Examiner: "Jim and Tom live in flats in the same town. I don''t know anything about Jim''s flat, but you do. So I''m going to ask you some questions. Then you ask me questions about Tom''s flat."', 'uploads/images/flyer_tests/speaking/test9/p3.png', v_section_speaking_id)
        RETURNING id INTO v_sp_part3_id;

-- Câu hỏi S3.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where is Jim''s flat?', 1, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Station Road.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How many rooms are there in Jim''s flat?', 2, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('6.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Is the flat new or old?', 3, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('new.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Which floor does Jim live on?', 4, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(the) second floor.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Does Jim have a balcony?', 5, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('yes.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where is Tom''s flat?', 6, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Green Street.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Which floor does Tom live on?', 7, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(the) ground floor.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Is the flat new or old?', 8, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('old.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How many rooms are there in Tom''s flat?', 9, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('9.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Does Tom''s flat have a balcony?', 10, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('no.', v_sp_part3_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.4. Speaking Part 4: Kể chuyện theo tranh
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, image_url, transcript, section_id)
        VALUES (4, '[
  "uploads/images/flyer_tests/speaking/test9/p41.png",
  "uploads/images/flyer_tests/speaking/test9/p42.png",
  "uploads/images/flyer_tests/speaking/test9/p43.png",
  "uploads/images/flyer_tests/speaking/test9/p44.png",
  "uploads/images/flyer_tests/speaking/test9/p45.png"
]', 'Examiner: "These pictures tell a story. It''s called ''Helen and Betty tidy their bedroom''. Just look at the pictures first. This is Helen and Betty''s bedroom. It is very untidy. Their mum is very unhappy. Now you tell the story."', v_section_speaking_id)
        RETURNING id INTO v_sp_part4_id;

-- Câu trả lời mẫu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('Candidate: "Helen and Betty are watching television. Mum is saying ''Go and tidy your bedroom.'' Helen and Betty are in their bedroom. They are tidying their things. Now the bedroom is very tidy. Mum is happy, but she can see a scarf on the floor. Mum has opened the cupboard. Everything is falling out of the cupboard. Helen and Betty are running out of the room."', v_sp_part4_id, TRUE, 'S');

/*
--------------------------------------------------------------------
5.5. Speaking Part 5: Hỏi đáp mở rộng
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, section_id)
        VALUES (5, 'Examiner: "Now, let''s talk about your mornings."', v_section_speaking_id)
        RETURNING id INTO v_sp_part5_id;

-- Câu hỏi 1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When do you get up?', 1, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('at seven o''clock.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What do you eat for breakfast?', 2, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('bread and jam.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Do you brush your teeth before or after breakfast?', 3, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('after.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How do you go to school?', 4, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(by) car.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Tell me about your morning at school.', 5, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('The first lesson starts at 8.30. We have three lessons in the morning. Then we play football in the playground.', v_sp_part5_id, TRUE, 'S', q_id);

    END
$$;