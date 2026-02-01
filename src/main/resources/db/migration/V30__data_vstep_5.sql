-- ================================================================================= --
-- SCRIPT TO INSERT VSTEP TEST 03/05
-- Audio path: test10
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
        VALUES ('VSTEP Sample Test 03/05', 'VSTEP')
        RETURNING id INTO v_test_id;

        INSERT INTO topics (name, type) VALUES ('Email Reply to Clare regarding new life', 'QUESTION') RETURNING id INTO v_topic_w1_id;
        INSERT INTO topics (name, type) VALUES ('Fast food health problems vs convenience', 'QUESTION') RETURNING id INTO v_topic_w2_id;
        INSERT INTO topics (name, type) VALUES ('Noise and Photographs', 'QUESTION') RETURNING id INTO v_topic_s1_id;
        INSERT INTO topics (name, type) VALUES ('Evening activities selection', 'QUESTION') RETURNING id INTO v_topic_s2_id;
        INSERT INTO topics (name, type) VALUES ('Ways to make friends', 'QUESTION') RETURNING id INTO v_topic_s3_id;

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

        INSERT INTO vstep_writing_parts (part_number, description, sample, topic_id, section_id)
        VALUES ('1',
                'You should spend about 20 minutes on this task.
Your English-speaking friend, Clare, has recently gone to live in another city. Read part of her email below:

Well, I''ve now been here for two weeks and I''m beginning to get used to my new life here.
I''ve certainly been very busy since I moved here - there have been all sorts of things happening!
I''m quite happy in my new home although lots of my belongings are still in bags and boxes!
I''m hoping to find time to unpack everything soon.
I''m glad I decided to come and live here - it''s a really good city.
But there are some things and people that I miss of course!
It would be really good if you could come and stay with me here, perhaps in a couple of months when I really settle down.
What do you think?
Keep in touch.
Clare.

Write a reply to Clare. In your email, you have to ask her what is happening to her, tell her to describe her new home, ask her to tell you what and who she misses after she moves there and suggest the time when you can visit her.
You should write at least 120 words.',
                'Hi Clare,
I was so happy to receive your email and hear that you are getting used to your new life in the city. It sounds like you have been incredibly busy since you moved!
You mentioned that "all sorts of things" have been happening lately. I’m really curious to know more details! What exactly has been going on? Have you found a new job or met any interesting neighbors yet? Please tell me everything in your next email.
I’m also dying to hear about your new place. Since you are still unpacking, it must be quite chaotic, but could you describe what your new home looks like? Does it have a nice view or a big kitchen like you always wanted?
Moving to a new city is exciting, but I know it can be lonely sometimes. Is there anything or anyone in particular that you miss from here? We all miss you very much, especially our Saturday coffee group.
Regarding your invitation, I would love to come and stay with you! How about I visit you during the summer holiday in July? That should give you enough time to settle down completely.
I can’t wait to see you again.
Best regards, [Your Name]',
                v_topic_w1_id, v_writing_section_id),
               ('2',
                'You should spend about 40 minutes on this task.

Write about the following topic:
Some people argue that we have to think twice before deciding to eat fast food because of some health problems it may cause, while others believe that this kind of food is a good choice for those with a very busy life.
Which opinion do you agree with?
Use specific reasons and examples to support your answer.

You should write at least 250 words.',
                'The consumption of fast food has become a controversial topic in modern society. While some people argue that fast food is an excellent choice for individuals with hectic schedules, others advocate for limiting its intake due to potential health risks. From my perspective, although fast food offers undeniable convenience, I agree that we should think twice before eating it because of its detrimental effects on our health.
On the one hand, it is understandable why fast food is popular among busy people. In today''s fast-paced world, many workers and students do not have enough time to shop for ingredients and cook nutritious meals. Fast food chains provide a quick and tasty solution, allowing people to grab a meal in minutes and get back to their work. For example, a drive-through burger saves much more time than preparing a traditional dinner.
On the other hand, the negative impacts of fast food on human health are severe and cannot be ignored. Firstly, these types of food are typically high in calories, unhealthy fats, and sugar, but low in essential nutrients. Regular consumption can lead to obesity, diabetes, and cardiovascular diseases, which are major health concerns globally. Secondly, fast food often contains numerous preservatives and additives to enhance flavor and shelf life. Over time, ingesting these chemicals can weaken the immune system and cause long-term health issues.
In conclusion, while fast food serves as a convenient temporary solution for busy lifestyles, I firmly believe that health should always be the priority. The risks of chronic diseases outweigh the time saved. Therefore, people should make an effort to plan healthy meals or choose healthier alternatives, even when they are busy.',
                v_topic_w2_id, v_writing_section_id);

        INSERT INTO vstep_speaking_parts (part_number, name, description, transcript_sample, topic_id, section_id)
        VALUES ('1', 'Social Interaction',
                'Let''s talk about noise.
    - Do you like to live in a noisy place or a quiet place?
    - What kind of noise disturbs you most?
    - Does noise affect your health?

Let''s talk about your favorite photograph.
    - What is your favorite photograph?
    - When was it taken?
    - What makes the photograph special to you?',
                'Noise.
    - I definitely prefer a tranquil environment over a noisy one. The constant cacophony of city life can be quite draining for me. I need a quiet sanctuary to recharge my batteries after a long day of work, so living in a peaceful residential area is a top priority.
    - I find high-pitched, incessant noises to be the most disturbing, such as the sound of construction drills or honking horns during rush hour. They are incredibly jarring and break my concentration immediately, making it impossible to focus on anything else.
    - Yes, undoubtedly. Noise pollution is often called a ''silent killer''. Prolonged exposure to loud noise can lead to elevated stress levels, hypertension, and even sleep deprivation. It negatively impacts both mental and physical well-being in the long run.

Favorite photograph.
    - My all-time favorite photograph is a candid shot taken at my university graduation ceremony. It features my parents and me laughing naturally, holding my diploma. It’s not a staged or professional photo, but it captures the pure joy of that moment perfectly.
    - It was snapped about two years ago, right after the graduation ceremony concluded. It marks a significant milestone in my life, symbolizing the end of my academic journey and the beginning of adulthood. That day is still etched in my memory.
    - It holds immense sentimental value to me. Whenever I look at it, it evokes a strong sense of nostalgia and pride. It reminds me of the support my parents gave me and the achievement I worked so hard for. It’s a tangible piece of a cherished memory.',
                v_topic_s1_id, v_speaking_section_id),
               ('2', 'Solution Discussion',
                ' You are thinking about how to spend your evening. There are three options: hanging out with friends, reading books, and surfing the Internet. Explain your choice.',
                'Well, looking at the situation where I have a free evening and need to choose an activity, I would definitely opt for hanging out with friends.
First of all, spending time with friends is a great way to relieve stress and recharge my battery. After a hard working day, having a chat or a coffee with my besties helps me forget about my worries. It also strengthens our relationship, which is very important to me.
Secondly, hanging out is much more active and exciting compared to the other options. We can go to the cinema, try new food, or simply walk around the city, which creates memorable experiences.
I wouldn''t choose reading books because I have been reading documents all day for my work, so I don''t want to strain my eyes anymore. As for surfing the Internet, while it is entertaining, it is quite a passive activity. I think I spend enough time in front of screens, so I prefer real-life interaction in the evening.
In conclusion, to relax and bond with others, hanging out with friends is my best choice.',
                v_topic_s2_id, v_speaking_section_id),
               ('3', 'Topic Development',
                'Topic: There are several ways for people to make friends.
    - Joining social events.
    - Forming interest-based groups.
    - Attending parties.
    - [Your own idea]
Follow-up questions:
    - Should people trust online friends? Why or why not?
    - What factors can contribute to a true friendship?
    - Which one is more important: family or friends?',
                'Generally speaking, expanding one''s social circle is essential for a happy life, and I believe there are several effective ways to make new friends.
First of all, joining social events such as charity work or community service is a fantastic method. People who participate in these activities often share similar values, like kindness and compassion, which makes it easy to start a conversation and build a deep connection.
Secondly, forming interest-based groups is highly recommended. Whether it is a football club, a reading society, or a coding team, having a shared hobby provides endless topics to discuss. This natural common ground helps friendship develop organically without awkwardness.
Thirdly, attending parties remains a traditional yet effective way. The atmosphere at parties is usually relaxed and open, encouraging people to mingle and introduce themselves to strangers they might not meet otherwise.
Finally, I would like to add that using social media is a powerful modern tool. Platforms like Facebook or online forums allow us to find people with niche interests globally, breaking down geographical barriers.
In short, whether through events, hobbies, parties, or the internet, opportunities to make friends are everywhere if we open up.',
                v_topic_s3_id, v_speaking_section_id);

        -- ================================================================================= --
        -- SECTION 4: LISTENING CONTENT (Path: test10)
        -- ================================================================================= --

        -- Listening Part 1: Short Announcements
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Part 1: Short Announcements',
                '1. Why is the speaker apologizing? Your attention, please. The library will be closing at 3 o''clock today in order to add new books and periodicals to its collection. Due to the need to take accurate inventory, we cannot allow books to be checked out today. We apologize for any inconvenience this may cause.
