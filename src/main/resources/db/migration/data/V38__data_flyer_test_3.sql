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
        VALUES ('Flyers test 3', 0, 'FLYER')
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
        VALUES ('1', 'uploads/audios/flyer_tests/test3/p1.MP3', 'GIRL: Here''s a photo of my friends on our school camping trip, Uncle.
MAN: Wow!
GIRL: There''s Michael.
MAN: The one with the magazine?
GIRL: Yes. And the silly hat! He collects all kinds of funny clothes. He wants to design clothes!
GIRL: Our camping trip was amazing. Can you see that girl?
MAN: The one with the bandage on her knee?
GIRL: Yes. She was the only one who fell over that week. But, look! She''s jumping across that dangerous stream again.
MAN: What''s her name?
GIRL: Sophia.
MAN: And who''s that?
GIRL: He''s called Oliver.
MAN: Oh! Well, it''s good that he''s wearing a helmet.
GIRL: Yes. They didn''t let us cycle anywhere without one.
MAN: Well, that''s important... He''s got a nice bike!
GIRL: Yes!
MAN: And can you see Emma?
GIRL: The girl with the wood. She''s by the fire?
MAN: That''s right. Was she cooking something on it?
GIRL: Not that afternoon, but the next day she made some fantastic pancakes!
MAN: Great!
MAN: What''s that person doing? Is it a girl or a boy? I can''t see.
GIRL: I''m not sure! Is it Helen? Oh no, that''s Robert. Sorry. He was exploring that cave.
MAN: What did he hope to find inside?
GIRL: I don''t know, but he took his torch! Monsters perhaps!
GIRL: Katy''s in the picture, too. She and I slept in the same tent.
MAN: Which one''s she? The girl on the high rock?
GIRL: No. She''s that girl, the one who''s playing an adventure game on her tablet.
MAN: Oh... With no shoes on?
GIRL: That''s right! She''s my best friend. We never stop laughing!', 'uploads/images/flyer_tests/listening/test3/p1.png', v_section_listening_id)
        RETURNING id INTO v_l_part1_id;

-- Câu hỏi P1 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(3,4)', 'Example mapping', 'uploads/images/flyer_tests/listening/test3/p1.png', 0, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Michael', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.1 (Sophia)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(7,9)', 'Sophia: the girl with a bandaged knee, jumping across the stream', 'uploads/images/flyer_tests/listening/test3/p1.png', 1, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Sophia', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.2 (Oliver)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(6,15)', 'Oliver: the boy wearing a helmet, riding a bike', 'uploads/images/flyer_tests/listening/test3/p1.png', 2, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Oliver', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.3 (Emma)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(11,3)', 'Emma: the girl by the fire, holding a piece of wood', 'uploads/images/flyer_tests/listening/test3/p1.png', 3, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Emma', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.4 (Robert)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(12,14)', 'Robert: the boy exploring a cave with a torch', 'uploads/images/flyer_tests/listening/test3/p1.png', 4, NULL, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Robert', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.5 (Katy)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(3,8)', 'Katy: the girl with no shoes, playing a game on her tablet', 'uploads/images/flyer_tests/listening/test3/p1.png', 5, NULL, 'L', v_l_part1_id)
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
                'HOLLY''S HOMEWORK
        School subject: history
        Name of teacher: Mr (0).........................
        Read about person who invented: the (1).........................
        Number of questions: (2).........................
        Must give homework to teacher on: (3).........................
        What to take to school: some (4).........................',
                'WOMAN: Have you got a lot of homework to do this evening, Holly?
        GIRL: No, Mom. I''ve only got to do one piece of work.
        WOMAN: For which subject?
        GIRL: It''s for history.
        WOMAN: Your history teacher is new, isn''t he? What''s his name?
        GIRL: He''s called Mr Badger. You spell that B-A-D-G-E-R. He''s a good teacher. He makes everything really interesting. Everyone likes him.
        WOMAN: That''s good. What is your homework about?
        GIRL: It''s about people who invented things. I''ve got to read about the man who invented the...
        WOMAN: bicycle? I remember having to write about that!
        GIRL: No. The telephone, Mom! A man did that in 1876, I think!
        WOMAN: Wow! Do you have to answer lots of questions about him?
        GIRL: Yes.
        WOMAN: How many? More than twelve?
        GIRL: Yes! Twenty-four!
        WOMAN: And do you have to give this homework to your teacher on Friday?
        GIRL: No, sooner than that. On Wednesday. So I really want to start it tonight.
        WOMAN: Good idea! Will you need to go online?
        GIRL: I''m not sure yet. But can I borrow your laptop to do that?
        WOMAN: Of course.
        GIRL: We''re going to make a model of a phone in class. That''ll be fun.
        WOMAN: Do you need to take anything to school to help you make it?
        GIRL: Yes, some glue.
        WOMAN: No problem. I''ll get some for you.
        GIRL: Thanks. Now, Mom, I really must do my homework! Please stop talking!
        WOMAN: OK. Sorry!',
                'uploads/images/flyer_tests/listening/test3/p2.png',
                'uploads/audios/flyer_tests/test3/p2.MP3',
                v_section_listening_id)
        RETURNING id INTO v_l_part2_id;

