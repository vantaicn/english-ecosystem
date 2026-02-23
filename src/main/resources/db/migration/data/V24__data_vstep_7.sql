-- ================================================================================= --
-- SCRIPT TO INSERT VSTEP TEST 05/05
-- Audio path assumption: uploads/audios/vstep_tests/test12/
-- ================================================================================= --

DO
$$
    DECLARE
        -- IDs cho các thực thể chính
        v_test_id              INTEGER;
        v_topic_w1_id          INTEGER;
        v_topic_w2_id          INTEGER;
        v_topic_s1_id          INTEGER;
        v_topic_s2_id          INTEGER;
        v_topic_s3_id          INTEGER;

        -- IDs cho các Sections
        v_listening_section_id INTEGER;
        v_reading_section_id   INTEGER;
        v_writing_section_id   INTEGER;
        v_speaking_section_id  INTEGER;

        -- IDs cho các Parts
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
        VALUES ('VSTEP Sample Test 05/05', 'VSTEP')
        RETURNING id INTO v_test_id;

        -- Writing Topics
        INSERT INTO topics (name, type) VALUES ('Email Reply to Natalie regarding visit', 'QUESTION') RETURNING id INTO v_topic_w1_id;
        INSERT INTO topics (name, type) VALUES ('Impact of playing computer games', 'QUESTION') RETURNING id INTO v_topic_w2_id;

        -- Speaking Topics
        INSERT INTO topics (name, type) VALUES ('Parties and Your City', 'QUESTION') RETURNING id INTO v_topic_s1_id;
        INSERT INTO topics (name, type) VALUES ('Buying a brand watch (Website, Mall, Phone)', 'QUESTION') RETURNING id INTO v_topic_s2_id;
        INSERT INTO topics (name, type) VALUES ('Factors for success in life', 'QUESTION') RETURNING id INTO v_topic_s3_id;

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
Your English-speaking friend, Natalie sent you an email. Read part of her email below.

Thanks for inviting me to stay with you when I visit your country next month.
I''m not sure how to get to your apartment from the airport. Could you write back giving me some simple directions? What''s the cheapest means of transport?
What will the weather be like when I get there? I''ll need to know which clothes to pack.
Hope to get your early reply.
Natalie

Write a reply to Natalie. In your email, you have to express your excitement of her trip to your country, tell her how to get to your apartment from the airport and what the cheapest means of transport is, and tell her about the weather next month.
You should write at least 120 words.',
                'Hi Natalie,
I was so excited to receive your email! I really can''t wait to welcome you to my country next month. It’s going to be so much fun having you here.
Regarding directions, getting to my apartment from the airport is quite straightforward. The cheapest means of transport is definitely the public bus. You can take Bus Number 07 right outside the arrival terminal; it costs only about $1 and stops just a few blocks from my place. However, if you have heavy luggage, you might prefer a taxi, though it would be more expensive.
As for the weather, next month is the beginning of autumn here. The weather will be quite pleasant, usually sunny but cool with a gentle breeze. You won''t need heavy winter coats, but I suggest packing some light jackets or cardigans for the evenings when it gets a bit chilly. Also, bring comfortable shoes for walking!
Let me know your flight details so I can look out for you.
See you soon!
Best wishes,
[Your Name]',
                v_topic_w1_id, v_writing_section_id),
               ('2',
                'You should spend about 40 minutes on this task.
Write about the following topic:
Nowadays many people have access to computers on a wide basis and a large number of children play computer games. What are the positive and negative impacts of playing computer games and what can be done to minimize the bad effects?
Give reasons for your answer and include any relevant examples from your own experience or knowledge.
You should write at least 250 words.',
                'In the digital age, computer games have become a popular form of entertainment for children. While gaming offers certain benefits, it also poses significant drawbacks. This essay will discuss both the positive and negative impacts of this trend and suggest measures to mitigate the harmful effects.
On the positive side, computer games can aid in skill development. Many strategy and puzzle games require logical thinking, quick reflexes, and problem-solving abilities. For instance, collaborative games can teach children teamwork and communication skills. Furthermore, gaming serves as an effective stress reliever after school hours, allowing children to relax and immerse themselves in creative virtual worlds.
However, the negative impacts are undeniable. The most alarming issue is addiction, which often leads to the neglect of studies and physical activities. Excessive screen time can cause health problems such as eye strain, obesity, and sleep disorders. Moreover, exposure to violent games may desensitize children to aggression, potentially influencing their behavior in real life.
To minimize these bad effects, a balanced approach is essential. Parents play a crucial role by setting strict time limits on gaming—for example, one hour per day. They should also encourage children to participate in outdoor activities or sports to ensure physical well-being. Additionally, parents need to monitor the content of the games to ensure they are age-appropriate. Schools can also contribute by educating students about the risks of gaming addiction.
In conclusion, while computer games can be beneficial for cognitive development and relaxation, they carry risks of addiction and health issues. By implementing parental controls and promoting a balanced lifestyle, we can ensure that children enjoy the benefits of gaming without suffering from its negative consequences.',
                v_topic_w2_id, v_writing_section_id);

        --- SPEAKING ---
        INSERT INTO vstep_speaking_parts (part_number, name, description, transcript_sample, topic_id, section_id)
        VALUES ('1', 'Social Interaction',
                'Let''s talk about parties.
    - Do you enjoy going to a party?
    - What do you usually do at a party?
    - On what occasions do you hold a party?

Let''s talk about your city.
    - Which part of the city do you like best?
    - Why do you like it?
    - Are there any changes you would like to make to the place?',
                'Parties:
    - To be honest, I have mixed feelings. I enjoy intimate gatherings with close friends where we can talk deeply, but I often find loud, crowded parties a bit draining and overwhelming.
    - At a party, I usually spend most of my time chatting with people I know well or trying the food. I''m not really a dancer, so I prefer finding a quiet corner to have a conversation.
    - In my country, we usually hold parties for birthdays, weddings, and traditional holidays like Tet. Personally, I also like to host small get-togethers when I achieve a personal milestone.

My City:
    - The part of the city I like best is the Old Quarter. It has a unique charm with its ancient architecture, narrow streets, and bustling atmosphere that you can''t find anywhere else.
    - I love it because it preserves the cultural heritage of the city. The street food there is amazing, and just walking around gives me a sense of nostalgia and connection to history.
    - If I could change one thing, I would like to improve the traffic situation. It is often very congested during rush hours, and reducing air pollution would make the city much more livable.',
                v_topic_s1_id, v_speaking_section_id),
               ('2', 'Solution Discussion',
                'Situation: You are considering buying a brand watch. There are three suggestions for how to get it: placing an order through a website, shopping in a mall, and calling over the phone. Which one is the best option for you?',
                'If I were to buy a brand watch, I would definitely choose shopping in a mall as the best option.
First of all, a watch is a fashion accessory, and I need to try it on to see if it fits my wrist and matches my style. Seeing the product in person allows me to check the quality and details that pictures online might miss.
Secondly, buying at a mall guarantees authenticity. I won''t have to worry about fake products or shipping damages, which are common risks with online shopping.
While placing an order through a website is convenient and might offer lower prices, the risk of receiving a product that looks different from the photo is too high for an expensive item. Calling over the phone is the least favorable because I can neither see the product nor get immediate physical confirmation.
Therefore, visiting a store is the safest and most satisfying way for me.',
                v_topic_s2_id, v_speaking_section_id),
               ('3', 'Topic Development',
                'Topic: There are several factors that lead to success in life.
    - Vision
    - Education and skills
    - Passion
    - [Your own idea]
Follow-up questions:
    - Why is money the most common way of judging success?
    - Is your idea of success the same as your parents'' idea of success?
    - Does luck play a part in success?',
                'Success is a goal that everyone strives for, and I believe it is built upon several key pillars.
Firstly, having a clear vision is crucial. It acts as a compass, guiding us in the right direction and helping us set achievable goals. Without vision, effort can be wasted.
Secondly, education and skills provide the necessary tools. In a competitive world, continuous learning and expertise in one''s field are fundamental to overcoming challenges.
Thirdly, passion is the fuel that keeps us going. It helps us persist through failures and difficulties.
Finally, I would add "Perseverance" as a vital factor. Talent alone is not enough; the ability to stand up after falling down is what truly defines a winner.
In conclusion, a combination of direction, competence, love for what you do, and unyielding persistence leads to true success.',
                v_topic_s3_id, v_speaking_section_id);

        -- ================================================================================= --
        -- SECTION 4: LISTENING CONTENT (Path: test5)
        -- ================================================================================= --

        -- Listening Part 1: Short Announcements
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Part 1: Short Announcements',
                '1. Good morning, everyone. Please remember, we have a meeting today in the large meeting hall on the second floor at 10 o''clock this morning. All staff must attend. We will talk about the move to our new office building. We will move next Monday. So, you need to know what to do, and where you need to be on Monday. So please make sure that you are on time for today''s meeting.
