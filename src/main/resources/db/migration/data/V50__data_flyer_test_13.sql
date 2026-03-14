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
        1. TẠO BÀI TEST CHÍNH (TEST 13)
        ====================================================================
        */
        INSERT INTO tests (name, attempt_count, test_label)
        VALUES ('Flyers test 13', 0, 'FLYER')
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
        VALUES ('1', 'uploads/audios/flyer_tests/test13/p1.MP3', 'Hello. This is the Cambridge Flyers Practice Listening Test, Test 2.
Part 1 Listen and look. There is one example.
MAN: Look, Mr Swan! This is a picture that I took when I went for a holiday in the mountains in December.
GIRL: There''s my brother, Richard!
MAN: Which one''s he?
GIRL: The boy who''s got the strange hat on. It looks like a tail. He''s fallen over.
MAN: I see. Was he OK?
GIRL: Oh, yes!
[pause]
Can you see the line? This is an example. Now you listen and draw lines.
[pause]
MAN: Who are the two boys who are making the snowman?
GIRL: I only know one of them - Robert. He''s got an arm for the snowman in his hand.
MAN: Is he someone in your family too?
GIRL: No. I met him there. He stayed at the same hotel.
[pause]
MAN: Is that a lake on the right of the picture?
GIRL: Yes, and there''s my older sister, Katy.
MAN: But isn''t that a boy?
GIRL: Yes, but look. The girl who''s just standing on the ice! That''s my sister. She isn''t moving in this picture.
MAN: Oh, I see now.
[pause]
MAN: And who''s that? The person with the skis?
GIRL: The woman who''s lost her glasses?
MAN: Not her. The man who''s just put his skis in the snow.
GIRL: Oh, you mean Michael! He''s a friend of my dad''s. He came with us.
MAN: Oh.
[pause]
MAN: What a lot of snow!
GIRL: Yes! I had lots of fun there. We all did. Can you see the woman who''s pulling the sledge? That''s my mother. She''s got blonde hair.
MAN: I see. What''s her name?
GIRL: I call her Mum, but her first name''s Betty.
[pause]
MAN: And who''s the person who''s skiing down the mountain the one with the green gloves?
GIRL: That''s Harry. He''s another friend of ours.
MAN: Does he like going very fast?
GIRL: Yes, but he''s not always very careful. He broke his arm last winter!
MAN: Oh dear!', 'uploads/images/flyer_tests/listening/test13/p1.png', v_section_listening_id)
        RETURNING id INTO v_l_part1_id;

-- Câu hỏi P1.1 (Robert)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(10,10)', 'Robert: the boy making the snowman, holding the snowman''s arm.', 'uploads/images/flyer_tests/listening/test13/p1.png', 1, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Robert', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.2 (Katy)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(15,15)', 'Katy: the girl standing on the ice.', 'uploads/images/flyer_tests/listening/test13/p1.png', 2, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Katy', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.3 (Michael)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(20,20)', 'Michael: the man planting skis in the snow.', 'uploads/images/flyer_tests/listening/test13/p1.png', 3, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Michael', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.4 (Betty)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(25,25)', 'Betty: the blonde woman pulling the sledge.', 'uploads/images/flyer_tests/listening/test13/p1.png', 4, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Betty', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.5 (Harry)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('(30,30)', 'Harry: the man skiing downhill, wearing green gloves.', 'uploads/images/flyer_tests/listening/test13/p1.png', 5, 'L', v_l_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Harry', v_l_part1_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Richard', v_l_part1_id, FALSE, 'L', NULL),
               ('Vicky', v_l_part1_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.2. Listening Part 2: Điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, transcript, image_url, audio_url, section_id)
        VALUES ('2',
                'Visit to the museum
        Will go by: train
        Leave school at: (1) .........................
        Name of museum: (2) .........................
        Will see: (3) .........................
        Must take: (4) .........................
        Must wear: (5) .........................',
                'WOMAN: Good morning, children! We''re going to visit a museum next week. Do you remember? You need to tell your parents about it, so listen carefully.
BOY: Are we going to go there on the train, Miss Fish?
WOMAN: Yes. That''s right, David. We''ll all walk to the station from the school together that morning.
BOY: Great! It''s going to be an exciting day!
[pause]
WOMAN: We have to leave here at eight o''clock.
BOY: Sorry!
WOMAN: I know it''s early, but we''ll have more time at the museum if we leave then.
[pause]
BOY: Does it take a long time to get there?
WOMAN: Yes. But the museum is very good. You''ll see.
BOY: What''s the name of the museum, Miss Fish?
WOMAN: It''s called the Harding Museum. Write that down, please.
BOY: Is that H-A-R-D-I-N-G?
WOMAN: Yes, that''s the right way to spell it.
[pause]
BOY: And what will we see there? Will it be paintings like last time?
WOMAN: No, we''re going to learn about insects at the museum. We''re going to look at some, draw some and find out a lot of things about them.
BOY: It will be very interesting for you.
[pause]
BOY: Wow! It sounds excellent! Can we buy our lunch there too?
WOMAN: No. There''s no café there. So this is important. You must all bring a snack with you to eat at midday. Don''t forget!
[pause]
BOY: OK. And what must we wear that day? Can we wear jeans?
WOMAN: No, you''re not in school that day, but you must still wear your uniform.
BOY: Oh ...
WOMAN: You''re going to have a very good day there, David. Don''t forget to tell your parents all about it, children. Now open your math books, please. We''ve got lots of work to do this morning.',
                'uploads/images/flyer_tests/listening/test13/p2.png',
                'uploads/audios/flyer_tests/test13/p2.MP3',
                v_section_listening_id)
        RETURNING id INTO v_l_part2_id;

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Leave school at: (1)', 1, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('8/eight (o''clock/am) // (0)8.00 (am)', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Name of museum: (2)', 2, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(the) Harding', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Will see: (3)', 3, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('insects', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Must take: (4)', 4, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(a) snack/lunch // (some) food // snacks', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Must wear: (5)', 5, 'L', v_l_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(the) (school) uniform(s)/(the) school clothes', v_l_part2_id, TRUE, 'L', q_id);

/*
--------------------------------------------------------------------
3.3. Listening Part 3: Nối (Matching)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES (3, 'uploads/audios/flyer_tests/test13/p3.MP3','MAN: Emma, look at this box! It''s full of things. You don''t need all these!
GIRL: I do, Dad! They''re all important! Look, here''s a ticket. I found it on a bus about a year ago. It''s interesting because it''s a different colour and it''s from a different town.
[pause]
MAN: But why do you want these things?
GIRL: I don''t know. I just do! Look, this is good too. It''s a butterfly. Mum saw it on a strange plant in a forest and took a picture of it 30 years ago on holiday. I found it in her old suitcase.
[pause]
MAN: And what''s this?
GIRL: Oh, that? It''s an old leaf. It''s a great colour, isn''t it? Grandma gave me that last summer. It was in a picture on her wall in the flat. She didn''t like it, but I did, so she took it out and gave it to me.
[pause]
GIRL: And this stamp is one of my favourite things! It''s a hundred years old, Grandpa said. Look, it''s red and it''s got a queen''s face on it. Grandpa and I found it inside the pages of a book. He gave it to me. He said I must be very careful with it.
MAN: Let me look at it ... oh, yes! It is old.
[pause]
MAN: And whose is that?
GIRL: This little silver pen? Don''t you remember? When we put Uncle Tom''s tent up in the garden, we found it inside. You telephoned him about it. He said I can have it. It doesn''t write, but I like it.
[pause]
MAN: And this?
GIRL: That''s an old video. It''s about finding a toy bear in a cupboard.
MAN: But we don''t play them now, do we? We only have DVDs.
GIRL: But in the future, someone will be very interested in this. It was on that high old shelf in the basement. I''m going to look after it. Then my children can take it to their history lessons!', NULL, v_section_listening_id)
        RETURNING id INTO v_l_part3_id;

-- Câu hỏi P3 (Example)
        INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, type, part_id)
        VALUES ('ticket', 'Example', 'uploads/images/flyer_tests/listening/test13/p3E.png', 0, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test13/p3B.png', 'B', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.1
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('pen', 'uploads/images/flyer_tests/listening/test13/p31.png', 1, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test13/p3C.png', 'C', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.2
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('leaf', 'uploads/images/flyer_tests/listening/test13/p32.png', 2, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test13/p3F.png', 'F', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.3
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('stamp', 'uploads/images/flyer_tests/listening/test13/p33.png', 3, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test13/p3H.png', 'H', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.4
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('video', 'uploads/images/flyer_tests/listening/test13/p34.png', 4, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test13/p3D.png', 'D', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.5
        INSERT INTO flyer_questions (question_text, image_url, question_number, type, part_id)
        VALUES ('butterfly', 'uploads/images/flyer_tests/listening/test13/p35.png', 5, 'L', v_l_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES ('uploads/images/flyer_tests/listening/test13/p3G.png', 'G', v_l_part3_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors) cho Part 3
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test13/p3A.png', 'A', v_l_part3_id, FALSE, 'L', NULL),
            ('uploads/images/flyer_tests/listening/test13/p3E.png', 'E', v_l_part3_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.4. Listening Part 4: Trắc nghiệm A/B/C
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, content, audio_url, transcript, image_url, section_id)
        VALUES ('4',
                'Listen and tick (✓) the box.',
                'uploads/audios/flyer_tests/test13/p4.MP3','WOMAN: Jack! Are you using the computer again? Are you playing games?
BOY: I am using the computer, Mum, but I''m reading some emails from my friends.
WOMAN: Well, be quick because I want to find a map of London. Jack?
BOY: Yes, Mum!
[pause]
BOY: Can I go to London with you?
WOMAN: Yes, of course.
BOY: Why do you want to go there to see your friends again?
WOMAN: No, I want to go to the theatre with Dad on his birthday! It''s a secret. You mustn''t tell him.
BOY: Great! Can we go to a restaurant there too?
WOMAN: We won''t have enough money for that, Jack.
[pause]
WOMAN: Have you bought Dad a present yet?
BOY: No, but I need to use the computer for that too.
WOMAN: Shall we buy him a nice book?
BOY: He''s got a lot of books already. Let''s get him a DVD. You can buy those on the computer.
WOMAN: Good idea or some golf balls?
BOY: No, Mum. He likes watching films more than playing golf.
WOMAN: OK!
[pause]
BOY: I need to find out about something on the computer too, later. It''s for my homework.
WOMAN: About the artist? The one that your teacher told you about?
BOY: No. We did that last week. I need to know more about an important photographer. We looked at some of his pictures yesterday in art at school.
WOMAN: OK. I''ll help you with that. And I want to find out about that famous singer. The one I heard on the radio yesterday. Perhaps you can buy one of his CDs too!
BOY: Perhaps.
[pause]
BOY: You know my best friend at school? The one who''s very good on the computer?
WOMAN: Yes.
BOY: Can he write very fast when he uses one?
WOMAN: No, but he can draw really well on it. He''s excellent at that. I want to learn too.
BOY: Well, he can give you lessons, then! My friend at work writes music on hers. She''s very good at that.
[pause]
BOY: I''ve only got three emails now. Oh, Mum! The computer''s stopped working.
WOMAN: What''s the matter with it? Has it got lots of lines on it or spots again?
BOY: No, it''s all black. What shall I do?
WOMAN: Wait a minute. I''ll come and look at it. Oh, computers! Sometimes I love them and sometimes I hate them!',NULL,
                v_section_listening_id)
        RETURNING id INTO v_l_part4_id;

-- Câu hỏi P4.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('What is Jack looking at on the computer now?', 'Example', 0, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test13/p4EA.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test13/p4EB.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test13/p4EC.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Why does the family want to go to London?', 1, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test13/p41A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test13/p41B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test13/p41C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What will Jack and his mother buy?', 2, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test13/p42A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test13/p42B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test13/p42C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What must Jack find out about on the computer?', 3, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test13/p43A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test13/p43B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test13/p43C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

-- Câu hỏi P4.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What can Jack''s best friend do well on his computer?', 4, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test13/p44A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test13/p44B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test13/p44C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s wrong with the computer now?', 5, 'L', v_l_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
        VALUES
            ('uploads/images/flyer_tests/listening/test13/p45A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test13/p45B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
            ('uploads/images/flyer_tests/listening/test13/p45C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

/*
--------------------------------------------------------------------
3.5. Listening Part 5: Tô màu và Viết
--------------------------------------------------------------------
*/
        INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
        VALUES ('5', 'uploads/audios/flyer_tests/test13/p5.MP3','MAN: Shall we colour some of this picture now?
GIRL: Yes. It''s funny! Some astronauts are on the moon!
MAN: That''s right! Can you see the astronaut who''s cooking something on the fire?
GIRL: Yes. Can I colour his space trousers?
MAN: Yes, OK. Colour them orange.
[pause]
GIRL: What else can I colour? One of the flags?
MAN: Yes! Good idea! Colour the one which is next to the man with the camera.
GIRL: OK. And can I choose the colour this time?
MAN: Yes, all right!
GIRL: I''ll use green, then.
MAN: OK.
[pause]
GIRL: There are some planets in the sky.
MAN: Yes, there are. Colour the one next to the star. No, sorry, colour the one that''s got a kind of ring.
GIRL: Which colour must I use?
MAN: Let''s colour it yellow. Do you agree?
GIRL: Yes! That''s my favourite colour.
[pause]
GIRL: And can I draw something on this picture too?
MAN: Yes. Draw a plate on the ground between the two rocks. Can you do that?
GIRL: Yes. I''ll draw a small, round one. Shall I colour it too?
MAN: Yes, please. Make it blue.
GIRL: All right. I''ll do that now.
MAN: Good.
[pause]
MAN: Would you like to write something in this picture too?
GIRL: Oh, yes. I like writing. What can I write?
MAN: The rocket hasn''t got a name. We must give it one.
GIRL: OK. What name shall we write on it?
MAN: Write ''Wings'' on it. That''s a great name for a rocket. Write it in the stripe.
GIRL: All right. I''ll do that now.
[pause]
MAN: We should colour one more thing now. How about the strange bird in the cage?
GIRL: All right. Did it come with the astronauts?
MAN: Yes. It came with them from our world. Make it red.
GIRL: Can I colour it brown? That''s a better colour, I think.
MAN: Yes, that''s fine.
GIRL: I''ve finished now.
MAN: Well done!','uploads/images/flyer_tests/listening/test13/p5.png', v_section_listening_id)
        RETURNING id INTO v_l_part5_id;

-- Câu hỏi P5.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(10,10)', 'Colour the space trousers of the astronaut cooking on the fire - orange.', 0, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('orange', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.1
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(20,20)', 'Colour the flag next to the man with the camera - green.', 1, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('green', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.2
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(30,30)', 'Colour the planet with a ring - yellow.', 2, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('yellow', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(40,40)', 'Draw a plate between the two rocks and colour it - blue.', 3, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('draw a plate / blue', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(50,50)', 'Write ''Wings'' on the stripe of the rocket.', 4, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Wings', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(60,60)', 'Colour the bird in the cage - brown.', 5, 'L', v_l_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('brown', v_l_part5_id, TRUE, 'L', q_id);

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
        VALUES ('People like policemen and firemen usually have to wear these at work. Sometimes boys and girls have to wear them at school.', 'Example', 0, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('uniforms', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You can read about things that happen in the world in these every day. Journalists write for them.', 1, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('newspapers', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('When you want to send a letter, you should put the letter inside this first.', 2, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('an envelope', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('If you are very ill, you sometimes have to stay in this place for a few days and people will look after you there.', 3, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a hospital', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You use these when you need to cut paper, for example.', 4, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('scissors', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You can wear this round the top of your trousers or skirt.', 5, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a belt', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('This is a kind of shop where you can buy many things like soap and medicine, for example.', 6, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a chemist''s', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Some people like wearing these when the weather is too hot for trousers.', 7, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('shorts', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('If your hair is untidy, you can use this to make it tidy again.', 8, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a brush', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Some people put keys or money in these if they are wearing a coat or jeans, for example.', 9, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('pockets', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('You can write about your day, your friends or your family in this. It''s a kind of book.', 10, 'RW', v_rw_part1_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a diary', v_rw_part1_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors)
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('nurses', v_rw_part1_id, FALSE, 'RW', NULL),
               ('flags', v_rw_part1_id, FALSE, 'RW', NULL),
               ('a comic', v_rw_part1_id, FALSE, 'RW', NULL),
               ('postcards', v_rw_part1_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.2. R&W Part 2: Hội thoại
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (2, 'uploads/images/flyer_tests/rw/test13/p2.png', 'Jane is talking to her dad. What does Jane''s dad say? Read the conversation and choose the best answer. Write a letter (A-H) for each answer.', v_section_rw_id)
        RETURNING id INTO v_rw_part2_id;

-- Câu hỏi P2.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('Jane: What can we do today, Dad?', 'Example', 0, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('B. Let''s go up into the hills and fly our kite.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Jane: That''s a good idea, Dad. How can we get there?', 1, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('D. In the car. It''s too far to go by bike.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Jane: Can my friend Alex come too?', 2, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('F. Of course she can, Jane.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Jane: What time will we leave? I have to tell her.', 3, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('E. Half past eleven. I''ve got some work to do first.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Jane: All right. Which kite shall we take?', 4, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('H. I don''t mind. I like both of them. You choose.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Jane: Where is the blue one? I''ll go and get it now.', 5, 'RW', v_rw_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('G. It''s in the basement I think, but I''m not sure.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('A. Two and a half hours ago.', v_rw_part2_id, FALSE, 'RW', NULL),
               ('C. No, the weather will be sunny today.', v_rw_part2_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.3. R&W Part 3: Điền từ vào truyện ngắn
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (3, 'uploads/images/flyer_tests/rw/test13/p3.png', 'I went to my grandma''s house for the day last (0) and after lunch she asked me a strange question. ''What kind of (1) would you like to do, Tony?'' she said. I thought for a minute then answered, ''Well, I''m only seven so I haven''t (2) yet, Grandma, but I''d like to be a pirate I think. Pirates have lots of fun in all my story books!'' Grandma laughed, then found me a scarf and put it round my (3) . After that, she got an old toy parrot and put it on my shoulder. Next, she painted a beard on my face. Then she drew a map for me and I had to find the (4) in her garden. It was a chocolate cake! I love going to my grandma''s house. She''s very (5) . She always thinks of good games to play.', v_section_rw_id)
        RETURNING id INTO v_rw_part3_id;

-- Câu hỏi P3.0
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('0', 0, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Sunday', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('1', 1, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('job', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('2', 2, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('decided', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('3', 3, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('neck', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('4', 4, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('treasure', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('5', 5, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('clever', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.6 (Title)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('6 Now choose the best name for the story. Tick one box.', 6, 'RW', v_rw_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('Fun at Grandma''s', v_rw_part3_id, TRUE, 'RW', q_id),
               ('A day at Tony''s house', v_rw_part3_id, FALSE, 'RW', q_id),
               ('My working holiday', v_rw_part3_id, FALSE, 'RW', q_id);

-- Đáp án nhiễu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('fetched', v_rw_part3_id, FALSE, 'RW', NULL),
               ('awake', v_rw_part3_id, FALSE, 'RW', NULL),
               ('office', v_rw_part3_id, FALSE, 'RW', NULL),
               ('grew', v_rw_part3_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.4. R&W Part 4: Đọc hiểu & điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (4, 'uploads/images/flyer_tests/rw/test13/p4.png',
                'Robert and the cave house
        Last year, Robert went on holiday to a very old village near the mountains. It was famous because, a long time ago, people lived in caves there. When Robert and his parents arrived at their hotel, they found some photos of the cave houses in their room. They looked very interesting and the next morning they got up early to go and visit them. When they went inside the first cave house, Robert was unhappy because it was very dark inside. But after a few minutes, he could see the old rock walls and some funny rock stairs too. It was very interesting. Suddenly, Robert heard something above his head. He looked up and saw three bats. ''Mum! Dad! There are bats in this cave,'' he whispered. ''Well, bats like living in caves too,'' his mother answered. ''It''s OK. They won''t hurt you. Come and look at this.'' Robert''s mother took a big torch out of her rucksack and pointed it at one of the walls. There were some beautiful paintings of the people and the animals that lived there thousands of years ago. ''Wow!'' said Robert. ''Would you like to live in a cave, Mum?'' ''No!'' she laughed. ''I don''t want to live in a cold, dark place like this,'' she said. ''It smells horrible in here too. I like my nice new house. Come on! Let''s go back to the hotel.''',
                v_section_rw_id)
        RETURNING id INTO v_rw_part4_id;

-- Câu hỏi P4.01 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('The village that Robert visited was near ......................... .', 0, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('mountains', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.02 (Example)
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Some people lived in caves there ......................... .', 0, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('a long time ago', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In the hotel room, there were (1)......................... of cave houses.', 1, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(some) photos/pictures/photographs', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Robert and his parents (2)......................... the next morning because they wanted to go and see the caves.', 2, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('got up early', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Robert felt (3)......................... when he first went into the cave.', 3, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('unhappy/sad', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Robert saw and heard some (4)......................... which lived in the cave.', 4, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('bats', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Robert''s mother had a (5)......................... in her rucksack.', 5, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(big) torch/flashlight', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('The paintings were on (6)......................... inside the cave house.', 6, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('((one of) the) (old) (rock) walls // a/the wall', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Robert''s mum prefers living in her (7)......................... .', 7, 'RW', v_rw_part4_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(nice) (new) house // (own) home', v_rw_part4_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.5. R&W Part 5: Trắc nghiệm điền từ
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (5, 'uploads/images/flyer_tests/rw/test13/p5.png',
                'Hippos
        ''Hippo'' (0) a short word for ''hippopotamus''. The word ''hippopotamus'' means ''river horse''. Hippos are (1) ''river horses'' because they live (2) rivers and lakes and eat grass. Hippos never eat meat but they are very strong and brave animals. They aren''t afraid (3) crocodiles or boats. When they (4) angry, they open their mouths to show their big teeth. The eyes and nose (5) very high on a hippo''s head. This means that a hippo can swim with only the top of its head out of the water. It can still see, and take in air through its nose. But hippos also like going under the water. They are very good (6) walking on the bottom of a lake. They close their noses and ears and can stay under the water (7) five minutes! (8) night, hippos leave the water and spend five (9) six hours eating grass. But early the next morning, they (10) to go back into the water before the hot sun comes up in the sky again.',
                v_section_rw_id)
        RETURNING id INTO v_rw_part5_id;

-- Câu hỏi P5.0 (Example)
        INSERT INTO flyer_questions (question_text, explanation, question_number, type, part_id)
        VALUES ('(0)', 'Example', 0, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('is', v_rw_part5_id, TRUE, 'RW', q_id),
               ('does', v_rw_part5_id, FALSE, 'RW', q_id),
               ('has', v_rw_part5_id, FALSE, 'RW', q_id);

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
        VALUES ('in', v_rw_part5_id, TRUE, 'RW', q_id),
               ('to', v_rw_part5_id, FALSE, 'RW', q_id),
               ('out', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(3)', 3, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('from', v_rw_part5_id, FALSE, 'RW', q_id),
               ('by', v_rw_part5_id, FALSE, 'RW', q_id),
               ('of', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(4)', 4, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('gets', v_rw_part5_id, FALSE, 'RW', q_id),
               ('got', v_rw_part5_id, FALSE, 'RW', q_id),
               ('get', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(5)', 5, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('are', v_rw_part5_id, TRUE, 'RW', q_id),
               ('have', v_rw_part5_id, FALSE, 'RW', q_id),
               ('were', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(6)', 6, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('on', v_rw_part5_id, FALSE, 'RW', q_id),
               ('at', v_rw_part5_id, TRUE, 'RW', q_id),
               ('off', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(7)', 7, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('for', v_rw_part5_id, TRUE, 'RW', q_id),
               ('since', v_rw_part5_id, FALSE, 'RW', q_id),
               ('ago', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(8)', 8, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('This', v_rw_part5_id, FALSE, 'RW', q_id),
               ('Every', v_rw_part5_id, TRUE, 'RW', q_id),
               ('Some', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(9)', 9, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('so', v_rw_part5_id, FALSE, 'RW', q_id),
               ('or', v_rw_part5_id, TRUE, 'RW', q_id),
               ('and', v_rw_part5_id, FALSE, 'RW', q_id);

-- Câu hỏi P5.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(10)', 10, 'RW', v_rw_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('have', v_rw_part5_id, TRUE, 'RW', q_id),
               ('must', v_rw_part5_id, FALSE, 'RW', q_id),
               ('should', v_rw_part5_id, FALSE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.6. R&W Part 6: Điền từ (Open Cloze)
--------------------------------------------------------------------
*/
        INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, section_id)
        VALUES (6, 'uploads/images/flyer_tests/rw/test13/p6.png',
                'Saturday
        My sister and I (0) a sailing lesson today. It was great! When Dad was young, he often went sailing with his (1) brother, our Uncle Peter. They both loved sailing, so now we are going (2) learn to sail too. When we arrived at the sailing school, our teacher and two other students (3) waiting for us in a boat. It was a small boat, but (4) wasn''t much wind on the lake, so it wasn''t dangerous. The teacher told us the names for all the different parts of the boat and she (5) ''Don''t forget them! I will test you next week.''',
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
        VALUES ('Uncle', v_rw_part6_id, TRUE, 'RW', q_id);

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
        VALUES ('were', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('(4)', 4, 'RW', v_rw_part6_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('there', v_rw_part6_id, TRUE, 'RW', q_id);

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
  "uploads/images/flyer_tests/rw/test13/p71.png",
  "uploads/images/flyer_tests/rw/test13/p72.png",
  "uploads/images/flyer_tests/rw/test13/p73.png"
]', v_section_rw_id)
        RETURNING id INTO v_rw_part7_id;

-- Câu trả lời mẫu (Sample Answer) cho hình ảnh vừa cung cấp
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('Sarah and Helen were in a running race. They were nearly at the finish when Helen fell and hurt her knee. Sarah stopped and helped Helen get up. They walked together and everyone clapped when they finished the race.', v_rw_part7_id, TRUE, 'RW');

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
        VALUES ('2', 'Examiner: "Now, here are two pictures. My picture is nearly the same as yours, but some things are different. For example, in my picture the rucksack''s closed, but in your picture the rucksack''s open. OK? I''m going to say something about my picture. You tell me how your picture is different."', '[
  "uploads/images/flyer_tests/speaking/test13/p21.png",
  "uploads/images/flyer_tests/speaking/test13/p22.png"
]', v_section_speaking_id)
        RETURNING id INTO v_sp_part2_id;

-- Câu hỏi S2.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, there are three camels.', 1, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, there are two camels.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, there are some pyramids behind the tent.', 2, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, there are some hills.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, the man''s wearing a small hat.', 3, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the man''s wearing a big hat.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, the bats are black.', 4, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the bats are brown.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, I can see a lizard. It''s got spots.', 5, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the lizard''s got stripes.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('In my picture, the girl''s waving.', 6, 'S', v_sp_part2_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('In my picture, the girl isn''t waving.', v_sp_part2_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.3. Speaking Part 3: Hỏi & Đáp thông tin
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, image_url, section_id)
        VALUES (3, 'Examiner: "Sam has two older sisters, Daisy and Lucy. I don''t know anything about Daisy''s job, but you do. So I''m going to ask you some questions. Then you ask me some questions about Lucy''s job."', 'uploads/images/flyer_tests/speaking/test13/p3.png', v_section_speaking_id)
        RETURNING id INTO v_sp_part3_id;

-- Câu hỏi S3.1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What time does Daisy start work?', 1, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(at) half past 10.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where does Daisy work?', 2, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(at a) café.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How does Daisy go to work?', 3, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(She goes by) bike.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What is Daisy''s job?', 4, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(She''s a) cook.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Is the job interesting or boring?', 5, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(It''s) boring.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.6
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Where does Lucy work?', 6, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('at a swimming pool.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.7
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s Lucy''s job?', 7, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('She''s a swimming teacher.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.8
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What time does she start work?', 8, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('at half past two.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.9
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How does she go to work?', 9, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('by bus.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.10
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Is the job interesting or boring?', 10, 'S', v_sp_part3_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('It''s interesting.', v_sp_part3_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.4. Speaking Part 4: Kể chuyện theo tranh
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, image_url, transcript, section_id)
        VALUES (4, '[
  "uploads/images/flyer_tests/speaking/test13/p41.png",
  "uploads/images/flyer_tests/speaking/test13/p42.png",
  "uploads/images/flyer_tests/speaking/test13/p43.png",
  "uploads/images/flyer_tests/speaking/test13/p44.png",
  "uploads/images/flyer_tests/speaking/test13/p45.png"
]', 'Examiner: "These pictures tell a story. It''s called ''Where''s the suitcase?'' Just look at the pictures first. Mr and Mrs Green are going on holiday with their children but they''ve forgotten Mrs Green''s suitcase. A man has seen the suitcase. Now you tell the story."', v_section_speaking_id)
        RETURNING id INTO v_sp_part4_id;

-- Câu trả lời mẫu
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
        VALUES
            ('Candidate: "A man has picked up the suitcase. He''s putting it in his car. The family is at the airport. Mrs Green can''t find her suitcase. The man''s giving the suitcase to Mrs Green. She''s very happy. The family is on the plane. But the suitcase isn''t with them!"', v_sp_part4_id, TRUE, 'S');

/*
--------------------------------------------------------------------
5.5. Speaking Part 5: Hỏi đáp mở rộng
--------------------------------------------------------------------
*/
        INSERT INTO flyer_speaking_parts (part_number, transcript, section_id)
        VALUES (5, 'Examiner: "Now, let''s talk about your bedroom."', v_section_speaking_id)
        RETURNING id INTO v_sp_part5_id;

-- Câu hỏi 1
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What colour are the walls?', 1, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('blue.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 2
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('How many pictures are there in your bedroom?', 2, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('4.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 3
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What''s your favourite thing in your bedroom?', 3, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(my) computer.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 4
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('What time do you go to bed?', 4, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('(at) 8.30.', v_sp_part5_id, TRUE, 'S', q_id);

-- Câu hỏi 5
        INSERT INTO flyer_questions (question_text, question_number, type, part_id)
        VALUES ('Tell me what you like doing in your bedroom?', 5, 'S', v_sp_part5_id)
        RETURNING id INTO q_id;
        INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
        VALUES ('I play computer games. I watch television. I listen to music.', v_sp_part5_id, TRUE, 'S', q_id);

    END
$$;