-- Câu hỏi P2 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Name of teacher: Mr (0)', 'Example', NULL, 0, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Badger', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Read about person who invented: the (1)', NULL, NULL, 1, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'telephone', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Number of questions: (2)', NULL, NULL, 2, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, '24 / twenty-four', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Must give homework to teacher on: (3)', NULL, NULL, 3, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Wednesday', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('What to take to school: some (4)', NULL, NULL, 4, NULL, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'glue', v_l_part2_id, TRUE, 'L', q_id);

/*
--------------------------------------------------------------------
3.3. Listening Part 3: Nối (Matching)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES (3,
                'uploads/audios/flyer_tests/test3/p3.MP3','WOMAN: My room is really untidy. Let''s put all these things away, William.
BOY: OK. What an unusual comb, Aunt Sarah! Where did you get it from?
WOMAN: The Museum of Art. I bought it last week. I like it very much but I haven''t used it yet. I think I''ll keep it in my handbag.
BOY: All right.
WOMAN: This is one of my favourite bracelets but I don''t often wear it.
BOY: It''s broken. Can you fix it?
WOMAN: No, but I know someone who can. I got it a long time ago when I was going on holiday.
BOY: So did you buy it at the airport?
WOMAN: Yes, that''s right.
WOMAN: And I need to put this soap in the bathroom.
BOY: Did you get that from the new chemist?
WOMAN: It didn''t come from there. I got it from the hotel where I stayed last week.
BOY: When you had your important meeting in the city?
WOMAN: Yes. I was there for two days.
BOY: What about this belt? Is it yours? It looks like a man''s.
WOMAN: It is mine, actually. I''ll take it upstairs in a minute. I found that in the little shop in the castle.
BOY: The one we visited together last summer?
WOMAN: Yes.
BOY: That was such a cool place!
WOMAN: Now, what shall I do with these scissors? I know. I''ll put them here.
BOY: Have you had those for a long time?
WOMAN: Yes. I can''t remember when I bought them but I remember where I bought them!
BOY: Let me guess... From the factory you go to sometimes?
WOMAN: You''re good at guessing... but no. From the chemist''s.
WOMAN: Last thing - this letter.
BOY: It looks important, but you haven''t opened it yet.
WOMAN: I know. I''ll read it later. It''s from the restaurant. We''re going to have a party there.
BOY: Wow! Do you mean in the one in the new building next to the motorway?
WOMAN: No, the new one in town.
BOY: Excellent!',NULL,
                v_section_listening_id)
        RETURNING id INTO v_l_part3_id;

-- Câu hỏi P3 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('comb', 'Example', 'uploads/images/flyer_tests/listening/test3/p31.png', 0, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test3/p3H.png', 'H', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.1 (bracelet -> A)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('bracelet', NULL, 'uploads/images/flyer_tests/listening/test3/p32.png', 1, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, part_id, is_correct, content, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test3/p3A.png', v_l_part3_id, TRUE,'A',  'L', q_id);

-- Câu hỏi P3.2 (soap -> G)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('soap', NULL, 'uploads/images/flyer_tests/listening/test3/p33.png', 2, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test3/p3G.png', 'G', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.3 (belt -> B)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('belt', NULL, 'uploads/images/flyer_tests/listening/test3/p34.png', 3, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test3/p3B.png', 'B', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.4 (scissors -> F)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('scissors', NULL, 'uploads/images/flyer_tests/listening/test3/p35.png', 4, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test3/p3F.png', 'F', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.5 (letter -> D)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('letter', NULL, 'uploads/images/flyer_tests/listening/test3/p36.png', 5, NULL, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test3/p3D.png', 'D', v_l_part3_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors) cho Part 3 (C, E)
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test3/p3C.png', 'C', v_l_part3_id, FALSE, 'L', NULL),
            ('uploads/images/flyer_tests/listening/test3/p3E.png', 'E', v_l_part3_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.4. Listening Part 4: Trắc nghiệm A/B/C
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, audio_url, transcript, image_url, section_id)
        VALUES ('4',
                'Listen and tick (✓) the box.',
                'uploads/audios/flyer_tests/test3/p4.MP3','WOMAN: David''s going to have a busy weekend. He''s got to play in a sports match.
MAN: What is it this time? Soccer?
WOMAN: Volleyball. That''s his favourite sport now and he''s good at it!
MAN: So he enjoys that more than ice hockey, too?
WOMAN: Yes!
MAN: Where will the match be? At the sports centre?
WOMAN: That''s right... He isn''t happy about that. He wanted to play at the stadium!
MAN: Well perhaps he will in the future. He might be famous then.
WOMAN: Well, we should go and watch. It isn''t very far from his school.
MAN: Is the team going to travel to the match on the school bus?
WOMAN: No. I told the teacher that we can give David and two of his friends a lift.
MAN: Fine. That''s easier than going by train.
WOMAN: All right.
MAN: What time should we arrive?
WOMAN: We should get there before half past two. The game will start then.
MAN: So... two o''clock?
WOMAN: Yes, or two fifteen. He''ll only need five minutes to change into his sports clothes.
MAN: OK. Well I hope there won''t be too much traffic on the roads.
MAN: So who asked David to play? Was it his sports teacher?
WOMAN: Mrs Green? No. It was Harry''s father, actually.
MAN: Oh. Is Harry one of the boys in the team?
WOMAN: That''s right.
MAN: Where is David now? I''d like to talk to him. Is he worried about the game?
WOMAN: No, he isn''t. He was feeling really tired, but he isn''t now. He''s repairing his skateboard outside.
MAN: Oh, yes! Why does he look so angry?
WOMAN: I think he needs another new wheel and he hasn''t got any money.
MAN: No problem. I''ll take him to the sports shop after lunch and get him one.
WOMAN: Great!',NULL,
                v_section_listening_id)
        RETURNING id INTO v_l_part4_id;

-- Câu hỏi P4 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Which sport is David going to play?', 'A. Volleyball | B. Ice hockey | C. Football', NULL, 0, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test3/p4EA.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test3/p4EB.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test3/p4EC.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.1 (Answer C)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Where will the match be?', 'A. School gates | B. Stadium | C. Sports centre', NULL, 1, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test3/p41A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test3/p41B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test3/p41C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

-- Câu hỏi P4.2 (Answer B)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('How will David get to the match?', 'A. Train | B. Car | C. School bus', NULL, 2, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test3/p42A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test3/p42B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test3/p42C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.3 (Answer B -> 2:30)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('What time will the match begin?', 'A. 1:00 | B. 2:30 | C. 2:15', NULL, 3, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test3/p43A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test3/p43B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test3/p43C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.4 (Answer A)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Who asked David to play in the match?', 'A. Man in suit | B. Boy in sports kit (Harry) | C. Female sports teacher (Mrs Green)', NULL, 4, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test3/p44A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test3/p44B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test3/p44C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.5 (Answer B)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('How is David feeling now?', 'A. Tired / sleepy | B. Angry | C. Worried', NULL, 5, NULL, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test3/p45A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test3/p45B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test3/p45C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

/*
--------------------------------------------------------------------
3.5. Listening Part 5: Tô màu và Viết
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES ('5',
                'uploads/audios/flyer_tests/test3/p5.MP3','GIRL: This boy has quite a lot of fun in this room, I think! Can I colour this picture?
MAN: Well, you can colour some parts of it. Can you see the cushion? The one on the floor?
GIRL: Sure!
MAN: Excellent! Make that yellow, please.
GIRL: OK! There!
MAN: Let''s colour one of the boy''s gloves next.
GIRL: All right! Do you mean the one on the seat?
MAN: That''s right. How about colouring that orange?
GIRL: Cool! I love that colour.
MAN: Good. So do I!
GIRL: Can I colour something else in the room now?
MAN: Yes, you can. Colour the butterfly.
GIRL: The one that the boy''s looking at?
MAN: All right. What colour shall I use? Green, I think.
GIRL: Could I colour it red instead? I think that will look better.
MAN: If you want. OK!
MAN: I''d like you to write something in the picture, too.
GIRL: OK. Where?
MAN: On the largest drum in the middle of the room. Write FRANK.
GIRL: Is that the boy''s name, then?
MAN: Yes, it is!
GIRL: Can I do some more writing please? I really enjoy that.
MAN: Fine. Let''s put a word on the piece of paper that''s on the wall above the boy''s bed, then.
GIRL: OK. I''ve got an idea. Can I write SLEEP?
MAN: (laughs) Yes!
MAN: Perhaps you should colour that flag, too.
GIRL: Do you mean the one that''s by the brush and the TV?
MAN: Not that one. The other one. Can you see it? It''s on the computer screen.
GIRL: No problem!
MAN: Let''s use purple for that... Brilliant! This picture looks a lot better now!
GIRL: Hooray!
MAN: (laughs)','uploads/images/flyer_tests/listening/test3/p5.png',
                v_section_listening_id)
        RETURNING id INTO v_l_part5_id;

-- Câu hỏi P5.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(4,8)', 'Colour the cushion on the floor yellow', 0, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'yellow', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.1 (Colour glove orange)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(9,12)', 'Colour the glove on the seat orange', 1, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'orange', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.2 (Colour butterfly red)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(14,17)', 'Colour the butterfly the boy''s looking at red', 2, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'red', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.3 (Write 'FRANK' on drum)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(8,7)', 'Write FRANK on the largest drum on the floor', 3, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'FRANK', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.4 (Write 'SLEEP' on poster)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(2,18)', 'Write SLEEP on the poster above the bed', 4, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'SLEEP', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.5 (Colour flag purple)
        INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
        VALUES ('(12,14)', 'Colour the flag on the laptop screen purple', 5, NULL, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'purple', v_l_part5_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors) cho Part 5
        INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type)
        VALUES
            (NULL, 'green', v_l_part5_id, FALSE, 'L'),
            (NULL, 'BOY', v_l_part5_id, FALSE, 'L'),
            (NULL, 'blue', v_l_part5_id, FALSE, 'L');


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
        VALUES ('This place is dark and cold. Bats often live here.', 'Example',NULL, 0, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a cave', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('People use milk to make this white food. Many people like to eat it for breakfast with honey.', NULL, 1, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'yoghurt', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('This person can fly a rocket into space.', NULL, 2, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'an astronaut', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Camels often live in this hot dry place, where there is only a little water.', NULL, 3, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a desert', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Farmers close this when they want to keep their animals inside the fields.', NULL, 4, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a gate', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('This person is good at drawing and might have paintings in a museum.', NULL, 5, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'an artist', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.6
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('People usually use metal to make this. We hold it in our hand to eat our food.', NULL, 6, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a fork', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.7
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('If you have problems with your car, you take it to this person.', NULL, 7, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a mechanic', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.8
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('This person can work in a restaurant or a hotel. They bring food to people.', NULL, 8, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a waiter', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.9
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('If you want to go over a river you have to walk across this.', NULL, 9, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a bridge', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.10
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('This is sweet and people use it when they make chocolate and cakes.', NULL, 10, NULL, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'sugar', v_rw_part1_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors) cho Part 1
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'a planet', v_rw_part1_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.2. R&W Part 2: Hội thoại (Dialogue Match)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (2,'uploads/images/flyer_tests/rw/test3/p2.png' ,'Michael is talking to Emma. What does Emma say? Read the conversation and choose the best answer. Write a letter (A-H) for each answer.', NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part2_id;

-- Câu hỏi P2 (Example)
        INSERT INTO flyer_questions (question_text,explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('Michael: Did you do anything special for your birthday, Emma? Emma:','Example', NULL, 0, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'D. My grandparents took me to my favourite pizza restaurant, actually.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.1 (Answer G)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Michael: Cool! Pizza''s my favourite food! Emma:', NULL, 1, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'G. It''s mine, too. I prefer it to everything else.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.2 (Answer A)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Michael: What do you like on top of your pizza? Emma:', NULL, 2, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'A. Nothing much. Usually just some tomato and olives.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.3 (Answer E)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Michael: I like different things on my pizza, like pineapple! Emma:', NULL, 3, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'E. Really? That''s strange! I hate fruit on my pizza.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.4 (Answer B)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Michael: So, do you often have pizza? Emma:', NULL, 4, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'B. No. Only once a month because my little brother hates it.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.5 (Answer F)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Michael: Mum says we can make pizza tomorrow. Come to our house after school if you''re not busy. Emma:', NULL, 5, NULL, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'F. That would be brilliant, but I''ll have to speak to my mum first.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors) cho Part 2
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'C. I''m sorry, I can''t. We''re having dinner at the moment.', v_rw_part2_id, FALSE, 'RW', NULL),
            (NULL, 'H. Yes, we did. We found out about it yesterday.', v_rw_part2_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.3. R&W Part 3: Điền từ vào truyện ngắn (Story Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (3,'uploads/images/flyer_tests/rw/test3/p3.png' ,'Holly was (0) because she was going with her family to visit her grandparents'' house at the beach. ''Can we go swimming before lunch?'' asked Holly. ''Good idea!'' said Dad. But there was a lot of (1) on the motorway. ''Now we won''t have time to go swimming,'' said Holly. After two hours, Holly said, ''I''m really hungry now. Can we stop to have lunch (2) ?'' ''No, we''re already very (3) for lunch at Grandma''s!'' said Mum. Holly said, ''This is the (4) journey ever!'' But when they were on Grandma and Grandpa''s road, Dad drove past their house. ''Why didn''t you stop?!'' asked Holly. ''I''m very hungry.'' ''I''m going to the beach. I need a swim,'' answered Dad. ''But there aren''t any cafés there,'' said Holly. ''There are now,'' said Dad. ''Your Grandma''s just opened a new café there! We didn''t tell you because we wanted it to be a (5) !'' ''That''s amazing!'' said Holly. ''Grandma''s the best cook in the world!''', NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part3_id;

-- Câu hỏi P3 (Example 0: excited)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('0', NULL, 0, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'excited', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.1 (traffic)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('1', NULL, 1, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'traffic', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.2 (somewhere)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('2', NULL, 2, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'somewhere', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.3 (late)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('3', NULL, 3, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'late', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.4 (worst)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('4', NULL, 4, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'worst', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.5 (surprise)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('5', NULL, 5, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'surprise', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.6 (Choose best name)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('6 Now choose the best name for the story. Tick one box.', NULL, 6, NULL, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Grandma''s new house', v_rw_part3_id, FALSE, 'RW', q_id);
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Holly''s long journey', v_rw_part3_id, TRUE, 'RW', q_id);
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Dad''s fast car', v_rw_part3_id, FALSE, 'RW', q_id);

-- Đáp án nhiễu (distractors) cho Part 3
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'bored', v_rw_part3_id, FALSE, 'RW', NULL),
            (NULL, 'deepest', v_rw_part3_id, FALSE, 'RW', NULL),
            (NULL, 'ago', v_rw_part3_id, FALSE, 'RW', NULL),
            (NULL, 'explored', v_rw_part3_id, FALSE, 'RW', NULL);


/*
--------------------------------------------------------------------
4.4. R&W Part 4: Trắc nghiệm điền từ (MCQ Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (4, 'uploads/images/flyer_tests/rw/test3/p4.png',
                'Tortoises
        Tortoises are animals that have four legs and a hard shell (0) their backs. There isn''t only one kind of tortoise and (1) tortoise''s shell is a different shape. They have short legs and toes, and they do not have (2) teeth. They pull their heads and necks inside their shells when they (3) afraid of something. Tortoises eat plants, but there are some tortoises (4) eat snails and birds. Tortoises like to sleep for (5) of the day. Some tortoises live (6) they are very old. A few live (7) than 100 years! And on some islands, there are very large tortoises. (8) tortoises have lots of food to eat, (9) the animals grow big. (10) the weather gets cold, tortoises go to sleep for months.',
                NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part4_id;

-- Câu hỏi P4 (Example 0: on)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
        VALUES ('(0)', 'Example',NULL, 0, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'on', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'up', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'out', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(1)', NULL, 1, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'each', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'another', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'both', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(2)', NULL, 2, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'every', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'any', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'no', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(3)', NULL, 3, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'feel', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'feels', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'felt', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(4)', NULL, 4, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'which', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'what', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'where', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(5)', NULL, 5, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'many', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'such', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'most', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.6
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(6)', NULL, 6, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'during', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'until', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'through', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.7
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(7)', NULL, 7, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'long', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'longer', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'longest', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.8
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(8)', NULL, 8, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'These', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'Them', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'This', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.9
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(9)', NULL, 9, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'because', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'so', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'or', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.10
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(10)', NULL, 10, NULL, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            (NULL, 'Soon', v_rw_part4_id, FALSE, 'RW', q_id),
            (NULL, 'When', v_rw_part4_id, TRUE, 'RW', q_id),
            (NULL, 'Perhaps', v_rw_part4_id, FALSE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.5. R&W Part 5: Đọc hiểu & điền từ (Reading Comprehension)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (5, 'uploads/images/flyer_tests/rw/test3/p5.png',
                'The castle
        Last weekend, Richard and his parents decided to visit a famous castle. They wanted to spend the day there, so Richard''s dad prepared a picnic and Richard''s mum put some umbrellas, a camera and all the other things they needed in their rucksacks. Then they went to the station to catch the train.
        The castle was enormous. ''I think this castle''s very popular,'' said Richard. ''How do you know?'' asked Mum. ''Well, there are so many cars here,'' answered Richard. Dad bought three tickets. A woman was waiting at the entrance to take them on a tour of the castle.
        ''There has been a castle here for more than six centuries,'' the woman told them. They learned about the famous people who once lived in the castle and about the secret room there. Richard was really interested in that. ''Has anyone ever found the room?'' asked Richard. ''Not yet,'' laughed the woman.
        After that, they went outside to sit on the grass and have their picnic. But then it started to rain. ''Oh no!'' said Mum. ''It''s OK, Mum. We can eat later. Let''s go into the castle again and find the secret room. Come on - it''ll be exciting!'' said Richard. ''OK,'' laughed Mum. ''We can eat our picnic in the secret room!'''
                   , NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part5_id;

-- Câu hỏi P5 (Examples)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Richard went to visit a castle with his parents last weekend.', NULL, 0, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'Example 1', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Richard and his parents carried all their things in their (1).........................', NULL, 1, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'rucksacks', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('The family travelled by (2)......................... to the castle.', NULL, 2, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'train', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('When Richard saw lots of cars in the car park, he knew the castle was (3).........................', NULL, 3, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, '(very) popular', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('They went (4)......................... of the castle and visited many of the old rooms.', NULL, 4, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'on a tour', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('A (5)......................... gave them some interesting information about the history of the castle.', NULL, 5, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'woman', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.6
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('While they were sitting on the (6)......................... outside, it began to rain.', NULL, 6, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'grass', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.7
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('Richard wanted to go into the castle again to look for the (7).........................', NULL, 7, NULL, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'secret room', v_rw_part5_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.6. R&W Part 6: Điền từ (Open Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
        VALUES (6,  'uploads/images/flyer_tests/rw/test3/p6.png',
                'Saturday 10th March
        Today I went to the shopping centre with (0) my parents. I wanted to use the money that Grandpa gave (1) to buy some new clothes for my school trip. I needed a new (2) of trainers and some T-shirts. We went into lots of shops and I spent all the money (3) some expensive trainers. In the evening, I took the dog for a (4) in the park. (5) that, we went home again and I watched a film on TV.'
                   ,NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part6_id;

-- Câu hỏi P6 (Example 0: my)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(0)', NULL, 0, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'my', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.1 (me / us)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(1)', NULL, 1, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'me / us', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.2 (pair)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(2)', NULL, 2, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'pair', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.3 (on)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(3)', NULL, 3, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'on', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.4 (walk)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(4)', NULL, 4, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'walk', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.5 (After)
        INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
        VALUES ('(5)', NULL, 5, NULL, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES (NULL, 'After', v_rw_part6_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.7. R&W Part 7: Viết truyện (Creative Writing)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, topic_id, section_id)
        VALUES ('7', '[
  "uploads/images/flyer_tests/rw/test3/p71.png",
  "uploads/images/flyer_tests/rw/test3/p72.png",
  "uploads/images/flyer_tests/rw/test3/p73.png"
]', NULL, v_section_rw_id)
        RETURNING id INTO v_rw_part7_id;

-- Câu trả lời mẫu (Sample Answer)
        INSERT INTO flyer_part_answers ( content, part_id, is_correct, type)
        VALUES
            ( 'Harry and Jane were playing with their cat in the garden when it ran up a tree. ''Please come down,'' shouted Harry, but the cat stayed in the tree. ''I have an idea,'' said Jane. ''Let''s ask those fire fighters to help us.'' They ran to the gate and waved at the fire fighters. ''Can you help us save our cat please?'' asked Harry. One fire fighter climbed the tree and saved the cat. The children were smiling.', v_rw_part7_id, TRUE, 'RW');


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
        VALUES ('1', NULL, 'Examiner: "Hello. My name is [examiner name]. What''s your name?"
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
        VALUES ('2', NULL, 'Look at these pictures. They look the same, but some things are different. For example, in my picture, the weather is sunny, but in your picture, it''s cloudy. I''m going to say something about my picture. You tell me how your picture is different."', '[
  "uploads/images/flyer_tests/speaking/test3/p21.png",
  "uploads/images/flyer_tests/speaking/test3/p22.png"
]', v_section_speaking_id)
        RETURNING id INTO v_sp_part2_id;

-- Câu hỏi S2.1 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, there is a pineapple on the rock in the water.', 1, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, there are some bananas on the rock.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.2 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, the boy has a torch (flashlight) in the pocket of his blue backpack.', 2, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the boy has a water bottle in his backpack.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.3 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, the spider is on a web lower down the tree.', 3, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the spider is on a web higher up the tree.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.4 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, the pink tent is open and you can see a yellow part.', 4, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the pink tent is closed.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.5 (prompt)
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('In my picture, the sky is yellow.', 5, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the sky is blue.', v_sp_part2_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.3. Speaking Part 3: Hỏi & Đáp thông tin
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES (3, NULL, '"Now let''s talk about Harry''s new book. Harry has got a new book. I don''t know anything about Harry''s new book, but you do. So I''m going to ask you some questions."', 'uploads/images/flyer_tests/speaking/test3/p3.png', v_section_speaking_id)
        RETURNING id INTO v_sp_part3_id;

-- Câu hỏi S3.1
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('What is the name of Harry''s new book?', 1, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s called ''The Snowman''.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.2
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('Where did he buy it?', 2, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('He bought it at a bookshop.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.3
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('When did he buy it?', 3, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('He bought it yesterday.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.4
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('How many pages are there in the book?', 4, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('There are 145 pages.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.5
        INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
        VALUES ('Is the book funny or sad?', 5, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It is a sad book.', v_sp_part3_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.4. Speaking Part 4: Kể chuyện theo tranh
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, image_url, transcript, section_id)
        VALUES (4, '[
  "uploads/images/flyer_tests/speaking/test3/p41.png",
  "uploads/images/flyer_tests/speaking/test3/p42.png",
  "uploads/images/flyer_tests/speaking/test3/p43.png",
  "uploads/images/flyer_tests/speaking/test3/p44.png",
  "uploads/images/flyer_tests/speaking/test3/p45.png"
]', '"These pictures tell a story. It''s called ''Mum and the fruit salad''. Just look at the pictures first. (Pause for a few seconds) Mum and Ben are at the market. They are buying some fruit. Now Mum is carrying the fruit in two bags. But look, there''s a hole in one of the bags. A banana is falling out! Now you tell the story."
', v_section_speaking_id)
        RETURNING id INTO v_sp_part4_id;

-- Câu trả lời mẫu (Sample Answer)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('Candidate (Picture 2): "Mum and Ben are walking home. They don''t know about the hole in the bag. A lot of fruit is falling on the street. A man and two children are walking behind them. They are picking up the fruit."
Candidate (Picture 3): "Now, Mum and Ben are at their house. Mum is looking at her bag. She is surprised because there is no fruit inside. The man and the children are arriving. They are carrying all the fruit."
Candidate (Picture 4): "The man and the children give the fruit to Mum and Ben. Mum is very happy and says thank you to them."
Candidate (Picture 5): "Finally, they are all inside the house. They are sitting at the table in the kitchen. Mum is making a fruit salad, and they are eating it together. Everyone is very happy."', v_sp_part4_id, TRUE, 'S');

/*
--------------------------------------------------------------------
5.5. Speaking Part 5: Hỏi đáp mở rộng
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, section_id)
        VALUES (5, '"Now let''s talk about your weekends."', v_section_speaking_id)
        RETURNING id INTO v_sp_part5_id;

-- Câu hỏi 1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What time do you usually wake up on Saturday?', 1, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('I usually wake up at 8 o''clock.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Who do you play with at the weekend?', 2, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('I play with my friends and my brother.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where do you like going on Sunday?', 3, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('I like going to the park and the cinema.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Tell me what you did last Sunday.', 4, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Last Sunday, I did my homework in the morning. In the afternoon, I went to the sports centre and played football with my friends. Then I had pizza for dinner.', v_sp_part5_id, TRUE, 'S', q_id);

/*
====================================================================
KẾT THÚC KHỐI LỆNH
====================================================================
*/
    END
$$;