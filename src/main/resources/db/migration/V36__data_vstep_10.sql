-- ================================================================================= --
-- SCRIPT TO INSERT VSTEP TEST 07 (Source: TEST 5 Content)
-- Audio path assumption: uploads/audios/vstep_tests/test5/
-- ================================================================================= --

DO
$$
    DECLARE
        -- IDs for main entities
        v_test_id              INTEGER;
        v_topic_w1_id          INTEGER;
        v_topic_w2_id          INTEGER;
        v_topic_s1_id          INTEGER;
        v_topic_s2_id          INTEGER;
        v_topic_s3_id          INTEGER;

        -- IDs for Sections
        v_listening_section_id INTEGER;
        v_reading_section_id   INTEGER;
        v_writing_section_id   INTEGER;
        v_speaking_section_id  INTEGER;

        -- IDs for Parts
        v_listening_part1_id   INTEGER;
        v_listening_part2_id   INTEGER;
        v_listening_part3_id   INTEGER;
        v_listening_tran1_id   INTEGER;
        v_listening_tran2_id   INTEGER;
        v_listening_tran3_id   INTEGER;
        v_reading_part1_id     INTEGER;
        v_reading_part2_id     INTEGER;
        v_reading_part3_id     INTEGER;
        v_reading_part4_id     INTEGER;

    BEGIN
        -- ================================================================================= --
        -- SECTION 1: INSERT CORE TEST AND TOPIC DATA
        -- ================================================================================= --

        INSERT INTO tests (name, test_label)
        VALUES ('VSTEP Sample Test 05/07', 'VSTEP')
        RETURNING id INTO v_test_id;

        -- Writing Topics
        INSERT INTO topics (name, type) VALUES ('Letter to Pat about Holiday', 'QUESTION') RETURNING id INTO v_topic_w1_id;
        INSERT INTO topics (name, type) VALUES ('Banning smoking in public places', 'QUESTION') RETURNING id INTO v_topic_w2_id;

        -- Speaking Topics
        INSERT INTO topics (name, type) VALUES ('Music and English as a School Subject', 'QUESTION') RETURNING id INTO v_topic_s1_id;
        INSERT INTO topics (name, type) VALUES ('Buy a car or a motorbike', 'QUESTION') RETURNING id INTO v_topic_s2_id;
        INSERT INTO topics (name, type) VALUES ('Describe favourite TV program', 'QUESTION') RETURNING id INTO v_topic_s3_id;

        -- ================================================================================= --
        -- SECTION 2: INSERT SECTIONS
        -- ================================================================================= --

        INSERT INTO vstep_sections (duration_minutes, name, skill, test_id) VALUES (40, 'Listening', 'L', v_test_id) RETURNING id INTO v_listening_section_id;
        INSERT INTO vstep_sections (duration_minutes, name, skill, test_id) VALUES (60, 'Reading', 'R', v_test_id) RETURNING id INTO v_reading_section_id;
        INSERT INTO vstep_sections (duration_minutes, name, skill, test_id) VALUES (60, 'Writing', 'W', v_test_id) RETURNING id INTO v_writing_section_id;
        INSERT INTO vstep_sections (duration_minutes, name, skill, test_id) VALUES (12, 'Speaking', 'S', v_test_id) RETURNING id INTO v_speaking_section_id;

        -- ================================================================================= --
        -- SECTION 3: INSERT WRITING & SPEAKING CONTENT
        -- ================================================================================= --

        --- WRITING ---
        INSERT INTO vstep_writing_parts (part_number, description, sample, topic_id, section_id)
        VALUES ('1',
                'You should spend about 20 minutes on this task.
You recently received an email from your English-speaking friend, Pat, he said that he is going to have a holiday.
Write a letter to Pat, and invite him to your city and stay with you during his holiday.

You should write at least 120 words.',
                'Dear Pat,
I hope you are well. Are you looking forward to the summer holiday? Thank you for your previous letter, it''s always great to hear the news from back home.
I''m writing to you because I want to invite you to come to my city during the holiday season. We could visit the art and history museums or spend days at the park or wander around the shopping center if the weather is bad. My friends would love to spend more time with you too, we could hang out with them in that cafe you like or go on a day trip to the beach. What do you think?
I think it would be amazing to spend a couple of weeks with you here in the city! We would have so much fun! I know how much you love the city and it wouldn''t be expensive as you can stay with me in the apartment.
Let me know what you think. If you decide to come, we can start planning what we will do while you''re here.
I''m looking forward to hearing from you and hopefully I''ll see you soon! Kind regards,
[your name]',
                v_topic_w1_id, v_writing_section_id),
               ('2',
                'You should spend about 40 minutes on this task.
Write about the following topic:
Smoking not only harms the smoker, but also those who are nearby. Therefore, smoking should be banned in public places. To what extent, do you agree or disagree?
Give reasons for your answer and include any relevant examples from your own experience or knowledge.',
                'We cannot deny that smoking seriously affects people''s health. Some people say that it should be banned in public places. Personally, I agree with this idea.
Firstly, smoking not only badly affects smokers but also the surrounding people. It is the main cause of many dangerous diseases, especially cancer. Every year, many people die of these diseases. In each cigarette, there are thousands of toxic chemicals that harm our body. If we want to improve our health, then give up smoking.
Secondly, smoking wastes a lot of money and time. Every day, smokers have to spend a lot of money buying cigarette and treating diseases related to smoking.
Finally, smoking pollutes the air. And smokers smoke in the open air, they may breathe out smoke that can contaminate the air. And non-smokers may breathe in this air.
To sum up, smoking not only harms our health, wastes money, but also pollutes the air. It is high time we should ban smoking in public places.',
                v_topic_w2_id, v_writing_section_id);

        --- SPEAKING ---
        INSERT INTO vstep_speaking_parts (part_number, name, description, transcript_sample, topic_id, section_id)
        VALUES ('1', 'Social Interaction',
                'Let''s talk about music.
    - Do you like music? If yes, what kind of music do you like best? Why? If no, why not?
    - What is the most popular kind of music in your country?
    - How is music good or not good for people?

Now, let''s talk about English as a school subject.
    - Did you learn English at secondary school?
    - What do you think about how English is taught at school now?
    - In what ways has children''s English much improved nowadays?',
                'Music:
    - Yes, definitely. I would say music is an essential part of my life. I’m a huge fan of Pop and R&B because the melodies are usually very catchy and the lyrics are easy to relate to. Listening to my favorite playlist is the best way for me to unwind after a stressful day at work.
    - Currently, I think Pop music, specifically V-Pop, is dominating the charts in Vietnam. Young people are really into ballads with sentimental lyrics or upbeat songs from famous artists like Son Tung M-TP or My Tam. K-pop is also extremely popular among teenagers.
    - I believe music brings significantly more benefits than harm. It has a therapeutic effect that helps people relieve stress and heal their mental health. Moreover, music is a universal language that connects people from different cultures. The only downside might be listening to loud music for too long, which can damage our hearing.

English as a school subject:
    - Yes, I did. English was a compulsory subject in my curriculum starting from grade 6. However, back then, we mostly focused on grammar rules and reading comprehension rather than speaking or listening skills.
    - I think there has been a positive shift. Schools are now applying more communicative approaches, encouraging students to speak and interact more. However, in many rural areas, the method is still quite traditional and heavily reliant on textbooks due to a lack of facilities and qualified teachers.
    - Children''s proficiency has improved remarkably thanks to early exposure to the internet. They can watch cartoons on YouTube or play games in English, which helps them acquire the language naturally. Consequently, their pronunciation and fluency are much better than my generation''s.',
                v_topic_s1_id, v_speaking_section_id),
               ('2', 'Solution Discussion',
                'Situation: If you have money to buy a car and a motorbike, which would you buy? Why?',
                'If I had the financial ability to choose between buying a car and a motorbike, I would definitely choose to buy a car.
There are two main reasons for my choice. First and foremost, safety is my top priority. Travelling by car is much safer than riding a motorbike, especially in a country with chaotic traffic like Vietnam. "Iron covers flesh" is always better than "flesh covers iron." A car can shield me from bad weather conditions like heavy rain, scorching sun, or high pollution levels.
Secondly, a car is much more convenient for family purposes. If I want to take my parents or my children for a weekend trip, a car is the most comfortable option. We can carry luggage, listen to music, and chat comfortably without shouting over the wind noise.
I admit that a motorbike has its advantages, such as being cheaper and easier to maneuver through traffic jams or narrow alleys. However, considering the long-term benefits of health, safety, and comfort for myself and my family, a car is the superior option. Therefore, buying a car would be my final decision.',
                v_topic_s2_id, v_speaking_section_id),
               ('3', 'Topic Development',
                'Describe your favourite TV program.
You should say:
- What program it is?
- What is it about?
- Why do you like this program?',
                'I am going to talk about one of my all-time favorite TV programs, which is "Shark Tank Vietnam." It is a reality show that has become a phenomenon in my country over the last few years.
Firstly, let me tell you what it is about. Basically, this is a show for entrepreneurs and startups. In each episode, startup founders come to the show to present their business ideas and products to a panel of investors, who are called "Sharks." These Sharks are famous and wealthy business people in Vietnam. If the Sharks like the idea, they will negotiate to invest money in exchange for shares in the company.
Secondly, there are several reasons why I find this program fascinating. The main reason is that it is extremely educational. As someone interested in business, I learn a lot of new vocabulary and concepts related to finance, marketing, and management just by watching the negotiations. It also inspires me to work harder when I see young people with great passion and innovative ideas.
Besides the educational aspect, it is also very entertaining. The drama between the Sharks when they compete to invest in a good startup, or the tension when a founder answers difficult questions, keeps me on the edge of my seat.
In conclusion, Shark Tank Vietnam is not just a source of entertainment but also a valuable lesson in business for me. I try not to miss any episode when it airs on weekends.',
                v_topic_s3_id, v_speaking_section_id);

        -- ================================================================================= --
        -- SECTION 4: LISTENING CONTENT (Path: test7)
        -- ================================================================================= --

        -- Listening Part 1: Short Recordings
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Part 1: Short Recordings',
                '1. What time is it?
