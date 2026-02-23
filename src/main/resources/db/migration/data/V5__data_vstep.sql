-- ================================================================================= --
-- SCRIPT TO INSERT VSTEP TEST 1
-- This script will insert all data for a full VSTEP test, including all sections,
-- parts, questions, and sample answers.
-- It is designed to be run as a single transaction.
-- ================================================================================= --

DO
$$
    DECLARE
        -- IDs for core entities
        v_test_id              INTEGER;
        v_topic_w1_id          INTEGER;
        v_topic_w2_id          INTEGER;
        v_topic_s1_id          INTEGER;
        v_topic_s2_id          INTEGER;
        v_topic_s3_id          INTEGER;

        -- IDs for sections
        v_listening_section_id INTEGER;
        v_reading_section_id   INTEGER;
        v_writing_section_id   INTEGER;
        v_speaking_section_id  INTEGER;

        -- IDs for parts within sections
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

        -- Insert the main test record
        INSERT INTO tests (name, test_label)
        VALUES ('VSTEP Sample Test 01/07', 'VSTEP')
        RETURNING id INTO v_test_id;

        -- Insert topics for Writing and Speaking parts
        INSERT INTO topics (name, type)
        VALUES ('Cancel a meeting with a friend', 'QUESTION')
        RETURNING id INTO v_topic_w1_id;
        INSERT INTO topics (name, type)
        VALUES ('Advantages and disadvantages of living in big cities', 'QUESTION')
        RETURNING id INTO v_topic_w2_id;
        INSERT INTO topics (name, type)
        VALUES ('Games, Sports, and Keeping Fit', 'QUESTION')
        RETURNING id INTO v_topic_s1_id;
        INSERT INTO topics (name, type)
        VALUES ('Learning English in a foreign vs Vietnamese center', 'QUESTION')
        RETURNING id INTO v_topic_s2_id;
        INSERT INTO topics (name, type)
        VALUES ('Describe a person who has strong influence on you', 'QUESTION')
        RETURNING id INTO v_topic_s3_id;

        -- ================================================================================= --
        -- SECTION 2: INSERT SECTIONS FOR THE TEST
        -- ================================================================================= --

        -- Insert Listening Section
        INSERT INTO vstep_sections (duration_minutes, name, skill, test_id)
        VALUES (50, 'Listening', 'L', v_test_id)
        RETURNING id INTO v_listening_section_id;

        -- Insert Reading Section
        INSERT INTO vstep_sections (duration_minutes, name, skill, test_id)
        VALUES (60, 'Reading', 'R', v_test_id)
        RETURNING id INTO v_reading_section_id;

        -- Insert Writing Section
        INSERT INTO vstep_sections (duration_minutes, name, skill, test_id)
        VALUES (60, 'Writing', 'W', v_test_id)
        RETURNING id INTO v_writing_section_id;

        -- Insert Speaking Section
        INSERT INTO vstep_sections (duration_minutes, name, skill, test_id)
        VALUES (15, 'Speaking', 'S', v_test_id)
        RETURNING id INTO v_speaking_section_id;

        -- ================================================================================= --
        -- SECTION 3: INSERT CONTENT FOR EACH SECTION'S PARTS
        -- ================================================================================= --

        --- WRITING PARTS ---
        INSERT INTO vstep_writing_parts (part_number, description, sample, topic_id, section_id)
        VALUES ('1',
                'You should spend about 20 minutes on this task.
You had arranged to meet a friend next week, but you have realized that you will not be able to go. Write a letter to your friend. In your letter:
    - Cancel the meeting with your friend and apologize
    - Explain why you cannot be able to meet your friend
    - Suggest where and when you could see each other instead
You should write at least 120 words.',
                'Dear John,
I am writing this email to tell you that I can’t meet you in Hanoi next Sunday as plan as I have an urgent meeting with the manager on that day to solve some problems in my company. Because a lot of work must be done so I think we can’t finish our work before 5pm. I am so sorry for that. It’s a long time I haven’t seen you. I really want to see you and your family. We have a lot of things to talk about.
Next month I am having a holiday in Nha Trang with my company. I will stay there for five days, from 1st to 5th, July. It would be great if I can see you there in Nha Trang then. Can I see you on the fourth of July? Is it OK if I can see you in the evening and have dinner with you on Nha Trang beach? Please let me know as soon as possible.
I am looking forward to hearing from you.
Love', v_topic_w1_id, v_writing_section_id),
               ('2',
                'You should spend about 40 minutes on this task.
There is a big number of people who wish to live in big cities.
Write an essay to an educated reader to discuss the advantages and disadvantages of living in big cities. Include reasons and any relevant examples to support your answer.
You should write at least 250 words.',
                'It is the fact that more and more people are becoming interested in living in big cities. However, there are both advantages and disadvantages of living there.
On the one hand, living in a big city has some certain benefits. Firstly, people can get good jobs easily as there are a lot of big companies, factories, as well as services there. It is the reason why a lot of people rush to big cities to work. Secondly, there are many kinds of entertainment for people to enjoy and relax in free time. They can go to the cinemas, theatres, shopping centres, where they can buy everything. Life will be boring if we do not have those things. Finally, education and health care in cities are much better than in the countryside. Children have chance to learn at good schools.
On the other hand, however, there are some disadvantages of living in a big city. Firstly, it is crowded. There is not enough space for people to live in. People have to live in small houses or rent a small flats. Secondly, it is dirty and noisy. Smoke and dirt from cars, motorbikes and factories is everywhere while there are almost no trees. This can badly affect people’s health.
To sum up, living in big cities has both good and bad things. If you need a place which is clean, quiet and spacious, then you should live in the countryside. But if you wish to find good jobs and better services, big cities are good choice.',
                v_topic_w2_id, v_writing_section_id);

        --- SPEAKING PARTS ---
        INSERT INTO vstep_speaking_parts (part_number, name, description, transcript_sample, topic_id, section_id)
        VALUES ('1', 'Social Interaction',
                'Let''s talk about: Games and Sports.
    - Which indoor games do you play regularly?
    - Which indoor games are common in your hometown?
    - Do you take part in any outdoor sports regularly? (Which?).

Now, let''s talk about: Keeping Fit.
    - How often do you do any exercise?
    - Do you prefer to exercise alone or in a class? Why?
    - What do you think is the best type of exercise? Why?',
                'Games and Sports.
    - I’m not a huge fan of video games, but I really enjoy playing board games, specifically Chess. It is incredibly mentally stimulating and requires a lot of strategic thinking. I usually play a match or two with my father on weekends. It’s a great way to bond with family while keeping my mind sharp.
    - In my hometown, badminton is actually played indoors very often due to the unpredictable weather, and it is all the rage among people of all ages. Additionally, traditional card games are also a staple during family gatherings or festivals. They are simple to learn but very entertaining, serving as a great ice-breaker.
    - Yes, absolutely. Given that I have a sedentary lifestyle due to my office job, I make a point of going jogging in the park every morning. Breathing in the fresh air helps me recharge my batteries before a long working day. It also works wonders for my cardiovascular health.

Keeping Fit.
    - I try to maintain a consistent fitness regimen by working out at least four times a week. Consistency is key, so even when I have a hectic schedule, I still try to squeeze in a quick 30-minute workout at home just to break a sweat and keep my metabolism going.
    - Personally, I prefer exercising alone. It allows me to work out at my own pace without feeling pressured to keep up with others. I treat my gym time as a form of solitude where I can disconnect from the world and focus entirely on myself. However, I understand that classes can be great for motivation.
    - It’s hard to pick just one, but I would argue that swimming is the optimal choice. It provides a full-body workout that improves both strength and endurance but is low-impact, meaning it doesn’t put too much stress on your joints. It’s suitable for people of all ages and is also very therapeutic.',
                v_topic_s1_id, v_speaking_section_id),
               ('2', 'Solution Discussion',
                'Should we learn English in a foreign English centre or in a Vietnamese center?',
                'Learning English in a foreign centre is much better as we can learn with native speakers. They speak English perfectly. They have good method of teaching and they know how to inspire students to learn English.',
                v_topic_s2_id, v_speaking_section_id),
               ('3', 'Topic Development', 'Describe a person who has strong influence on you',
                'It must be my mother. She is 60 years old. She is a farmer but she is so important to me. She taught me how to speak, how to walk, how to behave and how to enjoy life. Whenever I need help, she is willing to help me. She is my everything.',
                v_topic_s3_id, v_speaking_section_id);

        --- LISTENING PARTS (FIXED) ---
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('', '1. When is the man’s appointment?
A: Good morning. I’d like someone to cut my hair, please. Can I make an appointment?
B: Certainly. Wednesday or Thursday morning or Friday afternoon?
A: On Friday I’m going to go to France. What about Thursday afternoon? I’m afraid I have a meeting all day Wednesday.
B: Well. It’s a little bit difficult but that’s the only afternoon you can some. So we’ll see you then.

2. Which is the aunt’s postcard?
A: Look, Sandra. I’ve got this really nice postcard for my aunt.
B: Oh what a pretty village. And it’s right by a river. Isn’t it in the mountain?
A: Yes. But you can’t see them in the picture.
B: Perhaps, they’re behind those tall trees.

3. What time will the plane to Milan leave?
A: Excuse me. What time is the next plane to Milan?
B: It should leave at 7:15 but an hour late today.
A: Oh. That’s a problem. If it doesn’t leave until 8:15, I’ll be one hour late for my meeting.
B: I’m sorry, Sir. There’s nothing I can do.

4. Which present has the girl bought her mother?
Hi. It’s me, Jane. I’ve got Mom’s birthday present. I think she’ll like it. …yes, that’s right, a gold colored one. She’s always writing letters so she’ll find it useful. I thought about a CD but I’m never really sure what music she likes and dad bought her a new pair of earings for her birthday anyway. I’m sure she’ll like what I’ve got her.

5. What time will the pie be ready?
A: What time is it Mom? Do you think the apple pie will be ready yet?
B: It’s 4:35
A: And the pie went into the oven at 4:15
B: That’s right. You could check it at 5:00. And turn the heat down a bit but don’t take out until 20 past. That’s 45 minutes to go.
A: OK. I’m hungry already.

6. What time is the swimming lesson today?
A: Hi Cindy. Do you want to play tennis after school? Say about 4:30
B: That’s would be fun but I’ve got a swimming lesson. It’s usually 5:15 but it’s half an hour earlier this evening, at 4:45. It takes me ages to cycle to the swimming pool so I really don’t think I have time today. Let’s try it tomorrow
A: OK

7. Which subject does the boy like best?
I really like the new IT teacher. Our project for this term is to design a new website. I’ve always wanted to know how to do that. The sports teacher is much more serious. But that’s still my favorite subject. Last year, I usually like geography but the teacher we have now gives us so much homework.

8. Which T-shirt does the boy decide to buy?
A: I’d like a buy a black T-shirt with short sleeves, please, large size.
B: I’m afraid the black one has long sleeves. But we’ve got short sleeves in a lighter color. Do you want a round neck or a V-neck?
A: It must be round neck. Let me think …OK, I’ll take one of the short sleeve ones. The color’s not so important, really.')
        RETURNING  id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, section_id)
        VALUES ('uploads/audios/vstep_tests/test1/p1.mp3', '1', v_listening_tran1_id, v_listening_section_id)
        RETURNING id INTO v_listening_part1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('You will hear a conversation between a girl, Kate, and a boy, Geogre.', 'Kate: I don’t remember much of that lecture. The doctor gave me this medicine for my cough, but I don’t like it; it seems to make me awfully sleepy and I can’t follow my lectures.
George: Well, if you don’t take it, none of us will be able to follow our lectures; all we’ll hear is you coughing!
Kate: Oh dear, do you think I’ll annoy everybody?
George: Yes. You could study at home for a couple of days; you know, have some time off until it gets better.
Kate: Oh, I couldn’t do that! I’d miss too much and I get really uncomfortable when I have a lot of catching up to do. Last year I missed a whole week when I fell off my bike and had that enormous bandage on my hand. It took me ages to do all the work when I came back.
George: Oh, you worry too much. You can work at home. Just get Mr. Gray to tell you which parts of the course-book we’ll be covering and read it yourself at home. All he does is go through the book anyway; you might as well do it yourself.
Kate: Oh, that’s a bit unfair! I think Mr. Gray’s really nice. He’s always willing to stay behind after class if you don’t understand something.
George: Being ‘really nice’ and never in a hurry doesn’t make him a good lecturer. Anyway, I think you should look after your health first and ours! If we sit in that small, hot room with you for the next three days, we’ll all have your cough by the end of it.
Kate: Mm, perhaps you’re right. I don’t care about myself, but I wouldn’t like other people to blame me for their illnesses. I have got a bit of a temperature now, too; so maybe I’ll go and see Mr. Gray after lunch and tell him I won’t be at this afternoon’s lecture.
George: Or the next time … come on, you’ve got to get better.
Kate: I suppose you’re right.
George: Then we can all go out as we planned at the weekend.
Kate: OK then, I don’t want to miss that … and I do feel ill…')
        RETURNING id INTO  v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('You will hear a conversation between a man and a woman at home.', 'Man: What shall we do tonight? Shall we go out somewhere?
Woman: No, I’m tired. I’ve had a really hard day.
Man: That’s a bit boring! Come on, let’s go to a cinema or see that new play at the theatre.
Woman: Not tonight. Why don’t we rent a video and stay in?
Man: Well, I’d rather go out … but if you’re tired … OK. So what shall we have? How about that new Italian film?
Woman: No, far too serious for me. I’d fall asleep! Why can’t we get something funny, a film with RikMoranis or someone like that.
Man: A comedy? No thanks. I’m not wasting my money.
Woman: Well, I’ll pay, if you’re going to be difficult about it.
Man: I’m not being difficult; I just don’t want to see a comedy.
Woman: Fine. What else do you suggest then?
Man: How about a Robert de Niro?
Woman: We’ve seen them all.
Man: Maybe, but they’re great films. Let’s watch one again.
Woman: Now you’re suggesting something that’s a real waste of money! And I hate seeing films twice, you know that.
Man: OK, OK. What, then?
Woman: Oh, forget it. We’re obviously not going to agree anyway!
Man: No, I tell you what, you go down to the video shop and choose a film. Whatever it is, I’ll watch it.
Woman: Really? And you won’t be difficult or make me feel guilty?
Man: No. Go on, off you go. I’ll make something to eat while you’re out.
Woman: Great. See you in a few minutes then.
Man: Bye.')
        RETURNING id INTO  v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('You will hear a conversation between a girl, Lisa, and a boy, Ben, about holidays.', 'Girl: Hi, Ben! Only one more week at college, and then the summer holidays begin. Great, isn’t it!
Boy: I don’t know. It might get a bit boring. I don’t think I’ve got enough money to go anywhere nice for a holiday this year.
Girl: It would be nice to have lots of money to spend, but a good holiday doesn’t have to be expensive!
Boy: Oh yes it does! The best holiday I ever had was a few years ago when I went to Greece. I want to fly off somewhere hot, and lie on the beach and go swimming.
Girl: Yes. Well, I can’t afford to do that, either.
Boy: So, what are you doing this summer?
Girl: I’m going on a walking holiday in Scotland with some friends. We went last year. We really enjoyed it. We walked all day and spent the nights in Youth Hostels. Why don’t you come with us? We’re going for two weeks. It won’t cost much, and you’ll come home feeling really relaxed and fit.
Boy: I’m not sure. Walking all day sounds like hard work to me. And surely you’re not hoping for lots of sunshine in Scotland!
Girl: It did rain a bit last year, but most of the time it was sunny. Anyway, it’s not good walking in the heat. You have to stop all the time to rest and have drinks.
Boy: Well, I like the sun, and I like to stay in comfortable hotels, not Youth Hostels!
Girl: But they are comfortable. They’re basic, and the food’s often not very good, but they’re very clean and cheap. In fact, I prefer them to hotels because the people are always so friendly.
Boy: Maybe. Look Lisa, thanks a lot for asking me, but I think I’ll just stay home and get bored!')
        RETURNING id INTO  v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test1/p2.mp3', '2', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id,
                v_listening_section_id)
        RETURNING id INTO v_listening_part2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('You will hear a girl talking about her life since she left Vietnam.', 'I was a small child when I left Vietnam and moved with my family to live in America. For me and my little brother, it didn’t take long before we felt American, but for my parents and two older sisters, it was a different story. The biggest problem for my mother was the language. We were living in New York and although there were quite a lot of Vietnamese families near us they didn’t work in the stores. This meant my mother had to take me with her when she went shopping and I was usually at school.

For my father the most important thing when we arrived was to find a job. Luckily he had friends who knew us in Vietnam and they helped him get a job in a factory. It was hard for him to do that sort of work. In Saigon he had been a doctor.

My two older sisters went to high school. They worked hard and did well and the school gave them extra English lessons. Even now, though, they speak with Vietnamese accents. My brother and I are lucky. We may look Vietnamese but we speak with American accents!

My family found the way of life very different. In Vietnam my mother used to spend a lot of time visiting her sisters and brothers and looking after her mother and father. She feels quite lonely now. She says that in America you live inside your house but in Vietnam you take your house outside onto the street and share your life with everybody. I don’t remember that but I do find the winters are quite hard to put up with in New York. It’s very cold and snows a lot.

My mother still wears traditional Vietnamese clothes at home and always cooks us rice and noodles. I must admit I prefer burgers and chips! Although my friends like to visit us I often feel a bit embarrassed by my parents’ way of life. They do not understand Americans and I think I am more American than Vietnamese now. I suppose it is sad for them to have such a strange daughter.')
        RETURNING id INTO  v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Listen to a woman talking about boys and girls in American schools.', 'In American schools, almost every classroom is a mix of boys and girls. However, it was not always this way. In the past, schools did not teach girls subjects like science and math. In 1972, a law called Title IX was made in America. It gave girls an equal chance at education. Since then, boys and girls have been taught together.

Recently, though, some schools are reconsidering separating classes. This is different than in the past, however. Girls still learn the same subjects as boys. They just study without boys in the classroom. Why? Well, scientists know that boys and girls learn differently.

They also behave differently in the classroom. Boys are louder and more confident. They like to talk and show what they know. In general, girls are quieter. They prefer to listen and think carefully before they give their answers. When boys and girls are together, the boys can be too dominant. Also, boys and girls can bother each other. Instead of thinking about the lesson, they think about each other. In a separated classroom, they behave better and can focus on studying.

Another reason for separated classes is that boys and girls often like different things. For instance, boys prefer stories with action and adventure. In an all-boys English class, the teacher can choose books that will be interesting to boys. This way, they will be more excited about the stories.

Not all the classes are separated – just the main subjects like English, math, science, and social studies. Still, some teachers think that separate education is not good. They worry that boys and girls will not learn how to work well together. Right now, less than six hundred schools are trying separate classrooms. Time will show if it is a good idea or something that should be left in the past.')
        RETURNING id INTO  v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Listen to a talk about body language in American Culture at a student orientation meeting.', 'Hi! I’d like to welcome all of you to the international student orientation at Norwalk College. I hope that your travels from your home country have been easy and that you all are settling in well. I believe I’ve met everyone, but just in case, I’m the director for international student affairs – the person you can come to if you are having problems with your classes, your housing, visas... You are always welcome to stop by my office.

We’ll have several short workshops today and will be talking about some common issues that international students face. The first one that I want to deal with is about communication, and in particular, non-verbal communication.

Now all of you have been studying English for some time. You have a good vocabulary, and you probably know all about verb tenses and modals, and can ask directions, and order from a menu. But communication is not only verbal. That is, talking is not the only language we use to communicate. Another way we communicate is through non-verbal communication, or body language.

The term body language means the movements we use and the facial expressions we have (like smiling or frowning), the way we sit or stand, the way we touch or look at someone, the distance we stand from another person. Some psychologists say that more than 60% of our communication is actually done through body language. We do it without thinking, or without ever having been specifically taught what the gestures or expressions mean. The problem is that body language is a little bit different in each culture and this can often cause some problems with communication.

Here’s an example. In many places it may be a little rude or disrespectful to look at another person directly in their eyes as you talk with them, so many international students will avoid this eye contact. But in America, we expect it. We think of eye contact as a sign of honesty and straightforwardness. American parents actually encourage their children to look people in the eye when speaking. Just imagine a conversation where an international student was trying to be respectful by not looking into the eyes of her American classmate. The American might wonder why her classmate wouldn’t look directly at her, and the international classmate would be wondering why she was being stared at. The end result is an awkward and frustrating interaction.

Here’s another one. Americans shake hands firmly when they greet each other because to Americans, a firm handshake signifies strength and power. But a soft or limp handshake is considered a sign of weakness. In some cultures, handshakes are less common, or a gentle, soft handshake is acceptable. So students need to know that when shaking hands, it’s important to be firm.

In America, a “thumbs up” sign – a thumb…')
        RETURNING id INTO  v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test1/p3.mp3', '3', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id,
                v_listening_section_id)
        RETURNING id INTO v_listening_part3_id;

        --- READING PARTS (FIXED) ---
        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('1', 'Smoking Dangers in China',
                'A new study, conducted by scientists from Oxford University, the Chinese Academy of Medical Sciences and the Chinese Center for Disease Control, has warned that a third of all men currently under the age of 20 in China will eventually die prematurely if they do not give up smoking.
The research, published in The Lancet medical journal, says two-thirds of men in China now start to smoke before 20. Around half of those men will die from the habit, it concludes.
In 2010, around one million people in China died from tobacco usage. But researchers say that if current trends continue, that will double to two million people - mostly men - dying every year by 2030, making it a "growing epidemic of premature death".
But co-author Richard Peto said there was hope - if people can be persuaded to quit. "The key to avoid this huge wave of deaths is cessation, and if you are a young man, don''t start," he said.
In many parts of China, meals often fit a comfortable pattern. After putting down their chopsticks, men commonly push their chairs back from the table and light cigarettes. No wonder China has struggled to impose a smoking ban in public places. Here, relationships are often built amid clouds of smoke.
Expensive brands of cigarettes, often decorated with gold detailing on the cartons, are given as gifts. And ordinary brands are affordable to all but the very poor, costing just 2.5 yuan ($0.4; £0.25) a pack.
In a country where smoking is so ingrained in daily life, few understand the harmful effects of tobacco use. According to the World Health Organization (WHO), only 25% of Chinese adults can list the specific health hazards of smoking, from lung cancer to heart disease.
Perhaps it should come as no surprise, then, that only 10% of Chinese smokers quit by choice. Instead, most are forced to give up their cigarettes because they''re too sick to continue.
While smoking rates have fallen in developed countries - to less than one in five in the US - they have risen in China, as cigarettes have become more available and consumers richer.
Authorities have shown concern over the rise, with Beijing even introducing a public smoking ban. But efforts have been hampered by the habit''s popularity, and its usefulness as a source of tax - the government collects about 428 billion yuan (£44billion, $67billion) in tobacco taxes each year.
Globally, tobacco kills up to half of its users, according to the World Health Organization.', v_reading_section_id)
        RETURNING id INTO v_reading_part1_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('2', 'Global Warming Solutions',
                'The evidence that humans are causing global warming is strong, but the question of what to do about it remains controversial. Economics, sociology, and politics are all important factors in planning for the future.
Even if we stopped emitting greenhouse gases (GHGs) today, the Earth would still warm by another degree Fahrenheit or so. But what we do from today forward makes a big difference. Depending on our choices, scientists predict that the Earth could eventually warm by as little as 2.5 degrees or as much as 10 degrees Fahrenheit.
A commonly cited goal is to stabilize GHG concentrations around 450-550 parts per million (ppm), or about twice pre-industrial levels. This is the point at which many believe the most damaging impacts of climate change can be avoided. Current concentrations are about 380 ppm, which means there isn''t much time to lose. According to the IPCC, we''d have to reduce GHG emissions by 50% to 80% of what they''re on track to be in the next century to reach this level.
Is this possible?
Many people and governments are already working hard to cut greenhouse gases, and everyone can help.
Researchers Stephen Pacala and Robert Socolow at Princeton University have suggested one approach that they call "stabilization wedges." This means reducing GHG emissions from a variety of sources with technologies available in the next few decades, rather than relying on an enormous change in a single area. They suggest 7 wedges that could each reduce emissions, and all of them together could hold emissions at approximately current levels for the next 50 years, putting us on a potential path to stabilize around 500 ppm.
There are many possible wedges, including improvements to energy efficiency and vehicle fuel economy (so less energy has to be produced), and increases in wind and solar power, hydrogen produced from renewable sources, biofuels (produced from crops), natural gas, and nuclear power. There is also the potential to capture the carbon dioxide emitted from fossil fuels and store it underground—a process called "carbon sequestration."
In addition to reducing the gases we emit to the atmosphere, we can also increase the amount of gases we take out of the atmosphere. Plants and trees absorb CO2 as they grow, "sequestering" carbon naturally. Increasing forestlands and making changes to the way we farm could increase the amount of carbon we''re storing.
Some of these technologies have drawbacks, and different communities will make different decisions about how to power their lives, but the good news is that there are a variety of options to put us on a path toward a stable climate.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part2_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('3', 'Appreciation of Art',
                'Art communicates to us primarily through our eyes. We look at art, and we try to find some meaning in the experience. If we are to begin to think about art more seriously, we might do well to become more aware of the process of seeing itself.
Science tells us that seeing is a mode of perception, or the recognition and interpretation of sensory data-in other words, how information comes in our senses, and what we make of it. In visual perception our eyes take in information in the form of light patterns; the brain processes these patterns to give them meaning. The mechanics of perception work much the same way for everyone, yet in a given situation we do not all see the same things.
We can take great pleasure in merely looking at art, just as we take pleasure in the view of a distant mountain range or watching the sun set over the ocean. But art, unlike nature, is a human creation. It is one of the many ways we express ourselves and attempt to communicate. A work of art is the product of human intelligence, and we can meet it with our own intelligence on equal footing. This is where study comes in.
The understanding of process - the how - often contributes quite a lot to our appreciation of art. If you understand why painting in watercolor may be different from painting in oil, why clay responds differently to the artist''s hands than does wood or glass - you will have a richer appreciation of the artist''s expression.
Knowing the place of a work of art in history - what went before and came after - can also deepen your understanding. Artists learn to make art by studying the achievements of the past and observing the efforts of their contemporaries. They adapt ideas to serve their own needs and then bequeath those ideas to future generations of artists. For example, Matisse assumed that his audience would know that Venus was the ancient Roman goddess of love. But he also hoped that they would be familiar with one Venus in particular, a famous Greek statue known as the Venus de Milo.
An artist may create a specific work for any of a thousand reasons. An awareness of the why may give some insight as well. Looking at Van Gogh''s The Starry Night, it might help you know that Van Gogh was intrigued by the belief that people journeyed to a star after their death, and that there they continued their lives. "Just as we take the train to get to Tarascon or Rouen," he wrote in a letter, "we take death to reach a star." This knowledge might help you understand why Van Gogh felt so strongly about the night sky, and what his painting might have meant to him.
But no matter how much you study, Van Gogh''s painting will never mean for you exactly what it meant for him, nor should it. Great works of art hold many meanings. The greatest of them seem to speak anew to each generation and to each attentive observer. The most important thing is that they mean something for you, that your own experiences, thoughts, and emotions find a place in them.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part3_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('4', 'Antibiotics and Drug-Resistant Bacteria',
                'Antibiotics block the life cycle of bacteria that invade the human body. The first of these antibiotics, penicillin, works by blocking the molecules that construct the cell walls of particular bacteria. The bacteria, with incomplete cell walls, are not able to reproduce.
When penicillin was introduced during World War II, it was truly a "miracle drug." Until that time, anyone who was cut or wounded stood a great risk of infection. Once penicillin became available, the situation changed. Wounded soldiers, children with ear infections, and many others began to benefit from the ability to block the growth of bacteria.
While humanity may have won that particular battle against bacteria, the war is far from over. The reason is that in any bacterial population, there are bound to be a few bacteria that, for one reason or another, are not affected by a particular antibiotic. For example, they may have a slightly differently shaped enzyme that builds cell walls, so that penicillin will not fit onto that particular shape of the enzyme. These bacteria will not be affected by that particular drug.
For that small group, the antibiotic is a real godsend. It doesn''t affect them, but it does wipe out all of their competition. They are thus free to multiply, and, over time, all of the bacteria will have whatever properties that made those individuals resistant.
Traditionally, medical scientists have dealt with this phenomenon by developing a large number of antibiotics, each of which intervenes in the bacterial life cycle in a slightly different way.
Consequently, if you happen to have a bacterium that is resistant to one antibiotic, probably it will succumb to the action of another. You may, in fact, have had the experience of going to a doctor with an infection, being given an antibiotic, and then finding that it didn''t work. In all likelihood, all your doctor had to do then was prescribe a different antibiotic and everything was fine.
The problem is that as time has passed, more and more bacteria have become resistant to antibiotics. In fact, currently, there is one strain of bacteria - Staphylococcus - that is resistant to every commercially available antibiotic except one, and in 1996, a bacterium with lowered resistance to that last antibiotic appeared in Japan.
The appearance of drug-resistant bacteria is not particularly surprising; in fact, it probably should have been anticipated. Nevertheless, in the late 1980s, there was a general sense of complacency among scientists on the antibiotic question. Little profit was to be made by developing the one-hundred-and-first antibiotic. Drug companies concentrated their efforts on other areas. Therefore, a gap developed between the production of new antibiotics and the development of resistance among bacteria.
By the early 1990s, this gap was recognized and highlighted in several national news magazines. More companies returned to develop new kinds of antibiotics, and currently, a number are undergoing clinical trials. By early in the twenty-first century, some of these new drugs will start to come on the market, and the problem will be "solved," at least for the moment.
Additional research will focus on the processes by which cells repair the constant damage to DNA, but the computer design of new drugs, the development of new antibiotics, and techniques to combat bacteria should remain a top priority.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part4_id;

        -- ================================================================================= --
        -- SECTION 4: INSERT MULTIPLE CHOICE QUESTIONS
        -- ================================================================================= --

        --- LISTENING QUESTIONS ---
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer,
                                               question_number, type, explanation, part_id)
        VALUES
            -- Part 1
            ('When is the man''s appointment?', 'Wednesday', 'Thursday', 'Friday', 'Tuesday', 'B', 1, 'L',
             '1. When is the man’s appointment?
A: Good morning. I’d like someone to cut my hair, please. Can I make an appointment?
B: Certainly. Wednesday or Thursday morning or Friday afternoon?
A: On Friday I’m going to go to France. What about Thursday afternoon? I’m afraid I have a meeting all day Wednesday.
B: Well. It’s a little bit difficult but that’s the only afternoon you can some. So we’ll see you then.', v_listening_part1_id),
            ('Which is the aunt''s postcard?', 'a pretty village right by the sea', 'big trees',
             'a pretty village behind the tall trees', 'a pretty village on the hills', 'C', 2, 'L',
             '2. Which is the aunt’s postcard?
A: Look, Sandra. I’ve got this really nice postcard for my aunt.
B: Oh what a pretty village. And it’s right by a river. Isn’t it in the mountain?
A: Yes. But you can’t see them in the picture.
B: Perhaps, they’re behind those tall trees.', v_listening_part1_id),
            ('What time will the plane to Milan leave?', '01:00', '07:15', '08:15', '06:15', 'C', 3, 'L',
             '3. What time will the plane to Milan leave?
A: Excuse me. What time is the next plane to Milan?
B: It should leave at 7:15 but an hour late today.
A: Oh. That’s a problem. If it doesn’t leave until 8:15, I’ll be one hour late for my meeting.
B: I’m sorry, Sir. There’s nothing I can do.', v_listening_part1_id),
            ('Which present has the girl bought her mother?', 'earrings', 'music CD', 'pen', 'notebook', 'C', 4, 'L',
             '4. Which present has the girl bought her mother?
Hi. It’s me, Jane. I’ve got Mom’s birthday present. I think she’ll like it. …yes, that’s right, a gold colored one. She’s always writing letters so she’ll find it useful. I thought about a CD but I’m never really sure what music she likes and dad bought her a new pair of earings for her birthday anyway. I’m sure she’ll like what I’ve got her.',v_listening_part1_id),
            ('What time will the pie be ready?', 'four fifteen', 'five o''clock', 'twenty past five', 'fifty past four',
             'C', 5, 'L', '5. What time will the pie be ready?
A: What time is it Mom? Do you think the apple pie will be ready yet?
B: It’s 4:35
A: And the pie went into the oven at 4:15
B: That’s right. You could check it at 5:00. And turn the heat down a bit but don’t take out until 20 past. That’s 45 minutes to go.
A: OK. I’m hungry already.', v_listening_part1_id),
            ('What time is the swimming lesson today?', 'half past four', 'fifteen to five', 'fifteen past five',
             'four thirty', 'B', 6, 'L', '6. What time is the swimming lesson today?
A: Hi Cindy. Do you want to play tennis after school? Say about 4:30
B: That’s would be fun but I’ve got a swimming lesson. It’s usually 5:15 but it’s half an hour earlier this evening, at 4:45. It takes me ages to cycle to the swimming pool so I really don’t think I have time today. Let’s try it tomorrow
A: OK', v_listening_part1_id),
            ('Which subject does the boy like best?', 'information technology', 'geography', 'sports', 'design', 'C', 7,
             'L', '7. Which subject does the boy like best?
I really like the new IT teacher. Our project for this term is to design a new website. I’ve always wanted to know how to do that. The sports teacher is much more serious. But that’s still my favorite subject. Last year, I usually like geography but the teacher we have now gives us so much homework.',  v_listening_part1_id),
            ('Which T-shirt does the boy decide to buy?', 'a short-sleeved T-shirt with round neck',
             'a V-neck black T-shirt', 'a long-sleeved T-shirt', 'a sleeveless white T-shirt', 'A', 8, 'L',
             '8. Which T-shirt does the boy decide to buy?
A: I’d like a buy a black T-shirt with short sleeves, please, large size.
B: I’m afraid the black one has long sleeves. But we’ve got short sleeves in a lighter color. Do you want a round neck or a V-neck?
A: It must be round neck. Let me think …OK, I’ll take one of the short sleeve ones. The color’s not so important, really.', v_listening_part1_id);

            -- Part 2
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer,
                                               question_number, type, part_id)
        VALUES
            ('What is Kate''s health problem?', 'She has coughs', 'She has headache', 'She has toothache',
             'She has stomach ache', 'A', 9, 'L', v_listening_part2_id),
            ('What does Kate''s problem affect her classmates?', 'It makes them funny.', 'It makes them annoyed.',
             'It makes them happy.', 'It makes them excited.', 'B', 10, 'L', v_listening_part2_id),
            ('What did Kate have last year?', 'She had coughs', 'She had headache', 'She had a fall off her bike',
             'She had stomach ache', 'C', 11, 'L', v_listening_part2_id),
            ('What does Kate have now, too?', 'She has backache', 'She has headache', 'She has toothache',
             'She has temperature', 'D', 12, 'L', v_listening_part2_id),
            ('Why does the man want to go out?', 'Because he feels bored staying at home.',
             'Because he feels safe staying at home.', 'Because he feels cold staying at home.',
             'Because he feels hot staying at home.', 'A', 13, 'L', v_listening_part2_id),
            ('Why does the woman want to stay at home?', 'Because she has coughs.', 'Because she feels tired.',
             'Because she has toothache.', 'Because she has stomach ache.', 'B', 14, 'L', v_listening_part2_id),
            ('Why doesn''t the woman want to watch an Italian film?', 'Because she is short of money.',
             'Because she is serious about it.', 'Because she''s afraid she will fall asleep watching it.',
             'Because she has stomach ache', 'C', 15, 'L', v_listening_part2_id),
            ('Why doesn''t the woman want to watch a Robert de Niro?', 'Because she feels too busy to watch it.',
             'Because she feels too serious to watch it.', 'Because she doesn''t want to watch it the third time.',
             'Because she doesn''t want to watch it the second time.', 'D', 16, 'L', v_listening_part2_id),
            ('What does the girl think about a good holiday?', 'It may be cheap.', 'It may be very cheap.',
             'It may be expensive.', 'It may be very expensive.', 'A', 17, 'L', v_listening_part2_id),
            ('Why doesn''t the boy want to walk?', 'Because he feels too hot to do it.',
             'Because he finds it hard to do it.', 'Because he doesn''t like hard work.',
             'Because she doesn''t like the sounds of people walking.', 'B', 18, 'L', v_listening_part2_id),
            ('What does the girl think about the food in Youth Hostels?', 'It is comfortable.', 'It is good.',
             'It is not good.', 'It is clean and cheap.', 'C', 19, 'L', v_listening_part2_id),
            ('What does the boy decide to do in the end?', 'go home', 'leave home', 'sell his home',
             'enjoy his holiday home', 'D', 20, 'L', v_listening_part2_id),
            -- Part 3
            ('Why did the speaker have to help her mother with the shopping?',
             'There were no Vietnamese people living near her.', 'There were no Vietnamese working in the stores.',
             'There wasn''t always someone to go shopping with her.', 'Her mother could speak a little English.', 'B',
             21, 'L', v_listening_part3_id),
            ('Why did her father find working in a factory difficult?', 'He couldn''t speak any English.',
             'He didn''t have many friends there.', 'He had had a much better job in Vietnam.',
             'He couldn''t get used to the working style.', 'C', 22, 'L', v_listening_part3_id),
            ('Why are the speaker and her brother more fortunate than their sisters?',
             'They did not need extra English lessons.', 'They look more American.',
             'They speak with American accents.', 'They quickly adopted the way of life.', 'C', 23, 'L',
             v_listening_part3_id),
            ('What has the speaker forgotten about life in Vietnam?', 'Living close to other people',
             'The warm weather', 'Wearing traditional clothes', 'Traditional food', 'A', 24, 'L',
             v_listening_part3_id),
            ('Why does she find it difficult to invite friends to her home?', 'Her parents do not have much money.',
             'Her parents haven''t adopted an American way of life.',
             'Her parents only know how to cook Vietnamese food.', 'Her parents do not speak English well.', 'B', 25,
             'L', v_listening_part3_id),
            ('What happened in American schools before 1972?', 'Girls didn''t go to school.',
             'Every classroom was a mix of boys and girls.', 'Boys could learn what they wanted.',
             'They didn''t teach girls some subjects.', 'D', 26, 'L', v_listening_part3_id),
            ('What is the reason that most American schools have mixed classes?',
             'Scientists said that it was the best thing.', 'Teachers did not want to teach single-gender classes.',
             'A law gave girls an equal chance to learn.', 'Boys and girls behave better in such classes.', 'C', 27,
             'L', v_listening_part3_id),
            ('Why might girls not get a chance to talk much in a class with boys?',
             'Because the teacher doesn''t ask them questions', 'Because boys are louder and often talk first',
             'Because boys know the correct answers', 'Because girls are often shy.', 'B', 28, 'L',
             v_listening_part3_id),
            ('What is NOT the reason that some schools are reconsidering separating classes?',
             'They prefer the old teaching styles.', 'Boys learn differently than girls.',
             'Boys and girls can bother each other.', 'Boys and girls like different things.', 'A', 29, 'L',
             v_listening_part3_id),
            ('Which is one class that is not mentioned as being separated?', 'Math', 'Social Studies', 'Science',
             'Physical Education', 'D', 30, 'L', v_listening_part3_id),
            ('Who is listening to the orientation talk?', 'the director of international students',
             'new international students', 'the teachers of international department',
             'all first-year students in the college', 'B', 31, 'L', v_listening_part3_id),
            ('What is the purpose of this talk?', 'to introduce the director for international student affairs',
             'to deal with all international students'' problems.',
             'to inform the importance of using English in class.',
             'to introduce common problems in non-verbal communication.', 'D', 32, 'L', v_listening_part3_id),
            ('According to the speaker, what is body language?', 'It''s the use of verb tenses and modals.',
             'It''s the way to ask for directions', 'It''s the language used in class only.',
             'It''s the language of movements and facial expressions.', 'D', 33, 'L', v_listening_part3_id),
            ('In American culture, ...', 'Eye contact is the same as most cultures.',
             'making eye contact is a sign of disrespect.', 'people don''t look in others'' eyes while talking.',
             'eye contact is considered as a sign of honesty.', 'D', 34, 'L', v_listening_part3_id),
            ('According to the speaker, what is TRUE about handshakes in American Culture?',
             'A handshake shouldn''t be too strong.', 'Handshakes are not common.', 'Handshakes need to be firm.',
             'Shaking hands is not important.', 'C', 35, 'L', v_listening_part3_id);

        --- READING QUESTIONS ---
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer,
                                               question_number, type, part_id)
        VALUES
            -- Passage 1
            ('How many Chinese men start to smoke before the age of 20?', 'one-third', 'two-thirds', 'half',
             'all of them', 'B', 1, 'R', v_reading_part1_id),
            ('What does the word “those men” in paragraph 2 refer to?', 'Men who smoke under the age of 20',
             'Men who smoke above the age of 20', 'Men who give up smoking', 'Men who smoke in public', 'A', 2, 'R',
             v_reading_part1_id),
            ('By 2030, how many men in China may die from smoking every year?', 'one million', 'two million',
             'three million', 'four million', 'B', 3, 'R', v_reading_part1_id),
            ('In many areas of China, when do men usually smoke?', 'Before a meal', 'After a meal',
             'Before they go to sleep', 'When they get up', 'B', 4, 'R', v_reading_part1_id),
            ('According to WHO, only ______ of Chinese adults can list bad effects of smoking.', 'one-third',
             'one-fourth', 'one-fifth', 'a half', 'B', 5, 'R', v_reading_part1_id),
            ('“Beijing” refers to ..........', 'China', 'The city of Beijing', 'The Chinese government',
             'People who live in Beijing', 'B', 6, 'R', v_reading_part1_id),
            ('What is Richard Peto’s attitude toward smoking in China?',
             'He doesn’t believe that people will give up smoking', 'He is disappointed with the Chinese government.',
             'He thinks that people possibly stop smoking if they see reasons.',
             'He is sure about the rise of future deaths in China.', 'C', 7, 'R', v_reading_part1_id),
            ('Which of the following words does the word “hamper” have closest meaning to?', 'basket', 'assist',
             'prohibit', 'restrict', 'D', 8, 'R', v_reading_part1_id),
            ('What is the writer’s purpose?', 'To argue over smoking policy in China', 'To support smoking in China',
             'To warn and prevent smoking in China', 'To report the result of a research paper', 'C', 9, 'R',
             v_reading_part1_id),
            ('What does the writer imply about Chinese government?', 'They do not want to stop people from smoking.',
             'They have tried to stop people from smoking in public but with little success.',
             'They have tried to close tobacco companies.', 'They do not care about smoking.', 'B', 10, 'R',
             v_reading_part1_id),
            -- Passage 2
            ('The word “we” in paragraph 2 refers to .........', 'humans', 'economists, sociologists, and politicians',
             'animals', 'scientists', 'A', 11, 'R', v_reading_part2_id),
            ('According to paragraph 2, how many degrees could the Earth warm up?', '2.5', '2.5 or 10', '10',
             'from 2.5 to 10', 'D', 12, 'R', v_reading_part2_id),
            ('According to paragraph 3, why should we stabilize GHG concentrations around 450-550 parts per million?',
             'to avoid the most serious effects of climate change', 'to avoid all damaging impacts of climate change',
             'to mend the most damaging impacts of climate change', 'to stop climate change', 'A', 13, 'R',
             v_reading_part2_id),
            ('What does “which” in paragraph 3 refer to?', 'current concentrations',
             'that current concentrations are about 380 ppm', '380 ppm', 'ppm', 'B', 14, 'R', v_reading_part2_id),
            ('Why does the author mention Stephen Pacala and Robert Socolow?',
             'To introduce two researchers in the field',
             'To proves that researchers are working to reduce GHG emission',
             'To introduce one way to reduce GHG emission', 'To introduce Princeton University', 'C', 15, 'R',
             v_reading_part2_id),
            ('What stabilization wedges are NOT mentioned in the passage?', 'create environment-friendly materials',
             'capture and store carbon dioxide underground', 'increase the use of renewable energy', 'grow more trees',
             'A', 16, 'R', v_reading_part2_id),
            ('What does “them” refer to?', 'researchers', 'humans', 'renewable resources', 'wedges', 'D', 17, 'R',
             v_reading_part2_id),
            ('What is the best title for this passage?', 'Arguments over Global Warming',
             'Global Warming and its Causes', 'Global Warming Solutions', 'Global Warming’s Effect on Earth', 'C', 18,
             'R', v_reading_part2_id),
            ('“Sequestering” has closest meaning to ..........', 'absorb', 'isolate', 'release', 'emit', 'A', 19, 'R',
             v_reading_part2_id),
            ('Why does the writer mention “drawbacks” in the last paragraph?',
             'To introduce the disadvantages of solutions in the following paragraph',
             'To emphasize the disadvantages of the solutions in the previous paragraph',
             'To recommend readers not to use the solutions',
             'To emphasize the advantages of the solutions in different contexts', 'D', 20, 'R',
             v_reading_part2_id),
            -- Passage 3
            ('According to paragraph 2, the process of visual perception .........', 'is not the same for all people',
             'begins with patterns of light', 'is not very scientific', 'requires other senses to function', 'A', 21,
             'R', v_reading_part3_id),
            ('What did Matisse reinterpret?', 'A goddess from mythology', 'A painting by another artist',
             'An ancient sculpture', 'A man in history', 'C', 22, 'R', v_reading_part3_id),
            ('The word “them” in the last paragraph refers to ........', 'each attentive observer',
             'thoughts and emotions', 'a lifetime of experiences', 'great works of art', 'D', 23, 'R',
             v_reading_part3_id),
            ('The word “bequeath” in the passage is closest in meaning to .............', 'make out', 'pass on',
             'look over', 'take in', 'B', 24, 'R', v_reading_part3_id),
            ('The author mentions all of the following ways to enhance the appreciation of art EXCEPT ......',
             'understanding the artistic process', 'becoming familiar with the history',
             'experiencing the art by copying', 'knowing about the life of the artist', 'C', 25, 'R',
             v_reading_part3_id),
            ('What is the main topic of this passage?', 'Visual perception of sensory material',
             'The historical context for artistic expression', 'Studying Van Gogh''s The Starry Night',
             'The appreciation of works of art', 'D', 26, 'R', v_reading_part3_id),
            ('Which of the sentences below best expresses the information in the highlighted statement in the passage?',
             'We see images differently because of the mode of perception.',
             'Although we see images differently, the mode of perception is similar.',
             'Since the mode of perception is similar, we see images in the same way.',
             'When the mode of perception is the same, we see the same images', 'B', 27, 'R', v_reading_part3_id),
            ('Why might Van Gogh have painted The Starry Night?', 'To symbolize the journey of life after death',
             'To create a dramatic contrast with the sky', 'To place a strong image in the foreground',
             'To include nature from his early experience', 'A', 28, 'R', v_reading_part3_id),
            ('The word “intrigued” in the passage is closest in meaning to ...........', 'very pleased',
             'very confused', 'very interested', 'very surprised', 'C', 29, 'R', v_reading_part3_id),
            ('What can be inferred from the last paragraph?', 'Greatest artworks are impossible to understand.',
             'The author shows negative feelings toward contemporary art.', 'People need knowledge to understand art.',
             'What we see in art is determined by our emotions, experiences, and thoughts.', 'D', 30, 'R',
             v_reading_part3_id),
            -- Passage 4
            ('How do antibiotics treat infections?', 'They interfere with the reproductive cycle of bacteria.',
             'They construct cell walls to resist bacteria.', 'They inject enzymes that explode in affected cells.',
             'They increase the mitosis of healthy cells', 'A', 31, 'R', v_reading_part4_id),
            ('The word "them" in paragraph 4 refers to ........', 'whatever properties', 'resistant bacteria',
             'their competition', 'those individuals', 'B', 32, 'R', v_reading_part4_id),
            ('The word "anticipated" in the passage is closest in meaning to ......', 'predicted', 'concealed',
             'investigated', 'disregarded', 'A', 33, 'R', v_reading_part4_id),
            ('Which of the following best expresses the main idea of this passage?', 'The "miracle drug" penicillin',
             'Drug-resistant bacteria', 'Staphylococcus infections', 'Gene therapy treatments', 'B', 34, 'R',
             v_reading_part4_id),
            ('According to paragraph 4, why do some bacteria benefit from antibiotics?',
             'The antibiotic eliminates competing bacteria, allowing resistant bacteria to reproduce.',
             'The resistant bacteria compete with the antibiotic, and the bacteria become stronger.',
             'The competition helps the resistant bacteria to multiply by reproducing with the resistant type.',
             'The properties of the antibiotic are acquired by the bacteria, making it resistant to the competition.',
             'A', 35, 'R', v_reading_part4_id),
            ('The word "complacency" in the passage is closest in meaning to ......', 'consensus of agreement',
             'fear of consequences', 'lack of concern', 'awareness of potential', 'C', 36, 'R', v_reading_part4_id),
            ('Which of the sentences below best expresses the information in the highlighted statement in the passage?',
             'Some antibiotics affect a population of bacteria more efficiently than others.',
             'There are several reasons why some bacteria do not respond to most antibiotics.',
             'The effect of antibiotics on bacteria is to bind them together into one population.',
             'A small number of bacteria in any sample will probably be resistant to a specific antibiotic.', 'D', 37,
             'R', v_reading_part4_id),
            ('The author mentions all of the following reasons for drug resistant bacteria to appear EXCEPT......',
             'there was not enough profit incentive for companies to continue developing new antibiotics',
             'statistically, some drug-resistant bacteria will occur naturally in any large population of bacteria',
             'the newer antibiotics were not as strong and effective as the original penicillin-based drugs',
             'competing bacteria are destroyed by antibiotics, allowing resistant bacteria to prosper.', 'C', 38, 'R',
             v_reading_part4_id),
            ('It can be inferred from the passage that ......',
             'research to develop new antibiotics will not be necessary in the future',
             'the scientific community was not surprised by the resistant strains of bacteria',
             'antibiotics were not very expensive when they are made available commercially',
             'it takes years for a new drug to be made available commercially for consumers', 'D', 39, 'R',
             v_reading_part4_id),
            ('Which of the following statements is NOT a main idea of the passage?',
             'Many strains of bacteria have become resistant to the antibiotics currently available.',
             'Funding for the production of new antibiotics has been allocated to drug companies.',
             'The first antibiotics were very effective in blocking the reproduction of bacteria.',
             'New antibiotics are being developed to combat bacteria that resist the older antibiotics.', 'B', 40, 'R',
             v_reading_part4_id);

    END
$$;