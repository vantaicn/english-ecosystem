-- ================================================================================= --
-- SCRIPT TO INSERT VSTEP TEST 2
-- This script will insert all data for VSTEP Test 2, including all sections,
-- parts, questions, transcripts, and passages.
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
        VALUES ('VSTEP Sample Test 02/07', 'VSTEP')
        RETURNING id INTO v_test_id;

        -- Insert topics for Writing and Speaking parts
        INSERT INTO topics (name, type)
        VALUES ('Favorite day of the week', 'QUESTION')
        RETURNING id INTO v_topic_w1_id;

        INSERT INTO topics (name, type)
        VALUES ('Online shopping vs In-store shopping', 'QUESTION')
        RETURNING id INTO v_topic_w2_id;

        INSERT INTO topics (name, type)
        VALUES ('Hometown and Best Friend', 'QUESTION')
        RETURNING id INTO v_topic_s1_id;

        INSERT INTO topics (name, type)
        VALUES ('Party Planning', 'QUESTION')
        RETURNING id INTO v_topic_s2_id;

        INSERT INTO topics (name, type)
        VALUES ('Free time activity', 'QUESTION')
        RETURNING id INTO v_topic_s3_id;

        -- ================================================================================= --
        -- SECTION 2: INSERT SECTIONS FOR THE TEST
        -- ================================================================================= --

        -- Insert Listening Section
        INSERT INTO vstep_sections (duration_minutes, name, skill, test_id)
        VALUES (40, 'Listening', 'L', v_test_id)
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
        VALUES (12, 'Speaking', 'S', v_test_id)
        RETURNING id INTO v_speaking_section_id;

        -- ================================================================================= --
        -- SECTION 3: INSERT CONTENT FOR EACH SECTION'S PARTS
        -- ================================================================================= --

        --- WRITING PARTS ---
        INSERT INTO vstep_writing_parts (part_number, description, sample, topic_id, section_id)
        VALUES ('1',
                'You should spend about 20 minutes on this task.
Your friend Jane has written you a letter. Part of it says:
"What''s your favorite day of the week? I''d love to hear all about it."
Write an email responding to your friend.
You should write at least 120 words.',
                'Dear Jane,
I was so happy to receive your letter and hear that you are doing well. It has been a while since we last caught up. Regarding your question about my favorite day of the week, I would have to say it is definitely Saturday.
The main reason I love Saturday is that it marks the beginning of the weekend. After a long and stressful week of working hard, Saturday is the time when I can finally switch off my alarm clock and sleep in a little later than usual. It feels incredibly refreshing to wake up without any rush.
Moreover, Saturday is perfect for spending quality time with my family and friends. We often go out for a nice dinner or watch a movie together in the evening. It is also the day I dedicate to my hobbies, such as reading books or going for a run in the park, which helps me recharge my energy.
What about you? Do you prefer the weekend or a specific weekday?
I look forward to hearing from you soon.
Best regards,
Minh',v_topic_w1_id, v_writing_section_id),
               ('2',
                'You should spend about 40 minutes on this task.
Nowadays online shopping becomes more popular than in-store shopping. Is it a positive or a negative development? Give your reasons and examples.
Write an essay to an educated reader to discuss the effect of online shopping.
Include reasons and any relevant examples to support your answer.
You should write at least 250 words',
                'In recent years, the rapid advancement of technology has revolutionized the way people purchase goods, leading to a significant shift from traditional in-store shopping to online shopping. In my opinion, this is a predominantly positive development due to the convenience it offers and the wider variety of choices available to consumers.
First and foremost, the most significant benefit of online shopping is convenience. Unlike physical stores, which have fixed operating hours, online marketplaces are accessible 24/7. This flexibility allows busy individuals to shop whenever they have free time, whether it is late at night or early in the morning, without leaving the comfort of their homes. For example, a working mother can order groceries or clothes for her children during her lunch break simply by using a smartphone app. This saves a tremendous amount of time and effort compared to traveling to a shopping mall, finding parking, and waiting in long queues.
Secondly, online platforms provide customers with better prices and a broader range of products. With just a few clicks, shoppers can compare prices across multiple vendors to find the best deal. Furthermore, e-commerce sites often offer exclusive discounts, vouchers, and global shipping, giving buyers access to products that might not be available locally. For instance, a student in Vietnam can easily purchase a rare book from Amazon in the US, which would be impossible with traditional shopping.
Although some might argue that online shopping lacks the tactile experience of trying on products, flexible return policies and customer reviews have largely mitigated this issue.
In conclusion, the rise of online shopping is a beneficial trend that aligns with the needs of modern life. It not only saves time and money but also empowers consumers with more choices, making it a superior alternative to traditional retail in many aspects.',
                v_topic_w2_id, v_writing_section_id);

        --- SPEAKING PARTS ---
        INSERT INTO vstep_speaking_parts (part_number, name, description, transcript_sample, topic_id, section_id)
        VALUES ('1', 'Social Interaction',
                'Let''s talk about: Your Hometown.
    - When is the best time to come to your hometown? Why?
    - What do you like best about your hometown?
    - Do you think your hometown is the best place to grow up? Why/Why not?

Now, let’s talk about: Your Best Friend.
    - What does your best friend look like?
    - How did you meet your best friend?
    - In your opinion, what is the best quality of a good friend?',
                'Your Hometown.
    - To be honest, the ideal time to visit my hometown is definitely during the dry season, specifically from January to March. The weather is quite pleasant—sunny but not scorching hot. Moreover, this period usually coincides with the Lunar New Year, so the city is decked out with colorful flowers and decorations. Visitors can really immerse themselves in the vibrant, festive atmosphere that you can’t find at any other time of the year.
    - What I find most appealing about my hometown is the sense of community. Even though it’s a developing city with a lot of hustle and bustle, people are genuinely hospitable and helpful. Besides that, the culinary scene is fantastic. You can find mouth-watering street food on almost every corner, which is not only delicious but also incredibly affordable.
    - I have mixed feelings about this. On the one hand, growing up here gives children access to top-notch education and modern amenities like hospitals and entertainment centers. However, on the other hand, the heavy traffic and pollution are major drawbacks. I think a countryside environment might offer a more peaceful childhood closer to nature, whereas my hometown is better for preparing young people for a competitive career.

Your Best Friend.
    - My best friend, Linh, has a very distinctive appearance. She is quite petite with shoulder-length wavy hair. The feature that makes her stand out in a crowd is definitely her smile—she has a radiant smile that can instantly brighten up anyone''s day. She also has a great sense of style, always dressing in a minimalist but chic way.
    - We crossed paths back in high school, about ten years ago. We were assigned to sit next to each other in Literature class. Initially, we didn''t talk much, but then we discovered our shared passion for comic books. We hit it off immediately after that and have been inseparable ever since. It feels like we’ve grown up together.
    - In my view, the most vital quality is trustworthiness. A true friend is someone you can confide in without the fear of being judged. Life is full of ups and downs, so having someone who stays by your side through thick and thin is priceless. Beyond that, I think empathy is crucial—being able to understand and share your feelings makes the bond much stronger.',
                v_topic_s1_id, v_speaking_section_id),
               ('2', 'Solution Discussion',
                'Your friends are going to have a party. Where and when should they have the party?',
                'Well, organizing a party requires careful planning to ensure everyone has a good time. In my opinion, the best option would be to host the party at a buffet restaurant on a Saturday evening.

There are several reasons for this choice. Firstly, regarding the location, a buffet restaurant is incredibly convenient. We wouldn’t have to worry about buying ingredients, cooking, or the most tiring part—cleaning up afterwards. Everyone can choose the food they like, which solves the problem of different dietary preferences.

Secondly, choosing Saturday evening is ideal. Most people are off work or school on Sundays, so they can stay late without worrying about waking up early the next morning. It allows everyone to fully relax and enjoy the atmosphere.

I wouldn''t recommend having the party at home because, although it''s cozy, the preparation and cleaning can be very stressful for the host. Similarly, an outdoor picnic might sound fun, but the weather is often unpredictable, and rain could ruin the entire event.

So, to sum up, a buffet restaurant on a Saturday night is the most practical and enjoyable solution for everyone.',
                v_topic_s2_id, v_speaking_section_id),
               ('3', 'Topic Development', 'Describe an activity you like to do in your free time.',
                'I am going to talk about my favorite leisure activity, which is jogging. In today''s fast-paced world, finding time to relax is essential, and for me, running is the best way to do that.

I usually go jogging in the park near my house for about 30 minutes every late afternoon. I prefer this time of day because the weather is cooler and it’s a great way to wrap up my day.

There are two main reasons why I am keen on this activity. First and foremost, it is beneficial for my physical health. As I have a sedentary job where I sit in front of a computer for hours, jogging helps me stay in shape, burn calories, and improve my cardiovascular system. Since I started this habit, I feel much stronger and more energetic.

Furthermore, it works wonders for my mental well-being. While running, I can listen to my favorite music or podcasts, which allows me to disconnect from work stress and recharge my batteries. It gives me a sense of peace and helps me clear my mind.

In conclusion, jogging is not just a hobby but a vital part of my daily routine. It helps me maintain a healthy work-life balance, and I plan to keep doing it for a long time.',
                v_topic_s3_id, v_speaking_section_id);

        --- LISTENING PARTS ---

        -- Part 1: 8 Short conversations
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('', '1. What colour is Mary’s coat?
A: Hi, Mary. What have you bought?
B: This coat. Do you like it?
A: Yes. Yellow looks good on you.
B: Do you think I can use my blue bag with it?
A: Your brown one will look better.

2. What did the woman repair?
A: Hi. What have you done today?
B: You know that broken shelf above my desk. Well, I repaired it and then I went shopping.
A: What did you buy?
B: A new chair.

3. What are they going to buy for Pam?
A: Last year we gave Pam a book for her birthday. Shall we buy another one this year?
B: I think we should give her a plant or some chocolates.
A: But she doesn’t like sweet things.
B: Let’s get her something to put in her garden. But not a book again.

4. What has the girl lost?
A: Can I help you? You look worried. Is everything alright?
B: Well, I was in the playground about 10 minutes ago with my friends. And I got a call on my mobile phone. I have to get a pen out of my bag to write something down. And I think my purse fell out. I can''t find it now. Do you know anyone has handed it in?
A: You know. You’re not supposed to bring phone to school. Anyway, let me go and check. What color is it?

5. Which sport will the boy do soon at the centre?
A: Have you been to the new water sports centre yet?
B: Oh yes. It’s brilliant. There are two indoor pools. One for underwater diving and one for swimming lessons. And you can also have sailing lessons on the lake.
A: That’s what I’m doing there next weekend, actually. I was hoping to take water skiing lessons but the leaflet says they’re not starting those until next year.

6. Who lives with Josh in his house?
A: Does your house seem empty now as your sister left home.
B: Not really. My grandmother moved into her room and she doesn’t go out much. It’s really nice having her there because my dad never comes home until later and if mother’s out for the evening, grandmother cooks supper for me.

7. What will the girl take with her on holiday?
A: Have you packed for your holiday?
B: No. I need to go shopping before I can do that. Last holiday, my suitcase handles got broken. So I need something new to put my stuff in but suitcases are so heavy to carry.
A: I always take a backpack. You can carry more that way.
B: Yes, I was thinking of getting one at West Bay. But good quality ones are expensive.
A: Perhaps Dad could lend you his. He used it once on a walking holiday and hasn’t used it since.
B: That’s a good idea.

8. Where do the boys decide to go?
A: So we’ve got three hours. Shall we go skateboard in the park? What do you think?
B: Well. There’s little space there which isn’t meant to be good. Oh there’s a new computer game shop which has just opened.
A: Oh, well. I haven’t got enough money to buy a new game anyway.
B: Let’s go and watch a film.
A: Ok. We can go skateboard in anytime.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, section_id)
        VALUES ('uploads/audios/vstep_tests/test2/p1.mp3', '1', v_listening_tran1_id, v_listening_section_id)
        RETURNING id INTO v_listening_part1_id;

        -- Part 2: 3 Conversations
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('You will hear a journalist interviewing Geoff Thompson, a British sportsman.', 'Journalist: Good evening, Geoff.
Geoff: Hi.
Journalist: Perhaps you could tell me a bit about your background. Where are you from exactly?
Geoff: Well, I was actually born in 1958, up in the north of England. My parents came to live in Britain after the war.
Journalist: It sounds great.
Geoff: We moved south to London after that. We were completely broke and I did all sorts of odd jobs to try and make money.
Journalist: Goodness, how dramatic! But?...
Geoff: But I was lucky – I discovered karate.
Journalist: Ah! How, exactly?
Geoff: There was a school trip—nothing special really—but we went to this sports centre and I just thought “That’s for me!”.
Journalist: Just like that?
Geoff: Yup. Anyway, I started training. I found myself a Japanese coach and things just happened. I found it came naturally to me and I worked my way up till I found myself in Taiwan for the World Championships. That was in 1982.
Journalist: And you won?
Geoff: Yeah, suddenly I was World Heavyweight Champion. It was great.
Journalist: And you were world champion at that weight five times in all?
Geoff: Yeah, that’s right.
Journalist: And then you retired?
Geoff: Well, I didn’t have much choice.
Journalist: And now you’ve got others projects on the go all around the country and even abroad?
Geoff: Mm… yeah… we’re going from strength to strength.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('You will hear a man telephoning to talk about the job in a hotel.', 'Woman: Hello, West Bay Hotel. Can I help you?
Man: Oh, good morning. I''m ringing about your advertisement in the Evening Gazette.
Woman: Is that the one for temporary staff?
Man: That’s right. Could you tell me what kind of staff you are looking for?
Woman: We’re looking for waiters at the moment.
Man: Right. Erm, what are the hours of work?
Woman: There are two different shifts—there’s a day shift from 7 to 2 and a late shift from 4 till 11.
Man: What about time off?
Woman: You get one day off.
Man: Do you know what the rates of pay are?
Woman: Yes, I’ve got them here. You get £5.50 an hour, and that includes a break.
Man: Oh good. Yes, so let’s see. I’d get er, two hundred and twenty one, no, two hundred and thirty one pounds a week?
Woman: You’d also get tips—our guests tend to be quite generous.
Man: Erm, is there a uniform? What about clothes?
Woman: Yes, I forgot to mention that. You need to wear a white shirt, just a plain one, and dark trousers.
Man: Erm, one last thing—I don’t know what the starting date is.
Woman: Just a minute. I think it’s some time around the end of June. Yes, the 28th in time for the summer.
Man: That’s great. I’m available from the 10th. Well, thanks very much for your help.
Woman: You’re welcome. Bye.
Man: Bye.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Listen to part of a conversation at a university library.', 'Man: Hi. May I speak to the… uh, the archives librarian?
Woman: I’m the archives librarian. What can I help you with?
Man: Well, actually, I’m not a student here.
Woman: Are you the… sorry. I don’t remember your name, but the librarian over there asked me about giving someone access to the Jacobson collection. Is that you?
Man: Yes, that’s right. See, my paper is on the development of the coal–mining industry.
Woman: Did your librarian explain what our system is here?
Man: A little. She told me to make sure I brought my college ID so I could get in the door.
Woman: Yes, well, I’ll need to take a copy of it too. Even our own students who look at items from our archive collections have to leave a copy of their ID with us. You’ll also have to sign into the archives room whenever you enter and sign out whenever you leave. There’s a desk. You know, for security.
Man: I’ll be careful.
Woman: Thank you. The other thing is, the things in the Jacobson collection are over 100 years old, so I’ll have to ask you to wear special gloves while handling the books. Also, I’m afraid you won’t be able to photograph anything.
Man: I figured that. Can I… I don’t know, take a picture, or something?
Woman: Well, I can’t let you take a picture. But we have scans images of all the pages in the collection.
Man: Well, I guess given how rare these things are… Okay so you want a copy of my ID, and then can you tell me how to get to the archives room so I can get started?')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test2/p2.mp3', '2', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part2_id;

        -- Part 3: 3 Talks
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('You will hear a presentation about fashion at work.', 'Welcome everybody to this presentation about creating a corporate image for your company. I wonder if, when you came in today, you thought, “Hey, this guy hasn’t got a suit on. This could be an interesting day!” You see, I believe that the way you dress is very important. I decided to come here rather casually dressed not because I wanted to make a fashion statement but because I wanted to let you know that this is not going to be a formal presentation. On the other hand, I want you to work hard and get something out of the day. I’m not wearing shorts and a T-shirt, for instance. So how would you describe the way I’m dressed?
— Smart but casual.
Exactly. But I also believe there are particular occasions when you need to wear a suit such as greeting a client—especially if you expect the client to be wearing one. Which brings me to a recent trend which we’ve picked up from the Americans: “Dress down Friday”. How many of you are dressing more informally on a Friday? Quite a lot of you. How many of you go as far as wearing jeans? Not so many. Probably many of that small group work in the IT sector? I thought so.
So you see it’s not just the day of the week or what clients may expect of you, it’s the business you''re in. If, for example, you work in a bank you’re probably going to be in a dark suit every day of the week. And then there are those of us who are expected to wear a uniform. What you are doing here is providing a service. Customers and the general public feel reassured about someone in a uniform.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Listen to a man talking about sleeping habits.', 'Do you get enough sleep at night? Do you ever feel tired during school? You may not be the only one. According to the National Sleep Foundation, kids aren’t getting enough sleep. And it’s affecting how they do in school.
Experts say that kids need about ten hours of sleep each night. Your body needs sleep so it can rest for the next day. Animals need sleep to stay healthy. Cats and dogs sleep for about fifteen hours each day!
Sleep is also important for your brain. Just like your body, your brain needs a little vacation every night. Without enough sleep, students can’t learn as well. They cannot pay attention, follow directions, or solve problems as well. Also, tired kids act in ways that they usually don’t. They can easily get angry with their friends or get in trouble in class.
Scientists at the National Sleep Foundation talked to 1,400 kids. They asked them about their sleeping habits. They found that about seventy percent of kids were not getting enough sleep. The scientists think that soda and television are part of the reason. Drinks like cola, coffee, and tea have caffeine in them. Caffeine makes people stay awake. Kids who had drinks with caffeine got less sleep than other kids. Television is also a problem. When kids watch too much TV, they have to stay up later to finish their homework. Scientists also found that many kids had a TV in their room. These kids often stayed up late to watch a show.
So what can you do to make sure that you get enough sleep? Try not to drink anything with caffeine, especially at night. Sleep experts suggest that you try to go to bed at the same time every night. Don’t do anything exciting before you go to bed. For instance, don’t watch a scary movie or exercise. Try to do something relaxing, like reading a book or listening to quiet music.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Listen to a woman talking about northern lights.', 'If you have ever seen the northern lights, you know that they are one of the most beautiful sights. People often seeing a faint glow appear on the horizon in the night sky. They may see wonderful colors such as green, red, blue, or purple stretch the sky. The shape of the northern lights can be straight lines, or it may be curved like the letter S, or round, just like a wheel. The colored lights and shapes move across the night sky, like ocean waves. No matter what the color or shape is, the northern lights are truly an amazing sight.
Many people know them by their common name "the northern lights." But do you know the meaning of the real name? The scientific name for the northern lights from Latin. It is aurora borealis. In English, the Latin word aurora translates to "dawn," which means "early morning." The Latin word borealis means "northern." So aurora borealis can be translated as "northern dawn," which describes the look of the northern sky in the very early morning.
If you have never seen aurora borealis, you are not alone. This natural phenomenon is not common in most parts of the world. In fact, many people travel or go on tours to places where they can see the northern lights. Where are these places? The best place to see aurora borealis is near the North Pole - the northernmost point of Earth - especially in areas such as northern Greenland, Scandinavia, and Alaska.
Many years ago, before modern science, people developed stories, myths, and legends to explain natural phenomena such as aurora borealis. Finnish people called them "fox fires," and believed the lights were caused when foxes made fires to keep warm. The Inuit people of northern Canada and Greenland believed that the aurora was the dance of animal spirits such as deer, seals, and whales. Other people thought the northern lights were similar to a neon sign. Gas travels along magnetic lines. The lights were caused by particles - electrons - collide with gas atoms, causing the atoms to give off light. The result is the amazing sweeps and waves of color that you can see. It''s a wonderful sight if you happen to be in the right place at the right time.')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test2/p3.mp3', '3', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part3_id;

        --- READING PARTS ---
        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('1', 'Doctors treat patients for free at clinic in Ha Noi',
                'For 20 years, Dang Thi Nhan, 67, has been waking up about 30 minutes earlier each day to bake cakes or prepare tea for two retired doctors in a clinic near her house in Ha Noi''s Giap Bat Ward. That is all Nhan can offer as thanks to doctors who provide free health checks for herself, her paralysed husband and their 43-year-old disabled son. "If one day they cannot take care of themselves and need some one to look after, I will do it voluntarily till the day they are gone," Nhan said.
The small clinic, situated on Kim Dong Street, has become familiar to many people in Ha Noi. It was established in 1992 by Dr Truong Thi Hoi To, 84, a former principal of Nam Dinh Medical College, Le Thi Soc, 87, a retired nurse from Saint Paul Municipal Hospital, and Le Thanh Thuoc, the late deputy director of the Viet Nam National Cancer Hospital, who died last year. The clinic used to open every Monday and Thursday. However, after doctor Thuoc died and due to the deteriorating health of the two other medics, the clinic now only opens on Monday mornings at 8 am. Patients not only receive health checks, but they also receive free medicine. A
Since 2014, the clinic has treated about 8,500 patients, according to Giap Bat ward''s Red Cross Association. On its first days, the clinic faced numerous difficulties due to lack of money. Mrs. To, founder of the clinic, had to spend her own pension and encourage her children and relatives to donate money to purchase medical equipment and medicine. The clinic also had to relocate seven times as To and her co-workers could not afford high rents. Despite these difficulties, they never thought of giving up. "Being able to help my patients brings me unspeakable joy. This is also my life target. It warms my heart to see the happy faces of the patients," To said. B
Tran Thi Toan, 64, a patient from Nam Dinh Province, now works as a servant in Ha Noi. She is grateful to doctor To and nurse Soc not just for the free treatment, but for their caring manner. Toan said: "They give me meticulous treatment and clear, detailed instruction as well as advise me on a healthy and happy lifestyle". Toan feels shy about her job, so the doctors'' care and compassionate attitude have become her inspiration in life. C
To the doctors, the most precious thing they receive from their patients is confidence in their skills, which can only be achieved through ethics and medical excellence. "The success of a doctor does not lies in how much money they earn, but how many people they help", Soc said. Sharing Soc''s opinion, To said that "Medical practitioners should not consider their profession as a tool to get rich. They should not benefit from their patients'' pain. Patients come first, not money." D',
                v_reading_section_id)
        RETURNING id INTO v_reading_part1_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('2', 'To Get a Job in Your 50s, Maintain Friendships in Your 40s',
                'We hear it all the time: People who are over 50 take longer to find jobs than younger people. Connie Wanberg, a professor at the Carlson School of Management at the University of Minnesota, had long heard gloom-and-doom stories to that effect, but she wondered how strong the data was to support them.
Very, as it turned out. According to a study by Professor Wanberg and others, job seekers over 50 were unemployed 5.8 weeks longer than those from the ages of 30 to 49. That number rose to 10.6 weeks when the comparison group was from 20 to 29. Professor Wanberg and three other researchers - Darla J. Hamann, Ruth Kanfer and Zhen Zhang - arrived at those numbers by analyzing and synthesizing hundreds of studies by economists, sociologists and psychologists.
But it is important not to jump to conclusions about the cause, Professor Wanberg said. "It''s not very unusual for everybody to think that the reason for the difficulty in finding jobs at 50s is discrimination," she said. That can sometimes be the case, but the reality is that the behavior required to find work does not play to many older people''s strengths. Once they become aware of this, they can act to compensate.
In their study, the researchers found that older people on average had smaller social networks than younger people, Professor Wanberg said. This is not necessarily bad - as we age, many of us find that the quality of our relationships is more important than the quantity. But in the job search process, the number of connections we maintain in our professional and personal networks is often critical.
As people age, they also tend to stay in the same job longer, consistent with a pattern of wanting to put down roots. During that time, the skill''s people have learned and the job search strategies they once used may become outdated — especially as technology evolves ever more quickly.
The cure for these drawbacks is fairly straightforward. Once you hit your early 40s, even if you are not looking for a job, work to learn new skills and stretch yourself, Professor Wanberg said. Also, keep your networks strong by staying in touch with former colleagues and classmates, along with current co-workers and clients whom you don''t see regularly, she said.
Finding a job after 50 doesn''t have to be as discouraging as it is often portrayed to be, Professor Wanberg said. Just recognize that some of the obstacles you face are inherent to the aging process, she said. She stressed that her findings reflected only averages and that individual behavior varies greatly. Certainly, many older people maintain wide social circles and often learn skills. But in general, older job seekers must take more steps to find employment than younger ones, she said.
Once older workers do find a new employer, they can use their knowledge, wisdom and emotional intelligence — qualities that older people often possess in abundance — to thrive in their new positions.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part2_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('3', 'MARY''S FIRST JOB',
                'When I was just fifteen, my father purchased an old hostel in the country where we lived and decided to turn it into a luxury hotel. At the early stages of the hotel, he experimented with everything. None of us had ever worked in a hotel before, but my dad had a vision of what guests wanted. His standards were extremely high and he believed that to reach those standards the most important thing was work.
For a month that summer I worked as a waitress at breakfast and dinner. As part of the job I had to lay the tables in the dining room beforehand and clean up afterwards. This gave me the middle of the day free for studying because my school report predictably had not lived up to my father''s high expectations.
Like all the other waitresses, I was equipped with a neat uniform and told to treat the guests as though they were special visitors in my own home. Although I felt more like a stranger in theirs, I did not express my feelings. Instead I concentrated on doing the job as well as, if not better than, the older girls.
In the kitchen I learned how to deal with Gordon, the chef, who I found rather daunting. He had an impressive chef''s hat and a terrifying ability to lose his temper and get violent for no clear reason. I avoided close contact with him and always grabbed the dishes he gave me with a cold look on my face. Then, as I walked from the kitchen to the dining room, my cold expression used to change into a charming smile.
I found waiting at breakfast was more enjoyable than at dinner. The guests came wandering into the dining room from seven-thirty onwards, staring with pleasure at the view of the sea and the islands through the dining room window. I always made sure that everyone got their order quickly and I enjoyed getting on well with the people at each table.
In the evenings it was funny how differently people behaved; they talked with louder, less friendly voices, and did not always return my smile. However, that all changed when Dad created a special role for me which improved my status considerably.
I started by making simple cakes for guests'' picnics and soon progressed to more elaborate cakes for afternoon teas. I found that recipes were easy to follow and it was amusing to improvise. This led to a nightly event known as Mary’s Sweet Trolley. I used to enter the dining room every evening pushing a trolley carrying an extraordinary collection of puddings, cakes and other desserts. Most of them were of my own invention, I had cooked them all myself, and some were undeniably strange.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part3_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('4', 'Potash',
                'Potash (the old name for potassium carbonate) is one of the two alkalis (the other being soda, sodium carbonate) that were used from remote antiquity in the making of glass, and from the early Middle Ages in the making of soap: the former being the product of heating a mixture of alkali and sand, the latter a product of alkali and vegetable oil. Their importance in the communities of colonial North America need hardly be stressed.
Potash and soda are not interchangeable for all purposes, but for glass- or soap-making either would do. Soda was obtained largely from the ashes of certain Mediterranean sea plants, potash from those of inland vegetation. Hence potash was more familiar to the early European settlers of the North American continent.
The settlement at Jamestown in Virginia was in many ways a microcosm of the economy of colonial North America, and potash was one of its first concerns. It was required for the glassworks, the first factory in the British colonies, and was produced in sufficient quantity to permit the inclusion of potash in the first cargo shipped out of Jamestown. The second ship to arrive in the settlement from England included among its passengers experts in potash making.
The method of making potash was simple enough. Logs was piled up and burned in the open, and the ashes collected. The ashes were placed in a barrel with holes in the bottom, and water was poured over them. The solution draining from the barrel was boiled down in iron kettles. The resulting mass was further heated to fuse the mass into what was called potash.
In North America, potash making quickly became an adjunct to the clearing of land for agriculture, for it was estimated that as much as half the cost of clearing land could be recovered by the sale of potash. Some potash was exported from Maine and New Hampshire in the seventeenth century, but the market turned out to be mainly domestic, consisting mostly of shipments from the northern to the southern colonies. For despite the beginning of the trade at Jamestown and such encouragements as a series of acts to encourage the making of potash, beginning in 1707 in South Carolina, the softwoods in the South proved to be poor sources of the substance.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part4_id;

        -- ================================================================================= --
        -- SECTION 4: INSERT MULTIPLE CHOICE QUESTIONS
        -- ================================================================================= --

        --- LISTENING QUESTIONS ---
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer, question_number, type, explanation, part_id)
        VALUES
            -- Part 1
            ('What colour is Mary’s coat?', 'yellow', 'blue', 'brown', 'black', 'A', 1, 'L', '1. What colour is Mary’s coat?
 A: Hi, Mary. What have you bought?
 B: This coat. Do you like it?
 A: Yes. Yellow looks good on you.
 B: Do you think I can use my blue bag with it?
 A: Your brown one will look better.', v_listening_part1_id),
            ('What did the woman repair?', 'chair', 'shelf', 'desk', 'bed', 'B', 2, 'L', '2. What did the woman repair?
 A: Hi. What have you done today?
 B: You know that broken shelf above my desk. Well, I repaired it and then I went shopping.
 A: What did you buy?
 B: A new chair.', v_listening_part1_id),
            ('What are they going to buy for Pam?', 'a book', 'a plant', 'some chocolates', 'candies', 'B', 3, 'L',
             '3. What are they going to buy for Pam?
 A: Last year we gave Pam a book for her birthday. Shall we buy another one this year?
 B: I think we should give her a plant or some chocolates.
 A: But she doesn’t like sweet things.
 B: Let’s get her something to put in her garden. But not a book again.', v_listening_part1_id),
            ('What has the girl lost?', 'mobile phone', 'purse', 'pen', 'bag', 'B', 4, 'L',
             '4. What has the girl lost?
 A: Can I help you? You look worried. Is everything alright?
 B: Well, I was in the playground about 10 minutes ago with my friends. And I got a call on my mobile phone. I have to get a pen out of my bag to write something down. And I think my purse fell out. I can''t find it now. Do you know anyone has handed it in?
 A: You know. You’re not supposed to bring phone to school. Anyway, let me go and check. What color is it?', v_listening_part1_id),
            ('Which sport will the boy do soon at the centre?', 'waterskiing', 'diving', 'sailing', 'swimming', 'C', 5, 'L',
             '5. Which sport will the boy do soon at the centre?
 A: Have you been to the new water sports centre yet?
 B: Oh yes. It’s brilliant. There are two indoor pools. One for underwater diving and one for swimming lessons. And you can also have sailing lessons on the lake.
 A: That’s what I’m doing there next weekend, actually. I was hoping to take water skiing lessons but the leaflet says they’re not starting those until next year.', v_listening_part1_id),
            ('Who lives with Josh in his house?', 'his grandmother', 'his father', 'his sister', 'his mother', 'A', 6, 'L',
             '6. Who lives with Josh in his house?
 A: Does your house seem empty now as your sister left home.
 B: Not really. My grandmother moved into her room and she doesn’t go out much. It’s really nice having her there because my dad never comes home until later and if mother’s out for the evening, grandmother cooks supper for me.', v_listening_part1_id),
            ('What will the girl take with her on holiday?', 'suitcase', 'sports bag', 'backpack', 'overhead bag', 'B', 7, 'L',
             '7. What will the girl take with her on holiday?
 A: Have you packed for your holiday?
 B: No. I need to go shopping before I can do that. Last holiday, my suitcase handles got broken. So I need something new to put my stuff in but suitcases are so heavy to carry.
 A: I always take a backpack. You can carry more that way.
 B: Yes, I was thinking of getting one at West Bay. But good quality ones are expensive.
 A: Perhaps Dad could lend you his. He used it once on a walking holiday and hasn’t used it since.
 B: That’s a good idea.', v_listening_part1_id),
            ('Where do the boys decide to go?', 'cinema', 'game store', 'park', 'library', 'A', 8, 'L',
             '8. Where do the boys decide to go?
 A: So we’ve got three hours. Shall we go skateboard in the park? What do you think?
 B: Well. There’s little space there which isn’t meant to be good. Oh there’s a new computer game shop which has just opened.
 A: Oh, well. I haven’t got enough money to buy a new game anyway.
 B: Let’s go and watch a film.
 A: Ok. We can go skateboard in anytime.', v_listening_part1_id);

        -- Part 2
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer, question_number, type, part_id)
        VALUES
            ('Where was Geoff Thompson born?', 'In London.', 'In the North of England.', 'In the South of London.', 'In Britain.', 'B', 9, 'L', v_listening_part2_id),
            ('How did he know about karate?', 'He discovered karate by himself.', 'He’s interested in karate owning to a sports center during a school visit.', 'His friend introduced it to him.', 'He knew it when moving to London.', 'B', 10, 'L', v_listening_part2_id),
            ('When did he take part in the World Championships in Taiwan?', 'In 1972.', 'In 1980.', 'In 1982.', 'After starting training with a British coach.', 'C', 11, 'L', v_listening_part2_id),
            ('How many times has he got the World Champion?', 'Two times.', 'Three times.', 'Four times.', 'Five times.', 'D', 12, 'L', v_listening_part2_id),
            ('Which position does this hotel need?', 'A temporary staff.', 'A stable staff.', 'A part-time receptionist.', 'A full-time waiter.', 'A', 13, 'L', v_listening_part2_id),
            ('What about the hour of work?', 'There are two shifts and two days off.', 'There are two shifts and one day off.', 'There’s a day shift from 7 to 2 and a late shift from 4 till 11.', 'There is only afternoon shift.', 'B', 14, 'L', v_listening_part2_id),
            ('What does the woman mention about the uniform?', 'It’s prepared by the hotel.', 'He needs to wear dark clothes.', 'He needs a white shirt and dark trousers.', 'He needs wear uniform five days a week.', 'C', 15, 'L', v_listening_part2_id),
            ('When does he start his job?', 'At the end of May.', 'On the 10th of May.', 'On the 10th of June.', 'On the 28th of June.', 'D', 16, 'L', v_listening_part2_id),
            ('What does the man plan to write his paper on?', 'The preservation of old books.', 'The local coal industry.', 'The famous archives librarian.', 'The collection of rare books.', 'B', 17, 'L', v_listening_part2_id),
            ('What security procedures does the librarian tell the man he must follow?', 'Show her his note cards before leaving.', 'Show her his ID card.', 'Pay a fee.', 'Allow his ID card to be copied; sign in and out of the archives room.', 'D', 18, 'L', v_listening_part2_id),
            ('Why did the librarian mention the age of the books?', 'They need to be handled with gloves.', 'The man can only look at photographs of them.', 'They were added to the collection recently.', 'They are value books.', 'A', 19, 'L', v_listening_part2_id),
            ('How did the man collect his needed information about his paper?', 'He took a picture.', 'He scanned these images.', 'He could just look them.', 'He photocopied these books.', 'A', 20, 'L', v_listening_part2_id);

        -- Part 3
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer, question_number, type, part_id)
        VALUES
            ('The presenter doesn’t wear a suit because ....', 'He is not an important person.', 'He wants to talk about different fashion trend.', 'The presentation is not formal.', 'He works for a fashion company.', 'C', 21, 'L', v_listening_part3_id),
            ('According to the speaker, which statement is TRUE?', 'It’s important to look casually-dressed in public.', 'A suit is necessary when meeting clients.', 'Wearing shorts is OK, sometimes.', 'Nobody can describe the way he’s dressed.', 'B', 22, 'L', v_listening_part3_id),
            ('What does the phrase "Dress-down Fridays" mean?', 'Employees must wear fashionable clothes on Fridays.', 'Employees can wear anything they want on Fridays.', 'Employees are allowed to wear informally on Fridays.', 'Employees are required to wear special clothes on Fridays.', 'C', 23, 'L', v_listening_part3_id),
            ('According to the speaker, who may be the most informal dressers?', 'People working in IT', 'People working in banks', 'People working in customer services', 'People working with clients', 'A', 24, 'L', v_listening_part3_id),
            ('What does a customer feel about a man in uniform?', 'reliable', 'recognized', 'expertised', 'reassured', 'D', 25, 'L', v_listening_part3_id),
            ('How many hours of sleep do experts suggest for kids?', 'Ten', 'About fifteen', '1,400', '70', 'A', 26, 'L', v_listening_part3_id),
            ('According to the speaker, why is sleep important for the brain?', 'Sleep generates dreams so brain can relax.', 'Brain can rest in a sleep.', 'Sleep can save energy for the brain.', 'Sleep improves the effectiveness of the brain.', 'B', 27, 'L', v_listening_part3_id),
            ('Why don’t the students learn well when they are tired?', 'They can’t finish their homework.', 'They can’t deal with troubles in class.', 'They get very excited.', 'They can’t pay attention very well.', 'D', 28, 'L', v_listening_part3_id),
            ('Which is NOT a reason for poor sleep?', 'drinking soda', 'playing computer games', 'staying up late', 'exercising before sleep', 'D', 29, 'L', v_listening_part3_id),
            ('What should students try to do each night?', 'Watch a scary movie', 'Drink some hot tea', 'Go to bed at a regular time', 'relax with a TV show', 'C', 30, 'L', v_listening_part3_id),
            ('Which is NOT the shape of the northern lights?', 'a straight line', 'a curved line', 'a round shape', 'an oval shape', 'D', 31, 'L', v_listening_part3_id),
            ('What does "aurora borealis" exactly mean?', 'northern lights', 'northern dawn', 'northern sky', 'early morning lights', 'B', 32, 'L', v_listening_part3_id),
            ('Where is the best place to see the northern lights?', 'The northernmost point of Earth', 'The north of Poland', 'Anywhere in Scandinavian countries', 'Most parts of the world', 'A', 33, 'L', v_listening_part3_id),
            ('What is one of the stories developed by people before modern science?', 'The lights were caused by foxes.', 'The lights were the dance of animals.', 'The lights appeared when people.', 'The lights came from fires of northern gods.', 'A', 34, 'L', v_listening_part3_id),
            ('Which of the following is NOT mentioned in this talk?', 'A description of the lights', 'The scientific explanation for the lights', 'The discovery of the lights', 'Beliefs about the lights', 'C', 35, 'L', v_listening_part3_id);

        --- READING QUESTIONS ---
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer, explanation, question_number, type, part_id)
        VALUES
            -- Passage 1
            ('How old was Dang Thi Nhan when she first started to bake cakes or prepare tea for the two doctors?', '20', '67', '43', '47', 'D',
           'Bài đọc nêu bà Nhàn hiện 67 tuổi ("Dang Thi Nhan, 67") và đã làm việc này được 20 năm ("For 20 years"). Vậy tuổi bắt đầu là: $67 - 20 = 47$.',  1, 'R', v_reading_part1_id),
            ('The word "they" in paragraph 1 refers to....', 'two doctors', 'husband and son', 'health checks', 'cakes', 'A',
            'Trong câu "If one day they cannot take care of themselves...", từ "they" ám chỉ hai vị bác sĩ ("two retired doctors") mà bà Nhàn đang trả ơn.', 2, 'R', v_reading_part1_id),
            ('The word "late" in paragraph 2 is closest in meaning to....', 'last-minute', 'behind', 'delayed', 'deceased', 'D',
            'Từ "late" khi dùng trước danh hiệu người ("the late deputy director") có nghĩa là "đã cố/đã qua đời". Ngữ cảnh sau đó cũng xác nhận "who died last year".', 3, 'R', v_reading_part1_id),
            ('The word "its" in paragraph 3 refers to...........', 'Red Cross Association', 'the clinic', 'medicine', 'pension', 'B',
            'Câu trước nhắc đến "The small clinic". Câu sau "On its first days..." (Vào những ngày đầu của nó...) ám chỉ phòng khám này.', 4, 'R', v_reading_part1_id),
            ('Who probably did not work in a hospital before retirement?', 'Le Thi Soc', 'Le Thanh Thuoc', 'Truong Thi Hoi To', 'All of them', 'C',
             'Bài đọc giới thiệu bác sĩ Tố là "former principal of Nam Dinh Medical College" (nguyên hiệu trưởng trường Cao đẳng Y tế), trong khi hai người kia làm việc tại bệnh viện (Hospital). Vì vậy, khả năng cao bà làm trong môi trường giáo dục/quản lý hơn là trực tiếp tại bệnh viện trước khi nghỉ hưu.',5, 'R', v_reading_part1_id),
            ('In which lines does the author mention about the bad health condition of the doctors at the clinic?', 'line 5', 'line 13', 'line 23', 'line 28', 'B',
             'Đoạn 2 có câu "...due to the deteriorating health of the two other medics..." (do sức khỏe ngày càng xấu đi của hai nhân viên y tế khác). Ý này nằm khoảng dòng 13.', 6, 'R', v_reading_part1_id),
            ('The word "donate" in paragraph 3 could be best replaced by....', 'give', 'take', 'keep', 'get', 'A',
            '"Donate" nghĩa là quyên góp, ủng hộ, đồng nghĩa với "give" (cho đi).', 7, 'R', v_reading_part1_id),
            ('What has helped Mrs. Tran Thi Toan gain confidence in her life?', 'her job as a servant', 'her gratitude to all doctors', 'her healthy and happy lifestyle', 'doctors'' caring manner and free treatment at clinic', 'D',
             'Bà Toàn biết ơn không chỉ vì chữa trị miễn phí mà còn vì thái độ ân cần ("caring manner"). Câu "doctors'' care and compassionate attitude have become her inspiration" xác nhận điều này.', 8, 'R', v_reading_part1_id),
            ('In which space (marked A, B, C and D in the passage) will the following sentence fit? "They treat me as a close member of their family. There is no discrimination between the rich and the poor. Everyone is treated equally." She added.', 'A', 'B', 'C', 'D', 'C',
             'Vị trí C nằm ngay sau khi bà Toàn nói về sự tận tình của bác sĩ. Câu cần điền "They treat me as a close member..." (Họ đối xử với tôi như người thân...) hoàn toàn khớp với mạch cảm xúc biết ơn của bà Toàn ở đoạn này.',9, 'R', v_reading_part1_id),
            ('The last paragraph indicates Mrs. Soc''s opinion that a doctor is successful if ....', 'he/she earns a lot of money', 'he/she is confident in his/her skills', 'he/she helps a lot of patients', 'he/she benefits from their patients'' pain', 'C',
             'Câu cuối cùng của đoạn cuối: "The success of a doctor does not lies in how much money they earn, but how many people they help".',10, 'R', v_reading_part1_id),

            -- Passage 2
            ('The word "gloom-and-doom" in the first paragraph could be best replaced by', 'hopeless', 'interesting', 'cheerful', 'strange', 'A',
            '"Gloom-and-doom" là thành ngữ chỉ sự bi quan, tuyệt vọng, đồng nghĩa với "hopeless"',  11, 'R', v_reading_part2_id),
            ('According to the study, which age group has the least unemployed time?', 'less than 20', 'from 20 to 29', 'from 30 to 49', 'over 50', 'B',
             'Bài đọc nói nhóm trên 50 tuổi thất nghiệp lâu hơn nhóm 30-49 là 5.8 tuần, nhưng lâu hơn nhóm 20-29 tới 10.6 tuần. Điều này ngụ ý nhóm 20-29 tìm được việc nhanh nhất (thời gian thất nghiệp ngắn nhất).',12, 'R', v_reading_part2_id),
            ('In the third paragraph, what best paraphrases the sentence "It''s not very unusual for everybody to think that the reason for the difficulty in finding jobs at 50s is discrimination"?', 'People do not usually think about the cause of discrimination in finding jobs at 50s.', 'People do not usually think that discrimination is the reason for the difficulty at 50s.', 'People commonly believe that finding jobs at 50s causes discrimination.', 'People commonly believe that discrimination makes finding jobs at 50s difficult.', 'D',
             'Câu gốc: "It''s not very unusual for everybody to think that..." (Không lạ khi mọi người nghĩ rằng...). Ý là mọi người thường tin rằng sự phân biệt đối xử (discrimination) là nguyên nhân gây khó khăn.',13, 'R', v_reading_part2_id),
            ('The word "their" in paragraph 4 refers to ............', 'the researchers', 'older people', 'social networks', 'younger people', 'A',
            '"In their study..." (Trong nghiên cứu của họ). "Họ" ở đây là các nhà nghiên cứu (Professor Wanberg và cộng sự) được nhắc đến ngay trước đó.', 14, 'R', v_reading_part2_id),
            ('The word "critical" in paragraph 4 could be best replaced by', 'huge', 'demanding', 'trivial', 'important', 'D',
             'Trong ngữ cảnh "is often critical", từ "critical" có nghĩa là then chốt, rất quan trọng (= important).',15, 'R', v_reading_part2_id),
            ('What advice does Professor Wanberg give to over 50 year-old job seekers when they are still at early 40s?', 'maintaining small but strong social networks', 'becoming aware of their strengths', 'learning new skills and keeping wide social circles', 'staying in the same job longer', 'C',
             'Đoạn 6 khuyên: "Once you hit your early 40s... work to learn new skills... keep your networks strong".',16, 'R', v_reading_part2_id),
            ('The word "these drawbacks" in paragraph 6 refers to', 'outdated skills and job search strategies', 'small numbers of connection networks', 'lost social circles with co-workers and clients', 'low quality and small quantity of relationships', 'A',
             '"These drawbacks" (những hạn chế này) ám chỉ các vấn đề được nêu ở đoạn trước: kỹ năng và chiến lược tìm việc trở nên lỗi thời ("outdated").',17, 'R', v_reading_part2_id),
            ('What of the following statements is not true according to the passage?', 'Finding a job after 50 is not at all hopeless', 'Older people hardly learn new skills and maintain wide social networks', 'Older people often have many good qualities', 'Findings of the study does not hold true for all older people', 'B',
             'Đây là câu KHÔNG ĐÚNG. Bài đọc nói: "Certainly, many older people maintain wide social circles and often learn skills" (Chắc chắn, nhiều người lớn tuổi vẫn duy trì quan hệ rộng và học kỹ năng). Dùng từ "hardly" (hầu như không) là sai.',18, 'R', v_reading_part2_id),
            ('Which of the following would best describe Professor Wanberg''s attitude towards finding a job after 50?', 'hopeless', 'frustrated', 'optimistic', 'discouraging', 'C',
             'Thái độ của giáo sư là lạc quan: "Finding a job after 50 doesn''t have to be as discouraging..." (Tìm việc sau tuổi 50 không nhất thiết phải nản lòng như người ta tưởng...).',19, 'R', v_reading_part2_id),
            ('What is the purpose of this passage?', 'To report the difficulties of finding jobs at 50s.', 'To discuss the advantages and disadvantages of 50 year-old job seekers.', 'To warn people against skipping jobs at later ages.', 'To raise awareness on the importance of maintaining social connections and learning new skills at early stages.', 'D',
             'Mục đích bài viết là khuyên mọi người nên chuẩn bị kỹ năng và duy trì quan hệ từ sớm (tuổi 40) để dễ tìm việc khi về già.',20, 'R', v_reading_part2_id),

            -- Passage 3
            ('The word “it” in line 2 refers to', 'an old hostel', 'the country', 'a luxury hotel', 'Mary’s first job', 'A',
             '"...purchased an old hostel ... turn it into..." -> "It" thay thế cho "old hostel".',21, 'R', v_reading_part3_id),
            ('What did the people working at the hotel have in common?', 'They knew what the guests expected.', 'They shared all the jobs.', 'They lacked experience.', 'They enjoyed the work.', 'C',
             '"None of us had ever worked in a hotel before" (Chưa ai trong chúng tôi từng làm việc ở khách sạn trước đây).',22, 'R', v_reading_part3_id),
            ('Mary’s working day was organized in order to give her …', 'time for her school work.', 'working experience.', 'time at midday to relax.', 'time to have lunch with her father.', 'A',
             'Mary được nghỉ giữa ngày "free for studying" (rảnh để học bài).',23, 'R', v_reading_part3_id),
            ('In the second paragraph, what best paraphrases the sentence “my school report predictably had not lived up to my father’s high expectations”?', 'The school made a report about my expectations to my father.', 'My father has not satisfied with my results at school.', 'The report from school is highly predictable to my father.', 'My father expects to receive the school report soon.', 'B',
             '"not lived up to my father''s high expectations" (không đáp ứng được kỳ vọng cao của bố) = Bố không hài lòng với kết quả.',24, 'R', v_reading_part3_id),
            ('What does the writer mean by “daunting” in line 16?', 'disgusting', 'frightening', 'interesting', 'strange', 'B',
             'Mary mô tả đầu bếp Gordon có khả năng nổi nóng "terrifying" (đáng sợ). "Daunting" ở đây mang nghĩa gây sợ hãi, e ngại (= frightening).',25, 'R', v_reading_part3_id),
            ('What did Mary do while she walked from the kitchen to the dining room?', 'She smiled at Gordon in a friendly way.', 'She avoided touching Gordon.', 'She checked the food Gordon gave her.', 'She started to look more friendly.', 'D',
             'Khi đi từ bếp ra phòng ăn, "my cold expression used to change into a charming smile" (vẻ mặt lạnh lùng chuyển thành nụ cười duyên dáng).',26, 'R', v_reading_part3_id),
            ('Why did Mary enjoy serving breakfasts more than dinners?', 'She enjoyed the view from the dining room while working.', 'She had a better relationship with the guests.', 'The guests were more punctual than at dinner.', 'She worked more efficiently at breakfast.', 'B',
             'Mary thích phục vụ bữa sáng hơn vì "I enjoyed getting on well with the people" (Thích giao tiếp vui vẻ với mọi người), trong khi buổi tối khách "less friendly".',27, 'R', v_reading_part3_id),
            ('How did Mary’s father improve her position in the hotel?', 'He put her in charge of the restaurant.', 'He asked her to provide entertainment for the guests.', 'He made her responsible for part of dinner.', 'He gave her a special uniform.', 'C',
             'Bố tạo ra vai trò mới "Mary’s Sweet Trolley" vào mỗi buổi tối ("nightly event"). Đây là một phần của bữa tối (tráng miệng).',28, 'R', v_reading_part3_id),
            ('What was special about the food on Mary’s Sweet Trolley?', 'Mary made it following traditional recipes.', 'Mary made the same food for picnics.', 'Mary and Gordon made it together.', 'Mary made most of it without following recipes.', 'D',
             '"Most of them were of my own invention... undeniably strange" (Hầu hết là do tôi tự sáng chế... lạ lùng). Tức là không theo công thức chuẩn.',29, 'R', v_reading_part3_id),
            ('What impression does Mary give of her job throughout the passage?', 'It brought her closer to her father.', 'It was sometimes uncomfortable.', 'It was always enjoyable.', 'It was quite easy to do.', 'B',
             'Dù có lúc vui ("enjoyable"), nhưng Mary cũng gặp nhiều cái khó chịu: sợ đầu bếp, khách buổi tối không thân thiện, cảm thấy như người lạ trong chính nhà mình. "Sometimes uncomfortable" phản ánh đúng nhất bức tranh tổng thể này.',30, 'R', v_reading_part3_id),

            -- Passage 4
            ('What aspect of potash does the passage mainly discuss?', 'How it was made', 'Its value as a product for export', 'How it differs from other alkalis', 'Its importance in colonial North America', 'D',
             'Bài đọc tập trung vào vai trò kinh tế và ứng dụng của Potash tại thuộc địa Bắc Mỹ (Jamestown, xuất khẩu, làm xà phòng/thủy tinh...).',31, 'R', v_reading_part4_id),
            ('All of the following statements are true of both potash and soda EXCEPT …', 'They are alkalis.', 'They are made from sea plants.', 'They are used in making soap.', 'They are used in making glass.', 'B',
             'Câu hỏi tìm ý SAI (EXCEPT). Bài đọc nói Soda làm từ cây biển ("sea plants"), nhưng Potash làm từ cây trong đất liền ("inland vegetation"). Do đó, nói cả hai đều làm từ cây biển là sai.',32, 'R', v_reading_part4_id),
            ('The phrase “the latter” in paragraph 1 refers to', 'alkali', 'glass', 'sand', 'soap', 'D',
             'Cấu trúc "the former... the latter" (cái trước... cái sau). "The former" là glass (nhắc trước), "the latter" là soap (nhắc sau). Đoạn văn mô tả "the latter a product of alkali and vegetable oil" -> Chính là xà phòng.',33, 'R', v_reading_part4_id),
            ('The word “stressed” in paragraph 1 could best be replaced by', 'defined', 'emphasized', 'adjusted', 'mentioned', 'B',
             '"Stressed" trong ngữ cảnh này nghĩa là nhấn mạnh (= emphasized). "Need hardly be stressed" = Không cần phải nhấn mạnh thêm cũng thấy rõ.',34, 'R', v_reading_part4_id),
            ('The word “interchangeable” in paragraph 2 is closest in meaning to', 'convenient', 'identifiable', 'equivalent', 'advantageous', 'C',
             '"Interchangeable" nghĩa là có thể thay thế cho nhau, tương đương nhau (= equivalent).',35, 'R', v_reading_part4_id),
            ('It can be inferred from the passage that potash was more common than soda in colonial North America because …', 'the materials needed for making soda were not readily available', 'making potash required less time than making soda', 'potash was better than soda for making glass and soap', 'the colonial glassworks found soda more difficult to use', 'A',
             'Potash quen thuộc hơn vì nó làm từ "inland vegetation" (cây cối trong đất liền) - nguồn nguyên liệu có sẵn ở Bắc Mỹ, trong khi Soda cần "sea plants" (cây biển) khó kiếm hơn ở vùng đất liền rộng lớn này.',36, 'R', v_reading_part4_id),
            ('According to paragraph 4, all of the following were needed for making potash EXCEPT', 'wood', 'fire', 'sand', 'water', 'C',
             'Câu hỏi tìm cái KHÔNG cần thiết để làm Potash. Quy trình làm Potash (đoạn 4) cần: Logs (gỗ), Fire (lửa để đốt thành tro), Water (nước để lọc). Sand (cát) chỉ được nhắc đến ở đoạn 1 dùng để làm thủy tinh, không phải làm Potash.',37, 'R', v_reading_part4_id),
            ('The word “adjunct” in paragraph 5 is closest in meaning to', 'addition', 'answer', 'problem', 'possibility', 'A',
             '"Adjunct" nghĩa là phần phụ, phần thêm vào (= addition). Làm Potash là việc phụ thêm khi khai hoang đất.',38, 'R', v_reading_part4_id),
            ('According to the passage, a major benefit of making potash was that …', 'it could be exported to Europe in exchange for other goods', 'it helped finance the creation of farms', 'it could be made with a variety of materials', 'it stimulated the development of new ways of glassmaking', 'B',
             '"half the cost of clearing land could be recovered by the sale of potash" (một nửa chi phí khai hoang có thể thu hồi nhờ bán potash). Việc này giúp tài trợ chi phí tạo lập trang trại/nông nghiệp.',39, 'R', v_reading_part4_id),
            ('According to paragraph 5, the softwoods in the South posed which of the following problems?', 'The softwoods were not very plentiful.', 'The softwoods could not be used to build houses.', 'The softwoods were not very marketable.', 'The softwoods were not very useful for making potash.', 'D',
             'Câu cuối bài: "softwoods in the South proved to be poor sources of the substance" (gỗ mềm ở miền Nam là nguồn nguyên liệu kém).',40, 'R', v_reading_part4_id);

    END
$$;