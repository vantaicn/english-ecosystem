-- ================================================================================= --
-- SCRIPT TO INSERT VSTEP TEST 06 (Source: TEST 4 Content)
-- Audio path assumption: uploads/audios/vstep_tests/test4/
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
        VALUES ('VSTEP Sample Test 04/07', 'VSTEP')
        RETURNING id INTO v_test_id;

        -- Writing Topics
        INSERT INTO topics (name, type) VALUES ('Letter about New Job', 'QUESTION') RETURNING id INTO v_topic_w1_id;
        INSERT INTO topics (name, type) VALUES ('Taxing private cars for public transport', 'QUESTION') RETURNING id INTO v_topic_w2_id;

        -- Speaking Topics
        INSERT INTO topics (name, type) VALUES ('Birthday and Public Transportation', 'QUESTION') RETURNING id INTO v_topic_s1_id;
        INSERT INTO topics (name, type) VALUES ('Birthday Money: Laptop, Phone, or Save', 'QUESTION') RETURNING id INTO v_topic_s2_id;
        INSERT INTO topics (name, type) VALUES ('Describe a friend', 'QUESTION') RETURNING id INTO v_topic_s3_id;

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
You have recently started work in a new company.
Write a letter to an English-speaking friend. In your letter:
- explain why you changed jobs
- describe your new job
- tell him/her your other news

You should write at least 120 words.',
                'Dear Tom,
How are you? It''s a long time I haven''t seen you. I have been very busy lately.
I am writing this letter to tell you about my new job. You know I worked as a teacher of English for 5 years. I really love children but the job was boring. Every day I did the same things, met the same people. What''s more? The salary was so low while the living cost in big cities is so high. It is not enough for my accommodation, food, and other necessary things. Then I decided to quit this job. I applied for a job in a travel agency in Hanoi and luckily they offered me an interesting job, a tour guide. I started my new job last week. On the first days, I had to take a training course about travelling. It was very necessary and useful. Then I could start my work. Every day, I organize the tours and travel with tourists, help them understand about new places. I feel very happy because I have chance to travel round the country.
I am having a holiday in England by the end of this year. And it would be great if I can see you there.
I look forward to hearing from you. Write to me soon.
[YOUR NAME]',
                v_topic_w1_id, v_writing_section_id),
               ('2',
                'You should spend about 40 minutes on this task.
Write about the following topic:
In order to solve traffic problems, government should tax private car owners heavily and use the money to improve public transportation. What are the advantages and disadvantages of such a solution?
Give reasons for your answer and include any relevant examples from your own experience or knowledge.',
                'Traffic congestion in many cities around the world is a big problem. One possible solution to this problem is to impose heavy taxes on car drivers and use this money to make public transport better. This essay will discuss the benefits and drawbacks of such a measure.
One of the first benefits of such a measure is that the heavy taxes would discourage car owners from using their cars because it would become very expensive to drive. This would mean that they would begin to make use of public transport instead, thus reducing traffic problems and pollution as well. Another benefit would be that much more use would be made of public transport if it was improved. It is often the case that public transport in cities is very poor. For example, we often see old buses and trains that people would rather not use. High taxes would generate enough money to make the necessary changes.
Nevertheless, there are drawbacks to such a solution. First and foremost, this would be a heavy burden on the car drivers. At present, taxes are already high for a lot of people, and so further taxes would only mean less money at the end of the month for most people who may have no choice but to drive every day. In addition, this type of tax would likely be set at a fixed amount. This would mean that it would hit those with less money harder, whilst the rich could likely afford it. It is therefore not a fair tax.
To conclude, this solution is worth considering to improve the current situation, but there are advantages and disadvantages of introducing such a policy.',
                v_topic_w2_id, v_writing_section_id);

        --- SPEAKING ---
        INSERT INTO vstep_speaking_parts (part_number, name, description, transcript_sample, topic_id, section_id)
        VALUES ('1', 'Social Interaction',
                'Let''s talk about birthday.
    - When is your birthday?
    - What do you usually do on your birthday?
    - What is your favourite family celebration? Why?

Now, let''s talk about public transportation.
    - What is the best way to travel in your town/city?
    - What is your favourite means of transportation?
    - Do you think people should use public transportation more? Why? Why not?',
                'Birthday:
    - My birthday is on the 15th of August. Since it falls in the middle of summer, the weather is usually quite hot and sunny, which is perfect for outdoor activities.
    - I’m not really a big party animal, so I prefer having an intimate celebration. Usually, I will go out for a nice dinner with my family or close friends, and then maybe we go to a cinema or a café to have a chat.
    - My favorite family celebration is definitely the Tet Holiday (Lunar New Year). It is the most important time for family reunions in Vietnam. I love it because all my relatives gather to cook traditional food like Banh Chung, and I enjoy the warm atmosphere when we wish each other good health and luck for the coming year.

Public Transportation:
    - In my opinion, riding a motorbike is the most convenient way to get around my city. The traffic here is quite heavy, especially during rush hours, so a motorbike allows me to maneuver through traffic jams and get into narrow alleys much faster than a car or bus.
    - Personally, I enjoy taking the bus, although it''s not the fastest option. I like it because I can relax, listen to music, or even read a book while commuting, without worrying about driving or the dusty air outside.
    - Yes, absolutely. I believe encouraging people to use public transport is crucial. Firstly, it helps to reduce traffic congestion significantly. Secondly, it is an effective way to lower carbon emissions and protect the environment from air pollution.',
                v_topic_s1_id, v_speaking_section_id),
               ('2', 'Solution Discussion',
                'Situation: You have just received a sum of money from your father as a birthday present. How would you use the money?
There are THREE options for you to choose:
- To buy a laptop for your study.
- To buy a fashionable smart phone.
- To save up for future.
Explain the option you have chosen.',
                'Well, receiving a sum of money as a birthday present is wonderful. Among the three options suggested—buying a laptop, buying a fashionable smartphone, or saving up—I would definitely choose to buy a laptop for my studies.
There are two main reasons for my decision. First of all, a laptop is an indispensable tool for my education. My current computer is quite old and slow, which affects my productivity when I do assignments or research online. Investing in a powerful laptop would directly support my academic performance and help me work more efficiently. Secondly, a laptop is a long-term investment. Unlike a phone which is mostly for communication and entertainment, a laptop allows me to learn new skills like coding or graphic design, which are very useful for my future career.
I did consider the other options, but I don''t think they are suitable for me right now. Regarding the smartphone, although a fashionable phone sounds attractive, technology changes very fast. It will depreciate quickly, and honestly, my current phone still works perfectly fine. As for saving up, while it is a wise financial habit, I believe that spending money on education is the best form of saving. The knowledge I gain from using the laptop will bring more value in the future than keeping the cash in a jar.
In conclusion, buying a laptop is the most practical and beneficial choice for me at this moment.',
                v_topic_s2_id, v_speaking_section_id),
               ('3', 'Topic Development',
                'Describe one of your friends.
You should say:
- Who the person is
- What she looks like
- What you often do together',
                'I would like to describe my best friend, Lan, who I have known since high school. We sat next to each other in grade 10 and have been inseparable ever since.
Lan is a very charming girl with long, wavy black hair and a bright smile that lights up the room. She is quite tall and has a great sense of style, often wearing elegant dresses that suit her personality perfectly. She has a very calm and gentle demeanor, but when you get to know her, she is incredibly funny and witty.
We do a lot of things together. On weekends, we often explore new coffee shops in the city because we both love trying different types of coffee and pastries. Sometimes, we go shopping or watch the latest movies at the cinema. But honestly, my favorite thing to do with her is just sitting in a park or at home, talking for hours about everything from our careers to our future plans. She is a great listener and always gives me sound advice when I face difficulties.
To me, she is not just a friend but like a sister. I truly cherish our friendship and hope it lasts forever.',
                v_topic_s3_id, v_speaking_section_id);

        -- ================================================================================= --
        -- SECTION 4: LISTENING CONTENT (Path: test6)
        -- ================================================================================= --

        -- Listening Part 1: Short Recordings
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Part 1: Short Recordings',
                '1. What is John going to do tonight?
