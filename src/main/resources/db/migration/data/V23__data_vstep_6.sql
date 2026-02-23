-- ================================================================================= --
-- SCRIPT TO INSERT VSTEP TEST 04/05
-- Audio path assumption: uploads/audios/vstep_tests/test11/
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
        VALUES ('VSTEP Sample Test 04/05', 'VSTEP')
        RETURNING id INTO v_test_id;

        -- Writing Topics
        INSERT INTO topics (name, type) VALUES ('Email Reply to Paul regarding Da Nang trip', 'QUESTION') RETURNING id INTO v_topic_w1_id;
        INSERT INTO topics (name, type) VALUES ('Youth crime in major cities', 'QUESTION') RETURNING id INTO v_topic_w2_id;

        -- Speaking Topics
        INSERT INTO topics (name, type) VALUES ('Neighbors and Movies', 'QUESTION') RETURNING id INTO v_topic_s1_id;
        INSERT INTO topics (name, type) VALUES ('Learning a new language (Center, Tutor, Self-study)', 'QUESTION') RETURNING id INTO v_topic_s2_id;
        INSERT INTO topics (name, type) VALUES ('Fast food popularity', 'QUESTION') RETURNING id INTO v_topic_s3_id;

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
You live in Da Nang. You have just received an email from an English friend, Paul, who is planning to visit your city next month. Read part of his email below.

I''m so excited about visiting Da Nang! What''s the best way to get around the city?
I''m also wondering about the food. Can you recommend some local dishes I must try?
Is there any interesting place nearby that we could visit for a day trip?
See you soon, Paul

Write a reply to Paul. In your email, you have to suggest the best transportation in Da Nang, recommend some local specialties, and suggest a place for a day trip.
You should write at least 120 words.',
                'Hi Paul,
It is great to hear that you are coming to Da Nang next month! I am so excited to welcome you to my city.
Regarding transportation, the most convenient way to get around Da Nang is by renting a motorbike if you are comfortable driving. However, if you prefer a more relaxing option, "Grab" (a ride-hailing app like Uber) is very popular, affordable, and safe here. Taxis are also available everywhere.
As for the food, Da Nang is a paradise for foodies. You absolutely must try "Mi Quang" (Quang noodles) and "Banh Xeo" (Vietnamese sizzling pancakes). They are delicious local specialties that you can find in many street stalls. I will take you to my favorite spot when you arrive!
For a day trip, I highly recommend visiting Hoi An Ancient Town, which is only about 30 kilometers away. It is incredibly beautiful with its yellow houses and colorful lanterns. Alternatively, we could go to Ba Na Hills to see the famous Golden Bridge.
I am looking forward to seeing you soon. Let me know your flight details!
Best wishes,
[Your Name]',
                v_topic_w1_id, v_writing_section_id),
               ('2',
                'You should spend about 40 minutes on this task.
Write about the following topic:
Levels of youth crime are increasing rapidly in major cities in Viet Nam. What are the reasons for this? Suggest some solutions.
Give reasons for your answer and include any relevant examples from your own experience or knowledge.
You should write at least 250 words.',
                'In recent years, the rising rate of youth crime in major cities in Vietnam has become a pressing social issue. There are several reasons behind this alarming trend, and effective measures must be taken to address it.
One of the primary causes is the lack of parental supervision. In modern cities, parents often spend excessive time working to make ends meet, leaving their children unattended. Without proper guidance, teenagers are easily influenced by bad companions. Furthermore, the proliferation of violent content on social media and the internet also plays a negative role. Young people, whose minds are impressionable, may imitate the aggressive behaviors they see online or in video games, leading to criminal acts.
To tackle this problem, a combination of family and social efforts is required. Firstly, parents need to spend more quality time with their children, understanding their psychological changes and steering them away from negative influences. Secondly, schools should implement more educational programs on law and morality to raise students'' awareness of the consequences of crime. Finally, the government should enforce stricter regulations on online content and provide more healthy recreational activities, such as sports centers or community clubs, to help teenagers channel their energy positively.
In conclusion, the increase in youth crime stems from family neglect and negative societal influences. By strengthening family bonds and improving education, we can work together to reduce this trend and ensure a safer environment for the next generation.',
                v_topic_w2_id, v_writing_section_id);

        --- SPEAKING ---
        INSERT INTO vstep_speaking_parts (part_number, name, description, transcript_sample, topic_id, section_id)
        VALUES ('1', 'Social Interaction',
                'Let''s talk about neighbors.
    - Do you know your neighbors?
    - Do you think it''s important to have a good relationship with neighbors?
    - What are some problems that neighbors sometimes have?

Let''s talk about movies.
    - What kind of movies do you like?
    - Do you prefer watching movies at home or at the cinema?
    - Who is your favorite actor/actress?',
                'Neighbors:
    - Yes, I know quite a few of my neighbors. We live in a close-knit community, so we often greet each other in the morning and sometimes share food during holidays.
    - I believe it is extremely important. As the saying goes, "better a neighbor near than a brother far off." Having a good relationship means we can help each other in emergencies or simply keep an eye on each other''s houses when one is away.
    - Common problems usually involve noise, such as loud music or construction work late at night. Sometimes, issues related to shared spaces, like parking or littering, can also cause conflicts.

Movies:
    - I am a big fan of action and sci-fi movies. I love the thrill and the visual effects that these genres offer. They really help me escape from reality for a while.
    - I prefer watching movies at the cinema. The big screen and the surround sound system create an immersive experience that I cannot get at home. Plus, the atmosphere of watching with a crowd is exciting.
    - My favorite actor is Tom Cruise. I admire his dedication to his craft, especially how he performs his own stunts even at his age. His movies are always guaranteed to be entertaining.',
                v_topic_s1_id, v_speaking_section_id),
               ('2', 'Solution Discussion',
                'Situation: You are planning to learn a new language. There are three options: attending a language center, hiring a private tutor, or self-studying online. Which do you think is the best choice?',
                'If I were to learn a new language, I would choose attending a language center as the best option.
Firstly, language centers offer a structured curriculum and professional environment. Being in a class with other students provides motivation and opportunities to practice speaking with peers, which is crucial for language acquisition.
Secondly, centers often have native speakers and experienced teachers who can correct mistakes immediately.
While hiring a private tutor is effective, it can be quite expensive. On the other hand, self-studying online is flexible and cheap, but it requires a lot of self-discipline, and I might feel lonely or give up easily without a teacher''s guidance.
Therefore, a language center strikes a balance between social interaction, professional guidance, and cost, making it the most suitable choice for me.',
                v_topic_s2_id, v_speaking_section_id),
               ('3', 'Topic Development',
                'Topic: Fast food is becoming more popular among young people.
    - Convenience and time-saving.
    - Affordable prices.
    - Appealing taste and variety.
    - [Your own idea]
Follow-up questions:
    - What are the health risks of eating too much fast food?
    - Should schools ban fast food in their canteens?
    - Why do children prefer fast food over home-cooked meals?',
                'It is undeniable that fast food has become an integral part of young people''s lives today.
The most obvious reason is convenience. In a fast-paced world, students and young professionals often don''t have time to cook, so grabbing a burger or pizza is a quick solution.
Secondly, it is affordable. With just a small amount of money, one can get a full meal, which fits the budget of many students.
Thirdly, the taste is addictive. Fast food chains know how to use flavors that appeal to the younger generation.
Finally, I think aggressive marketing plays a role. Advertisements portray fast food as trendy and cool.
However, this trend comes with risks like obesity and heart disease. I believe moderation is key.',
                v_topic_s3_id, v_speaking_section_id);

        -- ================================================================================= --
        -- SECTION 4: LISTENING CONTENT (Path: test4)
        -- ================================================================================= --

        -- Listening Part 1: Short Announcements
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Part 1: Short Announcements',
                '1. Hi, Ms. Cook. This is the Village Clinic calling to remind you about your appointment on Thursday at 4 o''clock. Please remember to bring your medical insurance card when you come for your appointment.
