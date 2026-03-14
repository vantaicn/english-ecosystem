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
        1. TẠO BÀI TEST CHÍNH (TEST 12)
        ====================================================================
        */
        INSERT INTO tests (name, attempt_count, test_label)
        VALUES ('Flyers test 12', 0, 'FLYER')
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
        VALUES ('1', 'uploads/audios/flyer_tests/test12/p1.MP3', 'Hello. This is the Cambridge Flyers Practice Listening Test, Test 1.
Part 1 Listen and look. There is one example.
WOMAN: Whose party is this?
GIRL: It''s Harry''s.
WOMAN: Which boy is he?
GIRL: He''s the one at the far end of the table. He''s eating some pizza.
[pause]
Can you see the line? This is an example. Now you listen and draw lines.
[pause]
WOMAN: Who''s that boy in the red T-shirt?
GIRL: That''s Paul. He goes to my school.
WOMAN: Where''s his paper hat?
GIRL: It''s fallen on the floor, but he doesn''t know it yet.
[pause]
WOMAN: Sarah looks happy, doesn''t she? Is she the little girl in the high chair?
GIRL: That''s right. She''s got a toy bear in her hand.
WOMAN: Yes, and there''s ice cream on her face!
[pause]
WOMAN: Look at Sally!
GIRL: She''s whispering something, isn''t she?
WOMAN: No, I mean the other girl, the blonde one.
GIRL: Oh, yes, I see. She''s got a birthday present in her hands.
[pause]
GIRL: Have you met Emma?
WOMAN: Is she the woman who''s bringing the birthday cake in?
GIRL: No, not her, I mean the girl. She''s wearing a T-shirt with stripes.
WOMAN: Oh, yes, I see her. She''s carrying some glasses to the table.
[pause]
GIRL: Look! That''s my cousin Richard, near the door.
WOMAN: I can''t see his face.
GIRL: No. He''s going to turn the light off now. Then someone is going to cut the cake.
WOMAN: Yes, and they''re all going to sing ''Happy Birthday''!', 'uploads/images/flyer_tests/listening/test12/p1.png', v_section_listening_id)
        RETURNING id INTO v_l_part1_id;

-- Câu hỏi P1.1 (Paul)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(10,10)', 'Paul: the boy in the red T-shirt, near the paper hat on the floor.', 'uploads/images/flyer_tests/listening/test12/p1.png', 1, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Paul', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.2 (Sarah)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(15,15)', 'Sarah: the little girl in the high chair, with a toy bear, and ice cream on her face.', 'uploads/images/flyer_tests/listening/test12/p1.png', 2, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Sarah', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.3 (Sally)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(20,20)', 'Sally: the blonde girl, with a present in her hands.', 'uploads/images/flyer_tests/listening/test12/p1.png', 3, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Sally', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.4 (Emma)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(25,25)', 'Emma: the girl in a striped T-shirt, carrying glasses.', 'uploads/images/flyer_tests/listening/test12/p1.png', 4, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Emma', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.5 (Richard)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(30,30)', 'Richard: the boy near the door, going to press the light switch.', 'uploads/images/flyer_tests/listening/test12/p1.png', 5, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Richard', v_l_part1_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Helen', v_l_part1_id, FALSE, 'L', NULL),
               ('Harry', v_l_part1_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.2. Listening Part 2: Điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, transcript, image_url, audio_url, section_id)
        VALUES ('2',
                'Cooking Lesson
        Don''t forget: a big bowl
        1. Bring: some (1) ......................... , eggs and butter
        2. Name of cakes: (2) .........................
        3. Number of cakes: (3) .........................
        4. Cooking time: (4) .........................
        5. Eat them with: (5) .........................',
                'WOMAN: Now everyone, listen carefully. Tomorrow we''re going to cook something together.
BOY: Oh, good. What do we need to bring?
WOMAN: Please bring a big bowl.
BOY: OK.
[pause]
WOMAN: I want you to bring some other things from home. Please write them on a piece of paper now.
BOY: Do we have to bring flour, Miss?
WOMAN: No, you don''t. We already have some. But I want you to bring sugar, butter and eggs.
BOY: OK, Miss. What are we going to cook?
WOMAN: They''re called scones. They are a kind of cake.
BOY: Do you spell that S-C-O-N-E-S?
WOMAN: Yes, that''s right.
BOY: How many scones are we going to make?
WOMAN: There will be enough to make 48, so everyone can take some home.
BOY: How long does it take to cook them? An hour?
WOMAN: No! It only takes ten minutes.
BOY: Are they nice, Miss?
WOMAN: Oh, yes! They''re lovely when they''re warm. You can eat them with jam.',
                'uploads/images/flyer_tests/listening/test12/p2.png',
                'uploads/audios/flyer_tests/test12/p2.MP3',
                v_section_listening_id)
        RETURNING id INTO v_l_part2_id;

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('1. Bring: some (1)', 1, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('sugar', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('2. Name of cakes: (2)', 2, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('scones', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('3. Number of cakes: (3)', 3, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('48 / forty-eight (cakes/scones)', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('4. Cooking time: (4)', 4, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('10 / ten minutes', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('5. Eat them with: (5)', 5, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('jam', v_l_part2_id, TRUE, 'L', q_id);

/*
--------------------------------------------------------------------
3.3. Listening Part 3: Nối (Matching)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES (3, 'uploads/audios/flyer_tests/test12/p3.MP3','GIRL: Where did you get all these interesting things, Mr West?
MAN: Well, people found them in all kinds of different places. Look at these butterflies. They''re beautiful, aren''t they? A man caught them in the jungle 50 years ago. He brought them to our city and gave them to us.
[pause]
GIRL: This looks very old!
MAN: Yes, it is. Last year, a woman gave it to us. It was her grandfather''s diary. He was a famous actor so we were very happy to have it in the museum. She found it in an old suitcase in his house.
[pause]
MAN: We have a beautiful old plate in the museum too. A man was working in his garden when he found it under some leaves. He took it to a police station and the police gave it to us.
GIRL: Wow! It''s lovely!
[pause]
GIRL: That''s big!
MAN: The drum? Yes! Perhaps it''s the biggest in the world. Someone found it in the basement of an old college and gave it to us. A lot of people came to see it, but they can''t play it!
[pause]
GIRL: And what''s the oldest thing in the museum?
MAN: That''s a good question, Sarah. It''s this rock. It''s a strange colour, isn''t it? A boy brought it to me and said, ''You can have this. It comes from the moon, I think.'' He was wrong because it comes from the bottom of the sea. But it''s very interesting and students and teachers of science come here to look at it.
[pause]
GIRL: What''s your favourite thing in the museum, Mr West?
MAN: It''s this box. It''s full of gold. Two hundred years ago, some pirates found it in a cave on an island. They brought it to London and sold it.
GIRL: And now it''s in this museum! Wow!', NULL, v_section_listening_id)
        RETURNING id INTO v_l_part3_id;

-- Câu hỏi P3 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('butterflies', 'Example', 'uploads/images/flyer_tests/listening/test12/p3E.png', 0, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test12/p3F.png', 'F', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('diary', 'uploads/images/flyer_tests/listening/test12/p31.png', 1, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test12/p3C.png', 'C', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('plate', 'uploads/images/flyer_tests/listening/test12/p32.png', 2, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test12/p3A.png', 'A', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('drum', 'uploads/images/flyer_tests/listening/test12/p33.png', 3, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test12/p3E.png', 'E', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('rock', 'uploads/images/flyer_tests/listening/test12/p34.png', 4, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test12/p3B.png', 'B', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('box', 'uploads/images/flyer_tests/listening/test12/p35.png', 5, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test12/p3G.png', 'G', v_l_part3_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors) cho Part 3
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test12/p3D.png', 'D', v_l_part3_id, FALSE, 'L', NULL),
            ('uploads/images/flyer_tests/listening/test12/p3H.png', 'H', v_l_part3_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.4. Listening Part 4: Trắc nghiệm A/B/C
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, audio_url, transcript, image_url, section_id)
        VALUES ('4',
                'Listen and tick (✓) the box.',
                'uploads/audios/flyer_tests/test12/p4.MP3','WOMAN: What did Richard win in the competition?
BOY: I won a competition at school today.
WOMAN: Excellent! What did you win - a book?
BOY: No. This time I won a CD.
WOMAN: Mmm. You don''t look very happy.
BOY: Well, Mum, my CD player is broken - remember?
[pause]
WOMAN: Did you get those things from the shop for me?
BOY: Yes and no. I bought the envelopes you wanted, but they didn''t have any paper.
WOMAN: And did you remember the dictionary?
BOY: Oh, sorry! I forgot it.
[pause]
WOMAN: Have you got any homework tonight?
BOY: Well, I haven''t got any math now.
WOMAN: Why not?
BOY: I did it on the bus. But I still have to read about a famous painter tonight, for art.
WOMAN: Your geography teacher never gives you any homework.
BOY: He does sometimes, Mum... but not this week.
[pause]
BOY: I''m going to play football tomorrow morning, Mum.
WOMAN: Oh! You didn''t tell me - your shorts are dirty.
BOY: Oh, Mum! I can still wear them. Is my football shirt clean?
WOMAN: No, I haven''t washed that yet. But there are some clean socks in your cupboard.
[pause]
BOY: Can Dad take me to the game tomorrow?
WOMAN: He can''t. We''ve got a problem with the car.
BOY: Can you go by bike?
WOMAN: Yes. The game is early in the morning, and there isn''t a bus at that time.
[pause]
WOMAN: Well, Richard, perhaps one day you''ll be a famous footballer!
BOY: Oh, Mum! I want to be a photographer. You know that!
WOMAN: Are you sure? When you were younger you wanted to be a pilot.
BOY: I know. But I feel different now.',NULL,
                v_section_listening_id)
        RETURNING id INTO v_l_part4_id;

-- Câu hỏi P4.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('What did Richard win in the competition?', 'Example', 0, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test12/p4EA.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test12/p4EB.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test12/p4EC.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What did Richard buy at the shop?', 1, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test12/p41A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test12/p41B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test12/p41C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

-- Câu hỏi P4.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What homework has Richard got tonight?', 2, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test12/p42A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test12/p42B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test12/p42C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

-- Câu hỏi P4.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Which of these is clean?', 3, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test12/p43A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test12/p43B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test12/p43C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How is Richard going to get to the football game?', 4, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test12/p44A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test12/p44B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test12/p44C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What job does Richard want to do?', 5, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test12/p45A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test12/p45B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test12/p45C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

/*
--------------------------------------------------------------------
3.5. Listening Part 5: Tô màu và Viết
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES ('5', 'uploads/audios/flyer_tests/test12/p5.MP3','GIRL: Can I colour one of the newspapers now?
MAN: OK. Colour the one in the bin.
GIRL: Shall I colour it grey?
MAN: Yes, that''s fine. Look, you''ve finished now.
[pause]
MAN: Look at that bird!
GIRL: It''s stolen that woman''s sandwich.
MAN: That''s right. Can you colour the bird?
GIRL: Shall I colour it yellow?
MAN: Yes, that''s fine.
[pause]
MAN: Can you see the empty table?
GIRL: Yes, I can. There aren''t any people sitting there.
MAN: OK. Just colour the top of it blue, but don''t do the legs!
GIRL: All right. I''ve done it.
[pause]
MAN: Can you see the two children?
GIRL: Yes. Shall I colour the child on the swing?
MAN: No. Look at the child who''s pushing the swing. Colour her skirt red.
GIRL: OK. I''ll do that now.
[pause]
MAN: I''d like you to write something now. Can you see the café?
GIRL: Yes. There''s a kind of board above the door.
MAN: That''s right. Write the word ''Spoon'' in the space.
GIRL: All right.
[pause]
GIRL: Can I draw something next?
MAN: Yes, of course. Look at the woman.
GIRL: Which one? The one inside who''s carrying some cups?
MAN: No, the one who''s sitting with her family and drinking tea.
GIRL: What shall I draw?
MAN: Draw some spots on her dress and colour them green.','uploads/images/flyer_tests/listening/test12/p5.png', v_section_listening_id)
        RETURNING id INTO v_l_part5_id;

-- Câu hỏi P5.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(10,10)', 'Colour the bird stealing the sandwich - yellow.', 0, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('yellow', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.1
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(20,20)', 'Colour the top of the empty table - blue.', 1, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('blue', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(30,30)', 'Colour the skirt of the girl pushing the swing - red.', 2, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('red', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(40,40)', 'Write ''Spoon'' on the sign above the door.', 3, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Spoon', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(50,50)', 'Draw spots on the dress of the woman drinking, and colour the spots green.', 4, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('draw spots / green', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(60,60)', 'Colour the newspaper in the bin - grey.', 5, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('grey', v_l_part5_id, TRUE, 'L', q_id);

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
        VALUES ('You can see this person in films or in the theatre. Sometimes this person is famous.', 'Example', 0, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('an actor', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('This person writes news stories or talks about the news on the television or the radio.', 1, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a journalist', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('People work in these places. They make things like computers or cameras there.', 2, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('factories', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You ride this thing. It''s slower than a car.', 3, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a bicycle', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You can put this in a drink to make it cold.', 4, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('ice', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('People go to these places when they are away from home and they need somewhere to sleep.', 5, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('hotels', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('This is a kind of bad weather when there is a lot of rain and wind.', 6, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a storm', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You sometimes see this in the sky. There are seven colours in it.', 7, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a rainbow', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You go to these places to buy stamps or when you want to send letters.', 8, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('post offices', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('People usually laugh when they see this person in the circus.', 9, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a clown', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('People give money to the driver of this to take them from one place to another place.', 10, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a taxi', v_rw_part1_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a fire engine', v_rw_part1_id, FALSE, 'RW', NULL),
               ('a mechanic', v_rw_part1_id, FALSE, 'RW', NULL),
               ('banks', v_rw_part1_id, FALSE, 'RW', NULL),
               ('fog', v_rw_part1_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.2. R&W Part 2: Hội thoại
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (2, 'uploads/images/flyer_tests/rw/test12/p2.png', 'Sarah Ball, who is an astronaut, is visiting William''s school. What does Sarah say? Read the conversation and choose the best answer. Write a letter (A-H) for each answer.', v_section_rw_id)
        RETURNING id INTO v_rw_part2_id;

-- Câu hỏi P2.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('William: Do you enjoy being an astronaut, Sarah?', 'Example', 0, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('B. Yes, very much.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('William: And why do you like your job?', 1, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('A. Because it''s very exciting work.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('William: What subject did you like best at school?', 2, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('E. I think I liked geography best.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('William: How long must you study to be an astronaut?', 3, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('F. About eight years!', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('William: What do you eat when you''re in space?', 4, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('H. Oh, we have strange food which tastes horrible.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('William: Have you been to the moon yet?', 5, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('D. No, but I''d like to go there.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('C. When I''m clever and careful.', v_rw_part2_id, FALSE, 'RW', NULL),
               ('G. It''s OK because I got your email.', v_rw_part2_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.3. R&W Part 3: Điền từ vào truyện ngắn
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (3, 'uploads/images/flyer_tests/rw/test12/p3.png', 'I''ve got two little brothers. Their names are David and Harry. Harry is five years old and David is seven years old. They don''t (0) like brothers because their hair is different, but they wear the same (1) and eat the same food. Last week, they were playing baseball together in the garden when David (2) over and hurt his foot. He cried a lot so Dad decided to take him to the hospital. We all got into the car and Dad (3) there very quickly. The doctor felt David''s foot. ''Don''t cry, you''ll be OK,'' she said. ''Be (4) I''ll give you some medicine and then it will stop hurting.'' ''I don''t usually like medicine,'' said David when the doctor gave it to him. ''But this is great! It tastes like (5) '' ''Can I have some?'' asked Harry. ''My foot hurts too!'' ''No!'' said the doctor. And we all laughed.', v_section_rw_id)
        RETURNING id INTO v_rw_part3_id;

-- Câu hỏi P3.0
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('0', 0, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('look', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('1', 1, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('clothes', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('2', 2, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('fell', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('3', 3, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('drove', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('4', 4, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('brave', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('5', 5, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('chocolate', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.6 (Title)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('6 Now choose the best name for the story. Tick one box.', 6, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('David has to go to hospital', v_rw_part3_id, TRUE, 'RW', q_id),
               ('Harry hurts his right foot', v_rw_part3_id, FALSE, 'RW', q_id),
               ('The doctor''s two little brothers', v_rw_part3_id, FALSE, 'RW', q_id);

-- Đáp án nhiễu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('meal', v_rw_part3_id, FALSE, 'RW', NULL),
               ('spent', v_rw_part3_id, FALSE, 'RW', NULL),
               ('closed', v_rw_part3_id, FALSE, 'RW', NULL),
               ('dangerous', v_rw_part3_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.4. R&W Part 4: Đọc hiểu & điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (4, 'uploads/images/flyer_tests/rw/test12/p4.png',
                'Michael''s rucksack
        I''m Mark and my little sister''s name is Katy. Last Saturday, we went to London with our parents. Mum drove us there in the car. Our cousin Michael came to London too, but he went by train so we met him at King''s Cross Station. He had a heavy rucksack with him. ''Put your rucksack in our car, Michael,'' Dad said. ''We''re going to walk now.'' ''No, thanks. I might need it,'' Michael said. We went to the dinosaur museum first. I asked Dad lots of questions but he didn''t know the answers. Michael took a book about dinosaurs out of his rucksack. ''Here you are!'' he said to Dad. ''Thanks, Michael,'' said Dad. When we left the museum, it was raining. ''It''s OK,'' said Michael. ''I''ve got an umbrella in my rucksack.'' We went to a restaurant for lunch. There were only chopsticks on the tables and Katy couldn''t use them. Michael gave her a plastic fork from his rucksack. ''Have this,'' he said. In the afternoon, we wanted to go to the cinema but we couldn''t find it. Michael took a map of London out of his rucksack and we soon found the street where the cinema was. After the film, Michael wanted to get a postcard but he didn''t have any money in his pocket. ''Look for it in your rucksack!'' we all said.',
                v_section_rw_id)
        RETURNING id INTO v_rw_part4_id;

-- Câu hỏi P4.01 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Mark has got a younger sister called ......................... .', 0, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Katy', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.02 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('The two children went to London with their ......................... .', 0, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('parents', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Mark and Katy went to London by (1).........................', 1, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('car', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Mark''s family went to meet Michael at (2).........................', 2, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('King''s Cross (station) (in London) / a/the station (in London)', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Michael didn''t want to put his (3)......................... in the car.', 3, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(heavy) rucksack', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('At the museum, Michael gave Mark''s father (4).........................', 4, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a book (about/of dinosaurs) (out of/from his rucksack) / a dinosaur book', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Michael had a plastic fork which he gave to (5)......................... in the restaurant.', 5, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Katy / Mark''s (little/younger) sister (Katy)', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('The family used Michael''s (6)......................... to find the cinema.', 6, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('map (of London) / London map', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When Michael couldn''t find his (7)......................... , the family told him to look in his rucksack.', 7, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('money (in his pocket)', v_rw_part4_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.5. R&W Part 5: Trắc nghiệm điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (5, 'uploads/images/flyer_tests/rw/test12/p5.png',
                'Teeth
        Every time we eat we (0) our teeth. Teeth help us to break our food into small pieces. (1) are three different kinds of teeth: ''incisors'', ''molars'' and ''canines''. (2) kind has a different job. The incisors are the teeth (3) the front of the mouth. We need them to cut our food. The molars are (4) biggest teeth in our mouths. Between the incisors and the molars we have the canines. They are longer (5) the other teeth. Children''s first teeth are (6) ''milk teeth''. Children usually have twenty milk teeth and they have (7) of them when they are about two years old. When children are seven or eight years old they start to (8) new teeth. Grown ups have thirty-two teeth. It is very important for us to look (9) our teeth. We should (10) them with a toothbrush after every meal and it is good to go to the dentist every six months.',
                v_section_rw_id)
        RETURNING id INTO v_rw_part5_id;

-- Câu hỏi P5.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(0)', 'Example', 0, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('using', v_rw_part5_id, FALSE, 'RW', q_id),
               ('use', v_rw_part5_id, TRUE, 'RW', q_id),
               ('uses', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(1)', 1, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('There', v_rw_part5_id, TRUE, 'RW', q_id),
               ('They', v_rw_part5_id, FALSE, 'RW', q_id),
               ('These', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(2)', 2, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Any', v_rw_part5_id, FALSE, 'RW', q_id),
               ('Each', v_rw_part5_id, TRUE, 'RW', q_id),
               ('Some', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(3)', 3, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('over', v_rw_part5_id, FALSE, 'RW', q_id),
               ('through', v_rw_part5_id, FALSE, 'RW', q_id),
               ('at', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(4)', 4, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('the', v_rw_part5_id, TRUE, 'RW', q_id),
               ('a', v_rw_part5_id, FALSE, 'RW', q_id),
               ('an', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(5)', 5, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('then', v_rw_part5_id, FALSE, 'RW', q_id),
               ('that', v_rw_part5_id, FALSE, 'RW', q_id),
               ('than', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(6)', 6, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('calling', v_rw_part5_id, FALSE, 'RW', q_id),
               ('called', v_rw_part5_id, TRUE, 'RW', q_id),
               ('calls', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(7)', 7, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('all', v_rw_part5_id, TRUE, 'RW', q_id),
               ('every', v_rw_part5_id, FALSE, 'RW', q_id),
               ('ones', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(8)', 8, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('get', v_rw_part5_id, TRUE, 'RW', q_id),
               ('got', v_rw_part5_id, FALSE, 'RW', q_id),
               ('getting', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(9)', 9, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('for', v_rw_part5_id, FALSE, 'RW', q_id),
               ('after', v_rw_part5_id, TRUE, 'RW', q_id),
               ('into', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(10)', 10, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('cleaned', v_rw_part5_id, FALSE, 'RW', q_id),
               ('cleaning', v_rw_part5_id, FALSE, 'RW', q_id),
               ('clean', v_rw_part5_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.6. R&W Part 6: Điền từ (Open Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (6, 'uploads/images/flyer_tests/rw/test12/p6.png',
                'Tuesday 31 July
        Last weekend my friends, Nick and Paul, came (0) stay at my house. On Sunday morning we went (1) a walk near the river. Paul was (2) us a story when we saw a sheep in the water. It couldn''t swim. Nick and I (3) off our jackets and jumped into the river and we pulled the sheep (4) of the water. The farmer saw Nick and me with the sheep and he ran to help. Then he said, ''Come back to my house, boys,'' and his wife gave (5) some lemonade and snacks.',
                v_section_rw_id)
        RETURNING id INTO v_rw_part6_id;

-- Câu hỏi P6.0 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(0)', 0, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('to', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(1)', 1, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('for/on', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(2)', 2, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('telling', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(3)', 3, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('took', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(4)', 4, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('out', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(5)', 5, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('us (all)/everyone', v_rw_part6_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.7. R&W Part 7: Viết truyện (Creative Writing)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, section_id)
        VALUES ('7', '[
  "uploads/images/flyer_tests/rw/test12/p71.png",
  "uploads/images/flyer_tests/rw/test12/p72.png",
  "uploads/images/flyer_tests/rw/test12/p73.png"
]', v_section_rw_id)
        RETURNING id INTO v_rw_part7_id;

-- Câu trả lời mẫu (Sample Answer)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('Michael is exploring in a forest. It is a lovely day and he''s very happy. Then he sees a beautiful spotted butterfly and takes a picture of it. When he goes back home, he wins a competition with that photo. He''s so pleased!', v_rw_part7_id, TRUE, 'RW');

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
        VALUES ('2', 'Examiner: "Now, here are two pictures. My picture is nearly the same as yours, but some things are different. For example, in my picture there are three clouds, but in your picture there are four. OK? I''m going to say something about my picture. You tell me how your picture is different."', '[
  "uploads/images/flyer_tests/speaking/test12/p21.png",
  "uploads/images/flyer_tests/speaking/test12/p22.png"
]', v_section_speaking_id)
        RETURNING id INTO v_sp_part2_id;

-- Câu hỏi S2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, there''s a black swan on the lorry.', 1, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, there''s a white swan.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, two children are playing with a fire engine.', 2, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, they''re playing with a rocket.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, there''s a helicopter on the left.', 3, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the helicopter''s on the right.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, the tables outside the café are round.', 4, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the tables are square.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, a girl with curly hair is buying a rucksack.', 5, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, she''s buying a suitcase.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, it''s quarter past eleven.', 6, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, it''s quarter to twelve.', v_sp_part2_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.3. Speaking Part 3: Hỏi & Đáp thông tin
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, image_url, section_id)
        VALUES (3, 'Examiner: "Peter and Sally both go to different schools. I don''t know anything about Peter''s school, but you do. So I''m going to ask you some questions. Then you ask me some questions about Sally''s school."', 'uploads/images/flyer_tests/speaking/test12/p3.png', v_section_speaking_id)
        RETURNING id INTO v_sp_part3_id;

-- Câu hỏi S3.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s the name of Peter''s school?', 1, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(It''s) Hill School.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where is it?', 2, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('near the bank.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How many children are there in the school?', 3, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(There are) 700.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Who''s his English teacher?', 4, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(It''s) Mr Black.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s Peter''s favourite lesson?', 5, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(It''s) history.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s the name of Sally''s school?', 6, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s called City School.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How many children are there in the school?', 7, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('There are 650.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where is it?', 8, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s opposite the cinema.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s her favourite lesson?', 9, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('She loves geography.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Who''s her English teacher?', 10, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s Mrs Brown.', v_sp_part3_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.4. Speaking Part 4: Kể chuyện theo tranh
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, image_url, transcript, section_id)
        VALUES (4, '[
  "uploads/images/flyer_tests/speaking/test12/p41.png",
  "uploads/images/flyer_tests/speaking/test12/p42.png",
  "uploads/images/flyer_tests/speaking/test12/p43.png",
  "uploads/images/flyer_tests/speaking/test12/p44.png",
  "uploads/images/flyer_tests/speaking/test12/p45.png"
]', 'Examiner: "These pictures tell a story. It''s called ''Emma sees her favourite singer''. Just look at the pictures first. Emma''s favourite singer is going to sing in the park tonight. Emma is saying to her parents, her brother and her grandma, ''Please can someone take me?'' Now you tell the story."', v_section_speaking_id)
        RETURNING id INTO v_sp_part4_id;

-- Câu trả lời mẫu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('Candidate: "Emma''s parents want to go to a restaurant tonight. Emma''s brother wants to watch football on television. Emma''s grandma is very excited. She wants to take Emma. Emma and her grandma are listening to the singer. They are both enjoying the music very much."', v_sp_part4_id, TRUE, 'S');

/*
--------------------------------------------------------------------
5.5. Speaking Part 5: Hỏi đáp mở rộng
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, section_id)
        VALUES (5, 'Examiner: "Now, let''s talk about the holidays."', v_section_speaking_id)
        RETURNING id INTO v_sp_part5_id;

-- Câu hỏi 1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What time do you get up in the holidays?', 1, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(at) 9 o''clock.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What do you do with your friends in the holidays?', 2, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('play tennis.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What do you do with your family?', 3, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('go shopping.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When was your last holiday?', 4, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(in) August.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Tell me about your last holiday.', 5, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('We went to the sea. I played on the beach. I had fun.', v_sp_part5_id, TRUE, 'S', q_id);

    END
$$;