Speaker 1: Hello Mrs Brown. Is John there?
Speaker 2: No. He''s out on his bicycle at the moment.
Speaker 1: Uh Can he go swimming tonight?
Speaker 2: Sorry, Paul. He''s got a football match tonight.

2. Which bag does the woman buy?
Speaker 1: I want to buy a present for Diana?
Speaker 2: What about a bag?
Speaker 1: Yes. This one''s nice. It''s small and round.
Speaker 2: I think she prefers a square bag.
Speaker 1: No. this is better. I''ll get the round one.

3. How much did the woman pay for the apples?
Speaker 1: Can I help you?
Speaker 2: Yes. I''d like a pound of apples please.
Speaker 1: Do you want the ones at 30 pence, 35 pence or 40 pence?
Speaker 2: The one at 30 pence, please.

4. When must the boys get on the coach?
The football match starts at 2:30. But we should get there at half past one. The coach will pick you up at ten to one. As it takes about 40 minutes to drive there. So we''ll meet in a school car park. Don''t be late boys, will you?

5. What fruit do they take?
Speaker 1: Mom, Have we got any fruit to take on the picnic. There were some oranges and bananas.
Speaker 2: Here are the bananas. Let''s take those. Oh. The oranges were gone. What about taking some grapes or apples as well?
Speaker 1: Ok. Let''s take the grapes. That would be enough.

6. Which present has the man bought?
Speaker 1: Is the book in the bag for Mom then? I didn''t think she''s particularly interested in flowers.
Speaker 2: I thought she liked it, to give her some good ideas for the garden. Although she never reads it. It''s got some lovely photos.
Speaker 1: I thought you were going to get those gloves I show you in that shop last Saturday. They match the scarf I bought her.

7. Where are the photographs?
Speaker 1: Have you seen my new passport photographs? I put them on the bookshelf. Oh here they are with your coffee cups. I hope they aren''t dirty.
Speaker 2: Oh sorry. I was showing them to Pat. He said they make you look like that newsreader on the television.