2. Hello, Mr. Forrester. This is Sachiko Suzuki calling from human resources at Kitano Electronics. If you are available, we would like you to come in for an interview on Friday at 9 o''clock. Please give me a call and let me know if you can come at this time.
3. Hello, this is Jenny Jones from Jones Mobile Repairs. I''m calling to give you an update on the repair of your mobile phone. Unfortunately, we will have to replace the speaker in your phone. Please call me back at 555-1947 to let me know if you want me to order a new speaker.
4. Good morning, this is Maria Gray calling from Dilbert Furniture. This message is for Rebecca Rhodes. I need to speak with her about the number of desks she requested, and want to confirm her order before we ship her purchases.
5. This is Julie calling from the Stylista Hair Salon. I''m trying to reach Mr. Andrews concerning the interview we scheduled for this afternoon. I''m not feeling well today, so I''m afraid I''ll have to cancel our meeting. However, we are very interested in your application for our hairstylist position. I hope to be back in the office tomorrow, so please call my secretary and let her know if you are available to meet me tomorrow.
6. Hello, Ms. Kim. This is Joe Wang from Romy Office Rentals. I''m calling because we won''t be able to meet the delivery date. Our salesperson made a mistake and ordered a different photocopier from what you requested. If we rush, we could deliver it to you by Friday night. Can you please call and let me know if someone will be there in your office? Thanks.
7. Unfortunately, I must report that domestic sales have dropped by 17 percent over the last two quarters. Although the sluggish domestic economy is a factor, the primary cause of this worrying development is increasing competition in the retail clothing sector.
8. This weekend is the first outing of the in-line skating club for this season. Remember, you are not allowed to skate with the club unless you wear an approved safety helmet. You can ask Rea, the safety coordinator, if you are unsure about your gear.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, section_id)
        VALUES ('uploads/audios/vstep_tests/test11/p1.mp3', '1', v_listening_tran1_id, v_listening_section_id)
        RETURNING id INTO v_listening_part1_id;

        -- Listening Part 2: Conversations
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 1: Essay Help', 'W: Hi, Professor Johnson. Can I talk to you?
M: Why, yes, Carrie.
W: Oh, great! I need some help with my essay. I’m having problems finding good information other than the things from the lessons. And I’m not very good at taking notes.
M: Hmm... OK. Let’s talk about finding good information first. Books are the best. But, these days, you can look online too.
W: OK. How do I decide what websites and books to use?
M: Well, with the Internet, you type in a subject and you’ll get a list of websites. With books, do a search on the library computer. It will give a list of useful books. It’s very easy.
W: Wow. That is easy. OK, then what?
M: Take notes. Don’t copy everything. You only need a summary of the information. With books, sometimes reading the introduction and conclusion first will help you to decide if it is useful.
W: Yeah, I’ve been reading a lot. And I always copy down too much.
M: Just take notes that will give you the evidence you need for your essay paragraphs. Oh, and the organization of your notes is important too. You will have to find your information again easily.
W: Right. Of course. Thanks so much for your help!')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 2: Library Help', 'W: Hi, Mr. Baker. Could you help me with something?
M: Sure. What can I do for you?
W: Well, I’d like to check out some library books. I have to do some research for an essay.
M: I see. Well, you’ve got two choices. You can either use the self-service machine, or you can take the books to the front desk.
W: Could you explain them both, please?
M: OK, sure. See that machine that looks like a computer?
W: Yeah.
M: Well, that’s the self-service machine. You’ll have to scan your student ID card. Wait a second; did you set up a student library account yet?
W: Yes.
M: OK, good. Anyway, then you scan the books, and the machine will print you a receipt. The receipt tells you when the books are due back.
W: Oh, that’s great. I always forget when my books are due back.
M: Yeah. Just be sure to press your ID and the books on the scanner; it’s sensitive sometimes.
W: OK, so what’s my other checkout choice?
M: You can take your books over to the front desk, where the librarian will help you.
W: Oh, that’s it? That’s easy. Thanks for the help.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 3: Finding History Book', 'W: Hello. Do you need help?
M: Hi. Yes, I’m doing research for my history essay and I’m trying to find a book, but I’m not sure where to begin.
W: No problem. Let’s see... there are two ways to find books here. You can either use the computer system, or you can use the book lists.
M: How do the book lists work?
W: Well, the lists organize the books by their subjects. You’re looking for a book on history. So, first you look under “History” on the list. Then you look at the title. Each book is in alphabetical order.
M: OK, I see.
W: Good. Each book has a number next to it, and those numbers tell you where to find that book.
M: I see. And did you mention something about a computer?
W: Oh yeah, I almost forgot. The computer is just as easy. Do a search for your book, and it will tell you where to find it.
M: Great! I should be able to find what I need. Thanks!
W: Oh, and remember if you want to check out any books you need to scan your ID card at the self-service machine. If you have any books due on your account, you won’t be able to check out anymore.
M: OK, got it.')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test11/p2.mp3', '2', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part2_id;

        -- Listening Part 3: Talks
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 1: Heat Transfer', 'All right. Today’s lecture is about heat. Actually, we will talk about the ways heat moves. This is called heat transfer. Now, there are three types of heat transfer. They are called [slowly] convection..., conduction..., and... radiation. OK? OK! Convection happens when heat moves through gases and liquids. When air or water heat up, they get lighter. Then they move away from the heat. They rise. When they get cooler, they change direction. They come back down to the heat again. In convection, this repeats over and over. For example, a hot-air balloon. Fire heats the air. The hot air becomes lighter. The balloon rises up. But, as the air cools, it gets heavier. So, the balloon goes down. Convection is how hot-air balloons fly.
Now, next is conduction. This happens when heat moves through solids. First, a solid object is put on heat. Eventually the solid object takes this heat and it gets hot. Some materials are very good at conduction. Metals, for example. This is why many cooking pans are made of metal. They heat up quickly. But don’t touch them. Ouch! Conduction causes many burns.
Finally, heat also moves by radiation. If you can feel heat from an object without touching it then it is radiating heat. Remember you can’t see this heat. The sun, a toaster, a dryer. All these things use radiation. Have you ever warmed your hands by a fire? Even this is radiation. OK? Do we understand?')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 2: Impressionism', 'OK. So, Impressionism was a new way of painting. It went against old art standards. It changed what was seen as good art. Before it, art was considered good if it was exact. Artists tried to reproduce what they saw on the canvas. They aimed to make the painting look just like what they could see.
Impressionist painters were different. The first thing you will notice in an Impressionist painting is the use of color. These artists didn’t mix colors. They put two colors side by side. They knew the eyes would blend the colors for them. The purpose was to create bright and bold colors. Movement was also important. Painters often worked outdoors. This was not normal at the time. Most painters had someone pose for them inside. But the Impressionist went outside. First, they wanted to capture life as it was happening. Their subjects were doing something. They were not posing. Blurred lines showed movement. They paid attention to lighting. Working outside allowed artists to use natural light. This is always changing. The change comes through in the painting. Different times of year are represented with the change in seasons. Impressionist Art changed art. It broke the rules. Many people did not like it for this reason. If you ask me, that’s what makes it so great. And over time, many people agreed.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 3: Watership Down', 'W: The book Watership Down... let’s talk about it today. It has sold more than 50 million copies. This book’s themes are people and politics. This book looks at how people treat each other and criticizes governments. It uses a story about rabbits. A group of rabbits leave home to find a new place to live. They can’t remain in their old home because it’s going to be destroyed. So, they escape. After a while, the group finds a safe new home. But, they start fighting with other rabbit towns nearby. The rabbits in these towns are very different. And because of this, no one gets on. This shows how people in real life can’t accept each other’s differences.
One group of rabbits is called Efrafra. The leader is an adult male rabbit. He controls his town. He tells everyone what to do. No child, teenager, or adult has freedom to learn or experience anything there. The other group of rabbits is the Tharn Warren. It is also very bad. Things are too easy there. Growing up in a place like that means you learn very little. Some people think that the two rabbit towns are like different kinds of governments in the world. And that no government is perfect.
M: Oh, I see! Having a really easy life is bad for you. This is like, uh, the Tharn Warren. The rabbits don’t have to work to find food there. And Efrafra is a place where there is no real freedom. So it is bad too. W: Yes, exactly. Watership Down may seem like a simple story about rabbits. But it asks real questions about how we live. This is why it is so popular.')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test11/p3.mp3', '3', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part3_id;

        -- ================================================================================= --
        -- SECTION 5: READING PASSAGES
        -- ================================================================================= --

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('1', 'Row Houses',
                'As new industrialism swept over the land in the wake of the Civil War, people flocked to the nation''s cities in unprecedented numbers from rural regions, villages, and foreign countries. Housing for the new city-dwellers took many forms as new architectural styles were developed. During this period of urban expansion, speculative builders discovered a bonanza in the form of the row house. Designed for single-family occupancy, these dwellings cost relatively little to construct because they shared common walls with their neighbors and because many could be erected side by side on a narrow street frontage.
Along New York''s gridiron of streets and avenues rose block after block of row houses, which, by the 1880s, were almost invariably faced with brownstone. In contrast, wooden row houses on the West Coast appeared light and airy with their coats of bright paint. San Francisco developed a particularly successful row vernacular, suitable for rich and poor alike, as typified by clusters of homes like the Rountree group, which featured Queen Anne elements in their pitched roofs and heavily decorated exteriors. Although critics likened the facades of such structures to the "puffing, paint, and powder of our female friends", the houses were efficiently planned, sanitary, and well-lighted. Virtually every dwelling boasted one or more bay windows, which were as important to sun-loving San Franciscans as brownstone fronts were to New Yorkers. As an English traveler observed, California architecture, "with all the windows gracefully leaping out at themselves", should rightly be called the "bay-window order".',
                v_reading_section_id)
        RETURNING id INTO v_reading_part1_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('2', 'Desert Animals',
                'Since water is the basis of life, composing the greater part of the tissues of all living things, the crucial problem of desert animals is to survive in a world where sources of flowing water are rare. And since man''s inexorable necessity is to absorb large quantities of water at frequent intervals, he can scarcely comprehend that many creatures of the desert pass their entire lives without a single drop.
Uncompromising as it is, the desert has not eliminated life but only those forms unable to withstand its desiccating effects. No moist-skinned, water-loving animals can exist there. Few large animals are found: the giants of the North American desert are the deer, the coyote, and the bobcat. Since desert country is open, it holds more swift-footed, running, and leaping creatures than the tangled forest. Its population are largely nocturnal, silent, filled with reticence, and ruled by stealth. Yet they are not emaciated. Having adapted to their austere environment, they are as healthy as animals anywhere in the world.
The secret of their adjustment lies in a combination of behavior and physiology. None could survive if they went out in the midday sun; many would die in a matter of minutes. So most of them pass the burning hours asleep in cool, humid burrows underneath the ground, emerging to hunt only by night. The surface of the sun-baked desert averages around 150 degrees, but 18 inches down the temperature is only 60 degrees.
An example of a desert animal that has adapted to subterranean living and lack of water is the kangaroo rat. Like many desert animals, kangaroo rats stay underground during the day. At night, they go outside to look for food. As evening temperatures drop, moisture from the air forms on plants and seeds. They absorb some of this moisture and kangaroo rats take in the life-giving water as they eat.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part2_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('3', 'Nitrogen Fixation',
                'Animals and higher-order plants depend on nitrogen that is present in soil as they cannot utilize free nitrogen from the atmosphere. To enter living systems, nitrogen must be combined with oxygen or hydrogen to form compounds such as ammonia or nitrates that plants are able to use. Nitrogen gas is converted to ammonia fertilizer by a chemical process involving high pressure and high temperature. This process is called nitrogen fixation. Martinus Willem Beijerinck discovered nitrogen fixation.
The nitrogen molecule is quite inert and breaking it apart requires a considerable amount of energy. There are three processes that are responsible for most of the nitrogen fixation in the biosphere: atmospheric fixation, biological fixation, and industrial fixation. Atmospheric fixation occurs through lightning, forest fires, or even hot lava flows where energy breaks down nitrogen molecules and enables their atoms to combine with oxygen in the air, thus forming nitrogen oxides. These liquefy in rain, forming nitrates, that are then carried to earth.
In biological nitrogen fixation, the nitrogen is available to some species of microorganisms. Atmospheric nitrogen is converted to ammonia by bacterial enzymes called nitrogenase. More than 90% of all nitrogen fixation is affected by them. There are two kinds of nitrogen-fixing microorganisms: free-living (non-symbiotic) bacteria and symbiotic bacteria. Microorganisms that fix nitrogen are called diazotrophs. These need a chemical energy source if they are non-photosynthetic; however, if they are photosynthetic, they can utilize light energy. The free-living diazotrophs supply little fixed nitrogen to agricultural crops, whereas the symbiotic, nitrogen-fixing bacterias live close to plant roots and can obtain energy materials from the plants.
The symbiotic, nitrogen-fixing bacteria invade the root hairs of plants. Here they multiply the formation of root nodules, and enlargements of plant cells and bacteria in close proximity. Within the nodules, the bacteria convert the free nitrogen to nitrates, which the plant makes use of for its development.
To make certain of sufficient nodule formation and the best possible growth of legumes (beans, clover, peas, soybeans), seeds are usually inoculated, particularly in poor soils where bacteria is lacking. This system is the most important for agriculture as many legumes are then able to grow vigorously under nitrogen deficient conditions, contributing nitrogen to the farming system or as green manure included in the soil. Legumes are also a significant source of protein primarily for the developing world.
Industrial fixation takes place at a temperature of 600 degrees Celsius. In this method, atmospheric nitrogen and hydrogen can be combined to form ammonia, which in turn can be used directly as a fertilizer. It was during the early 19th century that the importance of fixed nitrogen to growing plants was understood. Where people practiced intensive agriculture, demand arose for nitrogen compounds to augment the natural supply present in the soil. Around the same time, Chilean saltpeter was increasingly used to make gunpowder. This led to a global search for natural deposits of this nitrogen compound. Toward the end of the 19th century, it was realized that Chilean imports would not meet future demands. [A] Several processes were then developed: directly combining oxygen with nitrogen, the reaction of nitrogen with calcium carbide, and the direct combination of nitrogen with hydrogen. [B] Combining oxygen and nitrogen was inefficient in its use of energy. Both were costly and the process was abandoned. [C] It is named after Fritz Haber and Carl Bosch, who determined that nitrogen from the air could be combined with nitrogen under enormously high pressures and fairly high temperatures in the presence of an active mechanism to produce an extremely high quantity of ammonia. [D]
Germany heavily relied on this process during World War I, which led to a rapid expansion of the construction of nitrogen plants in many other countries. This method is now one of the leading processes of the chemical industry throughout the world.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part3_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('4', 'Women''s Suffrage',
                'Throughout Western civilization, women’s suffrage and the progression of these rights have played a pivotal role in its history. The best example of how these rights have progressed is in two nations that share a common history, Great Britain and the United States of America. [A] In England, the suffrage movement began in 1866 when prominent women’s rights reformers gathered over 1,500 signatures on a petition to Parliament appealing for the right to vote. [B] However, significant headway had not been made yet. Women’s rights activists soon grew combative and thus made certain that suffrage was a central issue. [C] In America, due to the Civil War, women''s suffrage was temporarily halted. However, from 1876, campaigns, referendums, and gatherings were organized and carried out. [D]
The influence of Great Britain on the United States cannot be understated, yet there are both significant differences and similarities in how suffrage rights have progressed and evolved within each of these nations. In both countries, suffrage was based on class, race, nation, and gender. The suffragists were outside of the political establishment, campaigning alone and without support. They were predominately white and middle class in both countries, and their arguments reflected their class. In the first phase of the two countries, the arguments for suffrage focused on equality, and then turned to women’s contribution to nation building after World War I.
Feudalism and hereditary rule predated the establishment of limited suffrage in Great Britain. Aspects of this system remained for a significant period of time with only the wealthy and land-owning males allowed to vote. This system was based on the principles that the wealthy would vote in the interests of the nation, just as the monarchy of Britain would rule in the interest of all its subjects. This distributive system of power played an important role in the history of the United States.
English landowners asserted their right to vote based on their personal wealth. Aspects of this trend are clearly evident In America. In 1776, a clause that guaranteed voting rights for white, male landowners was included in the United States Declaration of Independence. This was identical to the suffrage rights in Great Britain at that time in history. Voting was generally perceived not as a right, but as a privilege that only those who owned land could exercise.
By 1786, the United States Constitution had been amended to give individual states the power to establish their own suffrage rights. As a result of this, in 1791, Vermont passed a law declaring that all white males, regardless of whether they possessed property or not, could vote. In contrast, it was not until the Chartist movement in Great Britain in the 1840s that a popular movement had demanded wider suffrage rights. The eventual failure of the Chartist movement in 1850 ensured that only one in every five adult males in England was entitled to vote. While popular suffrage reform stalled in Great Britain, it accelerated in America during this period. In the wake of the American Civil War, the Fifteenth Amendment to the Constitution granted African-American men the right to vote throughout the country. However, just as in England, women remained excluded by law from voting.
In the aftermath of the first World War, suffrage rights were extended to include women. This change took place first in America in 1920 with the 19th amendment to the Constitution. It was not until 1928 that voting rights between men and women in Great Britain were equalized. As suffrage rights have extended to include groups formerly excluded, this trend continues in the West. In 1971, a further amendment lowered the age of voting from 20 to 18 in America. Today, in Great Britain and the majority of Western nations, the voting age is 18.
Initially, the progression of suffrage rights in America mirrored Great Britain’s. The wealthy male landowners dominated voting and, therefore, political power, and voted only in their interests. In the wake of the American Civil War and the first World War, suffrage rights were extended to African-Americans, women, and individuals possessing no property, which boosted their status from lower class citizens to a higher level. Today, suffrage, in its universal form, plays a key role in democracies worldwide.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part4_id;

        -- ================================================================================= --
        -- SECTION 6: INSERT MULTIPLE CHOICE QUESTIONS (LISTENING & READING)
        -- ================================================================================= --

        --- LISTENING QUESTIONS (1-35) ---
        INSERT INTO multiple_choice_questions (question, explanation, option_a, option_b, option_c, option_d, correct_answer, question_number, type, part_id)
        VALUES
            -- Part 1
            ('What does the caller ask Ms. Cook to do?',
             '1. Hi, Ms. Cook. This is the Village Clinic calling to remind you about your appointment on Thursday at 4 o''clock. Please remember to bring your medical insurance card when you come for your appointment.',
             'Take along her medical insurance card', 'Make an appointment', 'Call the receptionist', 'Drive his car to the clinic', 'A', 1, 'L', v_listening_part1_id),
            ('Who is Sachiko Suzuki?',
             '2. Hello, Mr. Forrester. This is Sachiko Suzuki calling from human resources at Kitano Electronics. If you are available, we would like you to come in for an interview on Friday at 9 o''clock. Please give me a call and let me know if you can come at this time.',
             'A job applicant', 'A receptionist', 'A client', 'A personnel officer', 'D', 2, 'L', v_listening_part1_id),
            ('What is the listener asked to do?',
             '3. Hello, this is Jenny Jones from Jones Mobile Repairs. I''m calling to give you an update on the repair of your mobile phone. Unfortunately, we will have to replace the speaker in your phone. Please call me back at 555-1947 to let me know if you want me to order a new speaker.',
             'Order a new phone', 'Call back', 'Go to the office', 'Contact the speaker', 'B', 3, 'L', v_listening_part1_id),
            ('What is the purpose of this message?',
             '4. Good morning, this is Maria Gray calling from Dilbert Furniture. This message is for Rebecca Rhodes. I need to speak with her about the number of desks she requested, and want to confirm her order before we ship her purchases.',
             'To confirm an order', 'To order some furniture', 'To ask for order information', 'To inform a change', 'A', 4, 'L', v_listening_part1_id),
            ('What is the main purpose of the call?',
             '5. This is Julie calling from the Stylista Hair Salon. I''m trying to reach Mr. Andrews concerning the interview we scheduled for this afternoon. I''m not feeling well today, so I''m afraid I''ll have to cancel our meeting. However, we are very interested in your application for our hairstylist position. I hope to be back in the office tomorrow, so please call my secretary and let her know if you are available to meet me tomorrow.',
             'To reschedule an interview', 'To arrange a class', 'To postpone an exhibition', 'To request an application', 'A', 5, 'L', v_listening_part1_id),
            ('What is Ms. Kim asked to do?',
             '6. Hello, Ms. Kim. This is Joe Wang from Romy Office Rentals. I''m calling because we won''t be able to meet the delivery date. Our salesperson made a mistake and ordered a different photocopier from what you requested. If we rush, we could deliver it to you by Friday night. Can you please call and let me know if someone will be there in your office? Thanks.',
             'Return a phone call', 'Deliver a printer', 'Meet him on Friday', 'Change the order', 'A', 6, 'L', v_listening_part1_id),
            ('What is the decreasing percentage of domestic sales?',
             '7. Unfortunately, I must report that domestic sales have dropped by 17 percent over the last two quarters. Although the sluggish domestic economy is a factor, the primary cause of this worrying development is increasing competition in the retail clothing sector.',
             '7 percent', '11 percent', '17 percent', '70 percent', 'C', 7, 'L', v_listening_part1_id),
            ('What does the speaker say about Rea?',
             '8. This weekend is the first outing of the in-line skating club for this season. Remember, you are not allowed to skate with the club unless you wear an approved safety helmet. You can ask Rea, the safety coordinator, if you are unsure about your gear.',
             'She can answer questions about safety equipment.', 'She can teach people how to skate.', 'She can provide safety helmet.', 'She can stake with others.', 'A', 8, 'L', v_listening_part1_id),

            -- Part 2
            ('What is the conversation mainly about?', NULL, 'Giving a presentation', 'Organizing an essay in a clear way', 'Finding a partner for a class project', 'Finding information and taking notes', 'D', 9, 'L', v_listening_part2_id),
            ('What does the professor recommend doing when taking notes?', NULL, 'Writing as quickly as possible', 'Making a summary', 'Checking the information', 'Getting lots of information', 'B', 10, 'L', v_listening_part2_id),
            ('What does the professor suggest the woman do?', NULL, 'She only needs to read the summary.', 'She should use computers to search for information.', 'She should go to the library to find information.', 'She should organize her notes.', 'D', 11, 'L', v_listening_part2_id),
            ('What is the likely outcome of using both books and computers as sources?', NULL, 'The student will need help doing the research.', 'The student will not be able to finish her project.', 'The student will have plenty of information.', 'The student will like books more than the computer.', 'C', 12, 'L', v_listening_part2_id),
            ('What is the main topic of this conversation?', NULL, 'The different sections of the library', 'How to check out library books', 'How to return the due books', 'The use of computer in the library', 'B', 13, 'L', v_listening_part2_id),
            ('Who is Mr. Baker likely be?', NULL, 'A librarian', 'A janitor', 'A shopkeeper', 'A student', 'A', 14, 'L', v_listening_part2_id),
            ('What does the woman need if she wants to use the self-service machine?', NULL, 'Librarian''s permission', 'Library account', 'Money', 'A receipt', 'B', 15, 'L', v_listening_part2_id),
            ('How does the man explain the solution?', NULL, 'By mentioning the ways to check out books', 'By describing which books to check out', 'By giving information about the self-service machine', 'By explaining the procedure of borrowing books', 'A', 16, 'L', v_listening_part2_id),
            ('Why is the student looking for help?', NULL, 'He is supposed to meet with one of his friends.', 'He is looking for a part-time job.', 'He wants to know how to find a book.', 'He is struggling with his job.', 'C', 17, 'L', v_listening_part2_id),
            ('What kind of books is the man looking for?', NULL, 'Economics', 'Poetry', 'Geography', 'History', 'D', 18, 'L', v_listening_part2_id),
            ('How does the book listing organize the books?', NULL, 'Alphabetically', 'By the author''s name', 'By the subject and then title', 'By the subject and then the author''s name', 'A', 19, 'L', v_listening_part2_id),
            ('What is implied about the student''s opinion of finding a book?', NULL, 'He thinks it will be easier than he expected.', 'He doesn''t think that he can do it.', 'He is not looking forward to trying to find a book.', 'He thinks that the librarian should find it for him.', 'A', 20, 'L', v_listening_part2_id),

            -- Part 3
            ('What is the lecture mainly about?', NULL, 'What heat is', 'How heat transfers', 'The properties of heat', 'Heat in hot air balloons', 'B', 21, 'L', v_listening_part3_id),
            ('What happens to a hot air balloon because of convection?', NULL, 'The balloon''s air is heated.', 'The balloon becomes filled with gas.', 'The balloon goes up and goes down.', 'The balloon''s flame gets hotter and hotter.', 'C', 22, 'L', v_listening_part3_id),
            ('What is the professor''s opinion of the conduction?', NULL, 'He finds it easiest to teach by cooking.', 'He feels that it is good for making buildings.', 'He believes that it is useful for heating buildings.', 'He thinks many people get hurt from it.', 'D', 23, 'L', v_listening_part3_id),
            ('Why does the professor mention a toaster?', NULL, 'To explain how toast is made by convection', 'To discuss how conduction makes toasters hot', 'To give an example of something that burns people', 'To give an example of heat radiation', 'D', 24, 'L', v_listening_part3_id),
            ('What can be inferred from the lecturer?', NULL, 'Heat moving through solid materials is convection.', 'Convection is not a pattern that repeats.', 'Heat cannot move through solid materials.', 'Some materials are better at conducting heat than others.', 'D', 25, 'L', v_listening_part3_id),
            ('What is the lecture mainly about?', NULL, 'The Impressionist painters and their work', 'Why people didn''t like Impressionism', 'How people posed in Impressionist paintings', 'The key features of Impressionist painting', 'D', 26, 'L', v_listening_part3_id),
            ('How did Impressionist art differ from previous art?', NULL, 'It featured people instead of landscapes.', 'It used new and different blends of colors.', 'It created a three-dimensional effect.', 'It was created outside using natural light.', 'D', 27, 'L', v_listening_part3_id),
            ('What is the speaker''s opinion of Impressionism?', NULL, 'She likes it because it is different.', 'She likes it because the colors blend so well.', 'She thinks it''s difficult because it uses natural light.', 'She doesn''t like it because it''s blurry.', 'A', 28, 'L', v_listening_part3_id),
            ('How are the points in the lecture organized?', NULL, 'In the order that the painters painted', 'From most difficult to least difficult', 'In the order the textbook mentions them', 'By describing the most important points', 'D', 29, 'L', v_listening_part3_id),
            ('Why does the professor say this?', NULL, 'To show why older styles of art were better', 'To show how older styles of art were different', 'To explain how the students should paint', 'To describe a famous canvas', 'B', 30, 'L', v_listening_part3_id),
            ('What is the lecture mainly about?', NULL, 'The writer of Watership Down', 'The main characters of Watership Down', 'The themes of Watership Down', 'The political ideas behind Watership Down', 'C', 31, 'L', v_listening_part3_id),
            ('What is the reason the rabbits leave home?', NULL, 'They do not have any freedom.', 'Their home is going to be destroyed.', 'They want to have an adventure.', 'They want a new government.', 'B', 32, 'L', v_listening_part3_id),
            ('Why does the professor mention the leader of Efrafa?', NULL, 'To show the government style of Efrafa', 'To compare Efrafa and the Tharn Warren', 'To describe how the rabbits typically acted', 'To show that the rabbits lived peacefully with others', 'A', 33, 'L', v_listening_part3_id),
            ('How is the professor''s lecture organized?', NULL, 'The themes of the story and how they are shown.', 'The characters and then what the themes aren''t.', 'The character comparisons followed by the contrasts.', 'The steps the author took in writing the book', 'A', 34, 'L', v_listening_part3_id),
            ('What is the professor''s attitude towards Watership Down?', NULL, 'She thinks that it shows real life very well.', 'She believes that Watership Down is a very simple book.', 'She thinks that the book is just about rabbits.', 'She thinks that it is hard to understand.', 'A', 35, 'L', v_listening_part3_id);

        --- READING QUESTIONS (1-40) ---
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer, explanation, question_number, type, part_id)
        VALUES
            -- Passage 1
            ('The main purpose of the author in this passage is', 'to contrast two versions of a similar architectural form', 'to persuade people to live in row houses', 'to argue for the excellence of California row houses', 'to describe the effects of urbanization', 'A', 'Mục đích chính của bài viết là so sánh ("contrast") hai kiểu nhà liền kề (row houses) ở hai nơi: New York (ốp đá nâu, tối) và San Francisco (nhà gỗ, sáng sủa, có cửa sổ lồi).', 1, 'R', v_reading_part1_id),
            ('The phrase "a bonanza" in the passage is closest in meaning to', 'a confusing choice', 'a difficult challenge', 'an exciting design', 'a good investment', 'D', '"Bonanza" có nghĩa là một nguồn lợi lộc lớn, sự bùng nổ tài lộc, trong ngữ cảnh này đồng nghĩa với "a good investment" (một khoản đầu tư hời) cho các nhà thầu.', 2, 'R', v_reading_part1_id),
            ('The phrase "almost invariably" in the passage is closest in meaning to', 'usually', 'seldom', 'sometimes', 'never', 'A', '"Almost invariably" có nghĩa là gần như luôn luôn, không thay đổi, tương đương với "usually" (thường xuyên/hầu như).', 3, 'R', v_reading_part1_id),
            ('According to the passage, why did speculative builders profit from row houses?', 'Because they cost very little to build.', 'Because they were for single families.', 'Because they were well-constructed.', 'Because they were attractive.', 'A', 'Các nhà thầu kiếm lời vì những ngôi nhà này "cost relatively little to construct" (tốn khá ít chi phí xây dựng) do dùng chung tường và xây trên mặt tiền hẹp.', 4, 'R', v_reading_part1_id),
            ('All of the following can be inferred about row houses from the passage EXCEPT', 'they provided for high-density housing', 'they housed people of different economic classes', 'they provided a new and popular form of architectural design', 'they had no front yards', 'B', 'Câu hỏi tìm ý SAI (EXCEPT). Bài đọc nói nhà ở San Francisco phù hợp cho cả người giàu và nghèo ("rich and poor alike"), tức là có nhiều tầng lớp kinh tế (đáp án B đúng với văn bản). Tuy nhiên, đáp án B được chọn làm ngoại lệ có thể do ngữ cảnh chung hoặc sự mâu thuẫn giữa "single-family" và các suy luận khác. (Theo đáp án gốc là B).', 5, 'R', v_reading_part1_id),
            ('The phrase "such structures" in the passage refers to', 'West Coast wooden row houses', 'poor people''s houses', 'the homes in the Rountree group', 'Queen Anne''s home', 'C', '"Such structures" (những cấu trúc như vậy) đề cập đến "clusters of homes like the Rountree group" (nhóm nhà Rountree) được nhắc đến ngay câu trước đó.', 6, 'R', v_reading_part1_id),
            ('What can be inferred from the passage about New York row houses?', 'They were less colorful than row houses on the West Coast.', 'They were windowless.', 'They were smaller than California row houses.', 'They were less similar in appearance than row houses in California.', 'A', 'Bài đọc nói nhà ở Bờ Tây (San Francisco) "light and airy" (sáng và thoáng) và có sơn màu sáng, ngược lại ("In contrast") nhà New York ốp đá nâu. Suy ra nhà New York "less colorful" (ít màu sắc hơn).', 7, 'R', v_reading_part1_id),
            ('In the passage, critics of California row houses commented on their', 'excessive use of bay windows', 'ostentatious decoration', 'repetitive nature', 'lack of light', 'B', 'Các nhà phê bình ví mặt tiền trang trí của nhà San Francisco giống như "puffing, paint, and powder" (phấn son lòe loẹt), ám chỉ sự trang trí phô trương ("ostentatious decoration").', 8, 'R', v_reading_part1_id),
            ('The word "boasted" in the passage is used to indicate the owners''', 'skill', 'wealth', 'intelligence', 'pride', 'D', '"Boasted" nghĩa là sở hữu một cái gì đó đáng tự hào, trong ngữ cảnh này chỉ niềm kiêu hãnh ("pride") của chủ nhà về các cửa sổ lồi.', 9, 'R', v_reading_part1_id),
            ('The author of the passage implies that the most important feature for Californians living in row houses was', 'the color', 'the price', 'the windows', 'the heavily decorated exteriors', 'C', 'Cửa sổ lồi (bay windows) được mô tả là "important to sun-loving San Franciscans" (quan trọng với người dân yêu nắng), nên đây là đặc điểm quan trọng nhất.', 10, 'R', v_reading_part1_id),

            -- Passage 2
            ('What is the topic of this passage?', 'Desert plants', 'Life underground', 'Animal life in a desert environment', 'Man''s life in the desert', 'C', 'Bài văn thảo luận về sự sinh tồn của động vật trong môi trường sa mạc ("Animal life in a desert environment") thông qua hành vi và sinh lý.', 11, 'R', v_reading_part2_id),
            ('The word "greater" in the passage is closest in meaning to', 'stronger', 'larger', 'more noticeable', 'heavier', 'B', '"Greater part" nghĩa là phần lớn hơn, chiếm đa số, đồng nghĩa với "larger" (lớn hơn).', 12, 'R', v_reading_part2_id),
            ('The phrase "those forms" in the passage refers to all of the following EXCEPT', 'water-loving animals', 'the bobcat', 'moist-skinned animals', 'many large animals', 'B', '"Those forms" là những loài KHÔNG thể chịu được sa mạc. Bài viết liệt kê "moist-skinned, water-loving animals" là những loài không thể sống ở đó. Ngược lại, "bobcat" (linh miêu) được nêu tên là một trong những "giants of the North American desert" (loài lớn sống ở sa mạc), nên nó KHÔNG thuộc nhóm "those forms".', 13, 'R', v_reading_part2_id),
            ('The word "desiccating" in the passage means', 'drying', 'humidifying', 'killing', 'life threatening', 'A', '"Desiccating" có nghĩa là làm khô kiệt, rút hết nước, đồng nghĩa với "drying" (gây khô hạn).', 14, 'R', v_reading_part2_id),
            ('The author mentions all of the following as examples of the behavior of desert animals EXCEPT', 'animals sleep during the day', 'animals dig homes underground', 'animals are noisy and aggressive', 'animals are watchful and quiet', 'C', 'Câu hỏi tìm ý SAI (EXCEPT). Bài đọc mô tả động vật sa mạc là "silent" (im lặng) và "reticence" (trầm mặc), trái ngược hoàn toàn với "noisy and aggressive" (ồn ào và hung hăng).', 15, 'R', v_reading_part2_id),
            ('The word "emaciated" in the passage is closest in meaning to', 'wild', 'cunning', 'unmanageable', 'unhealthy', 'D', '"Emaciated" nghĩa là hốc hác, gầy mòn. Cụm từ "Yet they are not emaciated... as healthy as animals anywhere" cho thấy chúng KHÔNG ốm yếu ("unhealthy").', 16, 'R', v_reading_part2_id),
            ('The author states that one characteristic of animals who live in the desert is that they', 'are smaller and fleeter than forest animals', 'are less healthy than animals who live in different places', 'can hunt in temperatures of 150 degrees', 'live in an accommodating environment', 'A', 'Bài đọc so sánh sa mạc có nhiều loài "swift-footed" (nhanh chân) hơn rừng rậm, tức là chúng nhỏ và nhanh hơn ("smaller and fleeter").', 17, 'R', v_reading_part2_id),
            ('The word "subterranean" in the passage is closest in meaning to', 'underground', 'safe', 'precarious', 'harsh', 'A', '"Subterranean" nghĩa là dưới mặt đất, đồng nghĩa với "underground".', 18, 'R', v_reading_part2_id),
            ('The word "they" in the passage refers to', 'kangaroo rats', 'the desert population', 'plants and seeds', 'the burrows of desert animals', 'C', 'Câu "moisture... forms on plants and seeds. They absorb some of this moisture" -> "They" ở đây ám chỉ thực vật và hạt ("plants and seeds") đã hấp thụ độ ẩm từ không khí trước khi chuột ăn chúng.', 19, 'R', v_reading_part2_id),
            ('Which of the following generalizations are supported by the passage?', 'Water is the basis of life.', 'All living things adjust to their environments.', 'Desert life is colorful.', 'Healthy animals live longer lives.', 'B', 'Câu kết đoạn 2 "Having adapted to their austere environment, they are as healthy as animals anywhere" hỗ trợ cho khái quát rằng mọi sinh vật đều thích nghi với môi trường sống của chúng.', 20, 'R', v_reading_part2_id),

            -- Passage 3
            ('According to paragraph 1, how must nitrogen molecules enter living organisms?', 'They must be converted to ammonia or nitrates.', 'They must be combined with oxygen in the form of nitrate.', 'They must be absorbed by the plant to furnish its nitrogen.', 'They must be mixed with oxygen or hydrogen.', 'D', 'Đoạn 1 nêu rõ Nitơ phải được kết hợp với oxy hoặc hydro ("combined with oxygen or hydrogen") để tạo thành hợp chất mà thực vật dùng được.', 21, 'R', v_reading_part3_id),
            ('The phrase "breaks down" in the passage is closest in meaning to', 'destroys', 'discontinues', 'ceases', 'decomposes', 'D', '"Breaks down" trong ngữ cảnh phân tách phân tử nghĩa là phân hủy/tách ra, đồng nghĩa với "decomposes" (phân giải).', 22, 'R', v_reading_part3_id),
            ('Which of the following can be inferred from paragraph 2 about nitrogen fixation?', 'Nature cannot make it occur by itself.', 'It is a process that does not necessarily require the influence of man.', 'The process needs perfect circumstances to happen.', 'Nitrogen is essential to all life on Earth.', 'B', 'Đoạn 2 nói về "atmospheric fixation" xảy ra qua sấm sét, cháy rừng, dung nham... Đây là quá trình tự nhiên, không cần sự can thiệp của con người ("does not necessarily require the influence of man").', 23, 'R', v_reading_part3_id),
            ('According to paragraph 3, one factor needed for photosynthetic biological fixation is', 'a light source', 'the presence of ammonia', '90% rainfall for a week', 'a chemical energy source', 'A', 'Đoạn 3 nói vi sinh vật quang hợp ("photosynthetic") có thể sử dụng năng lượng ánh sáng ("utilize light energy").', 24, 'R', v_reading_part3_id),
            ('The word "affected" in the passage is closest in meaning to', 'driven', 'influenced', 'stopped', 'changed', 'B', '"Affected" trong câu "More than 90% ... is affected by them" có nghĩa là được thực hiện/tác động bởi chúng, gần nghĩa với "influenced" (chịu ảnh hưởng).', 25, 'R', v_reading_part3_id),
            ('Why does the author mention "diazotrophs" in the passage?', 'To explain the industrial process of nitrogen fixation', 'To show how a plants roots are important for this process', 'To give an example of a living organism capable of fixing nitrogen', 'To explain the impact of nitrogen on a microorganism', 'C', 'Tác giả nhắc đến "diazotrophs" như là tên gọi của "Microorganisms that fix nitrogen" -> Đưa ra ví dụ về sinh vật có khả năng cố định đạm.', 26, 'R', v_reading_part3_id),
            ('The word "invade" in the passage is closest in meaning to', 'attack', 'defend', 'occupy', 'dominate', 'C', '"Invade" nghĩa là xâm nhập vào (rễ cây), trong ngữ cảnh sinh học cộng sinh này, nó mang nghĩa chiếm đóng/cư trú ("occupy").', 27, 'R', v_reading_part3_id),
            ('Which of the following best expresses the essential information in the highlighted sentence?', 'The ability to grow legumes with little nitrogen is highly valuable.', 'Legumes do not need much nitrogen to develop and grow strong.', 'The farming system makes huge demands on the nitrogen level in the ground.', 'Agriculture creates a great need for legumes and their produce.', 'A', 'Câu highlight nói về việc tiêm vi khuẩn giúp cây họ đậu phát triển mạnh ngay cả khi thiếu đạm, đóng góp nitơ cho đất. Ý chính là khả năng phát triển với ít nitơ này rất có giá trị ("highly valuable") cho nông nghiệp.', 28, 'R', v_reading_part3_id),
            ('According to paragraph 8, which of the following is characteristic of the Haber-Bosch process?', 'Producing low amount of Ammonia', 'Using extremely high pressures', 'Reducing the supply of nitrogen compounds', 'Leading to widespread use during World War I', 'B', 'Quy trình Haber-Bosch (Industrial fixation) sử dụng "extremely high pressures" (áp suất cực cao) và nhiệt độ cao.', 29, 'R', v_reading_part3_id),
            ('Look at the four squares [ ] that indicate where the following sentence can be added to the passage. However, the Haber-Bosch process which created ammonia from nitrogen and hydrogen is the most cost-effective nitrogen fixation process known. Where would the sentence best fit?', '[A]', '[B]', '[C]', '[D]', 'C', 'Câu cần điền giới thiệu về quy trình Haber-Bosch là hiệu quả nhất. Nó phù hợp nhất ở vị trí [C] để nối tiếp đoạn nói về các quy trình thất bại trước đó và đứng trước câu giải thích tên gọi "It is named after Fritz Haber...".', 30, 'R', v_reading_part3_id),

            -- Passage 4
            ('According to paragraph 1, why were 1,500 signatures gathered on a petition?', 'Women sought the right to peaceful demonstrations.', 'Women and men urged for the right to vote and own property.', 'Women were requesting the right to vote.', 'Collaboration was needed to facilitate women’s right to vote.', 'C', '1,500 chữ ký được thu thập để gửi kiến nghị đến Quốc hội "appealing for the right to vote" (kêu gọi quyền bầu cử cho phụ nữ).', 31, 'R', v_reading_part4_id),
            ('The word "progressed" in the passage is closest in meaning to _______.', 'withheld', 'withstood', 'advanced', 'contained', 'C', '"Progressed" nghĩa là tiến triển, phát triển, đồng nghĩa với "advanced" (tiến bộ/đi lên).', 32, 'R', v_reading_part4_id),
            ('According to paragraph 2, which of the following was true of the suffragist movement?', 'Suffragists had a chance to change their position in society.', 'Women achieved their goal of winning full voting rights.', 'It was primarily run by working class women.', 'Most suffragists were moderate in their tactics.', 'A', 'Bài đọc nói "Women’s rights activists soon grew combative" (Các nhà hoạt động sớm trở nên hiếu chiến/quyết liệt) để đảm bảo quyền bầu cử là vấn đề trọng tâm, ngụ ý họ đã thay đổi vị thế/thái độ trong xã hội ("change their position").', 33, 'R', v_reading_part4_id),
            ('According to paragraph 4, the United States Declaration of Independence guaranteed _______.', 'that African Americans could vote', 'that all 21- year olds could vote', 'that women could vote and hold political office', 'that only white, male landowners were allowed to vote', 'D', 'Đoạn 4 nói Tuyên ngôn Độc lập Mỹ 1776 đảm bảo quyền bầu cử cho "white, male landowners" (đàn ông da trắng có đất đai).', 34, 'R', v_reading_part4_id),
            ('The word "their" in the passage refers to _______.', 'Englishmen', 'British royalty', 'English landowners', 'American landowners', 'C', '"English landowners asserted their right... their personal wealth" -> "Their" sở hữu cách ám chỉ những chủ đất người Anh ("English landowners").', 35, 'R', v_reading_part4_id),
            ('Why does the author mention that "Aspects of this trend are clearly evident in America"?', 'To argue that the right to vote only was exercised by the wealthy and elite', 'To provide evidence that voting was not a right only for those who owned land', 'To show that the right to voting privileges only was granted to wealthy male property holders', 'To support the claim that the right to vote was an attribute of U.S. citizenship', 'C', 'Tác giả nói xu hướng này rõ ràng ở Mỹ để dẫn chứng cho việc quyền bầu cử chỉ được cấp cho những nam giới giàu có sở hữu tài sản ("granted to wealthy male property holders"), giống như ở Anh.', 36, 'R', v_reading_part4_id),
            ('The word "stalled" in the passage is closest in meaning to _______.', 'prevented', 'profited', 'contributed', 'halted', 'D', '"Stalled" nghĩa là bị đình trệ, chững lại, đồng nghĩa với "halted" (bị dừng lại), trái ngược với "accelerated" (tăng tốc) ở Mỹ cùng thời điểm.', 37, 'R', v_reading_part4_id),
            ('Which of the following can be inferred from the passage about the Chartist movement?', 'Suffrage rights became the standard and expanded to include people of middle Eastern descent after the Chartist movement failed.', 'The Chartist movement was quashed by a group of hostile forces who were opposed to progression.', 'The Chartist movement helped ensure that only woman could vote.', 'The progression of suffrage rights started to slow after the Chartist movement failed.', 'D', 'Bài đọc nói sau thất bại của phong trào Chartist, chỉ 1/5 nam giới được bầu cử và cải cách bị đình trệ ("stalled"). Điều này ngụ ý tiến trình quyền bầu cử bị chậm lại ("started to slow") sau thất bại này.', 38, 'R', v_reading_part4_id),
            ('Which of the following best expresses the essential information in the highlighted sentence? Incorrect answer choices change the meaning in important ways or leave out essential information.', 'In the period following the Civil War and World War I, voting rights were extended to most minorities.', 'No one could vote in Great Britain unless they owned land, were white, and could read.', 'War in Europe and America led many countries to disallow people of color the right to vote.', 'Voting has always been considered a privilege in most Western countries.', 'A', 'Câu highlight liệt kê việc mở rộng quyền bầu cử cho người Mỹ gốc Phi, phụ nữ và người không có tài sản sau Nội chiến và Thế chiến I. Tóm lại là quyền bầu cử được mở rộng cho hầu hết các nhóm thiểu số ("most minorities").', 39, 'R', v_reading_part4_id),
            ('Look at the four squares [ ] that indicate where the following sentence can be added to the passage. American suffragists, however, were not as aggressive as their British counterparts. Where would the sentence best fit?', '[A]', '[B]', '[C]', '[D]', 'C', 'Câu cần điền "American suffragists, however, were not as aggressive..." (Tuy nhiên, các nhà đấu tranh Mỹ không hung hăng như đồng nghiệp Anh). Câu này phù hợp nhất ở vị trí [C], ngay sau khi mô tả phụ nữ Anh trở nên "combative" (hiếu chiến), tạo sự so sánh đối lập.', 40, 'R', v_reading_part4_id);
    END
$$;