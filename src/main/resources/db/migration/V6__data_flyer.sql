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

    -- IDs cho 5 phần Speaking (đã sửa, bổ sung 2-5)
    v_sp_part1_id INTEGER;
    v_sp_part2_id INTEGER;
    v_sp_part3_id INTEGER;
    v_sp_part4_id INTEGER;
    v_sp_part5_id INTEGER;

    -- Biến tạm dùng chung cho ID câu hỏi (đã tối ưu hóa)
    q_id INTEGER;
BEGIN
    /*
    ====================================================================
    1. TẠO BÀI TEST CHÍNH (TEST)
    ====================================================================
    */
INSERT INTO tests (name, attempt_count, test_label)
VALUES ('Flyer sample test (imported)', 0, 'FLYER')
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
VALUES ('1', 'uploads/audios/flyer_tests/test1/p1.MP3', 'R: There is one example.
Fch: I took this photo by the lake last Saturday, Grandma.
F: It looks lovely. Do you know any of these people?
Fch: Yes, I do. The man who’s reading the newspaper is William.
F: He’s wearing a nice hat.
Fch: He is, isn’t he? Grandpa knows him, I think!
R: Can you see the line? This is an example.
Now you listen and draw lines.
Fch: Look at that boy!
F: The one with the striped sweater?
Fch: Yes. That’s Richard. His dad teaches me geography.
F: At your school?
Fch: Yes. I think he’s drinking lemonade. He’s always thirsty.
F: Who’s that girl on the bike?
Fch: The one with the short blonde hair?
F: No, not her. The one who’s laughing.
Fch: Oh, that’s Sally. She’s my best friend.
F: That’s nice.
Fch: Yes, we often do our math homework together.
Fch: Do you know my cousin David?
F: Is he in the photo too?
Fch: Yes. Look at his red belt.
F: Oh, I see. Is that his toy helicopter?
Fch: Yes, it’s new. It’s excellent. He loves it.
F: Do you know the woman who’s giving bread to the swans?
Fch: No, but I know the other woman behind her.
F: Oh, do you? What’s her name?
Fch: It’s Sarah. She’s got a puppy with her, look. She works at Mom’s office.
Fch: Can you see the boy who’s waving his arms?
F: Oh yes, he looks very angry.
Fch: Yes, he does. That’s Harry. The other boy’s taken his volleyball away!
F: Oh dear.
Fch: It’s OK. They’re brothers!
R: That is the end of Part 1.
', 'uploads/images/flyer_tests/listening/p1.png', v_section_listening_id)
    RETURNING id INTO v_l_part1_id;

-- Câu hỏi P1 (Example)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('(1,3)', 'Example mapping', 'uploads/images/flyer_tests/listening/p1.png', 0, NULL, 'L', v_l_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
VALUES (NULL, 'William', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.1 (Richard)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('(5,8)', 'Richard: striped sweater holding bottle', 'uploads/images/flyer_tests/listening/p1.png', 1, NULL, 'L', v_l_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
VALUES (NULL, 'Richard', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.2 (Sally)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('(17,5)', 'Sally laughing on bike', 'uploads/images/flyer_tests/listening/p1.png', 2, NULL, 'L', v_l_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
VALUES (NULL, 'Sally', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.3 (David)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('(18,17)', 'David boy in red belt with toy helicopter', 'uploads/images/flyer_tests/listening/p1.png', 3, NULL, 'L', v_l_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
VALUES (NULL, 'David', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.4 (Sarah)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('(2,15)', 'Sarah with puppy behind woman feeding swans', 'uploads/images/flyer_tests/listening/p1.png', 4, NULL, 'L', v_l_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
VALUES (NULL, 'Sarah', v_l_part1_id, TRUE, 'L', q_id);

-- Câu hỏi P1.5 (Harry)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('(10,10)', 'Harry waving arms and looking angry', 'uploads/images/flyer_tests/listening/p1.png', 5, NULL, 'L', v_l_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
VALUES (NULL, 'Harry', v_l_part1_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractor) cho Part 1
INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
VALUES (NULL, 'Jane', v_l_part1_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.2. Listening Part 2: Điền từ
--------------------------------------------------------------------
*/
INSERT INTO flyer_listening_parts (part_number, content, transcript, image_url, audio_url, section_id)
VALUES ('2',
        'The Space Club',
        'R: There is one example.
M: Now, listen, boys and girls, I want to tell you about an interesting club here at school.
Mch: What is the club?
M: It’s called The Space Club. It’s at 6.30 on Tuesday evenings.
Mch: Oh, I think I’d like to come to that.
R: Can you see the answer? Now you listen and write.
Mch: What do people do at this club?
M: Well, they can learn about the stars, and they can make new friends, too.
Mch: Oh … that sounds great!
M: And sometimes they go out when it’s dark. They look at the moon when there are no clouds in the sky.
Mch: Do people have to bring anything to the club meetings? Pens and paper?
M: No, but it’s a good idea to bring a torch. It’ll be dark outside and they must be careful when they go out.
Mch: And what happens if it’s a cloudy night and you can’t see anything? Do the children watch TV programmes?
M: No Michael. But the club has some very interesting DVDs. So we watch those on nights like that.
Mch: Oh good! I’ll enjoy that!
M: And a friend of mine from the university sometimes comes to talk about space in the future. His name’s Mr Bailey.
Mch: How do you spell his surname?
M: B-A-I-L-E-Y. He’s very famous! He’s written lots of books.
R: That is the end of Part 2.
',
        'uploads/images/flyer_tests/listening/p2',
        'uploads/audios/flyer_tests/test1/p2.MP3',
        v_section_listening_id)
    RETURNING id INTO v_l_part2_id;

-- Câu hỏi P2 (Example)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('Meetings at 0... on Tuesdays', 'Questions about The Space Club. Meetings at 6.30 pm on Tuesdays (example).', NULL, 0, NULL, 'L', v_l_part2_id)
    RETURNING id INTO q_id;

-- Câu hỏi P2.1
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('Children learn about: the (1)', NULL, NULL, 1, NULL, 'L', v_l_part2_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'stars', v_l_part2_id, TRUE, 'L', q_id); -- ĐÃ SỬA: 'start' -> 'stars'

-- Câu hỏi P2.2
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('Sometimes they look at: the (2)', NULL, NULL, 2, NULL, 'L', v_l_part2_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'moon', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.3
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('Children should bring: a (3)', NULL, NULL, 3, NULL, 'L', v_l_part2_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'torch', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.4
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('If cloudy children watch: (4)', NULL, NULL, 4, NULL, 'L', v_l_part2_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'DVDs', v_l_part2_id, TRUE, 'L', q_id);

-- Câu hỏi P2.5
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('Person who sometimes talks to club: Mr (5)', NULL, NULL, 5, NULL, 'L', v_l_part2_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'Bailey', v_l_part2_id, TRUE, 'L', q_id);

/*
--------------------------------------------------------------------
3.3. Listening Part 3: Nối (Matching)
--------------------------------------------------------------------
*/
INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
VALUES (3,
        'uploads/audios/flyer_tests/test1/p3.MP3','R: There is one example.
R: Where did Uncle Robert get each of these things?
Fch: You’ve got some lovely things in this room, Uncle Robert. Where did you get that painting?
M: The one of the mountain? Well, in my job, I have to go to lots of different places. I found it in a market that I visited last year. It wasn’t expensive. I was quite surprised.
Fch: It’s so beautiful!
R: Can you see the letter E? Now you listen and write a letter in each box.
Fch: Those gloves look very warm, Uncle Robert. Who gave you those?
M: I can’t remember but I got them when I had to visit a factory. Someone gave them to me when I left. I don’t wear them because they’re too small.
Fch: Can I have them?
M: Sure!
Fch: And wow! That fan looks like a rainbow! When did you buy that?
M: When I was working in a castle. The building was six hundred years old! You could buy all kinds of things there. I might give it to your grandmother.
Fch: What’s your favourite thing here?
M: Well, I heard some really great music at a theatre I travelled to. Later, at the airport, I found a shop that sold drums. They were just like the ones a man played in the concert.
Fch: So you bought them!
M: Yes. I love them but your aunt says they’re too noisy!
M: And this is a birthday present for your mother. I had a meeting in a nice town in the middle of a forest last week. There’s a little store there full of interesting things! It’s made of glass! Be careful with it.
Fch: Don’t worry! Mum loves swans! I’m sure she’ll like it.
Fch: Why haven’t you opened this box of chocolates? Are they a present, too?
M: Yes! I was waiting for you to arrive! I had some in my favourite café in London. They tasted so good! These are the same. They’re for you. I got them from the hotel where I stayed last night.
Fch: Wow! Thanks!
R: That is the end of Part 3.
',NULL,
        v_section_listening_id)
    RETURNING id INTO v_l_part3_id;

-- Câu hỏi P3 (Example)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('Painting', 'Example', 'uploads/images/flyer_tests/listening/p31.png', 0, NULL, 'L', v_l_part3_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES ('uploads/images/flyer_tests/listening/p3E.png', 'E', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.1 (Drums -> B)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('Drums', NULL, 'uploads/images/flyer_tests/listening/p32.png', 1, NULL, 'L', v_l_part3_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, part_id, is_correct, content, type, question_id)
VALUES ('uploads/images/flyer_tests/listening/p3B.png', v_l_part3_id, TRUE,'B',  'L', q_id);

-- Câu hỏi P3.2 (Swan -> G)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('Swan', NULL, 'uploads/images/flyer_tests/listening/p33.png', 2, NULL, 'L', v_l_part3_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES ('uploads/images/flyer_tests/listening/p3G.png', 'G', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.3 (Fan -> H)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('Fan', NULL, 'uploads/images/flyer_tests/listening/p34.png', 3, NULL, 'L', v_l_part3_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES ('uploads/images/flyer_tests/listening/p3H.png', 'H', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.4 (Chocolates -> F)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('Chocolates', NULL, 'uploads/images/flyer_tests/listening/p35.png', 4, NULL, 'L', v_l_part3_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES ('uploads/images/flyer_tests/listening/p3F.png', 'F', v_l_part3_id, TRUE, 'L', q_id);

-- Câu hỏi P3.5 (Gloves -> D)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('Gloves', NULL, 'uploads/images/flyer_tests/listening/p36.png', 5, NULL, 'L', v_l_part3_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES ('uploads/images/flyer_tests/listening/p3D.png', 'D', v_l_part3_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors) cho Part 3 (A, C)
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    ('uploads/images/flyer_tests/listening/p3A.png', 'A', v_l_part3_id, FALSE, 'L', NULL),
    ('uploads/images/flyer_tests/listening/p3C.png', 'C', v_l_part3_id, FALSE, 'L', NULL);

/*
--------------------------------------------------------------------
3.4. Listening Part 4: Trắc nghiệm A/B/C
--------------------------------------------------------------------
*/
INSERT INTO flyer_listening_parts (part_number, content, audio_url, transcript, image_url, section_id)
VALUES ('4',
        'Where did Uncle Robert get each of these things?',
        'uploads/audios/flyer_tests/test1/p4.MP3','R: There is one example.
R: What was Grandma’s favourite job?
Mch: You’ve had many different jobs, haven’t you, Grandma?
F: Yes, Jack. I was a secretary for many years but I didn’t like it much.
Mch: Weren’t you a nurse too?
F: That was only for a short time when I was very young.
Mch: Did you like doing that?
F: Yes, but I think I enjoyed working in the chemist’s in my village most of all.
R: Can you see the tick?
Now you listen and tick the box.
R: One. Which museum is Jack’s grandma going to work in?
F: I’ve got a new job now, Jack. In a museum. I’m going to start today!
Mch: So where is this museum? Is it the one next to my school?
F: No, not that one.
Mch: I know! Is it that big one opposite the hospital?
F: No, it’s the one in the park.
Mch: Wow! My class is going to visit that museum next month!
R: Two. What does Jack enjoy doing most in museums?
Mch: I enjoy visiting museums.
F: That’s good. Do you like drawing the things that you can see there?
Mch: Yes, but I like finding out about different things most of all. There’s always something interesting to read.
F: I agree.
Mch: I’d like to pick things up and hold them too, but you can’t do that in every museum, can’t you?
F: No, that’s right, Jack.
R: Three. What is the most interesting thing in the museum?
F: It’s a very exciting museum. You can learn a lot about history there.
Mch: Are there any dinosaurs?
F: No. The most interesting thing in the museum is a boat that sailed all round the world 400 years ago.
Mch: Wow! What else?
F: Well, there are a lot of old gold and silver things. Some of them are 1,000 years old!
R: Four. What is Jack’s grandma going to do in the museum?
Mch: But what are you going to do there? Are you going to work in the shop there?
F: No. I wanted to sell food to people who are visiting.
Mch: That’s a nice job.
F: Yes, but they asked me to do something different … I’m going to show children who visit the museum interesting things and explain the history to them.
Mch: That’s excellent. You’re very clever, Grandma!
R: Five. How will Jack’s grandma get to work?
Mch: Are you going to take the bus to the museum every day?
F: No, it’s sometimes too slow.
Mch: What about a taxi? That’s very quick.
F: Yes, but it’s too expensive.
Mch: So what will you do?
F: I’ll take the train. That’s the best way to get there.
R: That is the end of Part 4.
',NULL,
        v_section_listening_id)
    RETURNING id INTO v_l_part4_id;

-- Câu hỏi P4 (Example)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('What was Grandma’s favourite job?', 'Example stored separately', NULL, 0, NULL, 'L', v_l_part4_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    ('uploads/images/flyer_tests/listening/p4EA.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
    ('uploads/images/flyer_tests/listening/p4EB.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
    ('uploads/images/flyer_tests/listening/p4EC.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.1 (Answer C)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('Which museum is Jack’s grandma going to work in?', NULL, NULL, 1, NULL, 'L', v_l_part4_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    ('uploads/images/flyer_tests/listening/p41A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
    ('uploads/images/flyer_tests/listening/p41B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
    ('uploads/images/flyer_tests/listening/p41C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

-- Câu hỏi P4.2 (Answer B)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('What does Jack enjoy doing most in museums?', NULL, NULL, 2, NULL, 'L', v_l_part4_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    ('uploads/images/flyer_tests/listening/p42A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
    ('uploads/images/flyer_tests/listening/p42B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
    ('uploads/images/flyer_tests/listening/p42C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.3 (Answer B)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('What is the most interesting thing in the museum?', NULL, NULL, 3, NULL, 'L', v_l_part4_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    ('uploads/images/flyer_tests/listening/p43A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
    ('uploads/images/flyer_tests/listening/p43B.png', 'B', v_l_part4_id, TRUE, 'L', q_id),
    ('uploads/images/flyer_tests/listening/p43C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.4 (Answer A)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('What is Jack’s grandma going to do in the museum?', NULL, NULL, 4, NULL, 'L', v_l_part4_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    ('uploads/images/flyer_tests/listening/p44A.png', 'A', v_l_part4_id, TRUE, 'L', q_id),
    ('uploads/images/flyer_tests/listening/p44B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
    ('uploads/images/flyer_tests/listening/p44C.png', 'C', v_l_part4_id, FALSE, 'L', q_id);

-- Câu hỏi P4.5 (Answer C)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('How will Jack’s grandma get to work?', NULL, NULL, 5, NULL, 'L', v_l_part4_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    ('uploads/images/flyer_tests/listening/p45A.png', 'A', v_l_part4_id, FALSE, 'L', q_id),
    ('uploads/images/flyer_tests/listening/p45B.png', 'B', v_l_part4_id, FALSE, 'L', q_id),
    ('uploads/images/flyer_tests/listening/p45C.png', 'C', v_l_part4_id, TRUE, 'L', q_id);

/*
--------------------------------------------------------------------
3.5. Listening Part 5: Tô màu và Viết
--------------------------------------------------------------------
*/
INSERT INTO flyer_listening_parts (part_number, audio_url, transcript, image_url, section_id)
VALUES ('5',
        'uploads/audios/flyer_tests/test1/p5.MP3','R: There is one example.
Fch: I went to a city like this on vacation last year. There were lots of high buildings next to the river there, too!
M: Oh! Well, would you like to colour some of this picture?
Fch: Sure! There’s a man on a seat. Can I colour his newspaper?
M: All right. Make it pink!
Fch: Fine!
R: Can you see the pink newspaper? This is an example.
Now you listen and colour and write.
R: One
Fch: What else would you like me to colour?
M: How about a suitcase? You could colour one of those.
Fch: Which one? The one on the ground by the entrance to the building?
M: Yes, please.
Fch: OK. How about making that blue?
M: Good idea! Use that colour.
R: Two
M: I’d like you to write something here too, please.
Fch: OK. I hope it’s not a long word!
M: Don’t worry! Write a name on the front of the boat for me.
Fch: OK. What do you want me to call it?
M: ‘Sunny’ … like the weather!
Fch: That’s an excellent name. OK!
R: Three
Fch: Can I do some more colouring? I’m quite good at that.
M: Of course! The boy who’s looking over the bridge has got a backpack on his back.
Fch: Yes … Do you want me to colour that, then?
M: Only its pocket, nothing else. Make it orange. I love that colour.
Fch: So do I. All right! I can do that.
R: Four
M: I’d like you to write something else now. We need a name for the hotel, too.
Fch: OK. That’s a good idea.
M: Well, there’s a board above its double doors. Can you see it? It’s got plants on it. Write it there.
Fch: All right.
M: We’ll call it ‘Star’ hotel – lots of famous people stay there!
Fch: OK! That sounds good. I’ll write that now.
M: Thank you.
R: Five
M: And perhaps you should colour one of the flags before we finish.
Fch: The one at the back of the boat?
M: I don’t think so. Colour the one in the park, by the path, please.
Fch: What colour?
M: You’ve got a yellow pencil, I think. Use that one!
Fch: OK. There! I’ve finished.
M: Great!
R: That is the end of the Flyers Listening test.
','uploads/images/flyer_tests/listening/p5.png',
        v_section_listening_id)
    RETURNING id INTO v_l_part5_id;

-- Câu hỏi P5.1 (Colour suitcase blue)
INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
VALUES ('(16,12)', 'Colour the suitcase on ground by hotel entrance', 1, NULL, 'L', v_l_part5_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
VALUES (NULL, 'blue', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.2 (Write 'SUNNY' on boat)
INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
VALUES ('(9,5)', ' Write ‘SUNNY’ on board on front of boat ', 2, NULL, 'L', v_l_part5_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
VALUES (NULL, 'SUNNY', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.3 (Colour backpack pocket orange)
INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
VALUES ('(3,2)', 'Colour the pocket on backpack', 3, NULL, 'L', v_l_part5_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
VALUES (NULL, 'orange', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.4 (Write 'STAR' on hotel)
INSERT INTO flyer_questions (question_text, explanation, question_number, topic_id, type, part_id)
VALUES ('(16,16)', 'Write ‘STAR’ on board above hotel', 4, NULL, 'L', v_l_part5_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
VALUES (NULL, 'STAR', v_l_part5_id, TRUE, 'L', q_id);

-- Câu hỏi P5.5 (Colour flag yellow)
INSERT INTO flyer_questions (question_text, question_number, topic_id, type, part_id)
VALUES ('(9,19)', 5, NULL, 'L', v_l_part5_id) -- ĐÃ SỬA: question_number 1 -> 5
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type, question_id)
VALUES (NULL, 'yellow', v_l_part5_id, TRUE, 'L', q_id);

-- Đáp án nhiễu (distractors) cho Part 5
INSERT INTO flyer_part_answers (image_url ,content, part_id, is_correct, type)
VALUES
    (NULL, 'green', v_l_part5_id, FALSE, 'L'),
    (NULL, 'BOAT', v_l_part5_id, FALSE, 'L'),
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
VALUES ('This person can fly to the moon in a rocket.', 'Example',NULL, 0, NULL, 'RW', v_rw_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'an astronaut', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.1 (jam)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('This is made from fruit and you can put it on your bread with a knife.', NULL, 1, NULL, 'RW', v_rw_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'jam', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.2 (baseball)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('Players in this game throw, catch and hit the ball on a sports field.', NULL, 2, NULL, 'RW', v_rw_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'baseball', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.3 (postcards)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('These have pictures on them and you can write on the back and send them to friends when you’re on holiday.', NULL, 3, NULL, 'RW', v_rw_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'postcards', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.4 (a journalist)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('It is this person’s job to write about news in a newspaper.', NULL, 4, NULL, 'RW', v_rw_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'a journalist', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.5 (stamps)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('You buy these and put them on your envelopes before you post them.', NULL, 5, NULL, 'RW', v_rw_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'stamps', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.6 (a pilot)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('This person flies a plane and usually wears a uniform.', NULL, 6, NULL, 'RW', v_rw_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'a pilot', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.7 (magazines)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('People like reading these because they have stories with pictures or photos on their pages.', NULL, 7, NULL, 'RW', v_rw_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'magazines', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.8 (hockey)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('You can play this game inside on ice or outside on a field.', NULL, 8, NULL, 'RW', v_rw_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'hockey', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.9 (sugar)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('Some people like this in their tea or coffee and they put it in with a spoon.', NULL, 9, NULL, 'RW', v_rw_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'sugar', v_rw_part1_id, TRUE, 'RW', q_id);

-- Câu hỏi P1.10 (golf)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('People don’t usually play this game in teams. They use a small, hard white ball.', NULL, 10, NULL, 'RW', v_rw_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'golf', v_rw_part1_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors) cho Part 1
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    (NULL, 'salt', v_rw_part1_id, FALSE, 'RW', NULL),
    (NULL, 'letters', v_rw_part1_id, FALSE, 'RW', NULL),
    (NULL, 'a photographer', v_rw_part1_id, FALSE, 'RW', NULL);

/*
--------------------------------------------------------------------
4.2. R&W Part 2: Hội thoại (Dialogue Match)
--------------------------------------------------------------------
*/
INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
VALUES (2,'uploads/images/flyer_tests/rw/p2' ,'Katy is going to go with her Aunt Emma to her office today.
Katy is asking Emma some questions about her work. What does Emma say?', NULL, v_section_rw_id)
    RETURNING id INTO v_rw_part2_id;

-- Câu hỏi P2 (Example)
INSERT INTO flyer_questions (question_text,explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('Katy: Emma, is it time to go to your office? Emma:','Example', NULL, 0, NULL, 'RW', v_rw_part2_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'E Yes it is. I don’t want to be late.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.1 (Answer G)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('Katy: Do you always walk to work? Emma:', NULL, 1, NULL, 'RW', v_rw_part2_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'G I take the bus if it’s raining.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.2 (Answer H)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('Katy: How many people work there? Emma:', NULL, 2, NULL, 'RW', v_rw_part2_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'H Only a few. It’s a small business.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.3 (Answer A)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('Katy: Where do you eat your lunch? Emma:', NULL, 3, NULL, 'RW', v_rw_part2_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'A Sometimes I sit at my desk and sometimes I go out.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.4 (Answer C)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('Katy: Can I play on the computer in your office? Emma:', NULL, 4, NULL, 'RW', v_rw_part2_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'C OK, but only when I am in a meeting.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Câu hỏi P2.5 (Answer F)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('Katy: What time do you come home? Emma:', NULL, 5, NULL, 'RW', v_rw_part2_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'F Usually when I’ve finished everything that I’ve got to do.', v_rw_part2_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors) cho Part 2
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    (NULL, 'B Yes, everyone did this time.', v_rw_part2_id, FALSE, 'RW', NULL),
    (NULL, 'D No, there aren’t many cafés near the office.', v_rw_part2_id, FALSE, 'RW', NULL),
    (NULL, 'E Yes it is. I don’t want to be late.', v_rw_part2_id, FALSE, 'RW', NULL); -- 'E' đã dùng cho example, nhưng vẫn là distractor cho các câu khác

/*
--------------------------------------------------------------------
4.3. R&W Part 3: Điền từ vào truyện ngắn (Story Cloze)
--------------------------------------------------------------------
*/
INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
VALUES (3,'uploads/images/flyer_tests/rw/p3.png' ,'Last weekend, Harry and his parents went to a small hotel on an (0) in a lake. On Saturday afternoon the hotel cook went by boat to the town to see a friend. But then suddenly a (1) came, with rain and strong winds, and he couldn’t sail back to the hotel. At six o’clock everyone in the hotel went to the (2) to have dinner, but it was closed. ‘What’s the matter?’ Harry’s mum asked the waiter. ‘The dinner isn’t (3),’ he said, ‘because there is no-one to cook.’
        So Harry’s parents decided to do something. They went into the kitchen where they looked in the (4) and in the cupboards. They found some flour, tomatoes, cheese and vegetables. Dad made pizzas and Mum (5) the vegetables into small pieces for a salad. ‘That smells good,’ said the waiter. Harry ate a piece of pizza. ‘And it tastes very good!’ he said. Everyone loved the dinner and thanked Harry’s parents.', NULL, v_section_rw_id)
    RETURNING id INTO v_rw_part3_id;

-- Câu hỏi P3 (Example 0: island)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('0', NULL, 0, NULL, 'RW', v_rw_part3_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'island', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.1 (storm)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('1', NULL, 1, NULL, 'RW', v_rw_part3_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'storm', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.2 (restaurant)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('2', NULL, 2, NULL, 'RW', v_rw_part3_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'restaurant', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.3 (ready)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('3', NULL, 3, NULL, 'RW', v_rw_part3_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'ready', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.4 (fridge)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('4', NULL, 4, NULL, 'RW', v_rw_part3_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'fridge', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.5 (cut)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('5', NULL, 5, NULL, 'RW', v_rw_part3_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'cut', v_rw_part3_id, TRUE, 'RW', q_id);

-- Câu hỏi P3.6 (Choose best name)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('6 Now choose the best name for the story. Tick one box.', NULL, 6, NULL, 'RW', v_rw_part3_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'Harry buys pizza', v_rw_part3_id, FALSE, 'RW', q_id);
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'Lunch on a boat', v_rw_part3_id, FALSE, 'RW', q_id);
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'The new cooks', v_rw_part3_id, TRUE, 'RW', q_id);

-- Đáp án nhiễu (distractors) cho Part 3
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    (NULL, 'pushed', v_rw_part3_id, FALSE, 'RW', NULL),
    (NULL, 'pepper', v_rw_part3_id, FALSE, 'RW', NULL),
    (NULL, 'sky', v_rw_part3_id, FALSE, 'RW', NULL),
    (NULL, 'missing', v_rw_part3_id, FALSE, 'RW', NULL);


/*
--------------------------------------------------------------------
4.4. R&W Part 4: Trắc nghiệm điền từ (MCQ Cloze)
--------------------------------------------------------------------
*/
INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
VALUES (4, 'uploads/images/flyer_tests/rw/p4.png',
        'The Seasons
In (0) countries there are four seasons in the year. These are called spring, summer, autumn and winter. (1) season is about three months long and then a new season comes.
In the north of our planet summer usually (2) in June. It is the warmest time of the year and it sometimes does not get dark (3) 10 o’clock at night. In September it gets colder and the trees (4) their leaves. This season is called autumn. Winter comes in December (5) it is usually very cold and a lot of countries have snow. On some winter days, it gets dark at about 4 o’clock (6) the afternoon so the days are very (7) and the nights are long.
In March the weather gets warmer and plants and flowers start to grow (8) . This season is called spring.
In the south of the planet the countries have the (9) seasons, but they happen at different times (10) the year. They have summer in December and winter in June',
        NULL, v_section_rw_id)
    RETURNING id INTO v_rw_part4_id;

-- Câu hỏi P4 (Example 0: many)
INSERT INTO flyer_questions (question_text, explanation, image_url, question_number, topic_id, type, part_id)
VALUES ('(0)', 'Example',NULL, 0, NULL, 'RW', v_rw_part4_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    (NULL, 'many', v_rw_part4_id, TRUE, 'RW', q_id),
    (NULL, 'much', v_rw_part4_id, FALSE, 'RW', q_id),
    (NULL, 'any', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.1 (Each)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('(1)', NULL, 1, NULL, 'RW', v_rw_part4_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    (NULL, 'Each', v_rw_part4_id, TRUE, 'RW', q_id),
    (NULL, 'Other', v_rw_part4_id, FALSE, 'RW', q_id),
    (NULL, 'All', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.2 (begins)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('(2)', NULL, 2, NULL, 'RW', v_rw_part4_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    (NULL, 'began', v_rw_part4_id, FALSE, 'RW', q_id),
    (NULL, 'begins', v_rw_part4_id, TRUE, 'RW', q_id),
    (NULL, 'beginning', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.3 (until)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('(3)', NULL, 3, NULL, 'RW', v_rw_part4_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    (NULL, 'until', v_rw_part4_id, TRUE, 'RW', q_id),
    (NULL, 'for', v_rw_part4_id, FALSE, 'RW', q_id),
    (NULL, 'during', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.4 (lose)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('(4)', NULL, 4, NULL, 'RW', v_rw_part4_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    (NULL, 'lost', v_rw_part4_id, FALSE, 'RW', q_id),
    (NULL, 'loses', v_rw_part4_id, FALSE, 'RW', q_id),
    (NULL, 'lose', v_rw_part4_id, TRUE, 'RW', q_id);

-- Câu hỏi P4.5 (when)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('(5)', NULL, 5, NULL, 'RW', v_rw_part4_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    (NULL, 'which', v_rw_part4_id, FALSE, 'RW', q_id),
    (NULL, 'when', v_rw_part4_id, TRUE, 'RW', q_id),
    (NULL, 'where', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.6 (in)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('(6)', NULL, 6, NULL, 'RW', v_rw_part4_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    (NULL, 'at', v_rw_part4_id, FALSE, 'RW', q_id),
    (NULL, 'in', v_rw_part4_id, TRUE, 'RW', q_id),
    (NULL, 'on', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.7 (short)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('(7)', NULL, 7, NULL, 'RW', v_rw_part4_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    (NULL, 'shorter', v_rw_part4_id, FALSE, 'RW', q_id),
    (NULL, 'short', v_rw_part4_id, TRUE, 'RW', q_id),
    (NULL, 'shortest', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.8 (again)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('(8)', NULL, 8, NULL, 'RW', v_rw_part4_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    (NULL, 'after', v_rw_part4_id, FALSE, 'RW', q_id),
    (NULL, 'again', v_rw_part4_id, TRUE, 'RW', q_id),
    (NULL, 'already', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.9 (same)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('(9)', NULL, 9, NULL, 'RW', v_rw_part4_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    (NULL, 'both', v_rw_part4_id, FALSE, 'RW', q_id),
    (NULL, 'same', v_rw_part4_id, TRUE, 'RW', q_id),
    (NULL, 'more', v_rw_part4_id, FALSE, 'RW', q_id);

-- Câu hỏi P4.10 (of)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('(10)', NULL, 10, NULL, 'RW', v_rw_part4_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES
    (NULL, 'of', v_rw_part4_id, TRUE, 'RW', q_id),
    (NULL, 'up', v_rw_part4_id, FALSE, 'RW', q_id),
    (NULL, 'with', v_rw_part4_id, FALSE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.5. R&W Part 5: Đọc hiểu & điền từ (Reading Comprehension)
--------------------------------------------------------------------
*/
INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
VALUES (5, 'uploads/images/flyer_tests/rw/p5.png',
        'Mr Park’s class visit a castle
Paul’s class at school are studying castles in history. So last week their history teacher, Mr Park, took them to visit an old castle on a hill next to the sea. They went by bus and stopped at the bottom of the hill.
Mr Park pointed to the castle at the top of the hill and said, ‘There is no road up there so we have to walk.’
The children were tired and thirsty when they arrived at the castle. But Mr Park had juice for all of them. It was very interesting because Mr Park showed them all the different parts of the castle and explained its history.
On the way down the hill Paul’s friends said, ‘Let’s have a race.’ So Paul and his friends started to run.
‘Stop running!’ shouted Mr Park. But the boys ran faster and faster and then Paul fell over and hurt his leg. It wasn’t broken, but he couldn’t walk very well.
Mr Park saw a farmer on his horse in a field. He went to speak to him and the farmer let Paul ride his big brown horse down the hill to the bus.
‘Sorry we didn’t listen to you on the hill,’ Paul said to Mr Park, ‘but we listened in the castle. It was great! Can we come again?’'
           , NULL, v_section_rw_id)
    RETURNING id INTO v_rw_part5_id;

-- Câu hỏi P5 (Example 0: castles)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('The children are learning about castles (0) in history at school.', NULL, 0, NULL, 'RW', v_rw_part5_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'castles', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.1 (bus)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('Mr Park and the children went in a (1) to a castle.', NULL, 1, NULL, 'RW', v_rw_part5_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'bus', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.2 (the sea)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('The castle that they visited was near (2) and on a hill.', NULL, 2, NULL, 'RW', v_rw_part5_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'the sea', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.3 (some juice)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('Mr Park gave everyone (3) when they arrived at the castle.', NULL, 3, NULL, 'RW', v_rw_part5_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'some juice', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.4 (different parts)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('The children looked at the (4) of the castle.', NULL, 4, NULL, 'RW', v_rw_part5_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'different parts', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.5 (a race)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('Some of the children had (5) on the way down the hill.', NULL, 5, NULL, 'RW', v_rw_part5_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'a race', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.6 (hurt his leg)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('Paul (6) because he fell over when he was running.', NULL, 6, NULL, 'RW', v_rw_part5_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'hurt his leg', v_rw_part5_id, TRUE, 'RW', q_id);

-- Câu hỏi P5.7 (big brown horse)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('Paul went back to the bus on a (7) !', NULL, 7, NULL, 'RW', v_rw_part5_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'big brown horse', v_rw_part5_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.6. R&W Part 6: Điền từ (Open Cloze)
--------------------------------------------------------------------
*/
INSERT INTO flyer_reading_writing_parts (part_number, image_url, content, topic_id, section_id)
VALUES (6,  'uploads/images/flyer_tests/rw/p6.png',
        'We are (0) a great time on this holiday. Today we’ve been (1) visit the pyramids. My teacher told me about them in our Geography (2) and she showed us some pictures of them, but in the pictures they looked much smaller (3) they are. We went inside one and I (4) lots of photos with my camera. We are going to go and see some camels tomorrow. I am very excited (5) I have always wanted to ride one. Mum doesn’t want to go near them. She says camels are usually not very friendly.'
           ,NULL, v_section_rw_id)
    RETURNING id INTO v_rw_part6_id;

-- Câu hỏi P6 (Example 0: having)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('(0)', NULL, 0, NULL, 'RW', v_rw_part6_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'having', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.1 (to)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('(1)', NULL, 1, NULL, 'RW', v_rw_part6_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'to', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.2 (lesson)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('(2)', NULL, 2, NULL, 'RW', v_rw_part6_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'lesson', v_rw_part6_id, TRUE, 'RW', q_id); -- ĐÃ SỬA: 'lession' -> 'lesson'

-- Câu hỏi P6.3 (than)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('(3)', NULL, 3, NULL, 'RW', v_rw_part6_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'than', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.4 (took)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('(4)', NULL, 4, NULL, 'RW', v_rw_part6_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'took', v_rw_part6_id, TRUE, 'RW', q_id);

-- Câu hỏi P6.5 (because)
INSERT INTO flyer_questions (question_text, image_url, question_number, topic_id, type, part_id)
VALUES ('(5)', NULL, 5, NULL, 'RW', v_rw_part6_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (image_url, content, part_id, is_correct, type, question_id)
VALUES (NULL, 'because', v_rw_part6_id, TRUE, 'RW', q_id);

/*
--------------------------------------------------------------------
4.7. R&W Part 7: Viết truyện (Creative Writing)
--------------------------------------------------------------------
*/
INSERT INTO flyer_reading_writing_parts (part_number, image_url, topic_id, section_id)
VALUES ('7', '[
  "uploads/images/flyer_tests/rw/p71.png",
  "uploads/images/flyer_tests/rw/p72.png",
  "uploads/images/flyer_tests/rw/p73.png"
]', NULL, v_section_rw_id)
    RETURNING id INTO v_rw_part7_id;

-- Câu trả lời mẫu (Sample Answer)
INSERT INTO flyer_part_answers ( content, part_id, is_correct, type)
VALUES
    ( 'An astronaut flew into space and made friends with an alien. The alien invited the astronaut to his house for dinner. The astronaut was hungry and accepted. He had a sandwich and some juice with the alien’s family.', v_rw_part7_id, TRUE, 'RW');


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
VALUES ('What’s your name?', 1, 'S', v_sp_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
VALUES ('My name is Jenda.', v_sp_part1_id, TRUE, 'S', q_id);

-- Câu hỏi S1.2
INSERT INTO flyer_questions (question_text, question_number, type, part_id)
VALUES ('How old are you?', 2, 'S', v_sp_part1_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
VALUES ('I’m ten years old.', v_sp_part1_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.2. Speaking Part 2: Tìm điểm khác biệt
--------------------------------------------------------------------
*/
INSERT INTO flyer_speaking_parts (part_number, audio_url, transcript, image_url, section_id)
VALUES ('2', NULL, NULL, '[
  "uploads/images/flyer_tests/speaking/p21.png",
  "uploads/images/flyer_tests/speaking/p22.png"
]', v_section_speaking_id)
    RETURNING id INTO v_sp_part2_id;

-- Câu hỏi S2.1 (prompt)
INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
VALUES ('The man in the green sweater is carrying a tray with two glasses of juice.', 1, 'S', v_sp_part2_id)
    RETURNING id INTO q_id;
-- Câu trả lời mẫu S2.1
INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
VALUES ('In my picture, the man is carrying a bowl of fruit.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.2 (prompt)
INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
VALUES ('The woman in the orange shirt is holding a hairbrush.', 2, 'S', v_sp_part2_id)
    RETURNING id INTO q_id;
-- Câu trả lời mẫu S2.2
INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
VALUES ('In my picture, the woman by the door is holding scissors.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.3 (prompt)
INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
VALUES ('In the first picture, there are some magazines on the small yellow table.', 3, 'S', v_sp_part2_id)
    RETURNING id INTO q_id;
-- Câu trả lời mẫu S2.3
INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
VALUES ('In my picture, there is a cake on the table.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.4 (prompt)
INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
VALUES ('The clock on the wall shows twenty past eight.', 4, 'S', v_sp_part2_id)
    RETURNING id INTO q_id;
-- Câu trả lời mẫu S2.4
INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
VALUES ('In my picture, the clock on the wall says 10 o’clock.', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.5 (prompt)
INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
VALUES ('There are some books in the cardboard box, next to the toys.', 5, 'S', v_sp_part2_id)
    RETURNING id INTO q_id;
-- Câu trả lời mẫu S2.5
INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
VALUES ('In my picture, the box is full of toys!', v_sp_part2_id, TRUE, 'S', q_id);

-- Câu hỏi S2.6 (prompt)
INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
VALUES ('The weatherman is holding a blue and white striped shirt.', 6, 'S', v_sp_part2_id)
    RETURNING id INTO q_id;
-- Câu trả lời mẫu S2.6
INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
VALUES ('In my picture, the weatherman is holding a red and white striped shirt', v_sp_part2_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.3. Speaking Part 3: Hỏi & Đáp thông tin
--------------------------------------------------------------------
*/
INSERT INTO flyer_speaking_parts (part_number, audio_url, transcript, image_url, section_id)
VALUES (3, NULL, NULL, 'uploads/images/flyer_tests/speaking/p3.png', v_section_speaking_id)
    RETURNING id INTO v_sp_part3_id;

-- Câu hỏi S3.1
INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
VALUES ('What’s the name of Robert’s favourite restaurant?', 1, 'S', v_sp_part3_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
VALUES ('It’s called The Black Cat.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.2
INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
VALUES ('What does he like eating there?', 2, 'S', v_sp_part3_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
VALUES ('He likes eating pasta.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.3
INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
VALUES ('Where is the restaurant?', 3, 'S', v_sp_part3_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
VALUES ('It’s on North Street.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.4
INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
VALUES ('What time does it open?', 4, 'S', v_sp_part3_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
VALUES ('It opens at 12 o’clock.', v_sp_part3_id, TRUE, 'S', q_id);

-- Câu hỏi S3.5
INSERT INTO flyer_questions ( question_text, question_number, type, part_id)
VALUES ('Is it cheap or expensive?', 5, 'S', v_sp_part3_id)
    RETURNING id INTO q_id;
INSERT INTO flyer_part_answers (content, part_id, is_correct, type, question_id)
VALUES ('It’s expensive.', v_sp_part3_id, TRUE, 'S', q_id);

/*
--------------------------------------------------------------------
5.4. Speaking Part 4: Kể chuyện theo tranh
--------------------------------------------------------------------
*/
INSERT INTO flyer_speaking_parts (part_number, image_url, transcript, section_id)
VALUES (4, '[
  "uploads/images/flyer_tests/speaking/p41.png",
  "uploads/images/flyer_tests/speaking/p42.png",
  "uploads/images/flyer_tests/speaking/p43.png",
  "uploads/images/flyer_tests/speaking/p44.png",
  "uploads/images/flyer_tests/speaking/p45.png"
]', 'Alright, look at these pictures. They tell a story called ’The Brave Teacher’.
Just look at the first picture. The teacher is in the classroom with her students. A boy, Nick, is playing the guitar, and the teacher is holding a book. A girl, Anna, is sitting at her desk, but she’s looking out of the window at something.
Now, you tell the story.
', v_section_speaking_id)
    RETURNING id INTO v_sp_part4_id;

-- Câu trả lời mẫu (Sample Answer)
INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
VALUES
    ('In the next picture, Anna, Nick, and the teacher are looking out of the window. They can see a small cat in the tree. Anna is pointing at it. They look surprised.
Then, the teacher goes outside. All the students are watching her from the classroom window. The teacher is walking to the tree.
Now, the teacher is climbing the tree! She is trying to get the cat. She is very brave.
In the last picture, the teacher is on the ground, and she is holding the cat. All the children are outside now. They are very happy, and the cat is safe. The teacher has some leaves in her hair!', v_sp_part4_id, TRUE, 'S');

/*
--------------------------------------------------------------------
5.5. Speaking Part 5: Hỏi đáp mở rộng
--------------------------------------------------------------------
*/
INSERT INTO flyer_speaking_parts (part_number, transcript, section_id)
VALUES (5, 'Now let’s talk about some different months of the year. What’s the best month at school?', v_section_speaking_id)
    RETURNING id INTO v_sp_part5_id;

-- Câu trả lời mẫu (Sample Answer)
INSERT INTO flyer_part_answers (content, part_id, is_correct, type)
VALUES
    ('Oh, I think the best month is December. We have a Christmas party, and we sing songs. We also get holidays', v_sp_part5_id, TRUE, 'S');

/*
====================================================================
KẾT THÚC KHỐI LỆNH
====================================================================
*/
END
$$;