8. What did Ben break?
Speaker 1: Ben. What''s this broken cup doing here?
Speaker 2: Sorry mom. I had an accident when I was washing up. You know those big dinner plates.
Speaker 1: You have broken them as well.
Speaker 2: Oh just a couple. They slipped out of my hands into the sink and the cup got broken as well.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, section_id)
        VALUES ('uploads/audios/vstep_tests/test4/p1.mp3', '1', v_listening_tran1_id, v_listening_section_id)
        RETURNING id INTO v_listening_part1_id;

        -- Listening Part 2: Conversations
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 1: Picnic', 'Scott: Dave. I''m going to the supermarket to pick up food and drink for Saturday''s picnic later. Any suggestions?
Dave: Well, everyone has been talking about having a barbecue down by the river, so why don''t you pick up some hamburger and hot dogs?
Scott: Okay, but how much hamburger meat are we going to need? And hot dogs too?
Dave: Uh, I don''t know. How about three pounds of hamburger and a couple packages of hot dogs?
Scott: Oh, that''s not going to be enough. Do you remember the last picnic we went on? Your roommate, Jim, ate about ten hamburgers by himself!
Dave: You''re right. Let''s see. I''d better write this down. Uh, let''s see about nine pounds of hamburger meat and, uh..., seven packages of hot dogs.
Scott: And you better pick up some chicken for those who don''t like hamburger or hot dogs.
Dave: Okay. How about five or six bags of potato chips?
Scott: Humm. Better make that eight or so.
Dave: Alright. Oh, and we''re gonna [going to] need some hamburger and hot dog buns. How about five packages a piece? I think that sounds about right.
Scott: Yeah, you better pick up some mustard, catchup, and mayonnaise too.
Dave: Okay. What else? Uh, we''re gonna [going to] need some soft drinks. How about ten of those big 2-liter bottles?
Scott: Sounds fine, but be sure to buy a variety of drinks.
Dave: Okay. And what about dessert?
Scott: Well, maybe we could ask Kathy to make a few cherry pies like she did last time.
Dave: Well, I wouldn''t mind that, but you know, she''s been very busy working two jobs, so I''d hate to ask her. Hey, why don''t you whip up some of your oatmeal cookies? Hey, you could even ask, uh..., what''s her name... yeah that new girl, Susan, the one that moved in across the street! I bet she''d be willing to help you! She''s a real knockout!
Scott: Nah, I don''t think I could ask her... [Ahh!] I don''t know her phone number, plus... [Door bell rings...]
Dave: Hey, you don''t need to. She''s at the door!
Scott: What do you mean?
Dave: Well, I thought you two would hit it off, so I called her up saying I was you, and I invited her over to watch a movie.
Scott: You did what???')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 2: Chores', 'Son: Dad. Can I go outside to play?
Dad: Well, did you get you Saturday''s work done?
Son: Ah, Dad. Do I have to?
Dad: Well, you know the rules. No playing until the work is done.
Son: So, what is my work?
Dad: Well, first you have to clean the bathroom including the toilet. And don''t forget to scrub the bathtub.
Son: No, I want to do the family room.
Dad: Well, okay, but you have to vacuum the family room and the hall, and be sure to dust everything. Oh, and don''t forget to wipe the walls and clean the baseboards. And after that. Next, sweep and mop the kitchen floor and be sure to polish the table in the living room.
Son: Okay. Okay.
Dad: And make your bed and pick up all your toys and put them away.
Son: More?
Dad: Yeah. And then, how about going out for lunch and getting a big milk shake, but you probably don''t want to do that.
Son: No, No. I want to.
Dad: Okay. While you''re doing your work, I''ll be out in the yard raking leaves and pulling weeds.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 3: School Trip', 'Okay, everyone. I want to review the first two days of our travel itinerary for the trip. Okay, yeah, please take out the paper that I handed out earlier. Uh. First of all, we have been very fortunate to have been able to purchase discount tickets to cover most of the transportation costs and scheduled activities. And I want to also thank the, uh, group of parents who, uh, worked very hard in order to, uh, raise funding, uh, through different businesses in the community.
Uh, let''s see. Okay, everyone should meet at the airport at 6:00 a.m. This will give you time to check in and get through security. Our plane departs at 9:00.
Uh, our plane arrives in New York at 3:00 p.m, and we will take a bus from the airport to the hotel. We''ve been able to get great rates on this hotel because we''re staying on a weekday instead of the weekend.
In the morning, for any of you who like to get exercise, we will be meeting in the lobby around 6:00 a.m. to go jogging around Central Park for about 45 minutes, and we''ll get back to the hotel about the time when the restaurant opens, so you''ll enough time to grab a quick breakfast before we leave the hotel at 8:00. We''ll be taking a ferry ride to Ellis Island and then to Liberty Island to visit the Statue of Liberty. I mean, this is something that you really can''t miss, and later, we will go to Times Square where you can have lunch on your own for about an hour from about 1 to 2.
Later in the afternoon, you have the choice of visiting the Empire State Building or the Metropolitan Museum of Art. Either one of these are great, and we have some great, uh, group discounts. Uh, we will meet back at the hotel at 6:00 p.m., and we''ll have dinner at a very nice Italian restaurant downtown, and then we''ll catch an exciting broadway musical around 8:30 p.m. Uh, any questions?')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test4/p2.mp3', '2', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part2_id;

        -- Listening Part 3: Talks
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 1: Frank the Diver', 'Well, there''s nothing quite like finding your first old ship it was 300 years old. Well, there''s nothing quite like finding your first Ok just lying at the bottom of the sea, so it wasn''t difficult to find. Most are covered in sand and rocks - but this one wasn''t.
I''m actually a teacher, not a full time diver - I dive in my free time but I often get to them before the professional divers, because I have good up-to-date equipment. Another thing that helps is talking to fish-men who tell me about their local area. I''ve even written a book about some of their experiences.
At the moment, I''m looking for the gold from a ship called The Sea Bird. It was an enormous well-built ship and it was coming from Australia on a winter night in 1859. Everything was going fine until the ship reached the English coast, when it crashed into some rocks in a very strong wind and sank to the bottom of the sea. It was carrying gold from Australia, and most it is still at the bottom of the sea.
My wedding ring is actually made from gold which I found on an eighteenth - century sailing ship. A friend of mine, another diver, has already found 88,000 pounds worth of gold from different ship. He''s now decided to give up his job and become a full-time diver.
My house is full of things like coins, bottles and old guns. My wife is always complaining about the number of objects around the house she says I should open an antiques shop - but I love all these old things. Anyway, in the end, I gave some things from my collection to museums, because I didn''t want to sell them. But my wife still wasn''t very pleased, I''m afraid.
As diving is a dangerous hobby, It''s not a good idea to try to teach yourself. I''d advise anyone interested to do what I did. There are some excellent diving clubs like the one I joined, which run courses for beginners. It is best to do one of these before you go on a diving holiday...')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 2: Rachel and Historical Places', 'Are you interested in history? Well, I''d like to tell you about some of the historical places open to visitors in this part of the country.
Let''s start with the oldest first, Black Rock Caves have been here for over two million years. And, for half a million year, they were home to people and various animals, particularly tigers. You can explore these ancient homes and imagine what life was like for the people who lived there. The caves are open daily from April to October. A special attraction on evenings in August is a walk by candle light. Don''t take this tour if you are afraid of the dark.
Next I recommend a visit to Salter house. This was built by Sir Joshua Salter and dates back to seventeen sixty-five. The Salter family are still living these today. The house became famous in nineteen eighty two when the television series Aunt Dorothy was filmed there. The furniture and paintings are well worth seeing, but the attraction nobody wants to miss is the kitchen. This is where Aunt Dorothy cooked her enormous meals and gave advice to anyone who passed through this part of the house.
And don''t forget to visit the Old Port. You will need several hours to see everything there, especially if you take a trip along the riverside in an old tram as far as the fishing village. The guides there all wear traditional costume and you too get the chance to try on clothes from hundred years ago. You can buy gifts in the old village stores and eat delicious snacks in the Tea Shop. If you visit the village factory, you can see how sweets were made a hundred years ago, and taste them, too.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 3: Chinese Philosophy', 'This lecture is going to introduce you to traditional Chinese philosophy. First, you will learn about, uh, the yin and yang philosophy. Secondly, we will look at the five elements of this philosophy. It is important that you remember these five elements as we will be discussing them throughout the lecture. The five elements of yin and yang are: water, wood, fire, earth, and umm, metal. Ok, so those are the five elements, Umm, let''s begin with the definition of yin and yang. Yin and yang should be considered as opposite forces like, uhh, like land and ocean, for example. These are opposite, Now, these opposites do not compete with each other. They are complementary. When you think of yin and yang, think complementary opposites.
So, moving from complementary opposites, let''s return to the five elements we mentioned earlier. If you recall, we said they were water, wood, fire, earth and metal. The Chinese divided yin and yang into five elements to gain an understanding of how the body, mind and spirit work. According to the Chinese, every person''s physical and mental health relies on a balance of the five elements. Individuals may have more of one element than another. Of course, ideally, all elements are in balance or harmony. What does this mean? Uh, it means that a person''s body contains equal amounts of each element.')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test4/p3.mp3', '3', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part3_id;

        -- ================================================================================= --
        -- SECTION 5: READING PASSAGES
        -- ================================================================================= --

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('1', 'Stuyvesant Housing',
                'In the last third of the nineteenth century a new housing form was quietly being developed. In 1869 the Stuyvesant, considered New York''s first apartment house was built on East Eighteenth Street. The building was financed by the developer Rutherfurd Stuyvesant and designed by Richard Morris Hunt, the first American architect to graduate from the Ecole des Beaux Arts in Paris. Each man had lived in Paris, and each understood the economics and social potential of this Parisian housing form. But the Stuyvesant was at best a limited success. In spite of Hunt''s inviting façade, the living space was awkwardly arranged. Those who could afford them were quite content to remain in the more sumptuous, single-family homes, leaving the Stuyvesant to young married couples and bachelors.
The fundamental problem with the Stuyvesant and the other early apartment buildings that quickly followed, in the 1870''s and early 1880''s was that they were confined to the typical New York building lot. That lot was a rectangular area 25 feet wide by 100 feet deep a shape perfectly suited for a row house. The lot could also accommodate a rectangular tenement, though it could not yield the square, well-lighted, and logically arranged rooms that great apartment buildings require. But even with the awkward interior configurations of the early apartment buildings, the idea caught on. It met the needs of a large and growing population that wanted something better than tenements but could not afford or did not want row houses.
So while the city''s newly emerging social leadership commissioned their mansions, apartment houses and hotels began to sprout in multiple lots, thus breaking the initial space constraints. In the closing decades of the nineteenth century, large apartment houses began dotting the developed portions of New York City, and by the opening decades of the twentieth century, spacious buildings, such as the Dakota and the Ansonia finally transcended the tight confinement of row house building lots. From there it was only a small step to building luxury apartment houses on the newly created Park Avenue, right next to the fashionable Fifth Avenue shopping area.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part1_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('2', 'Snowfall Formation',
                'A snowfall consists of myriads of minute ice crystals that fall to the ground in the form of frozen precipitation. The formation of snow begins with these ice crystals in the subfreezing strata of the middle and upper atmosphere when there is an adequate supply of moisture present. At the core of every ice crystal is a minuscule nucleus, a solid particle of matter around which moisture condenses and freezes. Liquid water droplets floating in the supercooled atmosphere and free ice crystals cannot coexist within the same cloud, since the vapor pressure of ice is less than that of water. This enables the ice crystals to rob the liquid droplets of their moisture and grow continuously. The process can be very rapid, quickly creating sizable ice crystals, some of which adhere to each other to create a cluster of ice crystals or a snowflake. Simple flakes possess a variety of beautiful forms, usually hexagonal, though the symmetrical shapes reproduced in most microscope photography of snowflakes are not usually found in actual snowfalls. Typically, snowflakes in actual snowfall consists of broken fragments and clusters of adhering ice crystals.
For a snowfall to continue once it starts, there must be a constant inflow of moisture to supply the nuclei. This moisture is supplied by the passage of an airstream over a water surface and its subsequent lifting to higher regions of the atmosphere. The Pacific Ocean is the source of moisture for most snowfalls west of the Rocky Mountains, while the Gulf of Mexico and the Atlantic Ocean feed water vapor into the air currents over the central and eastern sections of the United States. Other geographical features also can be the source of moisture for some snowstorms. For example, areas adjacent to the Great Lakes experience their own unique lake-effect storms, employing a variation of the process on a local scale. In addition, mountainous section or rising terrain can initiate snowfalls by the geographical lifting of a moist airstream.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part2_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('3', 'Social Parasitism',
                'Social parasitism involves one species relying on another to raise its young. Among vertebrates, the best known social parasites are such birds as cuckoos and cowbirds; the female lays an egg in a nest belonging to another species and leaves it for the host to rear.
The dulotic species of ants, however, are the supreme social parasites. Consider, for example, the unusual behavior of ants belonging to the genus Polyergus. All species of this ant have lost the ability to care for themselves. The workers do not forage for food, feed their brood or queen, or even dean their own nest. To compensate for these deficits, Polyergus has become specialized at obtaining workers from the related genus Formica to do these chores.
In a raid, several thousand Polyergus workers will travel up to 500 feet in search of a Formica nest, penetrate it, drive off the queen and tier workers, capture the pupal brood, and transport it back to their nest. The captured brood is then reared by the resident Formica workers until the developing pupae emerge to add to the Formica population, which maintains the mixed-species nest. The Formica workers forage for food and give it to colony members of both species. They also remove wastes and excavate new chambers as the population increases.
The true extent of the Polyergus ants'' dependence on the Formica becomes apparent when the worker population grows too large for the existing nest. Formica scouts locate a new nesting site, return to the mixed-species colony, and recruit additional Formica nest mates. During a period that may last seven days, the Formica workers carry to the new nest all the Polyergus eggs, larvae, and pupae, every Polyergus adult, and even the Polyergus queen.
Of the approximately 8,000 species of ants in the world, all 5 species of Polyergus and some 200 species in other genera have evolved some degree of parasitic relationship with other ants.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part3_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('4', 'Winterthur Museum',
                'The Winterthur Museum is a collection and a house. There are many museums devoted to the decorative arts and many house museums, but rarely in the United States is a great collection displayed in a great country house. Passing through successive generations of a single family, Winterthur has been a private estate for more than a century. Even after the extensive renovations made to it between 1929 and 1931, the house remained a family residence. This fact is of importance to the atmosphere and effect of the museum. The impression of a lived-in house is apparent to the visitor; the rooms look as if they were vacated only a short while ago whether by the original owners of the furniture or the most recent residents of the house can be a matter of personal interpretation. Winterthur remains, then, a house in which a collection of furniture and architectural elements has been assembled. Like an English country house, it is an organic structure; the house, as well as the collection and manner of displaying it to the visitor, has changed over the years. The changes have coincided with developing concepts of the American arts, increased knowledge on the part of collectors and students, and a progression toward the achievement of a historical effect in period-room displays. The rooms at Winterthur have followed this current, yet still retained the character of a private house.
The concept of a period room as a display technique has developed gradually over the years in an effort to present works of art in a context that would show them to greater effect and would give them more meaning for the viewer. Comparable to the habitat group in a natural history museum, the period room represents the decorative arts in a lively and interesting manner and provides an opportunity to assemble objects related by style, date, or place of manufacture.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part4_id;

        -- ================================================================================= --
        -- SECTION 6: INSERT MULTIPLE CHOICE QUESTIONS (LISTENING & READING)
        -- ================================================================================= --

        --- LISTENING QUESTIONS (1-35) ---
        INSERT INTO multiple_choice_questions (question, explanation, option_a, option_b, option_c, option_d, correct_answer, question_number, type, part_id)
        VALUES
            -- Part 1
            ('What is John going to do tonight?', '1. What is John going to do tonight?
Speaker 1: Hello Mrs Brown. Is John there?
Speaker 2: No. He''s out on his bicycle at the moment.
Speaker 1: Uh Can he go swimming tonight?
Speaker 2: Sorry, Paul. He''s got a football match tonight.', 'swimming', 'cycling', 'playing football', 'running', 'C', 1, 'L', v_listening_part1_id),
            ('Which bag does the woman buy?', '2. Which bag does the woman buy?
Speaker 1: I want to buy a present for Diana?
Speaker 2: What about a bag?
Speaker 1: Yes. This one''s nice. It''s small and round.
Speaker 2: I think she prefers a square bag.
Speaker 1: No. this is better. I''ll get the round one.', 'square bag', 'small and round bag', 'a big bag', 'an oval bag', 'B', 2, 'L', v_listening_part1_id),
            ('How much did the woman pay for the apples?', '3. How much did the woman pay for the apples?
Speaker 1: Can I help you?
Speaker 2: Yes. I''d like a pound of apples please.
Speaker 1: Do you want the ones at 30 pence, 35 pence or 40 pence?
Speaker 2: The one at 30 pence, please.', '30 pence', '35 pence', '40 pence', '34 pence', 'A', 3, 'L', v_listening_part1_id),
            ('When must the boys get on the coach?', '4. When must the boys get on the coach?
The football match starts at 2:30. But we should get there at half past one. The coach will pick you up at ten to one. As it takes about 40 minutes to drive there. So we''ll meet in a school car park. Don''t be late boys, will you?', '12:50', '01:30', '02:30', '03:20', 'A', 4, 'L', v_listening_part1_id),
            ('What fruit do they take?', '5. What fruit do they take?
Speaker 1: Mom, Have we got any fruit to take on the picnic. There were some oranges and bananas.
Speaker 2: Here are the bananas. Let''s take those. Oh. The oranges were gone. What about taking some grapes or apples as well?
Speaker 1: Ok. Let''s take the grapes. That would be enough.', 'oranges', 'bananas', 'grapes', 'apples', 'C', 5, 'L', v_listening_part1_id),
            ('Which present has the man bought?', '6. Which present has the man bought?
Speaker 1: Is the book in the bag for Mom then? I didn''t think she''s particularly interested in flowers.
Speaker 2: I thought she liked it, to give her some good ideas for the garden. Although she never reads it. It''s got some lovely photos.
Speaker 1: I thought you were going to get those gloves I show you in that shop last Saturday. They match the scarf I bought her.', 'book', 'bag', 'gloves', 'flowers', 'A', 6, 'L', v_listening_part1_id),
            ('Where are the photographs?', '7. Where are the photographs?
Speaker 1: Have you seen my new passport photographs? I put them on the bookshelf. Oh here they are with your coffee cups. I hope they aren''t dirty.
Speaker 2: Oh sorry. I was showing them to Pat. He said they make you look like that newsreader on the television.', 'on the bookshelf', 'on the TV', 'on the table with the coffee cups', 'in the café shop', 'C', 7, 'L', v_listening_part1_id),
            ('What did Ben break?', '8. What did Ben break?
Speaker 1: Ben. What''s this broken cup doing here?
Speaker 2: Sorry mom. I had an accident when I was washing up. You know those big dinner plates.
Speaker 1: You have broken them as well.
Speaker 2: Oh just a couple. They slipped out of my hands into the sink and the cup got broken as well.', 'vase', 'glass', 'cup', 'dinner bowls', 'C', 8, 'L', v_listening_part1_id),

            -- Part 2
            ('When is the picnic?', NULL, 'on Thursday', 'on Friday', 'on Saturday', 'on Sunday', 'C', 9, 'L', v_listening_part2_id),
            ('Where is the picnic being held?', NULL, 'at a park', 'at the beach', 'at Dave''s house', 'by a river', 'D', 10, 'L', v_listening_part2_id),
            ('How many packages of hot dogs do they decide to buy?', NULL, '6', '7', '8', '9', 'B', 11, 'L', v_listening_part2_id),
            ('What does Dave suggest Scott make for the picnic dessert?', NULL, 'cherry pie', 'chocolate cake', 'oatmeal cookies', 'fudge brownies', 'C', 12, 'L', v_listening_part2_id),
            ('What does the boy want to do at the beginning of the conversation?', NULL, 'go play outside', 'play video games', 'watch TV', 'play football', 'A', 13, 'L', v_listening_part2_id),
            ('What does the boy have to do in his bedroom?', NULL, 'put away his books', 'make his bed', 'pick up his dirty clothes.', 'clean the floor.', 'B', 14, 'L', v_listening_part2_id),
            ('What is the father going to do while the boy is doing his household chores?', NULL, 'wash the car', 'paint the house.', 'work in the yard', 'clean the floor', 'C', 15, 'L', v_listening_part2_id),
            ('Where will the father and son go after the housework is done?', NULL, 'to a movie', 'out to eat', 'to a ball game', 'to a shopping center.', 'B', 16, 'L', v_listening_part2_id),
            ('What time does the plane depart?', NULL, '6:00 AM', '7:30 AM', '8:00 AM', '9:00 AM', 'D', 17, 'L', v_listening_part2_id),
            ('How will the group get to the hotel from the airport?', NULL, 'They will take taxis', 'They will ride the subway.', 'They will be going by bus.', 'They can choose either bus or subway', 'C', 18, 'L', v_listening_part2_id),
            ('What is the group planning to do around Times Square for about an hour?', NULL, 'They''re going to have lunch.', 'They will have time to do some shopping.', 'They will see a festival.', 'They will be having a tour of the area.', 'A', 19, 'L', v_listening_part2_id),
            ('What are they going to do after dinner?', NULL, 'The group is going to watch a musical.', 'They will catch an exciting movie.', 'They will be attending a Broadway play.', 'They will see a football match.', 'A', 20, 'L', v_listening_part2_id),

            -- Part 3
            ('The first old ship which Frank found was', NULL, 'covered by rocks', 'older than he first thought', 'easy to find', 'had a lot of gold', 'C', 21, 'L', v_listening_part3_id),
            ('Why did Frank find the ships so quickly?', NULL, 'reads history books.', 'is a professional driver.', 'his friends helped him.', 'uses the latest equipment.', 'D', 22, 'L', v_listening_part3_id),
            ('What does Frank say about the ship called The Seabird?', NULL, 'It was so expensive.', 'It was built in 1859.', 'It sank in a storm.', 'It was badly made.', 'D', 23, 'L', v_listening_part3_id),
            ('What did Frank say about his wedding ring?', NULL, 'was made from gold he found himself.', 'it was given by someone', 'is worth 88,000 pounds.', 'was found by a friend.', 'A', 24, 'L', v_listening_part3_id),
            ('How did Frank learn to dive?', NULL, 'by joining a diving club', 'by asking the dive tutor', 'by teaching himself', 'by going on a diving holiday', 'A', 25, 'L', v_listening_part3_id),
            ('The Black Rock Caves have been home for....', NULL, 'Two million years', 'A million year', 'A half a million year', 'centuries', 'C', 26, 'L', v_listening_part3_id),
            ('When can the cave attract the tourists?', NULL, 'from April to October', 'April', 'October', 'August', 'D', 27, 'L', v_listening_part3_id),
            ('Salter house was built in', NULL, '1765s', '1756s', '1928s', '1982s', 'A', 28, 'L', v_listening_part3_id),
            ('The things that are worth to visit in Salter house is', NULL, 'the furniture', 'the paintings', 'the enormous meals', 'the kitchen', 'D', 29, 'L', v_listening_part3_id),
            ('What should tourists do as visiting The Old Port?', NULL, 'take an old trek to visit the riverside', 'buy different traditional costumes', 'try sweets made in the Tea Shop', 'visit the village factory', 'D', 30, 'L', v_listening_part3_id),
            ('What does the professor say about the elements in the body?', NULL, 'Ideally, these should be different amounts of each.', 'The amount of each in the body is not very important.', 'They can be out of balance.', 'Different people have different elements.', 'C', 31, 'L', v_listening_part3_id),
            ('According to the professor, what are yin and yang?', NULL, 'They are opposite forces.', 'They are what make a person healthy.', 'They are four different elements.', 'They are the land and the ocean.', 'A', 32, 'L', v_listening_part3_id),
            ('What does the professor say about yin and yang?', NULL, 'They are always in balance.', 'They are always changing.', 'They don''t need to be in balance.', 'They compare with each other.', 'B', 33, 'L', v_listening_part3_id),
            ('According to the Chinese, five elements of Yin and Yang are studied for the work of', NULL, 'the body and spirit', 'body, mind and spirit work', 'balance and harmony', 'the land and the ocean', 'B', 34, 'L', v_listening_part3_id),
            ('Why does the professor says "Yin and Yang should be considered as opposite forces like, uhh, like land and ocean, for example"?', NULL, 'To correct something she said earlier', 'To explain a term she just introduced', 'To explain what is wrong with a particular theory', 'To remind the students of something discussed earlier', 'B', 35, 'L', v_listening_part3_id);

        --- READING QUESTIONS (1-40) ---
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer, explanation, question_number, type, part_id)
        VALUES
            -- Passage 1
            ('The new housing form discussed in the passage refers to', 'single-family homes', 'apartment buildings', 'row houses', 'hotels', 'B', 'Bài đọc nhắc đến "new housing form" (hình thức nhà ở mới) và ngay sau đó giới thiệu Stuyvesant là "apartment house" (tòa nhà chung cư).', 1, 'R', v_reading_part1_id),
            ('The word "inviting" in line 6 is closest in meaning to', 'open', 'encouraging', 'attractive', 'asking', 'C', 'Trong ngữ cảnh miêu tả mặt tiền tòa nhà, "inviting" (mời gọi) đồng nghĩa với "attractive" (hấp dẫn/thu hút).', 2, 'R', v_reading_part1_id),
            ('Why was the Stuyvesant a limited success?', 'The arrangement of the rooms was not convenient.', 'Most people could not afford to live there.', 'There were no shopping areas nearby.', 'It was in a crowded neighborhood.', 'A', 'Bài đọc nêu lý do thành công hạn chế là do "living space was awkwardly arranged" (không gian sống được sắp xếp bất tiện).', 3, 'R', v_reading_part1_id),
            ('The word "sumptuous" in line 8 is closest in meaning to', 'luxurious', 'unique', 'modern', 'distant', 'A', '"Sumptuous" dùng để mô tả nhà của người giàu, đồng nghĩa với "luxurious" (xa hoa/lộng lẫy).', 4, 'R', v_reading_part1_id),
            ('It can be inferred that the majority of people who lived in New York''s first apartments were', 'highly educated', 'unemployed', 'wealthy', 'young', 'D', 'Những người ở lại Stuyvesant là "young married couples and bachelors" (vợ chồng trẻ và người độc thân), điểm chung là "young" (trẻ).', 5, 'R', v_reading_part1_id),
            ('It can be inferred that the typical New York building lot of the 1870''s and 1880''s looked MOST like which of the following?', '(A)', '(B)', '(C)', '(D)', 'D', 'Lô đất được mô tả là "rectangular area 25 feet wide by 100 feet deep" (chữ nhật rộng 25 sâu 100). Hình D mô tả đúng tỷ lệ hẹp ngang, dài sâu này.', 6, 'R', v_reading_part1_id),
            ('It can be inferred that a New York apartment building in the 1870''s and 1880''s had all of the following characteristics EXCEPT', 'Its room arrangement was not logical.', 'It was rectangular.', 'It was spacious inside.', 'It had limited light.', 'C', 'Bài đọc nói các chung cư đầu tiên "could not yield... well-lighted... rooms" (không thể tạo ra phòng sáng sủa, rộng rãi). Do đó, ý C (rộng rãi bên trong) là điều KHÔNG đúng.', 7, 'R', v_reading_part1_id),
            ('The word "yield" in line 13 is closest in meaning to', 'harvest', 'surrender', 'amount', 'provide', 'D', 'Trong câu, "yield" có nghĩa là mang lại hoặc cung cấp, đồng nghĩa với "provide".', 8, 'R', v_reading_part1_id),
            ('Why did the idea of living in an apartment become popular in the late 1800''s?', 'Large families needed housing with sufficient space.', 'Apartments were preferable to tenements and cheaper than row houses', 'The city officials of New York wanted housing that was centrally located.', 'The shape of early apartments could accommodate a variety of interior designs.', 'B', 'Chung cư phổ biến vì đáp ứng nhu cầu người muốn thứ tốt hơn "tenements" (nhà ổ chuột) nhưng rẻ hơn/khác "row houses" (nhà phố).', 9, 'R', v_reading_part1_id),
            ('The author mentions the Dakota and the Ansonia in line 22 because', 'they are examples of large, well designed apartment buildings', 'their design is similar to that of row houses', 'they were built on a single building lot', 'they are famous hotels', 'A', 'Dakota và Ansonia là ví dụ của "spacious buildings" (tòa nhà rộng rãi), minh họa cho các chung cư lớn thiết kế tốt.', 10, 'R', v_reading_part1_id),

            -- Passage 2
            ('Which of the following questions does the author answer in the first paragraph?', 'Why are snowflakes hexagonal?', 'What is the optimum temperature for snow?', 'In which months does most snow fall?', 'How are snowflakes formed?', 'D', 'Đoạn 1 mô tả quy trình từ tinh thể băng, hơi ẩm đến hình thành bông tuyết, trả lời câu hỏi "Tuyết hình thành thế nào?".', 11, 'R', v_reading_part2_id),
            ('The word "minute" in line 1 is closest in meaning to', 'tiny', 'quick', 'clear', 'sharp', 'A', '"Minute" (tính từ) nghĩa là rất nhỏ, đồng nghĩa với "tiny".', 12, 'R', v_reading_part2_id),
            ('What is at the center of an ice crystal?', 'A small snowflake', 'A nucleus', 'A drop of water', 'A hexagon', 'B', 'Bài đọc ghi rõ: "At the core of every ice crystal is a minuscule nucleus" (Tại cốt lõi là một hạt nhân cực nhỏ).', 13, 'R', v_reading_part2_id),
            ('The word "adhere" in line 8 is closest in meaning to', 'belong', 'relate', 'stick', 'speed', 'C', '"Adhere" mô tả các tinh thể băng dính vào nhau, đồng nghĩa với "stick".', 14, 'R', v_reading_part2_id),
            ('What is the main topic of the second paragraph?', 'How ice crystals form', 'How moisture affects temperature', 'What happens when ice crystals melt', 'Where the moisture to supply the nuclei comes from', 'D', 'Đoạn 2 thảo luận về các nguồn cung cấp hơi ẩm (Thái Bình Dương, Vịnh Mexico...), tức là nơi hơi ẩm đến từ đâu.', 15, 'R', v_reading_part2_id),
            ('The word "it" in line 13 refers to', 'snowfall', 'snowflake', 'cluster', 'moisture', 'A', 'Trong câu "For a snowfall to continue once it starts", từ "it" thay thế cho danh từ chủ ngữ "snowfall" (trận tuyết) đứng trước.', 16, 'R', v_reading_part2_id),
            ('What is necessary for a snowfall to persist?', 'A decrease in the number of snowflakes', 'Lowered vapor pressure in ice crystals', 'A continuous infusion of moisture', 'A change in the direction of the airstream', 'C', 'Để tuyết tiếp tục rơi cần "constant inflow of moisture", tương đương "continuous infusion of moisture" (sự truyền ẩm liên tục).', 17, 'R', v_reading_part2_id),
            ('How do lake-effect snowstorms form?', 'Water temperature drop below freezing.', 'Moisture rises from a lake into the airstream.', 'Large quantities of wet air come off a nearby mountain.', 'Millions of ice crystals form on the surface of a large lake.', 'B', 'Bão tuyết hiệu ứng hồ hình thành khi không khí đi qua mặt nước và lấy hơi ẩm bốc lên từ hồ vào luồng khí.', 18, 'R', v_reading_part2_id),
            ('The word "initiate" in line 20 is closest in meaning to', 'enhance', 'alter', 'increase', 'begin', 'D', '"Initiate" nghĩa là khởi đầu, đồng nghĩa với "begin".', 19, 'R', v_reading_part2_id),
            ('Which of the following could account for the lack of snowfall in a geographical location close to mountains and a major water source?', 'Ground temperatures below the freezing point', 'Too much moisture in the air', 'Too much wind off the mountains', 'Atmospheric temperatures above the freezing point.', 'D', 'Tuyết hình thành ở tầng "subfreezing" (dưới 0 độ). Nếu nhiệt độ khí quyển trên mức đóng băng (above freezing point), tuyết không thể hình thành.', 20, 'R', v_reading_part2_id),

            -- Passage 3
            ('Which of the following statements best represents the main idea of the passage?', 'Ants belonging to the genus Formica are incapable of performing certain tasks.', 'The genus Polyergus is quite similar to the genus Formica.', 'Ants belonging to the genus Polyergus have an unusual relationship with ants belonging to the genus Formica.', 'Polyergus ants frequently leave their nests to build new colonies.', 'C', 'Ý chính là về loài kiến Polyergus (ký sinh) và mối quan hệ phụ thuộc đặc biệt của chúng với loài kiến Formica.', 21, 'R', v_reading_part3_id),
            ('The word "raise" in line 1 is closest in meaning to..............', 'rear', 'lift', 'collect', 'increase', 'A', 'Trong ngữ cảnh nuôi con ("raise its young"), "raise" đồng nghĩa với "rear" (nuôi dưỡng).', 22, 'R', v_reading_part3_id),
            ('The author mentions cuckoos and cowbirds in line 2 because they', 'share their nests with each other', 'are closely related species', 'raise the young of other birds', 'are social parasites', 'D', 'Chim tu hú và chim chìa vôi được nhắc đến làm ví dụ cho "social parasites" (loài ký sinh xã hội).', 23, 'R', v_reading_part3_id),
            ('The word "it" in line 3 refers to', 'species', 'nest', 'egg', 'female', 'C', 'Trong câu "lays an egg... and leaves it", từ "it" thay thế cho "an egg" (quả trứng).', 24, 'R', v_reading_part3_id),
            ('What does the author mean by stating that "The dulotic species of lifts... are die supreme social parasites" (line 4)?', 'The Polyergus are more highly developed than die Formica.', 'The Formica have developed specialized roles.', 'The Polyergus are heavily dependent on the Formica.', 'The Formica do not reproduce rapidly enough to care for themselves', 'C', 'Polyergus được gọi là "ký sinh tối cao" vì không tự làm gì được, chứng tỏ chúng phụ thuộc nặng nề (heavily dependent) vào Formica.', 25, 'R', v_reading_part3_id),
            ('Which of the following is a task that an ant of the genus Polyergus might do?', 'Look for food.', 'Raid another nest', 'Care for the young.', 'Clean its own nest.', 'B', 'Bài đọc liệt kê Polyergus không làm việc, việc duy nhất chúng làm là "raid" (đột kích) tổ khác để bắt nô lệ.', 26, 'R', v_reading_part3_id),
            ('The word "excavate" in line 14 is closest in meaning to', 'find', 'clean', 'repair', 'dig', 'D', '"Excavate" dùng trong ngữ cảnh kiến đào hang, đồng nghĩa với "dig".', 27, 'R', v_reading_part3_id),
            ('The word "recruit" in line 18 is closest in meaning', 'create', 'enlist', 'endure', 'capture', 'B', '"Recruit" (tuyển mộ) nghĩa là gọi thêm đồng loại đến giúp, tương đương "enlist" (tranh thủ sự giúp đỡ).', 28, 'R', v_reading_part3_id),
            ('What happens when a mixed colony of Polyergus and Formica ants becomes too large?', 'The Polyergus workers enlarge the existing nest.', 'The captured Formica workers return to their original nest.', 'The Polyergus and the Formica build separate nests.', 'The Polyergus and the Formica move to a new nest.', 'D', 'Khi tổ quá đông, kiến Formica tìm vị trí mới và chuyển toàn bộ tổ sang đó (move to a new nest).', 29, 'R', v_reading_part3_id),
            ('According to the information in the passage, all of the following terms refer to ants belonging to the genus Formica EXCEPT the', 'dulotic species of ants', 'captured brood', 'developing pupae', 'worker population', 'A', '"Dulotic species" (loài bắt nô lệ) chỉ Polyergus. Các từ còn lại trong bài đều chỉ vai trò/trạng thái của Formica.', 30, 'R', v_reading_part3_id),

            -- Passage 4
            ('What does the passage mainly discuss?', 'The reason that Winterthur was redesigned', 'Elements that make Winterthur an unusual museum', 'How Winterthur compares to English country houses', 'Historical furniture contained in Winterthur', 'B', 'Bài đọc thảo luận việc Winterthur vừa là bộ sưu tập vừa là nhà ở, nhấn mạnh những yếu tố làm nó trở thành bảo tàng khác thường (unusual).', 31, 'R', v_reading_part4_id),
            ('The phrase "devoted to" in line 1 is closest in meaning to .........', 'surrounded by', 'specializing in', 'successful with', 'sentimental about', 'B', '"Devoted to" nghĩa là dành riêng cho, chuyên về, đồng nghĩa với "specializing in".', 32, 'R', v_reading_part4_id),
            ('What happened at Winterthur between 1929 and 1931?', 'The owners moved out.', 'The house was repaired.', 'The old furniture was replaced.', 'The estate became a museum.', 'B', '"Renovations" (sự cải tạo/trùng tu) đồng nghĩa với "repaired" (được sửa chữa).', 33, 'R', v_reading_part4_id),
            ('What does the author mean by stating "The impression of a lived-in house is apparent to the visitor" (line 6)?', 'Winterthur is very old.', 'Few people visit Winterthur.', 'Winterthur does not look like a typical museum.', 'The furniture at Winterthur looks comfortable.', 'C', '"Lived-in house" nghĩa là trông như nhà đang ở, tức là không giống một bảo tàng trưng bày thông thường.', 34, 'R', v_reading_part4_id),
            ('The word "assembled" in line 9 is closest in meaning to', 'summoned', 'appreciated', 'brought together', 'fundamentally changed', 'C', '"Assembled" nghĩa là được tập hợp/gom lại, đồng nghĩa với "brought together".', 35, 'R', v_reading_part4_id),
            ('The word "it" in line 10 refers to', 'Winterthur', 'collection', 'English country house', 'visitor', 'A', '"Like an English country house, it is...". Chủ ngữ "it" đang được so sánh chính là Winterthur.', 36, 'R', v_reading_part4_id),
            ('The word "developing" in line 11 is closest in meaning to ..............', 'traditional', 'exhibiting', 'informative', 'evolving', 'D', '"Developing concepts" nghĩa là các khái niệm đang phát triển/thay đổi, đồng nghĩa với "evolving".', 37, 'R', v_reading_part4_id),
            ('According to the passage, objects in a period room are related by all of the following EXCEPT ..........', 'date', 'style', 'place of manufacture', 'past ownership', 'D', 'Bài đọc liệt kê các yếu tố liên kết hiện vật: date (niên đại), style (phong cách), place of manufacture (nơi sản xuất). Không có "past ownership" (chủ sở hữu cũ).', 38, 'R', v_reading_part4_id),
            ('What is die relationship between the two paragraphs in the passage?', 'The second paragraph explains a term that was mentioned in the first paragraph.', 'Each paragraph describes a different approach to the display of objects in a museum.', 'The second paragraph explains a philosophy of art appreciation that contrasts with the philosophy explained in me first paragraph.', 'Each paragraph describes a different historical period.', 'A', 'Đoạn 2 giải thích chi tiết thuật ngữ "period room" (phòng trưng bày theo giai đoạn) đã được nhắc đến ở cuối đoạn 1.', 39, 'R', v_reading_part4_id),
            ('Where in the passage does the author explain why displays at Winterthur have changed?', 'lines 1-3', 'lines 4-6', 'lines 5-7', 'lines 9-12', 'D', 'Tác giả giải thích lý do thay đổi ở các dòng 9-12 (changes coincided with developing concepts...).', 40, 'R', v_reading_part4_id);
    END
$$;