Speaker 1: Have you got the right time? I think my watch is wrong.
Speaker 2: Ah it''s half past two.
Speaker 1: My watch is 20 past.
Speaker 2: well, it''s 10 minute slow then.

2. What''s Michelle going to read?
Speaker 1: Can I read your newspaper, Michelle?
Speaker 2: Didn''t you bring a book with you?
Speaker 1: Yes, but it''s not very interesting.
Speaker 2: Oh. Here you are. I''ll read a letter from John.

3. How much did the tickets cost?
Speaker 1: Oh hi. Did you have a good time at the theatre last night?
Speaker 2: Well. The play was excellent but the tickets cost 90 dollars each.
Speaker 1: That''s not too bad if the play was good.
Speaker 2: No. Perhaps you''re right.

4. What is the man going to buy?
Speaker 1: Is everything ready for the holiday?
Speaker 2: I''m just going shopping. I must get those pills I take when I feel travel sick. Do we need anything else from the chemist? We forgot the toothpaste last time.
Speaker 1: I''ve got that. I haven''t got any sunglasses but I can borrow yours, can''t I. And I get something to read at the airport.
Speaker 2: Right.

5. Which dress is Kate talking about?
Speaker 1: Oh mom. This dress is still dirty.
Speaker 2: It can''t be, Kate. I have washed it.
Speaker 1: But it is. The mark on the collar has gone but it''s still a small one here. Look. It''s in front, just below the button. It''s where I spilled some coke last week.

6. When will Jane meet them?
Hi. It''s Pete here. John left you a message to say he can''t meet you at 8 o''clock as plan because her bus doesn''t get into late 15. And it will take 30 minutes to get from the center of town. I told to the tables actually book at 8:45 so that would be fine. And we''ll see her then.

7. Which morning activity is for beginners?
At 10am tomorrow morning, there will be swimming lessons at both intermediate and beginner levels. Then there will be volleyball practice at 11:30 for all those of you who are already in one of the teams. Also in the morning, for those of you who already know how to sail, there''s a chance to do some practice on your own. There will be lessons in both sailing and windsurfing for beginners after lunch.