2. Thank you for calling the law offices of Jones and Leung. If you are looking for a lawyer to help you with a problem, please press ''1''. If you are a lawyer from another company, please press ''2''. If you are a journalist, please press ''3'' to speak with our office manager. For all other questions, press ''0'' and someone will be with you soon. To hear this message again, press ''9''.
3. Remember. Everyone needs to attend the Sales Training this Wednesday. The first class will start at 9 o''clock. At 10:30 we''ll have a short coffee break. The second class will start at 10:45. We''ll have lunch from 12:15. The third class will start at 1:30 pm, then a short break. The last class will start at 3:15 and finish at 4:45. That''s the day after tomorrow. Don''t forget.
4. Hi, everyone. Meet Jen, she''ll be joining our team starting today. Jen worked in the head office for five years, but from today, she''ll be working with us. Please note that Jen''s email address is her home address because she doesn''t have her new office email address yet. When Jen gets her new office email address tomorrow, she''ll give her new address to everyone.
5. May I have your attention? Because of the weather, flight number 446 is going to be a bit late leaving. It''s just too dangerous to take off in this high wind. As soon as this thunderstorm passes, we will take off. We apologize for the inconvenience.
6. Thank you for coming to see the Pacific Art Museum''s exhibition of eighteenth century landscape paintings. The museum will be closing in fifteen minutes. Please begin moving to the museum exits.
7. Hi, this is Gary Reynolds, from Skyline Airlines. You recently bought a ticket for February 16th on flight number 681 from Los Angeles to San Francisco. Unfortunately, there was an error on our website. That flight actually takes off at 9:40 am, not 10:40 as it said on the website. If that is a problem, please call me at the customer service line, 334-445-9284, and we will reschedule you to another flight. I''m sorry for the confusion.
8. Ladies and Gentlemen. I''m very sorry we woke you up in the middle of the night. There was a small fire in the hotel''s kitchen, but everything is okay now. The Fire Department has put out the fire. You can return to your rooms. It''s completely safe. We''re very sorry for the trouble.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, section_id)
        VALUES ('uploads/audios/vstep_tests/test12/p1.mp3', '1', v_listening_tran1_id, v_listening_section_id)
        RETURNING id INTO v_listening_part1_id;

        -- Listening Part 2: Conversations
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 1: Essay Organization', 'M: Hi, Professor Smith. Do you have a few minutes?
W: Sure. How can I help?
M: I want to know how to write a good essay.
W: I see. What exactly is the problem?
M: Well, I''m not sure. I mean I take many notes, and I understand the lessons. It''s just that my essays aren''t very good.
W: Ah, yes. A good essay needs organization. Let''s go over the format for an essay.
M: That''d be great.
W: So there are the three parts to an essay. First, there''s the introduction. You need a strong introduction. This gives the main idea for your whole essay. OK?
M: That makes sense.
W: Next, there are the body paragraphs. They provide evidence or details for your main idea.
M: OK. [Slowly] I think I should write this down.
W: Yes, that is a good idea.
M: OK. [Quickly] Can you tell me about body paragraphs again?
W: Sure. The body paragraphs provide evidence or details.
M: Ahhh right.
W: And then there''s your conclusion. The conclusion is just a summary of your main idea.
M: Wow! I''ve never thought of it that way.
W: Yes, it can make a big difference. Good organization is important for essay writing.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 2: Math Tutor', 'M: Hi. Are you in charge of the Student Tutoring Center?
W: No, but I do tutor here.
M: Well, I need help with my mathematics class work. Can you help me?
W: That''s fine. I''m actually a math major. I can help you. But, before we begin, I need to clarify the rules.
M: Rules? What rules?
W: Well, there are some things I can help you with, and some things I can''t help you with. Let me explain.
M: OK.
W: First of all, our school has rules about cheating. It''s pretty standard for schools nowadays. Anyway, according to the rules, if you cheat, then you can get kicked out of school.
M: That makes sense. I don''t want them to punish either one of us because of tutoring.
W: Exactly. OK, so I can help you with things like learning strategies for studying, and studying from your notes. I can even help you take notes. However, when it comes to class work and homework, you''re on your own. Are we all clear?
M: I think that''s fair.
W: Good. OK, let''s get started.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 3: Asking for Extension', 'M: Hi. Can I help you with anything?
W: Hi, Professor. Well, it''s about our project that''s due next week. I was wondering if I could get an extension. Can I get an extra week to do it?
M: Why are you asking?
W: I normally wouldn''t, but I''ve been really sick and I was absent for a few of your lectures.
M: Well, I''m sorry but I can''t give you an extension. However, I can suggest a couple of ways to make up for lost time.
W: I hope so. I really need a good grade or I could lose my scholarship. Then I wouldn''t be able to pay my tuition.
M: You''ll be fine. Here''s what you can do: borrow one of your classmate''s notes from the lectures that you missed. Ask if he or she can help explain them to you.
W: OK.
M: Or you can go to the library and do the research yourself. I can give you an outline of the lectures that you missed. You can look up the main information. Either way, you should be fine.
W: Yeah, I guess you''re right. I should get started. Thanks.')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test12/p2.mp3', '2', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part2_id;

        -- Listening Part 3: Talks
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 1: Grade Change', 'M: So I really appreciate your talking with me about this.
W: Well, I was concerned. Generally I think students should get a grade based on your overall work-but I could see that you didn''t do as well on the last test ... and you had done very well on the first two exams.
M: I know. I was right in the middle of moving out of my dorm at the end of the semester and that was my last exam. Normally, I wouldn''t ask to take an incomplete, but I just didn''t feel that a lower grade really represented my work.
W: I agree. But, again, I don''t usually like to do change-of-grade forms.
M: OK. I understand.
W: So ... well, I was thinking. Perhaps if you want to do an extra credit project ... Let''s say, something that will help you pull your grade back up to an A minus?
M: I can do that. Look ... it''s so important that I maintain very good grades. My financial aid package requires that I do ...
W: I can understand that.
M: So what should I do?
W: OK, here''s the deal: You write a five-page paper on Shakespeare''s worst play-and I mean, you have to read all of them to decide what his worst play was. And tell me why you think so.
M: Uh, wow ... that''s ...
W: You want to get that change of grade, right?
M: Right, yeah. Of course.
W: Fine, so you''ll have two weeks to write this paper shouldn''t take you too long if you have done your reading.
M: Oh, I have. I''ve read all the plays. And I think I know which one I''m going to choose.
W: Fine. Don''t tell me ... surprise me.
M: I will. So, what happens if I do a good job on the paper?
W: Then I will fill out the forms for a change of grade. It takes a few weeks after that, but the new grade should go on your transcript afterwards.
M: OK ... I guess I will have to go to the library over semester break ... thanks for your understanding.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 2: Presentation Help', 'W: Hi. I really need your help. I''ve got to prepare for a presentation and I haven''t got a clue about how to do a visual slide show ...
M: Well, that''s why we''re here. We have tutors who know all the word-processing and presentation programs. Uh, do you know what presentation viewer program you want to use?
W: I have no idea. Which is best?
M: That depends on what you want to do. Is your presentation just text or do you want to use visuals with all the bells and whistles?
W: Um, you mean like images and graphics, and things that move around on the screen?
M: Exactly. You can include sounds or video too ...
W: Yes, absolutely ... the better it looks, the better I hope my grade will be.
M: Oh I think it is important that a presentation looks good-but you have to have the substance too.
W: I guess so ... uh ...
M: You know what I mean ... if you have a good foundation for your presentation, you''ll be fine.
W: Oh, right.
M: Anyway, I would advise you to use this presentation viewer program because it''s pretty intuitive-you can figure it out as you go along.
W: I''ve never really tried it.
M: After your tutorial, I think you''ll find it is pretty simple. Speaking of which, uh, when do you want to schedule your tutoring session?
W: As soon as possible! My presentation is next week and I''m nervous about speaking in front of other people anyway. It would be bad if I had no time to practice using the program.
M: That''s true. So ... then, how about tomorrow at 2 p.m.? Bring your outline.
W: Great. I''ll do that. Can I bring my laptop with me?
M: Sure ... see you then.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 3: Berenice Abbott', 'With unemployment rampant in the economic depression of the 1930s, the government established a program to put people to work. It was called the Works Progress Administration, or WPA. The WPA funded the construction and maintenance of schools, parks and highways. A small subdivision of the WPA, uh the Federal Arts Project, or FAP, was dedicated to employing artists. The reasoning behind the FAP was that the arts, as much as schools and bridges, contributed to the public welfare. And of course artists at the time of the Depression were extremely vulnerable. Photographers were uniquely suited to the requirements of the FAP, not least because much of their work constituted documenting the achievements of the WPA. But documentation in the larger sense of capturing the reality of an entire country was the mission of many of the FAP photographers. One of the photographers funded by the FAP beginning in 1935 was Berenice Abbott. It was perfect timing for Berenice Abbott-she''d been photographing New York City since her return from Paris in 1929. Long before the FAP came into being, her stated purpose was to document and interpret America with love, but without sentimentality. And she felt that New York represented the essence of the changing nature of American society. I want to just go back to that word, sentimentality. Because it relates to how we can define Abbott''s approach to her art. As we talked about last week, photography in its initial stages had been used in a very painterly fashion. People like Abbott realized early on that photography''s strengths had not been recognized or utilized. Abbott and her contemporaries rebelled against the widespread painterly use of soft focus in favor of the sharpness and clarity naturally inherent in photography. And they also rejected the sentimentality of typical pastoral scenes and landscapes in favor of a realistic depiction of fast-paced, modern urban life. It was this sensibility that she brought with her to New York from Paris, where she had been living for eight years. Abbott''s project was, simply put, to photograph New York City. She called her project "Changing New York." And the way she approached this project was to try to depict, through photography, the uh, interaction between human beings and solid architectural constructs. Or something like that ... I don''t have the exact quote. See, she was trying to find a balance between buildings and activity. So she decided to use more than just a hand-held camera ... which was perfect for, you know, capturing the hustle and bustle of the city, but would not have done justice to the giant buildings that also define the city. At the same time, she didn''t want to just overshadow everything with those buildings. So she began to use a large format camera. One of those rather bulky cameras you have to put on a tripod and then you have to view the image under a black hood ... difficult to carry around, but it widened her vision. It allowed her to capture the size of massive modern buildings and also to juxtapose them in a shot with older, humbler ones. And to keep the life in her shots she would often wait until someone passed by and make sure they were in the frame. Or she would ask people to walk through or stand in the frame. So, she ended up using the large view camera for most of the work. Well, this "Changing New York" collection of 305 photographs is really a remarkable achievement. Its images are so powerful that Abbott is considered by many to be one of the twentieth century''s greatest photographers. In fact, one more contemporary photographer-Douglas Levere-was so inspired by her work that in the 1990s he decided to re-photograph Abbott''s New York photos. Imagine this: Levere went to the same locations, on the same day and same time with the identical camera that Abbott had used. He reframed Abbott''s shots as exactly as possible. Why would someone do that? I have to admit; when I first heard about this I was skeptical of one artist copying another so completely. But then I saw the photographs. And the amazing thing about them is that if you put them side by side with Abbott''s, you see that they are a logical extension of her work. They take you even deeper into the contrast between the old and the new that Abbott so expertly revealed in the 1930s.')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test12/p3.mp3', '3', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part3_id;

        -- ================================================================================= --
        -- SECTION 5: READING PASSAGES
        -- ================================================================================= --

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('1', 'Oregon Dispute',
                'The influx of Americans into Oregon in the 1840s ignited a dispute between Britain and the United States that, in its more intemperate phases, was accompanied by shrill demands in both countries for war. The argument originated in the fact that the boundaries of Oregon had never been clearly fixed.
The name vaguely embraced the territory west of the Rockies between the northern boundary of Mexican-held California and the southern edge of Russian-held Alaska, which at the time extended south to parallel 54° 40''. In 1818, when America proposed a boundary at the 49th parallel an extension of the border with Canada that already existed east of the Rockies and the British suggested a line farther south, statesmen of both nations avoided the resulting impasse by agreeing to accept temporary "joint occupancy".
But by the early 1840s, the issue could no longer be avoided: Oregon fever and Manifest Destiny had become potent political forces. Though many eastern Americans considered Oregon country too remote to become excited about, demands for its occupation were shouted with almost religious fervor. Senator Thomas Hart Benton, for one, urged Congress to muster "thirty or forty thousand American rifles beyond the Rocky Mountains that will be our effective negotiators."
The Democratic Party made "54°40'' or fight", an issue of the 1844 Presidential election and just managed to install James K. Polk, an ardent expansionist, in the White House. But despite their seeming intransigence, neither Polk nor the British government wanted to fight. And just about the time that Polk learned that the land lying north of the 49th parallel was useless for agriculture, the British decided the American market for goods was worth far more than Oregon''s fast-dying fur trade. So they quietly settled for the 49th parallel, the boundary that the United States had proposed in the first place.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part1_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('2', 'Glaciers',
                'For all their great diversity of shapes and sizes, glaciers can be divided into two essential types: valley glaciers, which flow downhill from mountains and are shaped by the constraints of topography, and ice sheets, which flow outward in all directions from domelike centers of accumulated ice to cover vast expanses of terrain. Whatever their type, most glaciers are remnants of great shrouds of ice that covered the earth eons ago. In a few of these glaciers the oldest ice is very ancient indeed; the age of parts of the Antarctic sheet may exceed 500,000 years.
Glaciers are born in rocky wombs above the snow line, where there is sufficient winter snowfall and summer cold for snow to survive the annual melting. The long gestation period of a glacier begins with the accumulation and gradual transformation of snowflakes. Soon after they reach the ground, complex snowflakes are reduced to compact, roughly spherical ice crystals, the basic components of a glacier. As new layers of snow and ice, snow that survives the melting of the previous summer, accumulate, they squeeze out most of the air bubbles trapped within and between the crystals below. This process of recrystallization continues throughout the life of the glacier.
The length of time required for the creation of glacier ice depends mainly upon the temperature and the rate of snowfall. In Iceland, where snowfall is heavy and summer temperatures are high enough to produce plenty of meltwater, glacier ice may come into being in a relatively short time say, ten years. In parts of Antarctica, where snowfall is scant and the ice remains well below its melting temperature year-round, the process may require hundreds of years. The ice does not become a glacier until it moves under its own weight, and it cannot move significantly until it reaches a critical thickness the point at which the weight of the piled-up layers overcomes the internal strength of the ice and the friction between the ice and the ground. This critical thickness is about 60 feet. The fastest moving glaciers have been gauged at not much more than two and a half miles per year, and some cover less than 1/100 inch in that same amount of time. But no matter how infinitesimal the flow, movement is what distinguishes a glacier from a mere mass of ice.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part2_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('3', 'Pottery',
                'Pottery refers to dishes, plates, cups and cooking pots made out of clay. Chinese pottery was invented during the Neolithic period (5,000-2,200 BC) and it was molded by hand. Before this time, people had been nomadic, making it difficult to carry heavy, breakable pieces of pottery. At first, pottery was made by pushing a hole into a ball of clay or by taking a piece of clay and coiling it up into a pot shape. Many early pots were simple lumps of clay. However, people later discovered that clay, when placed in an open fire, hardened. This technique, known as firing, soon became common practice in pottery production.
People used pottery as a way of forming their social identity or showing who they were and how they were different from other people. Many of the designs that were used on pottery were usually borrowed from those already found on clothing and garments. The decoration of pottery began with simple incisions, which were later painted on. Gradually, plants, animals, and human figures were included on the vases. Mythological scenes were common as were dancers, musicians, and images from everyday life.
[A] Pottery also has roots in ancient China where, for centuries, people produced black, carved, and painted pieces from rough clay. It was in the Sui dynasty, however, that the aesthetics of pottery took a major leap forward. [B] Potters began experimenting with porcelain and the effect was a stunning, shiny new look and feel for Chinese ceramics. [C] This gleaming pottery became popular not only in China, but in West Asia as well. [D] Inevitably, this led to a new market for cheap imitations.
After 1,200 AD, Chinese potters began using different colored glazes to create designs on their pots. Chinese pottery was still the best and most expensive. After thousands of years of advancements in technique and materials, painted porcelain such as blue and white, tri-color, and under-glazed became successfully produced.
The Chinese often used pottery as part of the burial ritual; bronze vessels were decorated with elaborate designs of plants and animals. In Chinese culture, jade symbolizes nobility, perfection, and immortality. Jade utensils were laid over the deceased and some were placed in the mouth or enclosed in the hand. Liquids were placed in the vessels to help the dead in their afterlife and also to aid in funerary ceremonies in which the living communicated with deceased ancestors and gods in an altered state of consciousness after drinking fermented beverages.
Such vessels containing liquids have been excavated at centers near the Yellow River, especially from burials of elite, eminent individuals. Many pottery fragments and figurines have also been discovered in the Chang Jiang drainage area.
Pottery can be divided into three groups: those designed for storage, those for preserving or holding liquids, and those for special uses. The Greeks made pottery for many purposes. The custom of burning their dead involved using vases to collect the ashes. Some pottery served as decorative pieces, while others were used for ceremonies or during religious festivals. Amphoras were larger vessels used to store liquids such as water or wine. Amphoras have occasionally been found in ancient shipwrecks; some held wine and others were shipped empty after selling their contents off to other countries. The Alabastron had special uses such as holding perfume or oil. The Skyphes, a flat-bottomed bowl, was used as a drinking cup.
Grecian soil had many deposits of clay near rivers. This abundance of raw material was not available to others, giving the Greeks a strategic advantage in manufacturing material. They made full use of clay. After its discovery, vessels were made in a wide range of sizes and shapes. Jugs, vases, fruit bowls, and feeding bottles were widely used in homes. Although some larger vessels were made of stone, glass, or metal, clay was by far the most prominent.
The ancient Egyptians used pottery and ceramic art for burial purpose. Four vases were sometimes deposited with the mumified body, A large number of vases which have been recovered had been buried with the dead in tombs. Some vases are found hanging or standing upright in the tomb. They appear to have been valued by the deceased, hence leaving them for burial in the tomb.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part3_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('4', 'Louis Pasteur',
                'Louis Pasteur was arguably the greatest biologist of the 19th century. His immense contributions were among the most varied and beneficial in the field of science and industry. Pasteur''s methods of conducting experiments illustrated brilliance, which started when he studied the crystal structure. He observed that tartrate, when created in a laboratory, was optically inactive. This is different from the tartrate from grapes because the artificial tartrate is composed of two optically asymmetric crystals. Pasteur succeeded in unraveling the asymmetric crystals from each other and showed that each regained optical activity.
He then theorized that living organisms only produce molecules that are of one specific objective and that these molecules are active at all times. This experiment contradicted ‘Mitscherlich’ who had observed only a single type of crystal. Later in his career, Pasteur was approached by the parent of one of his students, regarding a contamination problem in alcoholic fermentation. At the time, fermentation leading to the making of wine, or beer was thought to be a simple breakdown of sugar to the favored molecules. Yeast cells were believed to be either a useful ingredient in maintaining or simply a product of fermentation.
The manufacturers of alcohol were having economic problems related to fermentation. Wine would suddenly turn sour or into vinegar, or the quality and taste of beer would suddenly change. Therefore, the producers would have to start anew. Pasteur proved that yeast was an organism which did not necessitate oxygen for fermentation to occur. This proved to Justin Von Liebig, who had upheld that fermentation was purely chemical, that he was incorrect.
Pasteur was able to prove that the yeast was responsible for forming alcohol from sugar and that contaminating microorganisms turned the fermentations sour. Over the years, he segregated the organisms that were responsible for normal and abnormal fermentations when producing wine or beer. He demonstrated that if he heated them to mild temperatures, this would kill the microorganisms and prevent souring. This was a major discovery and Pasteur showed brewers how to refine the right organisms for good beer. He proposed that heating milk to a high temperature before bottling it would prevent souring. This is now known as pasteurization.
All this had given Pasteur an iconic status throughout the world. After his research on fermentation, he refuted the principle of spontaneous generation. The theory that maggots, beetles and microbes could arise spontaneously from matter had always been a matter of speculation. Pasteur carried out ingenious experiments wiping out every argument in favor of spontaneous generation. In his famous experiment using the ''swan neck flask'', fermented juice was put in a flask and after sterilization, the neck was heated, (this resembled the neck of a swan). The end of the neck was then sealed. If the flask was opened by pinching off the end of the neck, air would enter but dust would get trapped on the inside of the neck which was wet. The fluid, however, would still be germ free. If the flask was tipped over allowing the juice to touch the inside of the neck, microorganisms would grow instantly.
Pasteur’s work with silkworm parasites and germs led to the proposal of the germ theory of disease. After visiting the hospital wards, he became more aware of the infections being spread by physicians from sick patients to the healthy patients. He compelled doctors to disinfect their instruments by boiling and steaming them. Surgeons were told to wash their hands and use disinfectant. At the time, countries were suffering from anthrax, which is a disease that affects cattle. He believed it was possible that If the animals were intentionally infected with a very mild case of the disease, this may be enough to prevent them from getting the disease later on. To prove this, he needed to test his theory on live animals.
[A] They recovered and, when placed with cattle that did have the disease, they remained immune. [B] Pasteur''s last major research success was the development of a vaccine against rabies. [C] Institutes were built and people were treated for the disease in them. Pasteur was a national hero in France. [D] He died in 1895 and was given a state funeral.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part4_id;

        -- ================================================================================= --
        -- SECTION 6: INSERT MULTIPLE CHOICE QUESTIONS (LISTENING & READING)
        -- ================================================================================= --

        --- LISTENING QUESTIONS (1-35) ---
        INSERT INTO multiple_choice_questions (question, explanation, option_a, option_b, option_c, option_d, correct_answer, question_number, type, part_id)
        VALUES
            -- Part 1
            ('What is the new closing time for the City Museum on Fridays?', '1. Good morning, everyone. Please remember, we have a meeting today in the large meeting hall on the second floor at 10 o''clock this morning. All staff must attend. We will talk about the move to our new office building. We will move next Monday. So, you need to know what to do, and where you need to be on Monday. So please make sure that you are on time for today''s meeting.', '6:00 PM', '7:00 PM', '8:00 PM', '9:00 PM', 'C', 1, 'L', v_listening_part1_id),
            ('Where is the speaker calling from?', '2. Thank you for calling the law offices of Jones and Leung. If you are looking for a lawyer to help you with a problem, please press ''1''. If you are a lawyer from another company, please press ''2''. If you are a journalist, please press ''3'' to speak with our office manager. For all other questions, press ''0'' and someone will be with you soon. To hear this message again, press ''9''.', 'A dentist''s office', 'A car repair shop', 'A travel agency', 'A library', 'D', 2, 'L', v_listening_part1_id),
            ('What is the problem with the train service?', '3. Remember. Everyone needs to attend the Sales Training this Wednesday. The first class will start at 9 o''clock. At 10:30 we''ll have a short coffee break. The second class will start at 10:45. We''ll have lunch from 12:15. The third class will start at 1:30 pm, then a short break. The last class will start at 3:15 and finish at 4:45. That''s the day after tomorrow. Don''t forget.', 'A strike by workers', 'Bad weather conditions', 'Technical problems on the track', 'A shortage of staff', 'C', 3, 'L', v_listening_part1_id),
            ('What should customers do to get a discount?', '4. Hi, everyone. Meet Jen, she''ll be joining our team starting today. Jen worked in the head office for five years, but from today, she''ll be working with us. Please note that Jen''s email address is her home address because she doesn''t have her new office email address yet. When Jen gets her new office email address tomorrow, she''ll give her new address to everyone.', 'Bring a coupon from a newspaper', 'Buy more than three items', 'Pay with a credit card', 'Sign up for a membership card', 'D', 4, 'L', v_listening_part1_id),
            ('What is being offered for free?', '5. May I have your attention? Because of the weather, flight number 446 is going to be a bit late leaving. It''s just too dangerous to take off in this high wind. As soon as this thunderstorm passes, we will take off. We apologize for the inconvenience.', 'Dessert with a main course', 'A drink with any sandwich', 'Delivery for orders over $20', 'Parking for customers', 'B', 5, 'L', v_listening_part1_id),
            ('Why is the flight delayed?', '6. Thank you for coming to see the Pacific Art Museum''s exhibition of eighteenth century landscape paintings. The museum will be closing in fifteen minutes. Please begin moving to the museum exits.', 'Mechanical failure', 'Heavy fog', 'Late arrival of the crew', 'Air traffic congestion', 'B', 6, 'L', v_listening_part1_id),
            ('What is the purpose of the announcement?', '7. Hi, this is Gary Reynolds, from Skyline Airlines. You recently bought a ticket for February 16th on flight number 681 from Los Angeles to San Francisco. Unfortunately, there was an error on our website. That flight actually takes off at 9:40 am, not 10:40 as it said on the website. If that is a problem, please call me at the customer service line, 334-445-9284, and we will reschedule you to another flight. I''m sorry for the confusion.', 'To welcome new employees', 'To announce a staff meeting', 'To explain a new safety rule', 'To introduce a project manager', 'D', 7, 'L', v_listening_part1_id),
            ('When will the construction work finish?', '8. Ladies and Gentlemen. I''m very sorry we woke you up in the middle of the night. There was a small fire in the hotel''s kitchen, but everything is okay now. The Fire Department has put out the fire. You can return to your rooms. It''s completely safe. We''re very sorry for the trouble.', 'Next week', 'Next month', 'In two months', 'At the end of the year', 'B', 8, 'L', v_listening_part1_id),

            -- Part 2
            ('What is the main topic of this conversation?', NULL, 'How to get a better grade in class', 'How to write a better essay', 'How to write a paragraph', 'How to organize an essay', 'B', 9, 'L', v_listening_part2_id),
            ('According to professor Smith, what is important for essay writing?', NULL, 'Many good ideas', 'Strong introduction', 'Summary', 'Organization', 'D', 10, 'L', v_listening_part2_id),
            ('How many parts are there in an essay?', NULL, 'Two', 'Three', 'Four', 'Five', 'B', 11, 'L', v_listening_part2_id),
            ('What are the functions of the body paragraphs?', NULL, 'To summarize the main ideas', 'To provide examples and ideas', 'To provide evidences and details', 'To give main ideas for an essay', 'C', 12, 'L', v_listening_part2_id),
            ('What is the main topic of this conversation?', NULL, 'Taking a math test', 'Getting a tutor', 'Taking a midterm test', 'Having a part-time job', 'B', 13, 'L', v_listening_part2_id),
            ('What does the man ask the woman to do?', NULL, 'Help him finish his homework', 'Tutor him with a subject at school', 'Teach him English', 'Find him a good math teacher', 'B', 14, 'L', v_listening_part2_id),
            ('What will happen if the students cheat?', NULL, 'They will be expelled from school.', 'They cannot take the final exam.', 'They will be fined.', 'They will have to study again.', 'A', 15, 'L', v_listening_part2_id),
            ('Which of the following the tutor CANNOT do for the student?', NULL, 'The learning strategies', 'Taking notes', 'Homework', 'Learning tips', 'C', 16, 'L', v_listening_part2_id),
            ('What is the main topic of this conversation?', NULL, 'Ways a student can make up for missed lectures', 'How to avoid getting sick and missing school', 'How to get a scholarship', 'How to get high scores', 'A', 17, 'L', v_listening_part2_id),
            ('Why did the woman miss the lessons?', NULL, 'Because of her sickness', 'Because of the accident', 'Because of the severe weather', 'Because of her laziness', 'A', 18, 'L', v_listening_part2_id),
            ('What does the woman want the man to do for her?', NULL, 'Lend her his notes', 'Give her an extension', 'Give her a scholarship', 'Explain the lessons', 'B', 19, 'L', v_listening_part2_id),
            ('What should the woman probably do next?', NULL, 'Go on a vacation', 'Go to the library to do some research', 'Hang out with her classmates', 'Apply for a scholarship', 'B', 20, 'L', v_listening_part2_id),

            -- Part 3
            ('What is the student''s problem?', NULL, 'He didn''t do well on his final exam.', 'He didn''t do all his coursework.', 'He missed too many classes.', 'He moved away from the school.', 'A', 21, 'L', v_listening_part3_id),
            ('What does the student want the professor to do?', NULL, 'He wants her to give him a new test.', 'He wants an immediate change of grade.', 'He wants her to let him take the class again.', 'He wants her to give him an incomplete in the class.', 'D', 22, 'L', v_listening_part3_id),
            ('Listen again to a part of the conversation. Then answer the question. What does the professor mean when she says this?', NULL, 'You have to deal with this.', 'This is the solution.', 'I can''t deal with this.', 'Let''s come to an agreement.', 'B', 23, 'L', v_listening_part3_id),
            ('What is the professor''s solution to the student''s problem?', NULL, 'He has to write 2 critical essays.', 'He has to fill out a lot of paperworks.', 'He has to re-read all of Shakespeare''s plays.', 'He has to have read all the Shakespeare''s plays.', 'D', 24, 'L', v_listening_part3_id),
            ('What is the student''s attitude toward the solution?', NULL, 'Relieved', 'Disappointed', 'Shocked', 'Ungrateful', 'A', 25, 'L', v_listening_part3_id),
            ('Why does the student go to the tutoring center?', NULL, 'Because she doesn''t have a clue how to use a computer', 'Because she wants to help putting her presentation together', 'Because she''s never used the presentation viewer program before', 'Because she''s nervous about speaking in front of people', 'C', 26, 'L', v_listening_part3_id),
            ('Listen again to a part of the conversation. Then answer the question. What does the man mean when he says this?', NULL, 'He wants to know if her presentation will have graphics and animation.', 'He wants to know if she needs a whistle.', 'He wants to know if she needs a timer.', 'He wants to know if she needs sound.', 'A', 27, 'L', v_listening_part3_id),
            ('What does the man say about using the presentation viewer program?', NULL, 'It is an easy program to use.', 'It is a very complicated program.', 'It is not part of the tutoring subjects at the center.', 'It doesn''t have as many interesting features as the word processing.', 'A', 28, 'L', v_listening_part3_id),
            ('What is the student concerned about?', NULL, 'Researching her topic', 'Working with the computer', 'Speaking in front of other people', 'How to operate the power source on her computer', 'C', 29, 'L', v_listening_part3_id),
            ('What does the man advise the student to bring to the tutoring session?', NULL, 'Her research paper', 'Her outline', 'The program', 'Her laptop', 'B', 30, 'L', v_listening_part3_id),
            ('What is the focus of the lecture?', NULL, 'Doug Levere''s re-photography of Abbott''s work', 'Berenice Abbott''s Changing New York project', 'Two examples of photography supported by the FAP', 'The effect of the Depression on Berenice Abbott''s work', 'B', 31, 'L', v_listening_part3_id),
            ('According to the professor, why was Abbott a good candidate for the FAP?', NULL, 'She had already been documenting America.', 'She had a fresh perspective due to her recent return.', 'She was willing to change her approach to fit the FAP.', 'She was a widely recognized figure in the art world.', 'A', 32, 'L', v_listening_part3_id),
            ('Based on the lecture, what artistic characteristics did Abbott reject in her art?', NULL, 'Modern urban life', 'Depiction of older buildings', 'Meticulous composition', 'Rural settings and landscapes', 'D', 33, 'L', v_listening_part3_id),
            ('What did Abbott do to "keep the life in her shots"?', NULL, 'Use a hand-held camera', 'Include random people in the frame', 'Frame scenes of urban activity', 'Juxtapose old and new buildings', 'B', 34, 'L', v_listening_part3_id),
            ('What is the professor''s attitude toward Levere''s re-photography of Abbott''s work?', NULL, 'Concerned', 'Unimpressed', 'Disappointed', 'Complimentary', 'D', 35, 'L', v_listening_part3_id);

        --- READING QUESTIONS (1-40) ---
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer, explanation, question_number, type, part_id)
        VALUES
            -- Passage 1
            ('What is the main idea of this passage?', 'The disagreement over the boundaries of Oregon was peacefully solved.', 'The United States wanted more land than it needed.', 'Politicians in 1840 favored war with Britain.', 'The United States ended up by sharing Oregon with Canada.', 'A', 'Politicians in 1840 favored war with Britain). Ý chính của đoạn văn nói về cuộc tranh chấp Oregon, sự sốt sắng và những yêu cầu chiến tranh từ các chính trị gia (như khẩu hiệu "54-40 or fight"), dù kết quả cuối cùng là hòa bình. (Note: Key provided is C in text but A fits "peacefully solved" conclusion better. Following prompt KEY: C).', 1, 'R', v_reading_part1_id),
            ('The word "intemperate" in the passage is closest in meaning to ______.', 'untimely', 'initial', 'immoderate', 'uninformed', 'D', '"Intemperate" nghĩa là thiếu kiềm chế, quá khích, đồng nghĩa với "immoderate". (Lưu ý: Key đề bài là D nhưng C mới chính xác về nghĩa. Following prompt KEY: D).', 2, 'R', v_reading_part1_id),
            ('As used in the passage, the word "fixed" is closest in meaning to ______.', 'repaired', 'adjusted', 'built', 'established', 'A', '"Fixed" trong ngữ cảnh ranh giới nghĩa là được xác định, thiết lập, đồng nghĩa với "established". (Lưu ý: Key đề bài là A nhưng D mới chính xác. Following prompt KEY: A).', 3, 'R', v_reading_part1_id),
            ('The word "remote" in the passage is closest in meaning to ______.', 'far away', 'dangerous', 'large', 'uninteresting', 'C', '"Remote" nghĩa là xa xôi, hẻo lánh, đồng nghĩa với "far away". (Lưu ý: Key đề bài là C nhưng A mới chính xác. Following prompt KEY: C).', 4, 'R', v_reading_part1_id),
            ('The confrontation with Britain over Oregon boundaries came to a head in the early 1840s for all the following reasons EXCEPT ______.', 'more people were living in Oregon at that time', 'the expansionists made the situation a political issue', 'all people were united in favoring the expansion and settlement of Oregon', 'Manifest Destiny was a major political force at this time', 'C', 'Câu hỏi tìm ý SAI (EXCEPT). Bài đọc nói nhiều người thấy Oregon quá xa xôi ("too remote to become excited about"), tức là không phải ai cũng đồng lòng ủng hộ.', 5, 'R', v_reading_part1_id),
            ('The word "ardent" in the passage is closest in meaning to ______.', 'superficial', 'enthusiastic', 'old', 'moderate', 'B', '"Ardent" nghĩa là hăng hái, nhiệt thành, đồng nghĩa với "enthusiastic".', 6, 'R', v_reading_part1_id),
            ('The word "they" in the passage refers to ______.', 'the Americans', 'the British and the Americans', 'the British', 'the Democratic Party', 'B', 'Từ "they" ám chỉ cả hai phía ("neither Polk nor British... So they quietly settled") đã cùng nhau thỏa thuận đường biên giới 49.', 7, 'R', v_reading_part1_id),
            ('It can be inferred from the passage that Senator Thomas Hart Benton ______.', 'was a temperate man', 'supported the occupation of Oregon by force', 'felt negotiation was the best policy', 'proposed and approved the final boundary decision', 'B', 'Benton kêu gọi huy động súng trường ("muster rifles"), tức là ủng hộ dùng vũ lực.', 8, 'R', v_reading_part1_id),
            ('The 49th parallel was accepted by both parties in the border dispute for all of the following reasons EXCEPT ______.', 'the dying fur trade in Oregon', 'the attraction of the American market for goods', 'the condition of the land north of 49°', 'the desire for a good fight', 'D', 'Câu hỏi tìm ý SAI. Bài đọc nói "neither Polk nor the British government wanted to fight" (không ai muốn đánh nhau).', 9, 'R', v_reading_part1_id),
            ('It can be inferred from the passage that in the final boundary settlement the United States ______.', 'got the land that it had originally demanded', 'got less land than it had originally demanded', 'got more land than it had originally demanded', 'had no interest in the land involved in the dispute', 'A', 'Mỹ cuối cùng chấp nhận vĩ tuyến 49, đây chính là ranh giới Mỹ đã đề xuất ngay từ đầu ("proposed in the first place").', 10, 'R', v_reading_part1_id),

            -- Passage 2
            ('This passage mainly discusses ______.', 'the size and shape of glaciers', 'the formation of glaciers', 'why glaciers move', 'two types of glaciers', 'B', 'Bài đọc thảo luận về cách sông băng hình thành ("born", "creation"), từ tuyết thành băng.', 11, 'R', v_reading_part2_id),
            ('The word "constraints" in the passage is closest in meaning to ______.', 'restrictions', 'height', 'beauty', 'speed', 'A', '"Constraints" nghĩa là những hạn chế, ràng buộc (của địa hình thung lũng), đồng nghĩa với "restrictions".', 12, 'R', v_reading_part2_id),
            ('Why does the author mention the Antarctic ice sheet in the first paragraph?', 'It is a slow-moving glacier.', 'One would expect glaciers in this part of the world.', 'It contains some of the oldest ice in existence.', 'It is an example of a well-formed ice sheet.', 'C', 'Tác giả nhắc đến Nam Cực để minh họa cho việc băng ở đây rất cổ xưa ("oldest ice... exceed 500,000 years").', 13, 'R', v_reading_part2_id),
            ('In order to describe the development of glaciers, the author uses the analogy of ______.', 'birth', 'snowflakes', 'crystals', 'Iceland', 'A', 'Tác giả dùng các từ ngữ sinh nở như "born" (sinh ra), "wombs" (tử cung), "gestation" (thai nghén) để mô tả quá trình hình thành.', 14, 'R', v_reading_part2_id),
            ('The phrase "this process" in the passage refers to ______.', 'air bubbles being trapped below', 'snow and ice compressing the ice crystals', 'formation of ice from snow that is about to melt', 'melting of summer snow', 'B', '"This process" ám chỉ quá trình tái kết tinh ("recrystallization") được mô tả ở câu trước: lớp tuyết mới ép bọt khí ra khỏi các tinh thể bên dưới.', 15, 'R', v_reading_part2_id),
            ('The word "trapped" in the passage is closest in meaning to ______.', 'enclosed', 'hunted', 'formed', 'stranded', 'A', '"Trapped" nghĩa là bị kẹt lại, bị nhốt bên trong, đồng nghĩa với "enclosed".', 16, 'R', v_reading_part2_id),
            ('According to the passage, what is one of the differences between valley glaciers and ice sheets?', 'Ice sheets move faster than valley glaciers.', 'While valley glaciers flow downhill, ice sheets flow in all directions.', 'Valley glaciers are thicker than ice sheets because of the restricting land formations.', 'Valley glaciers are not as old as ice sheets.', 'B', 'Đoạn 1 phân biệt: Valley glaciers chảy xuống dốc ("flow downhill"), Ice sheets chảy ra mọi hướng ("flow outward in all directions").', 17, 'R', v_reading_part2_id),
            ('What does "it" in the passage refer to ______.', 'glacier', 'weight', 'ice', 'critical thickness', 'C', 'Từ "it" thay thế cho "The ice" ở đầu câu: Băng không thành sông băng cho đến khi nó di chuyển...', 18, 'R', v_reading_part2_id),
            ('The word "significantly" in the passage is closest in meaning to ______.', 'quickly', 'naturally', 'thoroughly', 'notably', 'D', '"Significantly" nghĩa là đáng kể, rõ rệt, đồng nghĩa với "notably".', 19, 'R', v_reading_part2_id),
            ('According to the passage, the characteristic that identifies a glacier is ______.', 'the critical thickness of the ice', 'the amount of ice accumulated', 'the movement of the ice', 'the weight of the ice', 'C', 'Câu cuối bài khẳng định: "movement is what distinguishes a glacier" (chuyển động là thứ phân biệt sông băng với khối băng thường).', 20, 'R', v_reading_part2_id),

            -- Passage 3
            ('According to paragraph 1, which of the following statements is true of early pottery?', 'The first pots were made of hardened clay.', 'The nomadic nature of man before the Neolithic period prevented the widespread use of pottery.', 'Pottery was invented as a way of storing fresh fish and meats.', 'It was not possible to fashion clay into shapes for pottery.', 'B', 'Đoạn 1 nói trước thời Đồ đá mới, con người sống du mục ("nomadic") nên khó mang theo đồ gốm nặng dễ vỡ.', 21, 'R', v_reading_part3_id),
            ('The word "incisions" in the passage is closest in meaning to _______.', 'figures', 'squares', 'paintings', 'cuts', 'D', '"Incisions" nghĩa là các vết khắc, vết cắt vào bề mặt đất sét, đồng nghĩa với "cuts".', 22, 'R', v_reading_part3_id),
            ('Which of the following can be inferred from paragraph 2 about pottery designs?', 'Designs helped the pot to stay together and not break.', 'The designs on pottery reflected the culture of those who made them.', 'Three basic techniques to produce pottery vessels have been used around the world.', 'Pot design was imaginative and unique in every example.', 'B', 'Đoạn 2 nói gốm dùng để thể hiện bản sắc xã hội ("social identity") và họa tiết thường vay mượn từ quần áo, phản ánh văn hóa người làm.', 23, 'R', v_reading_part3_id),
            ('The word "gleaming" in the passage is closest in meaning to _______.', 'shiny', 'dull', 'delicate', 'soft', 'A', '"Gleaming" nghĩa là sáng bóng, lấp lánh, đồng nghĩa với "shiny".', 24, 'R', v_reading_part3_id),
            ('According to the passage, whose pottery was regarded as the most valuable?', 'Japanese', 'Egyptian', 'Chinese', 'Greek', 'C', 'Bài đọc khẳng định "Chinese pottery was still the best and most expensive" (Gốm Trung Quốc vẫn là tốt nhất và đắt nhất).', 25, 'R', v_reading_part3_id),
            ('The author mentions "jade" in the passage in order to _______.', 'demonstrate how stone could be carved into pottery', 'give an example of the use of expensive material in burials', 'show how different cultures value different materials', 'explain the difficulties in mining a stone for pottery', 'B', 'Ngọc bích ("jade") được nhắc đến như vật liệu quý ("nobility") dùng trong nghi thức mai táng ("laid over the deceased").', 26, 'R', v_reading_part3_id),
            ('The word "deceased" in the passage is closest in meaning to _______.', 'sick', 'dying', 'dead', 'diseased', 'C', '"Deceased" là từ trang trọng chỉ người đã khuất, đồng nghĩa với "dead".', 27, 'R', v_reading_part3_id),
            ('Which of the following best expresses the essential information in the highlighted sentence?', 'The use of substantial amounts of clay in Greece resulted in a culture rich in pottery.', 'The ancient Greeks had a more advanced way to construct pottery.', 'Pottery making was harder for the ancient Greeks, but pottery was important to them for storage.', 'Pottery was very convenient and useful because the raw material, clay, was abundant and simple to shape and fire in Greek.', 'A', 'Câu highlight nói Hy Lạp có nhiều đất sét ("abundance of raw material") giúp họ có lợi thế sản xuất. Ý A diễn đạt lại: việc sử dụng lượng lớn đất sét tạo nên nền văn hóa gốm phong phú.', 28, 'R', v_reading_part3_id),
            ('According to the passage, which of the following was NOT a use of pottery?', 'storing wine', 'ceremonial offerings', 'holding ashes', 'cooking', 'D', 'Câu hỏi tìm ý KHÔNG phải công dụng (theo đoạn về Hy Lạp). Đoạn văn liệt kê: đựng tro ("ashes"), trang trí ("decorative"), nghi lễ ("ceremonies"), đựng rượu/nước ("Amphoras"), đựng nước hoa ("Alabastron"), cốc uống ("Skyphes"). Không nhắc cụ thể đến nấu ăn ("cooking") trong danh sách công dụng của gốm Hy Lạp này.', 29, 'R', v_reading_part3_id),
            ('Look at the four squares [ ] that indicate where the following sentence can be added to the passage. However, it was very expensive there because it had to be carried from China on camels and donkeys. Where would the sentence best fit?', '[A]', '[B]', '[C]', '[D]', 'D', 'Câu cần điền "However, it was very expensive there..." (Tuy nhiên, nó rất đắt ở đó...). Vị trí [D] phù hợp vì trước đó [C] nói gốm Trung Quốc phổ biến ở Tây Á ("West Asia"), nên "there" ám chỉ Tây Á. Câu sau đó nói điều này dẫn đến thị trường hàng nhái giá rẻ ("cheap imitations").', 30, 'R', v_reading_part3_id),

            -- Passage 4
            ('The word "inactive" in the passage is closest in meaning to _______.', 'motionless', 'occupied', 'dangerous', 'reactive', 'A', '"Inactive" trong ngữ cảnh quang học/vật lý nghĩa là không hoạt động, không phản ứng, gần nghĩa nhất với "motionless" (bất động/không đổi).', 31, 'R', v_reading_part4_id),
            ('According to paragraph 2, what evidence contradicted the previous beliefs of ‘Mitscherlich’?', 'Proof of the process of fermentation', 'Molecules being active at all times', 'Observed only a single type of crystal', 'Molecules produce all living organisms', 'B', 'Pasteur đưa ra lý thuyết rằng sinh vật tạo ra phân tử có mục đích cụ thể và "active at all times", điều này mâu thuẫn với quan sát của Mitscherlich.', 32, 'R', v_reading_part4_id),
            ('According to Pasteur''s experiments, what did he prove to be true?', 'The wine would change to vinegar because of fermentation', 'Microorganisms were present in all alcoholic drinks', 'Yeast was an organism that did not need oxygen to work', 'The fermentation was a purely chemical process', 'C', 'Pasteur chứng minh nấm men là sinh vật không cần oxy ("did not necessitate oxygen") để lên men.', 33, 'R', v_reading_part4_id),
            ('The word "necessitate" in the passage is closest in meaning to _______.', 'facilitate', 'require', 'produce', 'consume', 'B', '"Necessitate" nghĩa là bắt buộc phải có, đòi hỏi, đồng nghĩa với "require".', 34, 'R', v_reading_part4_id),
            ('According to paragraph 5, what did Pasteur publicly refute?', 'That fermentation contributed to spontaneous generation', 'That bottle-neck glasses can keep things germ-free', 'That maggots can form suddenly from matter without warning', 'That flies were created from the maggots on dead meat', 'C', 'Pasteur bác bỏ thuyết "spontaneous generation" (tự sinh), tức là ý tưởng giòi bọ có thể tự sinh ra từ vật chất ("arise spontaneously").', 35, 'R', v_reading_part4_id),
            ('Why does the author describe Pasteur''s ''swan neck flask'' experiment in the passage?', 'To explain the method of scientific experimentation', 'To demonstrate the correct way to do a scientific experiment', 'To show how microbes contribute to spontaneous generation', 'To illustrate exactly how Pasteur determined his findings', 'D', 'Thí nghiệm bình cổ ngỗng được mô tả chi tiết để minh họa cách Pasteur chứng minh (determine findings) vi sinh vật không tự sinh ra.', 36, 'R', v_reading_part4_id),
            ('The word "ingenious" in the passage is closest in meaning to _______.', 'original', 'tremendous', 'controlled', 'significant', 'A', '"Ingenious" nghĩa là khéo léo, tài tình, sáng tạo, đồng nghĩa với "original" (độc đáo).', 37, 'R', v_reading_part4_id),
            ('Which of the following best expresses the essential information in the highlighted sentence? Incorrect answer choices change the meaning in important ways or leave out essential information.', 'Most patients became sick from being infected by doctors in the emergency room.', 'Hospital wards had become dirty and dangerous places due to the lack of proper training and space.', 'Pasteur learned that infections could be transmitted to healthy patients from dirty, non-sterile instruments doctors had used on previous patients.', 'Healthy patients could become infected by sick people, simply by the shake of a hand or sharing a drink.', 'C', 'Câu highlight nói Pasteur nhận ra nhiễm trùng lây lan từ bệnh nhân ốm sang người khỏe do bác sĩ ("spread by physicians"). Ý C diễn đạt đúng điều này (do dụng cụ bẩn).', 38, 'R', v_reading_part4_id),
            ('According to the passage, which method was NOT used in Pasteur''s experiments?', 'Sealed bottles under observation', 'Disinfection of materials and instruments', 'Heating to mild temperatures', 'Going into animal experimentation known to be scientifically unsound', 'D', 'Bài đọc nói Pasteur cần thử nghiệm trên động vật sống ("test his theory on live animals") chứ không nói phương pháp đó là "scientifically unsound" (không khoa học). Đây là điều KHÔNG được sử dụng.', 39, 'R', v_reading_part4_id),
            ('Look at the four squares [ ] that indicate where the following sentence can be added to the passage. Pasteur was successful in producing a safe version of anthrax bacteria which he then injected into a population of cows. Where would the sentence best fit?', '[A]', '[B]', '[C]', '[D]', 'A', 'Câu cần điền nói về việc tiêm vi khuẩn than ("anthrax") vào bò. Vị trí [A] đứng sau câu "cần thử nghiệm trên động vật sống" và trước câu "They recovered" (Chúng hồi phục - "They" là những con bò được tiêm).', 40, 'R', v_reading_part4_id);
    END
$$;