2. Why would Daniel Jergens like to reschedule the meeting? Hello, Mr. Thompson, this is Daniel Jergens in the finance division. I am calling about the upcoming meeting with representatives of Shoal Barrier Associates. If you are free, we would like to move the meeting forward by one week. The main reason for this is that we need to wrap up the purchase as quickly as possible. Please get back to me about this as soon as you can.
3. Why will the information technology division be relocating earlier? Beginning Wednesday, June 3, we will be temporarily relocating to the third floor of our Capital Cities branch downtown. Before the full relocation, the information technology section will be moving to the Capital Cities branch on May 20. This step will be necessary with the disruption of network service caused by the construction work.
4. What is the message mainly about? Hello, Mrs. Hartman. This is Andy Synton with Premier Design Interiors. I have a few questions about your recent furniture order. A number of the items you requested are not in stock at the moment. However, we are able to offer you very similar products that can be shipped right away. Please let me know if you are interested in this.
5. What is the purpose of the talk? OK, everyone. I asked you all to come today so that you know the schedule for the next 4 months. As I''m sure you all have heard, we recently received a major contract from Confederated Enterprises. However, we''re really going to have to rush in order to meet the deadline in 4 months. So, I have broken down the tasks that need to be accomplished by each department and will be assigning them to you. After I give out your department''s tasks, I''d like you to create a plan showing how you''ll be able to complete the assignments by the deadline. I''ll need those work plans e-mailed to me by this Friday.
6. Who most likely is the speaker? Good evening. This message is for Marty from Clara Clayton. I''m just calling to let you know that I may have found an office space that might be exactly what you''re looking for. It has 6 executive offices and a conference room. The only problem is that it isn''t as close to the subway station as you wanted. However, it is in a waterfront building, so the view is quite spectacular. The rent is 8,000 dollars a month. So, if you''re interested, give me a call and I can arrange for us to have a look at it today with the landlord. I might not be in the office, so please call me on my mobile. Thanks a lot, Marty. I''ll speak with you soon.
7. What will be provided for the travelers? May I have your attention, please? Due to severe weather conditions, all outgoing flights after 7 p.m. on Europeo Airlines to Milan have been cancelled. This includes the 7:30 flight as well. The next available flight to Milan Malpensa International will be tomorrow morning at 8 o''clock. We apologize for the inconvenience and will be offering hotel accommodations and shuttle bus service to those passengers who require them. For further information, please go to the Europeo Airlines counter. Thanks for your patience and understanding.
8. What is the celebration for? It is my great privilege to welcome you all to this evening''s anniversary celebration. In just over a decade, we have become one of the most reputable names in the American office supplies industry. It is largely because of your efforts that we have made such tremendous strides.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, section_id)
        VALUES ('uploads/audios/vstep_tests/test10/p1.mp3', '1', v_listening_tran1_id, v_listening_section_id)
        RETURNING id INTO v_listening_part1_id;

        -- Listening Part 2: Conversations
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 1: Plumber', 'M: Did you find out when the plumber is going to be here to fix the broken pipe?
W: Yes, I called at 1 o''clock, and he said he was tied up in another building and would be here by 2.
M: Okay, it''s ten minutes to 2 right now. Could you do me a favor and make sure the work goes smoothly when he gets here? I have to step out of the office to meet a client but should be back by 4 o''clock.
W: Okay, I will see you later.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 2: Chicago Conference', 'W: John, are you planning to go to Chicago to attend the big conference tomorrow? I heard it''s going to be great.
M: Well, I really want to, but I can''t. I just came back from a business trip in Europe, so I have so much work piled up on my desk.
W: I''m sorry to hear that. Tell you what... I''ll take my video camera with me, and I will film the speeches you''d like to see.
M: Oh, that would be great. Thanks, Susan.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 3: Computer Shipment', 'W: Have you sent out the shipment of computers to the electronics shop yet? The owner just called and said he needs them within the hour.
M: The truck left ten minutes ago, so it should arrive at the store in the next fifteen minutes. Do you want me to check to see where the driver is now?
W: That''s okay. So long as it has left, it''ll be fine. Now could you do me a favor and get those boxes loaded on to the truck parked over there?
M: Okay, I will take care of that right away.')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test10/p2.mp3', '2', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part2_id;

        -- Listening Part 3: Talks/Lectures
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 1: Cold War', 'OK class. I want to talk to you about the Cold War today. Now, the Cold War wasn''t just one single war. It was actually a long time of aggression. It, um, it lasted about fifty years! Anyway, the Cold War was mainly between the US and the USSR. That was Russia''s old name. They had different opinions on just about everything. Oh, and Joseph Stalin, who we have talked about before, was the leader of the USSR at the start of the Cold War. Anyway! There was a lot of suspicion during the Cold War. But, the US and the USSR never actually fought each other. This is because both countries had nuclear weapons. So, they were afraid of each other. They didn''t want to destroy the whole world. And that might have happened... if they''d fought each other. But, instead of fighting, they showed their different opinions by competing with each other. For example, they made their militaries bigger. And they raced each other to see who could get a person in space first. Stuff like that. But, a lot of the problems were political. The two countries were very different, and so they couldn''t get along. This is what caused the Cold War.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 2: Georges Seurat', 'M: OK, yesterday we read about Georges Seurat. Now, many people would like to paint like Seurat. But, very few people can. He invented a very precise way of painting. It looks different and is hard to do because it is so exact. There were various styles of painting but Seurat decided to make a different one. The first difference was that Seurat took a lot of time to prepare before he painted. He planned his paintings very carefully. He made many drawings to decide on the best way to reproduce the scene. He worked for many hours before he started to paint. With this style, you have to have a clear purpose. With other styles at this time, they had very little time to prepare. Now, the second difference was that he used pure colors. He understood that the eye would blend the colors. He knew if he painted red next to yellow, the eye would see orange. OK?
W: Why didn''t he just mix the paints like other artists? Wouldn''t that have been easier?
M: Yes, but using pure colors made the painting very bright. These paintings don''t look bright in books. But when you see them in person... Wow! They are great! Now, as you know the biggest difference was that Seurat didn''t use brush strokes. He painted tiny dots. One at a time. Millions and millions of dots and some of his paintings were VERY big! Can you imagine how long this took? One painting took two years! Of course, that didn''t mean that Seurat was a better painter. All the well-known painters back then were very good and made beautiful paintings. But, Seurat was very proud of his different way of painting. He felt that this new style represented people and nature very well.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 3: Snake Protection', 'W: Today, we''re going to talk about snakes. Can you imagine eating a snake? Me neither. But there are creatures that do. This is a problem for snakes. So how do they solve this problem? They have to protect themselves. Let''s look at three types of snakes. The rattlesnake, spitting cobra, and hognose snake. They all have unique ways of protecting themselves. The rattlesnake solves this problem in a unique way. You see, rattlesnakes are born with small beads on their tails. As an average snake gets older, it grows more beads. These beads rub together and make a rattling sound. OK, so when does the rattlesnake make this noise? When it thinks an animal might attack it. It cannot shield itself so it tries to scare the creature by rattling its tail. The spitting cobra has another way to protect itself. What does it do? It sprays poison from its mouth. OK? But this snake doesn''t just spray it anywhere. No, it sprays it into the eyes of the creature that is attacking it. This is very effective because eyes are sensitive. The spray stops the creature from seeing. And the snake gets away. Next, we have the hognose snake. It''s less aggressive. So what does it do? The hognose snake plays dead. That''s right! It will twist and roll like it''s dying. Then it will lie still on its back. The snake will even hang its tongue out of its mouth! Can you believe that? So, by playing dead, it actually survives.')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test10/p3.mp3', '3', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part3_id;

        -- ================================================================================= --
        -- SECTION 5: READING PASSAGES
        -- ================================================================================= --

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('1', 'American Literature', 'This rapid transcontinental settlement and these new urban industrial circumstances of the last half of the 19th century were accompanied by the development of a national literature of great abundance and variety. New themes, new forms, new subjects, new regions, new authors, new audiences all emerged in the literature of this half century...', v_reading_section_id) RETURNING id INTO v_reading_part1_id;
        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('2', 'Daniel Boone', 'When Daniel Boone died peacefully in bed in his son Nathan''s elegant stone Missouri farmhouse on September 26, 1820, the surge of emigrants along the Oregon Trail was still a generation away. But Boone already exemplified the pioneer at his best...', v_reading_section_id) RETURNING id INTO v_reading_part2_id;
        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('3', 'The Solar System', 'The Solar System, as we know it, contains over 178 objects which revolve around our central star, or the Sun. Some of these objects can be seen from Earth with the unaided eye or an earth-based telescope, but the majority have only been detected through the development of instruments such as the Hubble Space Telescope...', v_reading_section_id) RETURNING id INTO v_reading_part3_id;
        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('4', 'OTEC & Tidal Energy', 'Ocean Thermal Energy Conversion (OTEC) is a method of producing electricity developed from the temperature difference that subsists between deep and shallow waters. It converts solar radiation to electric power. The system uses the ocean''s natural thermal gradient to direct a power-producing cycle...', v_reading_section_id) RETURNING id INTO v_reading_part4_id;

        -- ================================================================================= --
        -- SECTION 6: QUESTIONS (Listening & Reading)
        -- ================================================================================= --

        --- LISTENING QUESTIONS ---
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer, question_number, type, part_id)
        VALUES
            ('Why apologizing?', 'schedule', 'delay', 'confirm', 'request files', 'D', 1, 'L', v_listening_part1_id),
            ('Reschedule?', 'Barrier', 'Purchase quickly', 'Contract', 'Weather', 'B', 2, 'L', v_listening_part1_id),
            ('Relocating earlier?', 'Staff', 'Network service', 'Relocation', 'Costs', 'B', 3, 'L', v_listening_part1_id),
            ('Message about?', 'Substituting order', 'Number', 'List', 'Shipping', 'A', 4, 'L', v_listening_part1_id),
            ('Purpose talk?', 'Complaints', 'Presentation', 'Celebrate', 'Assignments', 'D', 5, 'L', v_listening_part1_id),
            ('Speaker?', 'Landlord', 'Executive', 'Agent', 'Police', 'C', 6, 'L', v_listening_part1_id),
            ('Provided?', 'Flight', 'Vouchers', 'Clothing', 'Rooms', 'D', 7, 'L', v_listening_part1_id),
            ('Celebration?', 'Merger', 'Anniversary', 'CEO', 'Stock', 'B', 8, 'L', v_listening_part1_id),
            ('Plumber now?', 'Lunch', 'Working elsewhere', 'Home', 'Favor', 'B', 9, 'L', v_listening_part2_id),
            ('Arrival?', '1', '2', '3', '4', 'B', 10, 'L', v_listening_part2_id),
            ('Going?', 'Meet client', 'Talk plumber', 'Fix', 'Lunch', 'A', 11, 'L', v_listening_part2_id),
            ('Back?', '1', '2', '3', '4', 'D', 12, 'L', v_listening_part2_id),
            ('Conference?', 'Today', 'Tomorrow', 'Week', 'Month', 'B', 13, 'L', v_listening_part2_id),
            ('Missing?', 'Business trip', 'Vacation', 'Work', 'Review', 'C', 14, 'L', v_listening_part2_id),
            ('Been to?', 'Chicago', 'Toronto', 'Europe', 'Asia', 'C', 15, 'L', v_listening_part2_id),
            ('Thanking?', 'Ride', 'Recorder', 'Place', 'Record sessions', 'D', 16, 'L', v_listening_part2_id),
            ('Conversation?', 'Truck', 'Bus', 'Warehouse', 'Store', 'C', 17, 'L', v_listening_part2_id),
            ('Arrival?', '5', '15', 'Evening', 'Morning', 'B', 18, 'L', v_listening_part2_id),
            ('Speaker?', 'Manager', 'Director', 'Secretary', 'Blue worker', 'D', 19, 'L', v_listening_part2_id),
            ('Next?', 'Call', 'Talk', 'Turn on', 'Boxes', 'D', 20, 'L', v_listening_part2_id),
            ('Topic?', 'Leaders', 'Cold War', 'Wars', 'Impacts', 'B', 21, 'L', v_listening_part3_id),
            ('Never fought?', 'Nuclear', 'Stalin', 'Not destroy world', 'Destroy US', 'C', 22, 'L', v_listening_part3_id),
            ('Duration?', '50', '60', '70', '80', 'A', 23, 'L', v_listening_part3_id),
            ('Inferred?', 'Opinions', 'Violent', 'History', 'Dramatically', 'A', 24, 'L', v_listening_part3_id),
            ('Describe?', 'Contrast', 'Examples', 'Chronologically', 'Definitions', 'B', 25, 'L', v_listening_part3_id),
            ('Mainly about?', 'Eye', 'Neo-Impressionism', 'Artists', 'Difference', 'D', 26, 'L', v_listening_part3_id),
            ('Opinion?', 'Strokes', 'Surprised', 'Difficult', 'Doesn''t like', 'C', 27, 'L', v_listening_part3_id),
            ('Why not blend?', 'Ruin', 'Not real', 'Divided', 'Bright', 'D', 28, 'L', v_listening_part3_id),
            ('True Seurat?', 'Best', 'Proud', 'Brush', 'Fast', 'B', 29, 'L', v_listening_part3_id),
            ('Organize?', 'Style', 'Styles', 'Seurat/Others', 'Style/Other styles', 'D', 30, 'L', v_listening_part3_id),
            ('About?', 'Feeding', 'Protect', 'Dangerous', 'Poison', 'B', 31, 'L', v_listening_part3_id),
            ('Beads?', 'Dangerous', 'Compare', 'Scares off', 'Hunt', 'C', 32, 'L', v_listening_part3_id),
            ('Spray?', 'Hunting', 'Snakes', 'Tongue', 'Eyes', 'D', 33, 'L', v_listening_part3_id),
            ('Attitude?', 'Amazed', 'Stupid', 'Best', 'Dangerous', 'A', 34, 'L', v_listening_part3_id),
            ('Inferred?', 'Rattles', 'Sick', 'Beads sound', 'No creatures', 'C', 35, 'L', v_listening_part3_id);

        --- READING QUESTIONS (Questions 1-40 with Updated Explanations - Numbers Removed) ---
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer, explanation, question_number, type, part_id)
        VALUES
            ('Main idea?', 'Less provincial', 'WW1', 'Shift', 'Wary', 'A', 'Bài đọc so sánh văn học cũ (mang tính địa phương, tập trung ở New England) với văn học mới mở rộng ra toàn quốc và thế giới, nên "less provincial" (ít cục bộ/tỉnh lẻ hơn) là đáp án đúng mô tả ý chính.', 1, 'R', v_reading_part1_id),
            ('Previous discussed?', 'Tradition', 'Industrialization', 'Fashions', 'Limitations', 'B', 'Cụm từ "This rapid transcontinental settlement..." (Sự định cư nhanh chóng này...) ở đầu bài ám chỉ những sự kiện về công nghiệp hóa và di dân đã được thảo luận ở đoạn văn trước đó.', 2, 'R', v_reading_part1_id),
            ('Word "evolved" means?', 'Famous', 'Back', 'Diminished', 'Changed', 'D', 'Trong ngữ cảnh nói về sự phát triển của văn học qua thời gian, "evolved" (tiến hóa) đồng nghĩa với "changed" (thay đổi/phát triển).', 3, 'R', v_reading_part1_id),
            ('Word "it" refers to?', 'Population', 'Energy', 'American literature', 'Manufacturing', 'C', 'Đại từ "it" trong câu "...just as its center of production..." thay thế cho danh từ chủ ngữ chính của mệnh đề là "American literature" (Văn học Mỹ).', 4, 'R', v_reading_part1_id),
            ('Word "exotic" means?', 'Urban', 'Unusual', 'Well-known', 'Old-fashioned', 'C', '"Exotic" thường dùng để chỉ những nơi chốn xa lạ, kỳ thú; trong ngữ cảnh này nó gần nghĩa nhất với "unusual" (khác thường, lạ lẫm).', 5, 'R', v_reading_part1_id),
            ('Purpose of "indeed"?', 'Emphasize contrast', 'Variety', 'Wind down', 'Favorable', 'A', 'Tác giả dùng từ "indeed" (thực vậy/quả thực) trong cấu trúc lặp lại "No longer..." để nhấn mạnh sự đối lập mạnh mẽ giữa văn học mới và cũ.', 6, 'R', v_reading_part1_id),
            ('Phrase "these years" refers to?', '1850-1900', '1900s', 'Early 1800s', 'Present', 'A', 'Cụm từ "these years" ám chỉ khoảng thời gian được nhắc đến xuyên suốt bài là "last half of the 19th century" (nửa sau thế kỷ 19), tức là giai đoạn 1850-1900.', 7, 'R', v_reading_part1_id),
            ('Inferred Walt Whitman?', 'Disliked', 'Disapproving', 'Wrote Leaves of Grass', 'Diplomat', 'C', 'Đoạn văn trích dẫn lời Walt Whitman nói về tác phẩm chính của chính ông ("his own major work") là "Leaves of Grass".', 8, 'R', v_reading_part1_id),
            ('Inferred EXCEPT?', 'Not regarded internationally', 'Themes', 'Traditions', 'Reform', 'A', 'Câu hỏi tìm ý SAI (EXCEPT). Bài đọc khẳng định văn học Mỹ đã tự thiết lập vị thế là nơi sản sinh các tác phẩm lớn ("establish itself as a producer of major works"), trái ngược với ý nói nó không được đánh giá cao trên quốc tế.', 9, 'R', v_reading_part1_id),
            ('Academic course?', 'European history', 'American literature', 'Current events', 'International', 'B', 'Bài văn bàn về lịch sử, các trào lưu và sự phát triển của văn học Mỹ, nên nó sẽ xuất hiện trong khóa học "American literature".', 10, 'R', v_reading_part1_id),
            -- Passage 2
            ('Purpose writing?', 'Chronicle pioneer', 'Romanticize', 'Successes', 'Explorations', 'A', 'Mục đích của bài viết là ghi chép lại ("chronicle") cuộc đời của Daniel Boone từ khi sinh ra, lập nghiệp, thăng trầm cho đến khi qua đời như một hình mẫu tiên phong.', 11, 'R', v_reading_part2_id),
            ('Area NOT successful?', 'Politics', 'Hunting', 'Business', 'Military', 'C', 'Boone liên tục thất bại trong các vấn đề liên quan đến đất đai và kinh doanh (mất đất do công ty bất hợp pháp, quên đăng ký giấy tờ), cho thấy ông không thành công trong mảng "business".', 12, 'R', v_reading_part2_id),
            ('Phrase "fair and square" means?', 'Honest', 'Simple', 'Efficient', 'Lucrative', 'A', 'Thành ngữ "fair and square" có nghĩa là quang minh chính đại, công bằng và trung thực, đồng nghĩa với "honest".', 13, 'R', v_reading_part2_id),
            ('Boone died?', 'Rich', 'Eternal optimist', 'California', 'Lonely', 'B', 'Bài viết mô tả ông dù già và mất đất nhưng vẫn "cheerfully" (vui vẻ) và "Ever hopeful" (luôn hy vọng), cho thấy ông là người lạc quan ("eternal optimist").', 14, 'R', v_reading_part2_id),
            ('Namesake city?', 'North Carolina', 'Transylvania', 'Kentucky', 'Missouri', 'C', 'Bài đọc nêu rõ sau khi dẫn đoàn người đi qua Cumberland Gap, ông đã thành lập thị trấn Boonesboro ("set up a town Boonesboro") tại Kentucky.', 15, 'R', v_reading_part2_id),
            ('Transylvania Company wanted?', 'Settle Kentucky', 'Rights', 'Indians', 'Missouri', 'A', 'Công ty Transylvania tuyển Boone để thực hiện kế hoạch mở đường đưa người định cư vào Kentucky ("open up Kentucky to settlers").', 16, 'R', v_reading_part2_id),
            ('Word "undaunted" means?', 'Unscrupulous', 'Fearless', 'Undiscouraged', 'Uninformed', 'C', '"Undaunted" nghĩa là không bị khuất phục, không nản lòng dù gặp khó khăn, đồng nghĩa với "undiscouraged".', 17, 'R', v_reading_part2_id),
            ('Louisiana Purchase?', 'Missouri claim', 'Revoked bequest', 'Drove Spanish', 'Excluded', 'B', 'Việc Mỹ thực hiện thương vụ Louisiana Purchase (mua lại vùng đất bao gồm Missouri) đã khiến giấy tờ đất đai do người Tây Ban Nha cấp trước đó cho Boone bị vô hiệu, làm ông mất đất.', 18, 'R', v_reading_part2_id),
            ('Boone''s children?', 'Better off', 'Supported', 'Kentucky', 'No land', 'A', 'Đoạn văn ghi rõ vụ mua bán Louisiana khiến Boone mất đất "but not his children landless" (nhưng con ông thì không bị mất đất), suy ra con ông vẫn có tài sản.', 19, 'R', v_reading_part2_id),
            ('Attitude Boone?', 'Admiring', 'Critical', 'Admonishing', 'Indifferent', 'A', 'Tác giả dùng những từ ngữ tích cực như "exemplified the pioneer at his best", "intelligent", "cherfully" để mô tả Boone, thể hiện thái độ ngưỡng mộ ("admiring").', 20, 'R', v_reading_part2_id),
            -- Passage 3
            ('Hubble Telescope?', 'Defective', 'Voyager', 'Age', 'Unveil mysteries', 'D', 'Kính viễn vọng Hubble giúp thu thập thông tin để các nhà nghiên cứu đưa ra giả thuyết về nguồn gốc các vật thể, tức là giúp vén màn các bí ẩn ("unveil many mysteries").', 21, 'R', v_reading_part3_id),
            ('Word "composition" means?', 'Make-up', 'Musical', 'Evolution', 'Revolution', 'A', '"Composition" nói về các thành phần cấu tạo nên một vật thể, đồng nghĩa với "make-up" (cấu tạo/thành phần).', 22, 'R', v_reading_part3_id),
            ('Word "disturbed" means?', 'Broken', 'Attracted', 'Bothered', 'Imported', 'C', 'Trong ngữ cảnh đám mây khí bị tác động bởi một sự kiện lớn (như vụ nổ siêu tân tinh), "disturbed" (bị xáo trộn) gần nghĩa với "bothered" (bị quấy rầy/tác động).', 23, 'R', v_reading_part3_id),
            ('Essential highlighted sentence?', 'Planet from gases', 'Distance Jupiter', 'Distance Sun affected formation', 'Sun evolved', 'C', 'Câu được highlight giải thích rằng sự khác biệt về cấu tạo giữa hành tinh trong và ngoài dẫn đến giả thuyết là khoảng cách từ Mặt trời đã ảnh hưởng đến sự hình thành của chúng.', 24, 'R', v_reading_part3_id),
            ('Separated by?', 'Asteroid belt', 'Star', 'Comets', 'Moon', 'A', 'Đoạn 5 nêu rõ các hành tinh bên trong và bên ngoài được ngăn cách bởi một vành đai tiểu hành tinh ("separated by an asteroid belt").', 25, 'R', v_reading_part3_id),
            ('Solar system EXCEPT?', 'Rock inner', 'New discoveries', 'Asteroids', 'Comets visible naked eye', 'D', 'Câu hỏi tìm ý SAI (EXCEPT). Bài đọc chỉ nói "Some" (một số) vật thể nhìn thấy được bằng mắt thường, chứ không nói là "Most" (hầu hết) các sao chổi đều nhìn thấy được bằng mắt thường.', 26, 'R', v_reading_part3_id),
            ('Pluto paragraph 5?', 'Composition', 'Formation', 'Discoveries occurring', 'Distinction', 'C', 'Tác giả nhắc đến Pluto như một ví dụ điển hình cho việc phát hiện mới dẫn đến sự phân loại lại ("new discoveries... need for further classification"), từ hành tinh xuống hành tinh lùn.', 27, 'R', v_reading_part3_id),
            ('Inferred planets?', 'Broke Moon', 'Collided growth', 'Initially asteroids', 'Black hole', 'C', 'Bài đọc giải thích các hạt bụi va chạm tạo thành vật thể lớn hơn gọi là tiểu hành tinh ("asteroids"), và những cái lớn nhất trong số đó trở thành hành tinh.', 28, 'R', v_reading_part3_id),
            ('Universe origins?', 'Nebula collapsed', 'Black hole', 'Super being', 'Sun collapsed', 'A', 'Theo đoạn 2, nguồn gốc vũ trụ (hệ mặt trời) bắt đầu khi một tinh vân ("nebula") bị sụp đổ dưới sức hút trọng lực của chính nó ("collapse under its own gravity").', 29, 'R', v_reading_part3_id),
            ('Sentence fit?', '[A]', '[B]', '[C]', '[D]', 'B', 'Câu cần điền "This cloud began to rotate..." (Đám mây này bắt đầu xoay...) phù hợp nhất ở vị trí [B] để nối tiếp ý "forming a cloud" (tạo thành đám mây) ở câu trước và dẫn dắt đến việc trung tâm nóng lên thành sao ở câu sau.', 30, 'R', v_reading_part3_id),
            -- Passage 4
            ('OTEC uses?', 'Wave', 'Salt', 'Seawater temperature differences', 'Surface', 'C', 'OTEC là viết tắt của Ocean Thermal Energy Conversion, dựa trên sự chênh lệch nhiệt độ ("temperature differences") giữa nước sâu và nước bề mặt.', 31, 'R', v_reading_part4_id),
            ('Word "absorb" means?', 'Take in', 'Work', 'Reject', 'Efficient', 'A', 'Trong ngữ cảnh biển hấp thụ bức xạ mặt trời, "absorb" (hấp thụ) đồng nghĩa với "take in" (thu vào).', 32, 'R', v_reading_part4_id),
            ('Word "converted" means?', 'Consumed', 'Released', 'Used', 'Transformed', 'D', '"Converted" nghĩa là chuyển đổi từ dạng này sang dạng khác (nhiệt sang điện), đồng nghĩa với "transformed" (biến đổi).', 33, 'R', v_reading_part4_id),
            ('Surface water example?', 'Perfect', 'Specific requirements OTEC', 'Calculations', 'Water superior', 'B', 'Nhiệt độ nước bề mặt được nhắc đến như một trong những điều kiện cụ thể ("requirements") cần thiết để hệ thống OTEC hoạt động hiệu quả.', 34, 'R', v_reading_part4_id),
            ('Main problem closed cycle?', 'Salt', 'Environmental', 'Pollution', 'Cost too high', 'D', 'Bài đọc nêu lý do nhà máy năm 1993 là nguồn năng lượng không thực tế ("impractical") vì nguyên vật liệu sử dụng quá đắt đỏ ("materials used were expensive"), tức là chi phí quá cao.', 35, 'R', v_reading_part4_id),
            ('Essential highlighted sentence?', 'Islands self-sufficient', 'Co-dependency', 'Autonomous cost effective society', 'Societies dependent', 'C', 'Câu highlight nói về việc hệ thống OTEC giúp tạo ra các cộng đồng đảo tự cung tự cấp ("self-sustaining"), không phụ thuộc nhiên liệu nhập khẩu, tương đương với một xã hội tự chủ hoàn toàn.', 36, 'R', v_reading_part4_id),
            ('True tidal energy?', 'Hydrological', 'Small', 'No effects', 'Needs barrage', 'D', 'Năng lượng thủy triều cần nước bị giữ lại trong hồ chứa sau các đập nước ("trapped in reservoirs behind dams"), tức là cần một con đập ("barrage") để hoạt động.', 37, 'R', v_reading_part4_id),
            ('Word "practical" means?', 'Unnecessary', 'Swift', 'Useful', 'Sensitive', 'C', '"Practical" trong ngữ cảnh chuyển động xoay này là hữu dụng và thực tế, đồng nghĩa với "useful" (có ích).', 38, 'R', v_reading_part4_id),
            ('Characteristics EXCEPT?', 'Temperature', 'Not technically feasible', 'Ships', 'Self-sufficient', 'B', 'Câu hỏi tìm ý SAI (EXCEPT). Bài đọc nói OTEC có tiềm năng cung cấp điện lớn và đang được phát triển để hiệu quả hơn, không hề nói là nó "không khả thi về mặt kỹ thuật" (not technically feasible).', 39, 'R', v_reading_part4_id),
            ('Sentence fit?', '[A]', '[B]', '[C]', '[D]', 'B', 'Câu cần điền miêu tả cơ chế hoạt động: "It was turned by water flowing under the wheel..." (Nó được quay bởi dòng nước chảy dưới bánh xe...). Câu này bổ sung ý nghĩa hoàn hảo ngay sau câu nhắc đến "undershot waterwheel" (bánh xe nước kiểu chảy dưới) ở vị trí [B].', 40, 'R', v_reading_part4_id);
    END
$$;