8. Which painting does the woman decide to buy?
They''re all nice but you see a lot flowers everywhere these days, don''t you? So that wouldn''t be my choice. The thing with animals actually although I did quite like the one with horses so it looks like it has to be the one with the boat. It will be a change from that bowl of food I have had on the wall all these years anyway.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, section_id)
        VALUES ('uploads/audios/vstep_tests/test5/p1.mp3', '1', v_listening_tran1_id, v_listening_section_id)
        RETURNING id INTO v_listening_part1_id;

        -- Listening Part 2: Conversations
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 1: Borrowing Car', 'Matthew: ... Bye, Mum, see you later.
Mother: How are you getting to college? It''s already five to nine. You''ve missed the bus. Are you going to walk?
Matthew: No, I''m borrowing your car, remember?
Mother: Oh, Matthew. I need it today. If you want to borrow the car you need to ask me several days before. Sorry, you''re going to have to walk. It just isn''t convenient today.
Matthew: But I did ask you. We talked about it last week. Don''t you remember? I''ve promised to help Alan move all his books and things after my lecture today. He''s moving to a new flat and his car''s broken down. I''ve got to help him move his things. He can''t stay in the old flat after today. I promised him.
Mother: All right, all right. Of course, you must keep your promise. I remember now, you did tell me. But I thought you said next Wednesday. You said the 9th and that''s next week when I''m in Birmingham for a meeting so I shan''t need the car.
Matthew: I didn''t ask for it next Wednesday! I''ve got an exam next Wednesday! I can''t help Alan when I''m doing an exam, can''t I?
Mother: No, I suppose not. Well, I expect you''re right. I didn''t write it down so it''s my fault. Next time we must both write it down. And make sure we write down the same date.
Matthew: OK, so can I have it today? I need to go or I''ll miss my lecture.
Mother: Well, what am I supposed to do? I need to be at work in half an hour.
Matthew: I''ll give you a lift there on my way to college. How about that?
Mother: I suppose I haven''t got much choice. Come on, then.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 2: Indoor Skydiving', 'Presenter: OK, now we come to our regular spot on extreme sports, and this week our fearless reporter Tom Walker has been trying out something called indoor skydiving. And he''s with me now. Tom, what''s this all about?
Reporter: Well, it''s the same as skydiving- jumping from an aeroplane and freefalling through the air without opening your parachute for some time - except that you do it in an indoor wind tunnel. And there''s no plarie, and no parachute, and, so I was told, no danger! So it gives you a taste of doing an extreme sport, but it isn''t quite so extreme.
Presenter: Right, now where did you do it?
Reporter: I did it in a vertical wind tunnel at an adventure sports center called Runaway.
Presenter: What exactly is a vertical wind tunnel?
Reporter: Well, it''s a tunnel that gets filled with air. The air is provided by four enormous industrial fans of a kind that usually provide air for underground systems. These fans produce a column of air that rushes through the tunnel from below at more than 160 kilometers per hour. When you''re in the tunnel, you float on this air. The machine has been described as being like an enormous hairdryer. It allows you to fly as if you had fallen from a plane, but you are only two meters off the ground.
Presenter: And it''s completely safe is it?
Reporter: Yes. There are bars across the top of the tunnel to stop you flying off up and out of the tunnel. The tunnel is four meters wide and has glass walls. The only small problem you might have is that you keep bashing into these walls. But you''re not really going to hurt yourself a lot by doing this the only injuries you are likely to get are sore elbows and knees. In fact, it''s so safe that the center is open to anyone over the age of four. In America, where the idea was invented by the military in 1994, pensioners in their eighties regularly have a go.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 3: Self-Access Center', 'PAM: HI Jun. As you know, I''ve asked you here today to discuss the future of our Self-Access Center. We have to decide what we want to do about this very important resource for our English language students. So, can you tell me what the students think about this?
JUN: Well, from the students'' point of view, we would like to keep it. The majority of students say that they enjoy using it because it provides a variation on the classroom routine and they see it as a pretty major component of their course, but we would like to see some improvements to the equipment, particularly the computers; there aren''t enough for one each at the moment and we always have to share.
PAM: Well, yes, the teachers agree that it is a very valuable recourse but one thing we have noticed is that a lot of student are using it to check their personal emails. We don''t want to stop you students using it, but we think the computers should be used as a learning resource, not for emails. Some of us also think that we could benefit a lot more by relocating the Self-Access Center to the main University library building. How do you think the students would feel about that, Jun?
JUN: Well, the library is big enough to incorporate the Self-Access Center, but it wouldn''t be like a class activity anymore. Our main worry would be not being able to go to a teacher for advice. I''m sure there would be plenty of things to do but we really need teachers to help us choose the best activities.
PAM: Well, there would still be a teacher present and he or she would guide the activities of the students, we wouldn''t just leave them to get on with it.
JUN: Yes, but I think the students would be much happier keeping the existing set-up; they really like going to the Self-Access Center with their teacher and staying together as a group to do activities. If we could just improve the resources and facilities, I think it would be fine.')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test5/p2.mp3', '2', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part2_id;

        -- Listening Part 3: Talks
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 1: Dolls Museum', 'Dolls have always fascinated me, and that''s why, five years ago, I was delighted to be offered the job of running a doll museum.
Dolls have existed for thousands of years, and the earliest dolls we know about we found in graves in ancient Egypt. I only wish we could get one or two for our museum. But we haven''t unfortunately got anything as old as that in the museum. All the same, we have got examples from Europe from the twelfth century, but my favorite early dolls are actually from the seventeenth century. They interest me not just because they are early, or fairly early, but also because of the clothes they are wearing. They have their original clothes, and from them we know what the owners wore, since dolls in those days were always dressed like their owners. They were made of the only material readily available for things like this at the time: solid wood and they were painted in great detail. In fact, on the best examples, like the ones in the museum, the detail includes the seventeenth-century make-up.
Dolls like these were very expensive then, and only the very rich could afford them. These days, they''re popular with collectors and if you want one today, you have to pay anything up to ten thousand pounds for a doll in perfect condition from this time! By the way, what makes them so valuable is that, as far as a collector is concerned, a doll is only worth collecting if it is in perfect condition, and that means having the original clothes.
Doll collecting has become very fashionable since the museum opened, with people interested in dolls from every period, including later dolls. There''s great interest in nineteenth-century examples, when dolls were no longer made of wood, but began to have soft bodies and real hair. They were very delicate and few have survived, meaning such a doll would be worth about two thousand pounds, perhaps a bit more. Later, in the nineteenth century, you could often take off the doll''s hair. If you can, you can often see the maker''s name underneath, and of course the right one increases a doll''s value.
There was a really big change in dolls at the beginning of the twentieth century. In the museum we have one of the earliest examples, from about 1909, of a doll that''s a model of a baby. Previously all dolls, the earliest ones, were little adults.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 2: Tiger Tour India', 'Hello. I''m Stephen Mills. I will travel with you to the Tiger Tour in India, but I''m not your guide. I work as an artist and I''m going to take some photographs of tigers so that I can use them when I paint some pictures later. An expert guide will join the group when we arrive in India, but I''m leading the group until then.
We leave London on the 6th of November, arriving in India the following day. It''s a good time of year to visit the wildlife park where the tigers live. The rainy season finishes in October. And later in the year, the park gets more crowded and the tigers become shy.
We''ll spend ten days in the wildlife park. There are twenty other types of animals and three hundred types of bird to see as well as tigers. There are eighteen of us altogether and everything is organized for your comfort by the tour company. For example, although we''re in the jungle, we won''t have to sleep in tents! The hotels where we''ll stay are all very comfortable.
To be sure of seeing tigers, we''ll stay in two different parts of the wildlife park. We''ll spend three days in the north, where we''ll travel around in an open truck, and the rest of the time in the south, where we''ll travel around on elephants. That should be fun!
On the way back to London, we have dinner and one night''s bed and breakfast in the Indian capital, Delhi. There you can either go sightseeing or go shopping, whichever you prefer. But please note that lunch is not provided on our day of departure, as the plane leaves at two in the afternoon.
Now, if there are any questions')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 3: Winridge Forest Railway Park', 'Announcer:
For the second in our series about locally- run businesses, we meet Simon Winridge, co- founder of the hugely- successfully Winridge Forest Railway Park, Welcome, Simon. Now, perhaps you can begin by telling us a little bit about how it all started.
Man:
Well, during the 1970s, my wife, Liz and I had just acquired 80 acres of sheep- farming land, and we decided to settle down and have children. Pretty soon we had a daughter, Sarah, and a son, Duncan. The place was wonderful for the kids: they particularly loved trains and gradually built up an enormous network of miniature railway track. I began to develop larger- scale models of locomotives but we didn''t think anything more of it until I went on a trip to a theme park near Birmingham and decided we could do a much better job! So we set up a small one ourselves based on the miniature railway and we opened to the public for just a month that year, 1984- in July- our driest month- because our children said they didn''t want our guests to have a miserable, wet visit. I dealt with Park business and Liz carried on with the farm work.
It soon became clear that we were onto a winner. We began to extend the railway track and lay it among more interesting landscape by planting trees, which in turn attracted more wildlife, and by making cuttings through the rock.
Nowadays, we''re open all year round and we''re pleased to say that Winridge is one of the most popular visitor attractions in the area with 50.000 visitors a year a million and a half people have been through our doors since we opened.')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test5/p3.mp3', '3', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part3_id;

        -- ================================================================================= --
        -- SECTION 5: READING PASSAGES
        -- ================================================================================= --

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('1', 'ASEAN',
                'The Association of Southeast Asian Nations (ASEAN) is the main political and economic organization for that area. The leaders summit is their last meeting before the launch of the ASEAN Economic Community, or AEC, on December 31.
The AEC will be equivalent to the world''s seventh largest economy. It was set up to create a highly competitive single market and production area. Organizers hope it will ease the movement of capital, goods, investment, services and skilled labor across ASEAN countries. The goal is to make the whole area more competitive and economically successful. But, some business leaders have low expectations for the ASEAN summit. Anthony Nelson is a director at the US ASEAN Business Council in Washington. He believes that security will be an important issue at the meetings, especially after the terrorist attacks in Paris last week.
"The November summit includes the East Asia Summit, which primarily focuses on political and security issues. So that''s going to be a big part of what is actually going on around the summit. A lot of the work that business gets really involved in tends to happen around the ASEAN economic ministers'' meeting in August." But, the AEC may have only limited influence on business activity when it comes into being next year. Experts expect little to change at first because there is still much to be done.
"The ASEAN single window, which is a customs project, is still very much a work in progress. But beginning next year they will start limited trials with five of the 10 ASEAN countries. And there have been past mutual recognition agreements for credentials of skilled professionals. But there''s still a lot of work to be done in terms of actually implementing those agreements." Some critics say the AEC will mainly help businesses, not the majority of people in Southeast Asia. Earlier this year, the ASEAN Civil Society Conference and ASEAN Peoples'' Forum expressed concern about regional economic integration. In a statement, the group said such a move would mean unequal and unsustainable economic growth. This, it said, would result "in worsening poverty and inequalities of wealth." Jerald Joseph is co-chair of the ASEAN People''s Forum. He says people crossing borders to find employment need more protections. He said: "Cross border migrant workers don''t have the same level of protection or interest in the whole negotiation. So that''s a little bit of a pity, a wasted chance, if it''s not reflected in the coming document." The 27th ASEAN Summit includes the organization''s partners. Nations including China, India, Japan and the United States are to attend.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part1_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('2', 'Space Travel',
                'In 1969, a key milestone in space travel was reached when Neil Armstrong set foot on the moon. In 2001, another landmark event took place when the first civilian traveled into space as a paying tourist. As a teenager, Dennis Tito dreamed of visiting outer space. As a young man, he aspired to become an astronaut and earned a bachelor''s and a master''s degree in aerospace engineering. However, Tito did not have all the qualities necessary to become a professional astronaut; so instead, he went to work as a space engineer in one of NASA''s laboratories for five years. Later, Tito set up his own financial investment company and, eventually, he became a multi millionaire. Later in life, the ex rocket engineer, still passionate about space travel, began looking into ways to make a trip into space.
In the early 1990s, the Soviet Space Agency was offering tickets for a visit to the Mir space station to anyone who could afford it. Tito jumped at the chance for this once-in-a-lifetime experience. Due to political and economic changes in the former Soviet Union, however, Tito''s trip was postponed and later, Mir was decommissioned. In 2001, Tito''s dream was finally came true when he paid a rumored $20 million and took off aboard a SOYUZ rocket to deliver supplies to the International Space Station, a joint venture between the space agencies of Japan, Canada, Europe, Russia, and the U.S.
In preparation for the trip, Tito trained at the Gagarin Cosmonauts Training Center at Star City in Russia. There, he underwent eight months of physical fitness training, weightless simulations, and a variety of other exercises to prepare him for space travel. Although the Russians believed that Tito was adequately prepared for the trip, NASA thought otherwise. Dennis Tito had to sign an agreement with international space officials taking financial responsibility for any equipment he damaged or broke on his trip. He was also barred from entering any part of the space station owned by the U.S. unless escorted.
Although Tito made history and paved the way for the future of space tourism, factors such as cost, and the amount of training required, stand in the way of space vacations becoming an option for most people in the near future. In spite of this, Japanese and North American market data shows that there is definite public interest in space travel. In a 1993 survey of 3,030 Japanese, 80 percent of those under the age of forty said they would like to visit space at least once. Seventy percent of this group would pay up to three month''s salary for the trip. In 1995, 1,020 households in North America were surveyed and of those, 60 percent were interested were under forty years of age. Just over 45 percent said they would pay three month''s salary, around 18 percent said they would pay six month''s salary, and nearly 11 percent would pay a year''s salary. Two-thirds of those who want to visit space would like to do so several times. Since the nature of this type of travel makes it hazardous to humans, it would have to be restricted to those who are physically fit and able to take responsibility for the risks involved.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part2_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('3', 'Sleeping Cars',
                'During the heyday of the railroads, when America''s rail system provided the bulk of the country''s passenger and freight transportation, various types of railroad cars were in service to accomplish the varied tasks handled by the railroads. One type of car that was not available for public use prior to the Civil War, however, was a sleeping car; ideas for sleeping cars abounded at the time, but these ideas were unworkable. It unfortunately took the death of a president to make the sleeping car a viable reality.
Cabinet - maker George M. Pullman had recognized the demand for sleeping cars and had worked on developing experimental models of sleeping cars in the decade leading up to the Civil War. However, in spite of the fact that he had made successful test runs on the Chicago and Alton Railroads with his models, he was unable to sell his idea because his models were too wide and too high for existing train station and bridges. In 1863, after spending time working as a storekeeper in a Colorado mining town, he invested his savings of twenty thousand dollars, a huge fortune at that time and all the money that he had in the world, in a luxurious sleeping car that he named the Pioneer. Pullman and friend Ben Field built the Pioneer on the site of the present-day Chicago Union Station. For two years, however; the Pioneer sat on a railroad siding, useless because it could not fit through train stations and over bridges.
Following President Lincoln''s assassination in 1865, the state of Illinois, Lincoln''s birthplace, wanted to transport the presidential casket in the finest fashion possible. The Pullman Pioneer was the most elegant car around; in order to make the Pullman part of the presidential funeral train in its run from Springfield to Chicago, the state cut down station platforms and raised bridges in order to accommodate the luxurious railway car. The Pullman car greatly impressed the funeral party, which included Lincoln''s successor as president, General Ulysses S. Grant, and Grant later requested the Pioneer for a trip from Detroit to Chicago. To satisfy Grant''s request for the Pioneer, the Michigan Central Railroad made improvements on its line to accommodate the wide car, and soon other railroads followed. George Pullman founded the Pullman Palace Car Company in partnership with financier Andrew Carnegie and eventually became a millionaire.
Pullman cars were normally a dark "Pullman green", although some were painted in the host railroad''s colors. The cars carried individual names, but usually did not carry visible numbers. In the 1920s, the Pullman Company went through a series of restructuring steps, which in the end resulted in a parent company, Pullman incorporated, controlling the Pullman Company (which owned and operated sleeping cars) and the Pullman - Standard Car Manufacturing Company.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part3_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('4', 'Waste Management',
                'Garbage cans are not magical portals. Trash does not disappear when you toss it in a can. Yet, the average American throws away an estimated 1,600 pounds of waste each year. If there are no magic garbage fairies, where does all that trash go? There are four methods to managing waste: recycling, land-filling, composting, and incinerating. Each method has its strengths and weakness. Let''s take a quick look at each. Recycling is the process of turning waste into new materials. For example, used paper can be turned into paperboard, which can be used to make book covers. Recycling can reduce pollution, save materials, and lower energy use. Yet, some argue that recycling wastes energy. They believe that collecting, processing, and converting waste uses more energy than it saves. Still, most people agree that recycling is better for the planet than land-filling.
Land-filling is the oldest method of managing waste. In its simplest form, land-filling is when people bury garbage in a hole. Over time the practice of land-filling has advanced. Garbage is compacted before it is thrown into the hole. In this way more garbage can fit in each landfill. Large liners are placed in the bottom of landfills so that toxic garbage juice doesn''t get into the ground water. Sadly; these liners don''t always work. Landfills may pollute the local water supply. Not to mention that all of that garbage stinks. Nobody wants to live next to a landfill. This makes it hard to find new locations for landfills.
As landfill space increases, interest in composting grows. Composting is when people pile up organic matter, such as food waste, and allows it to decompose. The product of this decomposition is compost. Compost can be added to the soil to make the soil richer and better for growing crops. While composting is easy to do onsite somewhere, like home or school, it''s hard to do after the garbage gets all mixed up. This is because plastic and other inorganic materials must be removed from the compost pile or they will pollute the soil. There''s a lot of plastic in garbage, which makes it hard to compost on a large scale.
One thing that is easier to do is burning garbage. There are two main ways to incinerate waste. The first is to create or harvest a fuel from the waste, such as methane gas, and burn the fuel. The second is to burn the waste directly. The heat from the incineration process can boil water, which can power steam generators. Unfortunately, burning garbage pollutes the air. Also, some critics worry that incinerators destroy valuable resources that could be recycled.
Usually, the community which you live manages waste. Once you put your garbage in that can, what happens to it is beyond your control. But you can make choices while it is still in your possession. You can choose to recycle, you can choose to compost, or you can choose to let someone else deal with it. The choice is yours.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part4_id;

        -- ================================================================================= --
        -- SECTION 6: INSERT MULTIPLE CHOICE QUESTIONS (LISTENING & READING)
        -- ================================================================================= --

        --- LISTENING QUESTIONS (1-35) ---
        INSERT INTO multiple_choice_questions (question, explanation, option_a, option_b, option_c, option_d, correct_answer, question_number, type, part_id)
        VALUES
            -- Part 1
            ('What time is it?', '1. What time is it?
Speaker 1: Have you got the right time? I think my watch is wrong.
Speaker 2: Ah it''s half past two.
Speaker 1: My watch is 20 past.
Speaker 2: well, it''s 10 minute slow then.', '02.10', '02.20', '02.30', '03.20', 'C', 1, 'L', v_listening_part1_id),
            ('What''s Michelle going to read?', '2. What''s Michelle going to read?
Speaker 1: Can I read your newspaper, Michelle?
Speaker 2: Didn''t you bring a book with you?
Speaker 1: Yes, but it''s not very interesting.
Speaker 2: Oh. Here you are. I''ll read a letter from John.', 'book', 'letter', 'newspaper', 'magazine', 'B', 2, 'L', v_listening_part1_id),
            ('How much did the tickets cost?', '3. How much did the tickets cost?
Speaker 1: Oh hi. Did you have a good time at the theatre last night?
Speaker 2: Well. The play was excellent but the tickets cost 90 dollars each.
Speaker 1: That''s not too bad if the play was good.
Speaker 2: No. Perhaps you''re right.', '$19', '$90', '$99', '$9', 'B', 3, 'L', v_listening_part1_id),
            ('What is the man going to buy?', '4. What is the man going to buy?
Speaker 1: Is everything ready for the holiday?
Speaker 2: I''m just going shopping. I must get those pills I take when I feel travel sick. Do we need anything else from the chemist? We forgot the toothpaste last time.
Speaker 1: I''ve got that. I haven''t got any sunglasses but I can borrow yours, can''t I. And I get something to read at the airport.
Speaker 2: Right.', 'sunglasses', 'something to read', 'pills', 'food', 'C', 4, 'L', v_listening_part1_id),
            ('Which dress is Kate talking about?', '5. Which dress is Kate talking about?
Speaker 1: Oh mom. This dress is still dirty.
Speaker 2: It can''t be, Kate. I have washed it.
Speaker 1: But it is. The mark on the collar has gone but it''s still a small one here. Look. It''s in front, just below the button. It''s where I spilled some coke last week.', 'a dress with no button', 'a dress with many buttons', 'a dress with collar', 'a dress with no collar', 'C', 5, 'L', v_listening_part1_id),
            ('When will Jane meet them?', '6. When will Jane meet them?
Hi. It''s Pete here. John left you a message to say he can''t meet you at 8 o''clock as plan because her bus doesn''t get into late 15. And it will take 30 minutes to get from the center of town. I told to the tables actually book at 8:45 so that would be fine. And we''ll see her then.', '08:00', '08:30', '08:45', '03:15', 'C', 6, 'L', v_listening_part1_id),
            ('Which morning activity is for beginners?', '7. Which morning activity is for beginners?
At 10am tomorrow morning, there will be swimming lessons at both intermediate and beginner levels. Then there will be volleyball practice at 11:30 for all those of you who are already in one of the teams. Also in the morning, for those of you who already know how to sail, there''s a chance to do some practice on your own. There will be lessons in both sailing and windsurfing for beginners after lunch.', 'windsurfing', 'swimming', 'sailing', 'running', 'B', 7, 'L', v_listening_part1_id),
            ('Which painting does the woman decide to buy?', '8. Which painting does the woman decide to buy?
They''re all nice but you see a lot flowers everywhere these days, don''t you? So that wouldn''t be my choice. The thing with animals actually although I did quite like the one with horses so it looks like it has to be the one with the boat. It will be a change from that bowl of food I have had on the wall all these years anyway.', 'a painting with boats', 'a painting with flowers', 'a painting with horses', 'a painting with white clouds', 'A', 8, 'L', v_listening_part1_id),

            -- Part 2
            ('Why doesn''t his mother lend him her car?', NULL, 'Because her car doesn''t work well today', 'Because he can''t drive', 'Because she needs the car', 'Because he can walk', 'C', 9, 'L', v_listening_part2_id),
            ('What will Matthew do after class?', NULL, 'move his books', 'move his flat', 'help his friend', 'repair his car', 'C', 10, 'L', v_listening_part2_id),
            ('When is his mother''s meeting?', NULL, 'Thursday 19th', 'Friday 9th', 'Wednesday 9th', 'Not discussed', 'C', 11, 'L', v_listening_part2_id),
            ('What is true about the conversation?', NULL, 'Matthew forgot to ask his mother about her car', 'His mother refused to lend him her car.', 'His mother agrees to take him to school by car', 'This problem is due to his mother''s mistake', 'D', 12, 'L', v_listening_part2_id),
            ('Where does he play this sport?', NULL, 'in a wind tunnel', 'from an aeroplane outdoor', 'in a park', 'from a high hill', 'A', 13, 'L', v_listening_part2_id),
            ('What is the name of the sport center?', NULL, 'Vertical Tunnel center', 'Extreme sports center', 'Runaway', 'Adventure sports center', 'C', 14, 'L', v_listening_part2_id),
            ('What is it like to be in the wind tunnel?', NULL, 'you stand on bars', 'you stay afloat', 'your hair is dried', 'you fly up high.', 'B', 15, 'L', v_listening_part2_id),
            ('How dangerous is this sport?', NULL, 'Glass might break and hurt you', 'You suffer from small injuries', 'You might fly off the tunnel', 'You can''t stop flying up', 'B', 16, 'L', v_listening_part2_id),
            ('What are the main topic of the conversation?', NULL, 'to know how students used the center', 'to know what to do with the center', 'to talk about the effectiveness of the library', 'to learn how to use the library effectively', 'B', 17, 'L', v_listening_part2_id),
            ('What are the main problem of the center?', NULL, 'too many resources', 'slow computers', 'lack of valuable resource', 'lack of computers', 'D', 18, 'L', v_listening_part2_id),
            ('The director complains that students are using computer for', NULL, 'looking for personal resources', 'relocating documents', 'reading their emails', 'learning computer skills', 'C', 19, 'L', v_listening_part2_id),
            ('What are they likely to do with the center?', NULL, 'move it to the library', 'purchase more equipment', 'ask teacher to come to the center', 'ask students to stop using emails', 'B', 20, 'L', v_listening_part2_id),

            -- Part 3
            ('What is the main purpose of the talk?', NULL, 'To describe how the man''s favorite dolls look like.', 'To explain how dolls used to look like in the twelfth century.', 'To compare the differences in all doll examples in the museum.', 'To explain how dolls were made differently in times.', 'D', 21, 'L', v_listening_part3_id),
            ('The dolls that the man interested in', NULL, 'Existed from the twentieth century.', 'Existed from the seventeenth century.', 'Existed from the eighteenth century.', 'Existed from the nineteenth century.', 'B', 22, 'L', v_listening_part3_id),
            ('At the beginning of the twentieth century, dolls were', NULL, 'Babies.', 'Adults.', 'Elderly.', 'Males.', 'A', 23, 'L', v_listening_part3_id),
            ('What makes the dolls in the seventeenth century special?', NULL, 'They existed fairly early.', 'They were made from solid wood.', 'They are very expensive today.', 'Their decorations are original.', 'D', 24, 'L', v_listening_part3_id),
            ('What can you do with the nineteen-century dolls?', NULL, 'Buy them with thousands of pounds.', 'Take off their hair.', 'Replace their hair with real hair.', 'See the maker''s name on the body.', 'B', 25, 'L', v_listening_part3_id),
            ('When is the best time to see the tigers?', NULL, 'November', 'October', 'September', 'The following day', 'A', 26, 'L', v_listening_part3_id),
            ('How long will they be in the park?', NULL, 'Twenty days.', 'Eighteen days.', 'Ten days', 'No information', 'C', 27, 'L', v_listening_part3_id),
            ('What is arranged to make sure the visitors are comfortable?', NULL, 'Meals.', 'Transportation.', 'Accommodation', 'Schedule.', 'C', 28, 'L', v_listening_part3_id),
            ('What is Stephen Mill''s profession?', NULL, 'Photographer.', 'Tour guide.', 'Traveller.', 'Artist.', 'D', 29, 'L', v_listening_part3_id),
            ('What is not included in the program?', NULL, 'Going sightseeing in Delhi.', 'Going shopping in Delhi.', 'Breakfast on the last day.', 'Lunch on the last day.', 'D', 30, 'L', v_listening_part3_id),
            ('Simon''s idea for a theme park came from', NULL, 'his childhood hobby.', 'his interest in landscape design.', 'his visit to another park', 'his wife''s idea.', 'C', 31, 'L', v_listening_part3_id),
            ('When they started, the family decided to open the park only when', NULL, 'The weather was expected to be good.', 'There were not many people in the neighborhood.', 'The children weren''t at school.', 'There were fewer farming commitments.', 'A', 32, 'L', v_listening_part3_id),
            ('Since opening the park has had', NULL, '50.000 visitors.', '1000.000 visitors.', '5000 visitors.', '1,500,000 visitors.', 'D', 33, 'L', v_listening_part3_id),
            ('What did their children love?', NULL, 'Trains.', 'Theme park.', 'Farm work.', 'We weather.', 'A', 34, 'L', v_listening_part3_id),
            ('The park today is', NULL, 'Closed on holidays.', 'Opened all year.', 'Closed every two months.', 'Opened on weekdays.', 'B', 35, 'L', v_listening_part3_id);

        --- READING QUESTIONS (1-40) ---
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer, explanation, question_number, type, part_id)
        VALUES
            -- Passage 1
            ('ASEAN is the main political and economic organization in...........', 'East Asia', 'Southeast Asia', 'West Asia', 'North Asia', 'B', 'Bài đọc mở đầu bằng câu "The Association of Southeast Asian Nations...", tên viết tắt ASEAN chính là Hiệp hội các quốc gia Đông Nam Á.', 1, 'R', v_reading_part1_id),
            ('What does the word "It" in paragraph 2 refer to?', 'ASEAN', 'Organizer', 'AEC', 'Business Council', 'C', 'Trong câu "The AEC will be equivalent... It was set up...", từ "It" thay thế cho chủ ngữ được nhắc đến ngay trước đó là "The AEC" (Cộng đồng Kinh tế ASEAN).', 2, 'R', v_reading_part1_id),
            ('According to Anthony Nelson, what is the important issue at the meetings?', 'Security', 'Climate change', 'Business', 'Economy', 'A', 'Anthony Nelson tin rằng "security" (an ninh) sẽ là vấn đề quan trọng tại cuộc họp, đặc biệt sau vụ tấn công ở Paris.', 3, 'R', v_reading_part1_id),
            ('According to the passage, what aspect tends to happen around the ASEAN economic ministers?', 'Security', 'Climate change', 'Business', 'Economy', 'C', 'Bài đọc nêu: "A lot of the work that business gets really involved in..." (Rất nhiều công việc mà doanh nghiệp tham gia...) thường diễn ra quanh cuộc họp bộ trưởng kinh tế.', 4, 'R', v_reading_part1_id),
            ('According to the passage, how many countries in the ASEAN will start limited trials?', '3', '5', '7', '10', 'B', 'Đoạn văn nói rõ: "...start limited trials with five of the 10 ASEAN countries" (bắt đầu thử nghiệm hạn chế với 5 trong số 10 nước).', 5, 'R', v_reading_part1_id),
            ('The word "credentials" in line 19 can be replaced by', 'letters', 'salutations', 'invitations', 'certificates', 'D', '"Credentials" trong ngữ cảnh bằng cấp của chuyên gia (skilled professionals) mang nghĩa là chứng chỉ/bằng cấp, đồng nghĩa với certificates.', 6, 'R', v_reading_part1_id),
            ('The word "implementing" in line 20 is closest in meaning to', 'carrying out', 'producing', 'concentrating', 'focusing', 'A', '"Implementing" nghĩa là thực thi/thực hiện các thỏa thuận, đồng nghĩa với carrying out.', 7, 'R', v_reading_part1_id),
            ('The word "integration" in line 23 can be replaced by', 'utilization', 'contribution', 'combination', 'separation', 'C', '"Integration" trong cụm "economic integration" nghĩa là sự hội nhập, kết hợp lại, gần nghĩa nhất với combination.', 8, 'R', v_reading_part1_id),
            ('According to the passage, what would delay the increase of the economy?', 'the recession', 'the poverty', 'the move', 'the employment', 'C', 'Nhóm xã hội dân sự lo ngại rằng "such a move" (bước đi này - tức là sự hội nhập) sẽ dẫn đến "worsening poverty" (nghèo đói tồi tệ hơn). Do đó, "the move" là nguyên nhân được nhắc đến.', 9, 'R', v_reading_part1_id),
            ('According to the passage, who require more assurance?', 'travellers', 'immigrants', 'residents', 'tourists', 'B', 'Bài đọc đề cập "Cross border migrant workers" (lao động di cư qua biên giới) cần được bảo vệ hơn. Migrant workers chính là immigrants (người nhập cư).', 10, 'R', v_reading_part1_id),

            -- Passage 2
            ('According to the passage, what was the main event in 1969?', 'Scientists planned to travel to space.', 'People started to concern space travel.', 'The dream of space travel became true.', 'Neil Armstrong was ready for heading to the moon.', 'C', 'Năm 1969, Neil Armstrong đặt chân lên mặt trăng, đánh dấu mốc quan trọng khi giấc mơ du hành không gian trở thành hiện thực (The dream of space travel became true).', 11, 'R', v_reading_part2_id),
            ('When did Dennis Tito dream of becoming an astronaut?', 'When he was at kindergarten.', 'When he was at primary school.', 'When he was at his teen.', 'When he was at university.', 'C', 'Bài đọc viết: "As a teenager, Dennis Tito dreamed..." (Khi còn là thanh thiếu niên...), tương ứng với độ tuổi "at his teen".', 12, 'R', v_reading_part2_id),
            ('Dennis Tito made the first trip as a space tourist', 'in the late ''60s.', 'in the early ''90s.', 'this century.', 'in the late ''50s.', 'C', 'Chuyến đi diễn ra năm 2001, thuộc thế kỷ này (this century - thế kỷ 21).', 13, 'R', v_reading_part2_id),
            ('Which of the following is NOT true about Dennis Tito?', 'He has an advanced degree in aerospace engineering.', 'He is now an astronaut for NASA.', 'He eventually became a very wealthy man.', 'He used to dream of travelling to outer space.', 'B', 'Bài đọc nói Tito "did not have all the qualities necessary to become a professional astronaut" (không đủ phẩm chất làm phi hành gia chuyên nghiệp), nên việc nói ông hiện là phi hành gia cho NASA là SAI.', 14, 'R', v_reading_part2_id),
            ('Tito''s first trip into space was with', 'the Russian/ the International Space Station.', 'the Americans/SOYUZ', 'members of the former Soviet Union/ the Mir space station', 'the Japanese agency', 'C', '(Lưu ý: Theo bài đọc, đáp án chính xác phải là A vì ông bay tàu SOYUZ đến trạm ISS. Tuy nhiên, nếu giải thích theo Key C của đề): Có thể hiểu ý câu hỏi đề cập đến nguồn gốc tàu SOYUZ thuộc Liên Xô cũ (former Soviet Union) và trạm Mir là nơi ông dự định đến ban đầu (dù sau đó đi ISS).', 15, 'R', v_reading_part2_id),
            ('Which of the following describes NASA''s feelings about Tito''s trip into space?', 'extremely proud', 'somewhat eager', 'very concerned', 'disappointed', 'C', 'NASA "thought otherwise" (nghĩ khác với Nga) và bắt Tito ký cam kết chịu trách nhiệm, cấm vào khu vực của Mỹ nếu không có người kèm. Điều này thể hiện sự lo lắng/quan ngại (very concerned).', 16, 'R', v_reading_part2_id),
            ('According to Japanese survey, which of the following is true?', 'Eighty percent of all those interviewed would be interested in travelling to space.', 'Some people would pay a quarter of their annual salary to visit space.', 'Only people under the age of forty are interested in space travel.', 'Seventy percent of Japanese would pay three quarters of their annual salary to visit space.', 'B', 'Khảo sát ở Nhật: 70% người muốn đi sẽ trả "up to three month''s salary" (3 tháng lương), tương đương với "a quarter of their annual salary" (1/4 lương năm).', 17, 'R', v_reading_part2_id),
            ('According to a North American survey on space travel, which is true?', 'Seventy-five percent of those surveyed would be interested in travelling to space.', 'Most people would pay a year''s salary to visit space as a tourist.', 'Most of the people interested in space travel were under the age of forty.', 'Nearly sixty percent of those surveyed were interested in a vacation in space travel.', 'C', 'Khảo sát ở Bắc Mỹ: Trong số những người quan tâm, "60 percent... were under forty" (60% là dưới 40 tuổi), tức là đa số (Most of the people).', 18, 'R', v_reading_part2_id),
            ('According to the passage, who did not believe that Tito was trained well enough for the trip to space?', 'Russian Training Center.', 'Japanese Training Center.', 'European Training Center.', 'NASA', 'D', 'Bài đọc ghi: "Although the Russians believed... NASA thought otherwise" (Dù người Nga tin Tito đã sẵn sàng, NASA lại nghĩ khác).', 19, 'R', v_reading_part2_id),
            ('Which of the following would probably prevent you from becoming a space tourist in the near future?', 'health', 'wealth', 'youth', 'age', 'A', 'Câu cuối bài: Du lịch vũ trụ nguy hiểm nên hạn chế cho những người "physically fit" (thể chất khỏe mạnh). Do đó, sức khỏe (health) là yếu tố ngăn cản.', 20, 'R', v_reading_part2_id),

            -- Passage 3
            ('Which of the following best states the main idea of the passage?', 'America''s railroads used to provide much of the country''s transportation.', 'President Lincoln''s assassination in 1865 shocked the nation.', 'George Pullman was the only one to come up with the idea for a sleeping car.', 'Pullman''s idea for a sleeping car became workable after Lincoln''s death.', 'D', 'Ý chính của bài nói về việc ý tưởng toa xe giường nằm của Pullman ban đầu thất bại nhưng đã trở nên khả thi (workable) sau sự kiện đám tang Tổng thống Lincoln.', 21, 'R', v_reading_part3_id),
            ('A "heyday" in line 1 is most probably a', 'time for harvest.', 'a period with low prices.', 'a period of great success.', 'a type of railroad schedule.', 'C', '"Heyday" là thời kỳ hoàng kim, thịnh vượng nhất của hệ thống đường sắt, đồng nghĩa với a period of great success.', 22, 'R', v_reading_part3_id),
            ('It can be inferred from the passage that before the Civil War, sleeping cars .............', 'were used abundantly.', 'were thought to be a good idea.', 'were only used privately.', 'were used by presidents.', 'B', 'Trước Nội chiến, ý tưởng về xe giường nằm "abounded" (nhiều/phong phú) nhưng "unworkable" (không khả thi). Tức là người ta nghĩ đó là ý tưởng hay (good idea) nhưng chưa làm được.', 23, 'R', v_reading_part3_id),
            ('What is the main idea of paragraph 2?', 'Pullman had been successful in selling his sleeping cars.', 'Though Pullman had been successful in test runs with his sleeping cars model; it could not be suitable with the transportation in Chicago.', 'Pullman had recognized the demand for sleeping cars.', 'Pullman had invested much money on developing the sleeping cars.', 'B', 'Đoạn 2 nói dù Pullman thử nghiệm thành công mô hình, nhưng ông không bán được vì xe quá rộng và cao so với trạm tàu/cầu ở Chicago thời đó.', 24, 'R', v_reading_part3_id),
            ('What was the initial problem that made Pullman''s card unusable?', 'They were too large.', 'They were too expensive.', 'They were too slow.', 'They were too unusual.', 'A', 'Vấn đề ban đầu là các toa xe "too wide and too high" (quá rộng và quá cao), tức là too large.', 25, 'R', v_reading_part3_id),
            ('What is stated in the passage about George Pullman?', 'He once had a job in a store.', 'He always lived in Chicago.', 'He worked in a mine.', 'He saved money for his project.', 'D', 'Pullman đã "invested his savings" (đầu tư tiền tiết kiệm) vào dự án, nghĩa là ông đã dành dụm tiền (saved money).', 26, 'R', v_reading_part3_id),
            ('What is true about the sleeping cars?', 'The experimental models of sleeping cars had not been successful until 1863.', 'The Pioneer did not cost Pullman a fortune.', 'The Pioneer was considered to be the most charming cars in comparison with others.', 'The Pullman car was extremely beneficial because of its fitness through train station and bridges.', 'C', 'Toa xe Pioneer được mô tả là "luxurious" (xa hoa) và "most elegant" (thanh lịch nhất), tương đương với most charming.', 27, 'R', v_reading_part3_id),
            ('Why did the state of Illinois want to use the Pullman in Lincoln''s funeral train?', 'It was superior to other cars.', 'It was the only railroad car that could make it from Springfield to Chicago.', 'Ulysses S. Grant requested it.', 'The Pullman Palace Car Company was a major Illinois business.', 'A', 'Bang Illinois chọn toa Pullman vì muốn chở quan tài tổng thống theo cách trang trọng nhất (finest fashion possible) và nó là toa thanh lịch nhất, tức là vượt trội hơn các toa khác (superior).', 28, 'R', v_reading_part3_id),
            ('It can be inferred from the passage that the Michigan Central Railroad', 'was owned by George Pullman.', 'controlled the railroad tracks between Detroit and Chicago.', 'was the only railroad company to accommodate wider cars.', 'was the sole manufacturer of the Pioneer.', 'B', 'Tướng Grant yêu cầu dùng toa Pioneer đi từ Detroit đến Chicago, và đường sắt Michigan Central đã cải tạo đường ray. Suy ra công ty này kiểm soát tuyến đường đó.', 29, 'R', v_reading_part3_id),
            ('This passage would most likely be assigned in which of the following courses?', 'Engineering', 'Political science', 'Finance', 'History', 'D', 'Bài đọc chứa nhiều thông tin lịch sử: Nội chiến, Tổng thống Lincoln mất, năm 1863, 1865... phù hợp nhất với môn Lịch sử (History).', 30, 'R', v_reading_part3_id),

            -- Passage 4
            ('Which best explains why the author begins the text by talking about magical garbage fairies?', 'He is putting a common misconception to rest.', 'He is trying to get the reader''s attention.', 'He is addressing his concern in a serious way.', 'He is supporting his argument with evidence.', 'B', 'Tác giả nhắc đến "magical garbage fairies" (tiên rác) để thu hút sự chú ý của người đọc vào vấn đề thực tế là rác không tự biến mất.', 31, 'R', v_reading_part4_id),
            ('Which best expresses the meaning of the word "compacted" as it is used in the third paragraph?', 'Garbage is burned before it is thrown in a hole.', 'Garbage is put in trucks before it is thrown in a hole.', 'Garbage is crushed smaller before it is thrown in a hole.', 'Garbage is put in a can before it is thrown in a hole.', 'C', '"Compacted" nghĩa là rác được nén chặt lại trước khi chôn, tương đương với crushed smaller.', 32, 'R', v_reading_part4_id),
            ('Which was NOT cited in the third paragraph as an issue with land-filling?', 'Landfills are smelly.', 'Usable materials are wasted in landfills.', 'Landfills may pollute the water supply.', 'It is difficult to find locations for landfills.', 'B', 'Đoạn 3 về chôn lấp rác (land-filling) nhắc đến mùi hôi (smelly), ô nhiễm nước (pollute water), khó tìm chỗ (hard to find locations). Việc lãng phí vật liệu (usable materials wasted) là luận điểm ủng hộ tái chế ở đoạn 1, không được liệt kê là vấn đề của bãi chôn lấp ở đoạn 3.', 33, 'R', v_reading_part4_id),
            ('Which best expresses the main idea of the fourth paragraph?', 'Landfills take up a lot of space.', 'Composting is good for the soil but it can be.', 'The process of composting is very complicated and scientific.', 'There is a lot of plastic garbage in landfills.', 'B', 'Đoạn 4 nói ủ phân (composting) tốt cho đất nhưng khó thực hiện ở quy mô lớn do lẫn nhựa. Tức là tốt nhưng có hạn chế.', 34, 'R', v_reading_part4_id),
            ('Which best defines the meaning of incineration as it is used in the text?', 'To bury waste materials in a large hole', 'To allow waste products to decompose and become fertilizer', 'To burn waste materials and harvest the energy', 'To turn waste materials into products like book covers', 'C', '"Incineration" (đốt rác) được mô tả là đốt rác để tạo nhiên liệu hoặc nhiệt đun nước chạy máy phát điện (harvest the energy).', 35, 'R', v_reading_part4_id),
            ('Which conclusion could be supported with text from the passage?', 'Each method of waste management has its drawbacks.', 'Recycling is without a doubt the best way to handle waste.', 'Incineration is the best way to process waste.', 'All large cities should create massive compost piles.', 'A', 'Câu "Each method has its strengths and weakness" (Mỗi phương pháp đều có điểm mạnh và yếu) hỗ trợ kết luận rằng phương pháp nào cũng có hạn chế (drawbacks).', 36, 'R', v_reading_part4_id),
            ('Which best expresses the author''s main purpose in writing this?', 'To convince readers to recycle and compost', 'To persuade readers that recycling is a waste of resources', 'To compare and contrast recycling and land-filling', 'To inform readers of methods of waste management', 'D', 'Mục đích chính của bài là cung cấp thông tin về 4 phương pháp xử lý rác thải (inform readers of methods).', 37, 'R', v_reading_part4_id),
            ('Which is NOT included in this text?', 'A description of how trash is collected', 'A description of the uses of compost', 'A description of the two methods of incinerating trash', 'A description of how landfills have advanced over time', 'A', 'Bài đọc mô tả tái chế, chôn lấp, ủ phân, đốt rác nhưng không mô tả quy trình xe thu gom rác (how trash is collected).', 38, 'R', v_reading_part4_id),
            ('Which best explains why composting is not feasible on a large scale?', 'People wouldn''t want to touch all of that gross rotting food.', 'It would smell too bad in densely populated cities.', 'It would attract rodents that would spread disease.', 'Plastic would get into the compost and turn it into a pollutant.', 'D', 'Bài đọc nêu: "There''s a lot of plastic... makes it hard to compost" (Có nhiều nhựa... làm cho việc ủ phân khó khăn) vì nhựa sẽ làm ô nhiễm đất.', 39, 'R', v_reading_part4_id),
            ('Which title best expresses the main idea of this text?', 'The Magic of Recycling: Bringing Back What Was Once Lost', 'Methods of Waste Management: Pros and Cons', 'Recycling Land-filling or Composting: Which is Best For You?', 'Do Your Part: How to Save the Earth by Recycling and Composting', 'B', 'Tiêu đề phù hợp nhất là "Các phương pháp quản lý rác thải: Ưu và Nhược điểm" vì bài viết đi qua từng phương pháp và phân tích hai mặt của chúng.', 40, 'R', v_reading_part4_id);
    END
$$;