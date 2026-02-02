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
        VALUES ('VSTEP Sample Test 01/05', 'VSTEP')
        RETURNING id INTO v_test_id;

        -- Insert topics for Writing and Speaking parts
        INSERT INTO topics (name, type)
        VALUES ('Email Reply to Sara regarding Manchester', 'QUESTION')
        RETURNING id INTO v_topic_w1_id;

        INSERT INTO topics (name, type)
        VALUES ('Tax private cars to improve public transport', 'QUESTION')
        RETURNING id INTO v_topic_w2_id;

        INSERT INTO topics (name, type)
        VALUES ('Walking and Eating Habits', 'QUESTION')
        RETURNING id INTO v_topic_s1_id;

        INSERT INTO topics (name, type)
        VALUES ('Choosing a birthday gift', 'QUESTION')
        RETURNING id INTO v_topic_s2_id;

        INSERT INTO topics (name, type)
        VALUES ('Cheap air travel promotion', 'QUESTION')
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
You live in Ho Chi Minh City. You moved to Manchester to study English three months ago. You have just received an email from a friend of mine, Sara from London. Read part of her email below.

What''s Manchester like? I bet the weather''s not too good!
Have you still got that part-time job in the fast-food restaurant? It must be a good way of speaking to new people and making friends.
What about the family you''re staying with? Do you go out much in the evening?
I hope the English classes are going well.
Sara
Write a reply to Sara. In your email, you have to describe Manchester and the weather there, tell her about your part-time job, the family you are staying with, and your activities in the evening, and finally you have to write about your English classes there.

You should write at least 120 words.',
                'Dear Sara,
Thanks a lot for your lovely email! It was wonderful to catch up with you. Manchester is a vibrant city, though the weather is certainly a challenge. It rains quite frequently, which is a huge contrast to the sunny days in Ho Chi Minh City.
Regarding my job, I am still working at the fast-food restaurant. It is indeed a fantastic way to interact with locals and improve my communication skills. As for my accommodation, the host family I am staying with is incredibly welcoming. They have made me feel right at home since day one. In the evenings, I typically relax with them or occasionally head out to explore the local pubs with friends.
Fortunately, my English classes are progressing better than expected. I have learned so much in just three months. I look forward to hearing from you again.
Warm regards,
(Name)',
                v_topic_w1_id, v_writing_section_id),
               ('2',
                'You should spend about 40 minutes on this task.
Write about the following topic:

In order to solve traffic problems, Vietnamese government should tax private car owners heavily and use the money to improve public transportation.
What are the advantages and disadvantages of such a solution?
Give reasons for your answer and include any relevant examples from your own experience or knowledge.

You should write at least 250 words.
',
                'The issue of urban traffic congestion in Vietnam has prompted various proposals, one of which involves imposing heavy taxes on private car owners to finance public transport improvements. This approach presents a mix of significant benefits and potential drawbacks.
One primary advantage is the potential reduction in traffic density. By increasing the costs of car ownership through taxation, the government can discourage the use of private vehicles, thereby alleviating congestion in major cities like Hanoi and Ho Chi Minh City. Furthermore, the revenue generated can be reinvested into developing a more efficient and reliable public transit network. This creates a cycle where better facilities encourage more people to abandon their cars.
However, there are notable disadvantages to consider. Firstly, this policy might impose a financial burden on the middle class, for whom a car is often a significant investment for family safety and convenience. Secondly, if the current public transport infrastructure is still inadequate, high taxes may cause public frustration as citizens are left without viable alternatives. Without a synchronized development of buses and metros, taxing cars alone might not solve the core problem.
In summary, while taxing private cars is an effective fiscal tool to fund public infrastructure and reduce traffic, it must be implemented alongside immediate improvements in transport services to ensure social fairness and effectiveness.',
                v_topic_w2_id, v_writing_section_id);

        --- SPEAKING PARTS ---
        INSERT INTO vstep_speaking_parts (part_number, name, description, transcript_sample, topic_id, section_id)
        VALUES ('1', 'Social Interaction',
                'Let''s talk about walking:
    - Do you like walking? When and where do you walk?
    - Do you think walking is important?
    - Do you think walking in the countryside is better than walking in the city?

Let''s talk about your eating habits:
    - Do you often eat healthy food?
    - What do you usually eat at school/ at work?
    - What is the unhealthiest food you can think of?','Walking:
    - I am actually an avid walker. I make it a habit to go for a brisk walk every evening around the park near my house. It’s my preferred way to unwind and clear my head after a draining day at work. I find the rhythmic nature of walking to be quite meditative.
    - Undoubtedly. In today''s world where a sedentary lifestyle is becoming the norm, simple activities like walking are vital for maintaining physical health. It helps improve cardiovascular fitness and, perhaps more importantly, boosts mental well-being by reducing stress and anxiety.
    - I would argue that walking in the countryside is superior in many respects. The air is significantly fresher, and the tranquility of nature makes the experience much more rejuvenating. Conversely, city walking can be stressful due to noise pollution and the constant need to dodge traffic.

Your eating habits:
    - I strive to maintain a balanced diet, though I admit I have a bit of a sweet tooth. I prioritize whole foods like vegetables and lean proteins and try to steer clear of processed foods as much as possible. It requires discipline, but the energy boost is worth it.
    - I usually bring a packed lunch from home to ensure I’m eating nutritiously. It typically consists of a salad with grilled chicken or some brown rice. Relying on cafeteria food or takeout can often lead to consuming hidden calories and excessive sodium.
    - In my opinion, fast food, particularly deep-fried items like french fries or donuts, tops the list. They are loaded with trans fats and are essentially empty calories, meaning they provide energy but zero nutritional value. Regular consumption is a recipe for chronic health issues.',
                v_topic_s1_id, v_speaking_section_id),
               ('2', 'Solution Discussion',
                'Situation: You are choosing a birthday gift for your friend. There are three suggestions: a book, a music show ticket, and a shopping coupon. Which do you think is the best choice?',
                'Among the three options provided, I believe a music show ticket would be the most suitable birthday present. The primary reason is that it offers a memorable experience rather than just a physical object. While a book is educational and a shopping coupon provides flexibility, they lack the "wow" factor. A music concert, on the other hand, allows my friend to relax and enjoy their favorite hobby, making the birthday truly special.',
                v_topic_s2_id, v_speaking_section_id),
               ('3', 'Topic Development', 'Topic: Cheap air travel should be promoted.
    - Offers a flexible travelling mode.
    - Reduces travelling costs.
    - Creates business opportunities.
    - [Your own idea]
Follow-up questions:
    - Do you think that governments should encourage cheap flights?
    - Are there any problems with low-cost air travel?
    - Cheap air tickets should be offered on domestic flights or international flights?',
                'It is widely believed that low-cost air travel deserves promotion due to its significant advantages. Primarily, it provides a highly flexible mode of transport, enabling passengers to schedule trips more easily. Furthermore, the reduction in travel expenses makes flying accessible to a broader range of socio-economic groups. Economically, cheap flights foster business growth by facilitating face-to-face meetings and trade. Additionally, it significantly boosts the local tourism industry. In conclusion, the expansion of budget airlines is a positive trend for modern society.',
                v_topic_s3_id, v_speaking_section_id);

        --- LISTENING PARTS ---

        -- Part 1: 8 Short Announcements
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Short Announcements', '1. What is the purpose of the message?
Good afternoon. I''m calling for Julie Gibbs. This is Donald Carson from Doctor Kim''s office. I just wanted to confirm your appointment for your annual physical checkup on Friday, June 27 at 3 o''clock. The checkup shouldn''t last longer than an hour and a half. Since this is your first visit with Doctor Kim, we''d like you to come to the clinic about 20 minutes early so that we can create a file for you. If you cannot make the appointment, please contact the office and let us know at least a day in advance. Thanks.

2. What is being advertised?
Do you need a way to relieve your stress? Whether you''re looking for a full-time membership or just a day of relaxation, Istanbul Spa has something for you! We have several different services for all your treatment needs. This week, we''re offering a full-day service including a full-body massage, aromatherapy and a facial for just one low price. You can also enjoy our hospitality with a healthy and refreshing beverage at our tea lounge.

3. According to the announcement, what will be built near Berryville?
I am very pleased to announce that city leaders in Berryville have finally approved a proposal to enlarge the airport on Hathor Road. We have given the building contract to Heaton Construction. The new terminal will join our older, existing facilities. Berryville''s population has been growing at a rapid rate over the past 15 years, due to the addition of a local university and the recent expansion of several businesses.

4. Who is this announcement probably for?
This announcement is for all assembly line employees. Please make sure to check your work schedule as soon as you arrive in the morning to see where you will be working for the day. You will need to sign in by putting your signature in the space by your name. After that, please check the announcement board next to the manager''s office for any daily notices. Finally, don''t forget to pick up your protective aprons and glasses from the safety area.

5. What is the purpose of the message?
Hi, Rose. This is Dorothy calling from the personnel department. I just wanted to know if you are free to join us for dinner tonight. A few of us will be leaving the office around 5:30 and going to the Thai restaurant. Our new colleague Sophia is coming as well. Anyway, if you''d like to join us, just meet us downstairs in front of the building at about 5. Sophia and I will be taking my car, and you are more than welcome to ride with us. Anyway, I hope to see you later. Bye.

6. What is this message about?
Thank you for calling the Tower Place security department. This office will be closing at 11:00 a.m. Wednesday morning as we relocate to the 10th floor. All security officers will be on duty during this time. The 10th floor office will be open at 9 a.m. Thursday. Please contact the security officer on duty, Roy Williams, at 555-7251 if you need to speak with security personnel after 11 on Wednesday. Thank you.

7. What is the purpose of the message?
Hello, Mr. Nakamura. This is Eric Parkman, manager of the personnel department for Linderman Enterprises. We received your resume last week for the accounting position in our shipping department. I was very impressed with your experience and education. I would like to schedule an interview at our office on Friday, April 29 at 10 o''clock. Please give me a call and let me know if that time is good for you. Thank you.

8. Who is the speaker?
Staff members of Winton Property Development, welcome to the 8th annual Top Achievers Awards Dinner. When I founded Winton Property Development 13 years ago, I knew that I alone could not make the company the success that it is today. I knew that it would take people like you to help me achieve that goal. The reason why I host this dinner every year is to express my deep appreciation to everyone for working so hard for the continued growth of this company.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, section_id)
        VALUES ('uploads/audios/vstep_tests/test8/p1.mp3', '1', v_listening_tran1_id, v_listening_section_id)
        RETURNING id INTO v_listening_part1_id;

        -- Part 2: 3 Conversations
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 1: Medical Appointment', 'W: Mr. Stone, this is Susan White from the Speedy Medical Center. I am calling to remind you that you have an appointment with Dr. Johnson tomorrow at 11.
M: Ah, yes, thank you for reminding me. You know, if you hadn''t called, I would''ve completely forgotten all about it. I''ve been so busy lately.
W: Well, we call all of our clients a day before their scheduled appointment. Anyway, please get here 10 minutes before your appointment since there are some forms that you have to fill out. Also, don''t forget to bring your insurance information.
M: Okay, I will remember to bring it with me. Thanks, and I will see you tomorrow then.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 2: Medical Conference', 'M: I just read an article in the paper about the medical conference being held in the city this weekend. I''m really looking forward to going there.
W: Really? I am thinking of going as well. I really want to listen to the talk on that study about soybeans. A lot of my patients have been mentioning it to me lately.
M: Yes, my patients have been asking me about it, too. Hey, do you want to go together this Saturday?
W: All right. My in-laws are coming for a visit this Sunday, so Saturday will be perfect.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 3: Customer Satisfaction', 'W: I think the customer was quite satisfied with the service we provided.
M: Yes, I think he was especially happy because he thought the warranty had expired. He managed to get the repair done at no cost.
W: Well, I am glad that we were able to help a good customer. You know, it''s customers like that who will continue to come back to our store.
M: Yes, I agree with you. I think it''s very important that we try to keep all of our customers happy.')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test8/p2.mp3', '2', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part2_id;

        -- Part 3: 3 Talks
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 1: Political Science Major', 'W: Hi, there. I was looking for information about becoming a political science major.
M: Sure. We have some brochures right here.
W: Thanks, but could I ask you a few questions?
M: No problem. Fire away.
W: Are there many requirements for Political Science?
M: Uh, not really... Just you must take Political Science 1 and 2, a general history class, and a writing seminar.
W: I thought you had to take economics, too.
M: Not for the general Political Science program. But there are a couple of specialized programs that have additional requirements.
W: Oh, really? What are they?
M: Well, there is the International Relations program. It is more interdisciplinary, so it requires economics and a second history credit; the two history credits have to be in different regions. There is also the honors Political Science program. To get into that, you need to take the same economics class as the International Relations program, and a special Political Science seminar. And you need to maintain over a "B" average in all those required courses.
W: Wow, that sounds difficult.
M: Yeah, not many people are qualified for the honors program. That''s why it''s considered more prestigious, I guess.
W: Is that all?
M: No. You also have to complete this form, listing all the Political Science and related credits you have already taken or plan to take, and get the department chair to sign off on it.
W: Uggh. This is really a lot of work.
M: Yeah, but everyone has to do it. It''s not different from any other majors; the department wants to know that you''ve thought about your major carefully and thoroughly, and that all the students are being realistic in their expectations.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 2: Debate Club Meeting', 'M: Hey, Clara. Got a minute?
W: Oh, hi, Will. Sure, I''ve got plenty of time. What''s the matter?
M: Did you see the poster saying that our debate club meeting tonight had been moved?
W: Oh yes, you didn''t get the email?
M: My computer hasn''t been working these few days, so I can''t get access to my mailbox. Anyway, why has it been moved?
W: That whole wing of the Student Union building is getting repainted today, so it''s off-limits until the paint dries, vented properly and the workers clean everything up.
M: It''s about time. The club offices in the student building have been looking rundown for quite a while now. A new paint-job would do them a world of good.
W: And the rooms are going to be repainted in a lighter color, too. That old paint was too dark and depressing.
M: A lighter color would help everything look bigger, too. Our debate club could use that.
W: Yeah, but we need more than just light paint. We''ve grown too big for that little room; we really need to move into a bigger place.
M: Any chance of that happening?
W: Not that I know of. Except for tonight, that is, just for this once, we''ll be meeting downstairs in Turner Auditorium.
M: That place is huge, way too big for us.
W: I know, but it was the only place available tonight. And it was either there or else cancel the meeting altogether.
M: I guess it''s better than canceling. Although, to be honest, I could use another week to prepare for my speech, I''ve been really busy with my classes lately.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 3: Science Fiction and Reality', 'Science fiction is very popular these days – in books, in movies, and on TV. Unfortunately, popular science fiction is often a lot more "fiction" and not so much "science." One of the most common problems is science fiction''s fascination with faster-than-light travel. We know that is impossible, as it violates Einstein''s basic theory of space and time, but on Star Trek and other science fiction shows, spaceships jump from star to star and galaxy to galaxy like you or I might want to drive to another city. In truth, the closest star to Earth, Proxima Centauri, is over three light years away. That means traveling at the speed of light, the fastest speed anyone theoretically could travel, it would take three years to make it to our nearest neighbor. Other stars and galaxies are routinely thousands and millions of light years away, making intergalactic travel an impossibility. Even if we grant that such space travel somehow was possible, there is no shortage of other errors in popular science fiction. In Star Wars and other films, spaceships swoop across the screen, with their... uh... their engines emitting a great roar. However, since space is a void, sound waves cannot travel. There is no sound in space; it is utterly silent. Gravity is another mystery in these films. Gravity depends mostly on mass. Spaceships are tiny compared to the mass of earth. In space there should be practically no gravity. And yet people in science fiction routinely walk around on their spaceships in space as comfortably as they would on earth. That said, there have been a few, scarce films that bothered to portray the science of space flight somewhat realistically. In 2001: A Space Odyssey, the ship must rotate to create artificial gravity. Outside the spaceship, there is total silence. And the voyage from Earth to Jupiter takes many months. But such films are the exception, not the rule. While science fiction may be enjoyable, you should look elsewhere to learn about science.')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test8/p3.mp3', '3', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part3_id;

        --- READING PARTS ---
        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('1', 'Great Horned Owls',
                'It takes a long time to raise a family of owlets, so the great horned owl begins early in the year. In January and February, or as late as March in the North, the male calls to the female with a resonant hoot. The female is larger than the male. She sometimes reaches a body length of twenty-two to twenty-four inches, with a wingspread up to fifty inches. To impress her, the male does a strange courtship dance. He bobs. He bows. He ruffles his feathers and hops around with an important air. He flutters from limb to limb and makes flying sorties into the air. Sometimes he returns with an offering of food. They share the repast, after which she joins the dance, hopping and bobbing about as though keeping time to the beat of an inner drum.
Owls are poor home builders. They prefer to nest in a large hollow in a tree or even to occupy the deserted nest of a hawk or crow. These structures are large and rough, built of sticks and bark and lined with leaves and feathers. Sometimes owls nest on a rocky ledge, or even on the bare ground. The mother lays two or three round, dull white eggs. Then she stoically settles herself on the nest and spreads her feather skirts about her to protect her precious charges from snow and cold. It is five weeks before the first downy white owlet pecks its way out of the shell.
As the young birds feather out, they look like wise old men with their wide eyes and quizzical expressions. They clamor for food and keep the parents busy supplying mice, squirrels, rabbits, crayfish, and beetles.
Later in the season baby crows are taken. Migrating songsters, waterfowl, and game birds all fall prey to the hungry family. It is nearly ten weeks before fledglings leave the nest to search for their own food. The parent birds weary of family life by November and drive the young owls away to establish hunting ranges of their own.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part1_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('2', 'Westward Migration',
                'In the early 1800s, to reach the jump-off point for the West, a family from the East of the United States could either buy steamboat passage to Missouri for themselves, their wagons, and their livestock or as happened more often- simply pile everything into a wagon, hitch up a team, and begin their overland trek right in their front yard. Along the macadamized roads and turnpikes east of the Missouri River, travel was comparatively fast, camping easy, and supplies plentiful. Then, in one river town or another, the neophyte emigrants would pause to lay in provisions. For outfitting purposes, the town of Independence had been preeminent ever since 1827, but the rising momentum of pioneer emigration had produced some rival jump-off points.
Westport and Fort Leavenworth flourished a few miles upriver. St. Joseph had sprung up 55 miles to the northwest; in fact, emigrants who went to Missouri by riverboat could save four days on the trail by staying on the paddle-wheelers to St. Joe before striking overland. At whatever jump-off point they chose, the emigrants studied guidebooks and directions, asked questions of others as green as themselves, and made their final decisions about outfitting. They had various, sometimes conflicting, options. For example, either pack animals or two-wheel carts or wagons could be used for the overland crossing. A family man usually chose the wagon. It was the costliest and slowest of the three, but it provided space and shelter for children and for a wife who likely as not was pregnant. Everybody knew that a top-heavy covered wagon might blow over in a prairie wind or be overturned by mountain rocks, that it might mire in river mud or sink to its hubs in desert sand - but maybe if those things happened on this trip, they would happen to someone else. Anyway, most pioneers, with their farm background, were used to wagons.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part2_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('3', 'The Royal Library of Alexandria',
                'Alexander the Great commissioned the city of Alexandria to create a Mediterranean stronghold in Egypt to rival Rome and cities in Greece. He died before his idea came to fruition, but his successors built it into one of the greatest cities of the Hellenistic world. The Royal Library of Alexandria has achieved an almost mythical status among scholars of classical studies. As with many ancient topics, scholarship on the matter often conflicts and relies heavily on hearsay and supposition. We will examine the importance of the library during its heyday and how it operated.
As with many ancient landmarks, there is much debate and controversy over Alexandria''s library, especially regarding its destruction. The tale has been retold by countless historians and attributed to just as many different factions and rulers, not to profile this landmark of education, but as a tool for political slander. It is estimated that there are over 4000 writings regarding its destruction, yet very little data exists regarding the structure, layout, organization, administration, or whereabouts of the complex. The accuracy of the available information is suspect. However, 20th century scholars have reached some general consensus from the remaining sources.
Most historians have come to the conclusion that the original library (also known as the Temple of the Muses) was commissioned by Ptolemy I, Alexander''s key general. More accurately, it was commissioned by the Athenian exile Demetrius of Phaleron under Ptolemy I''s patronage. Traditionally it was attributed to his son Ptolemy II. However, it was later shown that Demetrius was antagonistic toward Ptolemy II and did not survive for much of his reign. Ptolemy II can be seen as responsible for the fruition and completion of the library and museum complex. H.G. Wells asserts that Ptolemy and his son encouraged ''a blaze of knowledge and discovery at Alexandria'' through their funding of the library and other endowments.
The library itself was not a ''library'' in the modern etymology. In fact, the library was essentially a collection of scholars and scribes encouraged to expand scientific and philosophical wisdom and musings brought about because of the ambition and drive of Ptolemy I. It was not the first institution of its type, developing about a half-century after Plato''s Academy and Aristotle''s Lyceum. About 30-50 scholars were probably permanently housed there, fed, and funded, first by the royal family, and later, according to an early Roman scroll, by public money. It served a religious, as well as an intellectual, function and it was the centerpiece of a so-called cult of the muses, governed by a priest.
[A] The library''s output was created through observation and deduction in math, medicine, astronomy, and geometry, the editing of texts and manuscripts, and debating various advances in Western knowledge. [B] For two or three generations, the scientific output at Alexandria was considerably good. Its achievements included the introduction of the first steam engine, the first star map, and an astoundingly accurate estimate of the Earth''s diameter. [C] Famous scholars employed there included Euclid, Eratosthenes, Apollonius, and Hero. [D]
The library may have consisted of a group of buildings, including lecture halls, study rooms, dining rooms, gardens, and an astronomical observatory. In organization of the library, it is believed that, in the time of Ptolemy II, the scrolls were haphazardly stored and grouped by general category. From the time of Callimachus onwards, they used an early iteration of a subject catalog. Subject divisions outlined by Callimachus included mathematics, medicine, astronomy, and geometry, as well as philology. At its peak, it is estimated about 600,000 scrolls were held within its walls, although that is likely an overstatement.
The Ptolemys achieved their goal of creating the largest collection of its kind by varied and often forceful means. At the time of its founding, Greek libraries were usually collections of manuscripts by private individuals. Ptolemy had a vision to collect all accepted literature on all matters scientific, philosophical and spiritual. The library tried to get copies of all known books and would send agents far and wide to acquire them. Ptolemy III wrote a letter "to all the world''s sovereigns" asking to borrow their books. On more than a few occasions, scribes made copies and kept the originals. Supposedly, all ships entering Alexandria''s harbor were searched for books to copy.
The Royal Library of Alexandria was created at an ideal time and place in world history. It was able to combine the deductive techniques of Greek thought toward the learning of other world cultures. As such, it holds a legendary position among historians as an important center of classical knowledge. Although much of the story has been buried with time and conflict, the importance and significance of its contributions are clear.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part3_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('4', 'Pacific Islands and Ecosystems',
                'The Pacific Ocean contains approximately 20,000 to 30,000 islands. Islands, excluding Australia, that are south of the Tropic of Cancer are grouped into three divisions: Melanesia, Micronesia, and Polynesia. Melanesia includes the nation of Papua New Guinea, provinces of Indonesia, and the Solomon Islands. Micronesia means ''small islands, most of which are north of the equator. Finally, Polynesia, which means ''many islands,'' includes the Hawaiian Islands, Tonga, Tuvalu, and Easter Island, among others. Migrants from South East Asian cities were the first settlers. The next wave of migrants populated New Guinea, gradually spreading to Fiji. The last of the Pacific islands to be settled was Polynesia. Hawaii was discovered sometime between the 7th and 13th centuries.
Bats were the only mammals on these islands until the arrival of the first humans. Birds adapted to environmental niches, like grazers and insectivores. Due to the cool and humid location, New Zealand lost plants and animals, like the giant flightless bird, that were intolerant of its climate. However, the extinction coincided with the arrival of the Melanesians, so it was probably caused by hunting and fires. Adding to that, mining and a natural drought destroyed a majority of the natural habitat. This was repeated on Easter Island, where early settlers wiped out 22 species of sea birds and land birds. By the time the Europeans had arrived, most of the plant life was extinct and nearly 30% of the forests were cleared.
The invasion of New Zealand by the Europeans resulted in a complete transformation of the island, importing over 3,198 species of plants and animals and filling most of the wetlands. Australia also imported animals and plants from many Pacific island countries. Sheep, pigs, goats and foxes were brought to Australia, which further disrupted the native ecosystems. Many plants and animals are presently endangered.
The plants and animals that inhabit Pacific islands are found nowhere else on earth. They are often adapted to specific habitats and live on a small part of a few islands. New Caledonia is an island that has been isolated from other lands for over 80 million years. 66 percent of the plant life there evolved on the island. Numerous plant species, unique in the world, are on a small area of one mountain and are represented by only a few specimens. This varied genetic heritage is of such scientific importance that New Caledonia has been listed as one of the ten hot spots where the primary forest is in danger of extinction. It also boasts 68 species of bird; the most diverse bird life in the Southwest Pacific.
During the first Ice Age, ocean levels were much lower than they are at present. Levels in the shallow seas, now separating Asia from North America near the present-day Bering strait, dropped approximately 300 feet, creating 1,000 miles of grassland plain. Called the ''Bering Land Bridge,'' this linked Asia and North America together. The Bering Sea has a long history of stable animal populations, despite the harsh environments, which sustain human life. Lemmings, ox, and mammoths all made the journey across the land bridge. Although mammoths have been extinct for quite a while now, the other two have remained.
Pacific walruses inhabit shallow waters of the Bering Sea during winter. They congregate to feed on clams, their principal food. [A] This type of feeding releases nutrients into the water, providing food for starfish and increasing the roughness of the sea floor. [B] Actual impact of the ecology of bottom communities is unknown, but walruses, along with other animals like beavers and sea otters, have huge effects on the biological communities they occupy [C] Animals such as seals, bowhead whales, and walruses are important for the subsistence of their community. [D]
Pacific islands have the same pollution and over fishing problems as most countries. Destructive forms of fishing in Asian nations have taken their toll on marine animals such as birds and tuna. Many of these nations have now entered joint venture agreements to enable them to develop their marine resources more efficiently.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part4_id;

        -- ================================================================================= --
        -- SECTION 4: INSERT MULTIPLE CHOICE QUESTIONS
        -- ================================================================================= --

        --- LISTENING QUESTIONS ---
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer, question_number, type, explanation, part_id)
        VALUES
            -- Part 1
            ('What is the purpose of the message?', 'To schedule a checkup', 'To delay a meeting', 'To confirm an appointment', 'To request some files', 'C', 1, 'L',
             '1. What is the purpose of the message?
Good afternoon. I''m calling for Julie Gibbs. This is Donald Carson from Doctor Kim''s office. I just wanted to confirm your appointment for your annual physical checkup on Friday, June 27 at 3 o''clock. The checkup shouldn''t last longer than an hour and a half. Since this is your first visit with Doctor Kim, we''d like you to come to the clinic about 20 minutes early so that we can create a file for you. If you cannot make the appointment, please contact the office and let us know at least a day in advance. Thanks.', v_listening_part1_id),
            ('What is being advertised?', 'A city tour', 'A spa package', 'A hotel', 'A hospital', 'B', 2, 'L',
             '2. What is being advertised?
Do you need a way to relieve your stress? Whether you''re looking for a full-time membership or just a day of relaxation, Istanbul Spa has something for you! We have several different services for all your treatment needs. This week, we''re offering a full-day service including a full-body massage, aromatherapy and a facial for just one low price. You can also enjoy our hospitality with a healthy and refreshing beverage at our tea lounge.', v_listening_part1_id),
            ('According to the announcement, what will be built near Berryville?', 'A university', 'A high school', 'A new hospital wing', 'An airport terminal', 'D', 3, 'L',
             '3. According to the announcement, what will be built near Berryville?
I am very pleased to announce that city leaders in Berryville have finally approved a proposal to enlarge the airport on Hathor Road. We have given the building contract to Heaton Construction. The new terminal will join our older, existing facilities. Berryville''s population has been growing at a rapid rate over the past 15 years, due to the addition of a local university and the recent expansion of several businesses.', v_listening_part1_id),
            ('Who is this announcement probably for?', 'Factory employees', 'Office managers', 'Safety supervisors', 'Hotel workers', 'A', 4, 'L',
             '4. Who is this announcement probably for?
This announcement is for all assembly line employees. Please make sure to check your work schedule as soon as you arrive in the morning to see where you will be working for the day. You will need to sign in by putting your signature in the space by your name. After that, please check the announcement board next to the manager''s office for any daily notices. Finally, don''t forget to pick up your protective aprons and glasses from the safety area.', v_listening_part1_id),
            ('What is the purpose of the message?', 'To make a reservation at a restaurant', 'To ask about a new employee', 'To invite a co-worker for dinner', 'To offer a ride home', 'C', 5, 'L',
             '5. What is the purpose of the message?
Hi, Rose. This is Dorothy calling from the personnel department. I just wanted to know if you are free to join us for dinner tonight. A few of us will be leaving the office around 5:30 and going to the Thai restaurant. Our new colleague Sophia is coming as well. Anyway, if you''d like to join us, just meet us downstairs in front of the building at about 5. Sophia and I will be taking my car, and you are more than welcome to ride with us. Anyway, I hope to see you later. Bye.', v_listening_part1_id),
            ('What is this message about?', 'A new security policy', 'The business hours', 'An office relocation', 'A permanent closure', 'C', 6, 'L',
             '6. What is this message about?
Thank you for calling the Tower Place security department. This office will be closing at 11:00 a.m. Wednesday morning as we relocate to the 10th floor. All security officers will be on duty during this time. The 10th floor office will be open at 9 a.m. Thursday. Please contact the security officer on duty, Roy Williams, at 555-7251 if you need to speak with security personnel after 11 on Wednesday. Thank you.', v_listening_part1_id),
            ('What is the purpose of the message?', 'To make an appointment', 'To offer a position', 'To cancel an interview', 'To confirm receipt of an application', 'A', 7, 'L',
             '7. What is the purpose of the message?
Hello, Mr. Nakamura. This is Eric Parkman, manager of the personnel department for Linderman Enterprises. We received your resume last week for the accounting position in our shipping department. I was very impressed with your experience and education. I would like to schedule an interview at our office on Friday, April 29 at 10 o''clock. Please give me a call and let me know if that time is good for you. Thank you.', v_listening_part1_id),
            ('Who is the speaker?', 'A new employee', 'The founder', 'The chairman of the board', 'The personnel director', 'B', 8, 'L',
             '8. Who is the speaker?
Staff members of Winton Property Development, welcome to the 8th annual Top Achievers Awards Dinner. When I founded Winton Property Development 13 years ago, I knew that I alone could not make the company the success that it is today. I knew that it would take people like you to help me achieve that goal. The reason why I host this dinner every year is to express my deep appreciation to everyone for working so hard for the continued growth of this company.', v_listening_part1_id);

        -- Part 2
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer, question_number, type, part_id)
        VALUES
            ('Why is the woman calling?', 'To make an appointment', 'To speak with Dr. Johnson', 'To confirm an appointment', 'To receive some medical advice', 'C', 9, 'L', v_listening_part2_id),
            ('What is probably true about the man?', 'He is a doctor.', 'He is very busy these days.', 'He is the woman''s friend.', 'He will be late for the appointment.', 'B', 10, 'L', v_listening_part2_id),
            ('What does the woman ask the man to do?', 'Show up to his appointment a little early', 'Get more medical insurance', 'Wait 10 minutes in the waiting area', 'Always arrange his appointments a day early', 'A', 11, 'L', v_listening_part2_id),
            ('What will the man likely take to his appointment?', 'His past medical records', 'Some insurance documents', 'His appointment book', 'An application form', 'B', 12, 'L', v_listening_part2_id),
            ('Who most likely are they?', 'Journalists', 'Physicians', 'Lawyers', 'Restaurant owners', 'B', 13, 'L', v_listening_part2_id),
            ('Who has been mentioning the study to the woman?', 'Her patients', 'Her mother-in-law', 'Her doctor', 'Her friends', 'A', 14, 'L', v_listening_part2_id),
            ('When will they likely attend the conference?', 'Today', 'Friday', 'Saturday', 'Sunday', 'C', 15, 'L', v_listening_part2_id),
            ('Who is going to visit the woman?', 'Her friends', 'Her husband', 'Her mother-in-law', 'Her patients', 'C', 16, 'L', v_listening_part2_id),
            ('What are they talking about?', 'A newly released product', 'The duration of the warranty', 'A customer they helped', 'A vehicle the man recently fixed', 'C', 17, 'L', v_listening_part2_id),
            ('According to the man, what was the customer most satisfied with?', 'The low cost of the repair work', 'The free service they provided', 'The competitive price of their products', 'The length of the warranty period', 'B', 18, 'L', v_listening_part2_id),
            ('What do the speakers feel makes customers happy?', 'The low price', 'The great service', 'The free gifts', 'The store hours', 'B', 19, 'L', v_listening_part2_id),
            ('What is true about the customer?', 'He is a loyal one.', 'He thought the warranty had expired.', 'He will definitely come back to the store.', 'He will recommend the store to his friend.', 'B', 20, 'L', v_listening_part2_id);

        -- Part 3
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer, question_number, type, part_id)
        VALUES
            ('Why is the woman visiting this office?', 'She wants to be a science major.', 'She wants to learn about politics.', 'She is interested in registering for a course.', 'She is interested in Political Science.', 'C', 21, 'L', v_listening_part3_id),
            ('Why are there few people in the honors program?', 'It is not considered a prestigious program.', 'The requirements are difficult to meet.', 'No one likes the economics requirement.', 'It is an unpopular program.', 'B', 22, 'L', v_listening_part3_id),
            ('What subject is NOT included, if the woman chooses Political Science?', 'Political Science 1', 'Political Science 2', 'Writing seminar', 'Economics', 'D', 23, 'L', v_listening_part3_id),
            ('Which is one of the requirements, if the woman chooses International Relation program?', 'Students have to maintain over a "B" average in all required courses.', 'Students have to study economics and a second history credit.', 'Students need to be realistic in their expectation.', 'A, B, and C are all correct.', 'B', 24, 'L', v_listening_part3_id),
            ('What is NOT a reason for the Political Science Department''s elaborate registration process?', 'To make students think carefully about what courses they will take', 'To have a similar system with other majors', 'To make students have a planned program', 'To ensure students have realistic expectations', 'B', 25, 'L', v_listening_part3_id),
            ('What happened to the debate club meeting?', 'They painted instead of debating.', 'The club was disbanded.', 'The meeting was moved to another room.', 'The meeting was postponed.', 'C', 26, 'L', v_listening_part3_id),
            ('Why couldn''t the man receive the email?', 'He was too busy with his classes.', 'He was in a meeting.', 'His computer has been out of order.', 'His friend forgot to tell him.', 'C', 27, 'L', v_listening_part3_id),
            ('What is going to happen with the debate club''s meeting room?', 'It is going to be demolished.', 'It is going to be sold.', 'It is going to be repainted.', 'It is going to be closed.', 'C', 28, 'L', v_listening_part3_id),
            ('What is true about the debate club''s meeting room?', 'It is too small for the group.', 'It is called "Turner Auditorium".', 'It will soon be enlarged to accommodate everyone.', 'It is the most run-down room in the student building.', 'A', 29, 'L', v_listening_part3_id),
            ('What can be inferred about the man?', 'He does not enjoy the debate club.', 'He is not taking many classes.', 'He is a weak debater.', 'He is not ready for his debate yet.', 'D', 30, 'L', v_listening_part3_id),
            ('What is the professor mainly talking about?', 'The science of space travel', 'Scientific problems in Star Wars', 'The erroneous science in science fiction', 'Why science fiction is bad literature', 'C', 31, 'L', v_listening_part3_id),
            ('According to the lecture, what is wrong with space travel in most science fiction?', 'There are no aliens in outer space.', 'There is no way to go faster than light speed.', 'There are many other stars and galaxies.', 'There is nowhere to go in outer space.', 'B', 32, 'L', v_listening_part3_id),
            ('According to the professor, how long does it take to travel to the closest star to Earth?', 'Three light years', 'One hundred light years', 'Hundreds light years', 'A million light years', 'A', 33, 'L', v_listening_part3_id),
            ('What does the professor NOT say about the movie 2001: A Space Odyssey?', 'It is exceptionally good.', 'It portrays gravity correctly.', 'It does not have faster-than-light travel.', 'It does not depict sound in space.', 'A', 34, 'L', v_listening_part3_id),
            ('What can be inferred about science fiction?', 'Many people do not like watching science fiction.', 'It is costly to make science fiction.', 'Science fiction is not meant to teach us about science.', 'The film Space Odyssey is a famous science fiction.', 'C', 35, 'L', v_listening_part3_id);

        --- READING QUESTIONS ---
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer, explanation, question_number, type, part_id)
        VALUES
            -- Passage 1: Great Horned Owls
            ('What is the topic of this passage?', 'Raising a family of great horned owls', 'Mating rituals of great horned owls', 'Nest building of great horned owls', 'Habits of young great horned owls', 'A',
            'Đoạn văn bao quát toàn bộ quá trình từ khi chim trống gọi chim mái, nghi thức tán tỉnh, xây tổ, đẻ trứng, chăm sóc chim non cho đến khi chúng rời tổ. Câu đầu tiên nêu rõ: "It takes a long time to raise a family of owlets...".',  1, 'R', v_reading_part1_id),
            ('The phrase "a resonant hoot" in the passage is closest in meaning to', 'an instrument', 'a sound', 'a movement', 'an offering of food', 'B',
            ' "Hoot" là tiếng kêu đặc trưng của loài cú, kết hợp với từ "call" ở câu trước đó xác định đây là một âm thanh (a sound).',  2, 'R', v_reading_part1_id),
            ('It can be inferred from the passage that the courtship of great horned owls', 'takes place on the ground', 'is an active process', 'happens in the fall', 'involves the male alone', 'B',
            'Dẫn chứng qua các hành động: "bobs", "bows", "ruffles his feathers", "hops around", "flutters", "flying sorties". Đây là những hoạt động thể chất tích cực (active process).',  3, 'R', v_reading_part1_id),
            ('According to the passage, great horned owls', 'are discriminate nest builders', 'need big nests for their numerous eggs', 'may inhabit a previously used nest', 'build nests on tree limbs', 'C',
            'Văn bản nêu rõ: "They prefer to... occupy the deserted nest of a hawk or crow" (Chúng thích chiếm những chiếc tổ bỏ hoang của diều hâu hoặc quạ).',  4, 'R', v_reading_part1_id),
            ('According to the passage, which of the following is the mother owl''s job?', 'To initiate the courtship ritual', 'To feed the young', 'To sit on the nest', 'To build the nest', 'C',
            'Dẫn chứng: "Then she stoically settles herself on the nest and spreads her feather skirts about her to protect her precious charges..." (Chim mẹ nằm trên tổ để bảo vệ các quả trứng).',  5, 'R', v_reading_part1_id),
            ('The phrase "precious charges" in paragraph 3 refers to', 'the eggs', 'the nest', 'the hawks and crows', 'other nesting owls', 'A',
             'Cụm từ "precious charges" xuất hiện ngay sau câu nhắc đến "two or three round, dull white eggs", ám chỉ những quả trứng mà chim mẹ đang bảo vệ.', 6, 'R', v_reading_part1_id),
            ('According to the passage, young owlets eat everything EXCEPT', 'other small birds', 'insects', 'small mammals', 'nuts and seeds', 'D',
             'Danh sách thức ăn được liệt kê bao gồm: "mice, squirrels, rabbits, crayfish, and beetles... baby crows... waterfowl". Không có thông tin về hạt và quả hạch (nuts and seeds).', 7, 'R', v_reading_part1_id),
            ('The word "they" in the passage refers to', 'the wise old men', 'the adult birds', 'the young birds', 'the prey', 'C',
             'Đại từ "they" nằm ở đầu đoạn 3: "As the young birds feather out, they look like...". "They" thay thế cho danh từ "young birds" ở phía trước.', 8, 'R', v_reading_part1_id),
            ('What can be inferred from the passage about the adult parents of the young great horned owls?', 'They are sorry to see their young leave home.', 'They are lazy and careless about feeding the small owlets.', 'They probably don''t see their young after November.', 'They don''t eat while they are feeding their young.', 'C',
             'Dẫn chứng: "The parent birds... drive the young owls away... by November". Sau khi đuổi chim non đi để thiết lập vùng săn bắn riêng, chúng không còn sống chung nữa.', 9, 'R', v_reading_part1_id),
            ('The phrase "weary of" in the passage is closest in meaning to', 'tire of', 'become sad-about', 'support', 'are attracted to', 'A',
            'Cấu trúc "weary of" đồng nghĩa với "tire of" (mệt mỏi, chán nản với điều gì đó).',  10, 'R', v_reading_part1_id),

            -- Passage 2: Westward Migration
            ('What is the topic of this passage?', 'Important river towns', 'Getting started on the trip west', 'The advantages of traveling by wagon', 'Choosing a point of departure', 'B',
             'Toàn bộ đoạn văn mô tả cách các gia đình ở miền Đông bắt đầu hành trình đi về phía Tây, từ việc chọn phương tiện đến các điểm khởi hành tại Missouri.', 11, 'R', v_reading_part2_id),
            ('All of the following can be inferred from the passage about travel east of the Missouri EXCEPT that it', 'was faster than in the West', 'was easier than in the West', 'took place on good roads', 'was usually by steamboat', 'D',
             'Thông tin trong bài cho biết việc đi bằng tàu hơi nước (steamboat) là một lựa chọn, nhưng việc chất đồ lên xe kéo (wagon) diễn ra thường xuyên hơn ("as happened more often"). Do đó, nói "thường đi bằng tàu hơi nước" là sai.', 12, 'R', v_reading_part2_id),
            ('The phrase "jump-off point" in the passage is closest in meaning to', 'a bridge across a river', 'a point of departure', 'a gathering place', 'a trading post', 'B',
             '"Jump-off point" là địa điểm mà các đoàn di cư dừng việc đi lại dễ dàng ở miền Đông để bắt đầu hành trình gian khổ xuyên lục địa (point of departure).', 13, 'R', v_reading_part2_id),
            ('Which of the cities that served as a jump-off point can be inferred from the passage to be farthest west?', 'Independence', 'St. Joseph', 'Westport', 'Fort Leavenworth', 'B',
             'Theo bài đọc, St. Joseph nằm cách Independence 55 dặm về phía Tây Bắc ("55 miles to the northwest"), khiến nó trở thành điểm xa nhất về phía Tây trong số các lựa chọn.', 14, 'R', v_reading_part2_id),
            ('The word "preeminent" in the passage is closest in meaning to', 'oldest', 'superior', 'most easily reached', 'closest', 'B',
             '"Preeminent" có nghĩa là ưu tú, vượt trội hoặc quan trọng nhất. Independence là điểm khởi hành hàng đầu (superior) từ năm 1827.', 15, 'R', v_reading_part2_id),
            ('The author implies in the passage that the early emigrants', 'knew a lot about travel', 'were well stocked with provisions when they left their homes', 'left from the same place in Missouri', 'preferred wagon travel to other types of travel', 'D',
             'Dẫn chứng: "A family man usually chose the wagon... anyway, most pioneers, with their farm background, were used to wagons" (Những người di cư thường chọn xe kéo vì sự quen thuộc và không gian của nó).', 16, 'R', v_reading_part2_id),
            ('The word "neophyte" in the passage is closest in meaning to', 'eager', 'courageous', 'prosperous', 'inexperienced', 'D',
             '"Neophyte" chỉ những người mới, chưa có kinh nghiệm. Bài viết mô tả họ phải học hỏi từ hướng dẫn viên và hỏi những người cũng "non nớt" (green) như mình.', 17, 'R', v_reading_part2_id),
            ('All of the following were mentioned in the passage as options for modes of transportation from the Missouri River to the West EXCEPT', 'a wagon', 'a riverboat', 'a pack animal', 'a two-wheel cart', 'B',
             'Bài đọc liệt kê "pack animals or two-wheel carts or wagons" là các lựa chọn để vượt đất liền ("overland crossing"). Tàu hơi nước (riverboat) chỉ dùng để đến điểm khởi hành (jump-off point).', 18, 'R', v_reading_part2_id),
            ('The word "striking" in the passage is closest in meaning to', 'hitting', 'orienting', 'departing', 'marking', 'C',
             '"Striking overland" trong ngữ cảnh này nghĩa là bắt đầu rời khỏi thị trấn để đi vào vùng đất trống (departing).', 19, 'R', v_reading_part2_id),
            ('All of the following features of the covered wagon made it unattractive to the emigrants EXCEPT', 'speed at which it could travel', 'its bulk', 'its familiarity and size', 'its cost', 'C',
             'Xe kéo có nhiều nhược điểm (chậm, tốn kém, dễ lật) nhưng sự "quen thuộc và kích thước" (familiarity and size) là lý do khiến họ chọn nó, không phải yếu tố khiến nó trở nên kém thu hút.', 20, 'R', v_reading_part2_id),

            -- Passage 3: The Royal Library of Alexandria
            ('All of the following sentences express important ideas in the passage EXCEPT', 'The library was essentially a collection of scholars and scribes encouraged to expand scientific and philosophical wisdom.', 'In the time of Callimachus, the scrolls were haphazardly stored and grouped by general category.', 'It is estimated that there were over 4000 writings about its destruction, yet very little evidence exists.', 'The library tried to get copies of all known books and would employ several methods of acquiring them.', 'B',
             'Bài viết cho biết ở thời Ptolemy II, các cuộn giấy được lưu trữ lộn xộn (haphazardly), nhưng từ thời Callimachus trở đi, họ đã sử dụng danh mục phân loại theo chủ đề (subject catalog), nên việc nói thời Callimachus vẫn lộn xộn là sai.', 21, 'R', v_reading_part3_id),
            ('The word "factions" in the passage is closest in meaning to', 'sections', 'insubordinates', 'cliques', 'conspiracies', 'C',
             '"Factions" ở đây chỉ các nhóm người, phe phái có cùng lợi ích hoặc quan điểm (cliques).', 22, 'R', v_reading_part3_id),
            ('The word "its" in the passage refers to', 'data', 'education', 'the Royal Library of Alexandria', 'destruction', 'C',
             '"Its" thay thế cho "Alexandria’s library" đã được đề cập ở đầu câu.', 23, 'R', v_reading_part3_id),
            ('The author mentions "its destruction" in the passage in order to', 'introduce the idea that the destruction was caused by natural disaster', 'illustrate that there are so many arguments surrounding its demise and disappearance', 'indicate the difference between its destruction and other libraries destruction', 'highlight the difference between the library and other historic sites', 'B',
             'Tác giả đề cập đến sự hủy diệt để cho thấy có rất nhiều tranh cãi và giả thuyết khác nhau ("debate and controversy", "4000 writings") xung quanh sự kiện này.', 24, 'R', v_reading_part3_id),
            ('Which of the following best expresses the essential information in the highlighted sentence in the passage?', 'Commissioned by Ptolemy I, the Royal Library was a place where people who wanted to learn gathered to study and record their philosophies.', 'The library was a large building where students gathered to research and study.', 'Philosophers often visited the library to further their studies.', 'Many people gathered at the Royal Library in Alexandria in order to socialize with their friends.', 'A',
             ' Câu gốc nhấn mạnh thư viện thực chất là một cộng đồng các học giả và người chép thuê được khuyến khích mở rộng tri thức. Đáp án A phản ánh đầy đủ ý này.', 25, 'R', v_reading_part3_id),
            ('According to paragraph 6, what was true about the early iteration of a subject catalog?', 'All the books were grouped within two general categories.', 'The books were chosen for their innovation, thematic impact, and popular appeal.', 'The librarians organized the collection of books systematically.', 'The library achieved an astonishing collection and many developments.', 'C',
             'Danh mục phân loại theo chủ đề (subject catalog) cho thấy các thủ thư đã bắt đầu tổ chức bộ sưu tập một cách hệ thống (systematically).', 26, 'R', v_reading_part3_id),
            ('The word "overstatement" in the passage is closest in meaning to', 'estimation', 'falsehood', 'exaggeration', 'presumption', 'C',
             '"Overstatement" là sự nói quá, phóng đại (exaggeration).', 27, 'R', v_reading_part3_id),
            ('Which of the following can be inferred about the Royal Library from the passage?', 'Most of the manuscripts from the library are preserved in modern museums.', 'Several writings from the library have been scanned and can be viewed on the Internet.', 'Little of the manuscripts contained in the library are in existence today.', 'The library is currently being reconstructed.', 'C',
             'Bài viết nêu "very little data exists" và "much of the story has been buried with time", suy luận ra rằng hiện nay còn rất ít bản thảo tồn tại.', 28, 'R', v_reading_part3_id),
            ('According to historians, all of the following were true about the Royal Library of Alexandria EXCEPT', 'It probably contained over 600,000 writings.', 'Little is known of its exact location.', 'It was responsible for the first star map.', 'It was the largest and most magnificent library in history.', 'D',
             'Văn bản chỉ nói đây là "một trong những thành phố lớn nhất" và là "bộ sưu tập lớn nhất cùng loại" (vào thời đó), không khẳng định là "thư viện lớn nhất và lộng lẫy nhất trong lịch sử" (xét trên toàn bộ lịch sử nhân loại).', 29, 'R', v_reading_part3_id),
            ('Look at the four squares [ ] that indicate where the following sentence can be added to the passage. It remained an important intellectual center for over 500 years until numerous fires and other problems eroded its significance. Where would the sentence best fit?', '[A]', '[B]', '[C]', '[D]', 'D',
             'Câu cần thêm nói về việc thư viện duy trì là trung tâm trí tuệ trong 500 năm. Vị trí [D] sau khi liệt kê các thành tựu và học giả nổi tiếng là hợp lý nhất để kết thúc phần nói về sự hưng thịnh.', 30, 'R', v_reading_part3_id),

            -- Passage 4: Pacific Islands
            ('The word "populated" in the passage is closest in meaning to', 'inhabited', 'exiled', 'traveled', 'governed', 'A',
             '"Populated" trong ngữ cảnh di cư nghĩa là đến định cư hoặc sinh sống (inhabited).', 31, 'R', v_reading_part4_id),
            ('The word "it" in the passage refers to', 'arrival', 'extinction', 'climate', 'hunting', 'B',
             '"It" thay thế cho danh từ "extinction" (sự tuyệt chủng) ở câu phía trước.', 32, 'R', v_reading_part4_id),
            ('Why does the author mention "The invasion of New Zealand by the Europeans" in the passage?', 'To demonstrate its destructive effect on local ecosystems', 'To explain how many of New Zealand''s species came into being', 'To show the lack of responsibility that early settlers had toward new places', 'To draw a comparison to the way Australia expanded in the Pacific', 'A',
             'Tác giả nhắc đến cuộc xâm nhập của người châu Âu để cho thấy tác động tiêu cực của họ: nhập khẩu hơn 3000 loài ngoại lai và phá hủy các vùng đất ngập nước.', 33, 'R', v_reading_part4_id),
            ('According to paragraph 5, what is unique about the Pacific Islands?', 'They have a long history of traditional management approaches for marine resources.', 'They are home to rare and unique animals.', 'They are made up of 66% plant life.', 'They have all been damaged by European settlers.', 'B',
             'Đoạn 4 nêu rõ: "The plants and animals that inhabit Pacific islands are found nowhere else on earth" (Động thực vật ở đây không tìm thấy ở nơi nào khác).', 34, 'R', v_reading_part4_id),
            ('The word "specimens" in the passage is closest in meaning to', 'genres', 'features', 'examples', 'images', 'C',
             '"Specimens" (mẫu vật) trong ngữ cảnh này chỉ những cá thể hoặc ví dụ cụ thể của loài cây (examples).', 35, 'R', v_reading_part4_id),
            ('According to paragraph 7, how has the Bering Sea aided life forms in the past?', 'By providing creatures with plentiful food', 'By being home to a diverse and varied ecosystem', 'By allowing transit across the great iceshelves in the Americas', 'By keeping creatures cool and comfortable in the ice', 'A',
            'Đoạn văn về biển Bering đề cập đến việc nó có quần thể động vật ổn định giúp "duy trì sự sống con người" (sustain human life) và cung cấp thức ăn.',  36, 'R', v_reading_part4_id),
            ('According to the passage, which of the following is true of walruses?', 'They protect the surrounding ecosystem by preventing over-fishing.', 'Their unique feeding habits enrich the ecosystem with nutrients.', 'They are solitary animals which hunt and eat by themselves.', 'They are usually found living in the deepest regions of the Bering Sea.', 'B',
             'Dẫn chứng: "This type of feeding releases nutrients into the water, providing food for starfish..." (Cách ăn này giải phóng dinh dưỡng vào nước).', 37, 'R', v_reading_part4_id),
            ('Which of the following best expresses the essential information in the highlighted sentence?', 'Although ecological impacts are not known, many species are largely dependent on animals occupying a sub-level.', 'The true biological diversity of all the walruses is revealed only below the species level.', 'Beavers and otters are strongly related to the walrus family because there is a clear cause-effect relationship.', 'There is a great deal that still needs to be learned about biological communities and ecosystems.', 'A',
             'Câu được làm nổi bật nói rằng dù tác động sinh thái chưa rõ hết, nhưng moóc (walrus) có ảnh hưởng khổng lồ đến cộng đồng sinh học mà chúng cư ngụ.', 38, 'R', v_reading_part4_id),
            ('According to paragraph 9, what measures have been taken to protect sea creatures?', 'Protection agencies have begun guarding areas known for high fish population.', 'Destructive fishing methods such as drag-nets have been outlawed.', 'Agreements have been made to ensure that marine resources are used carefully.', 'Restrictions have been placed on amounts permitted to be fished in certain areas.', 'C',
             'Đoạn cuối đề cập đến các "joint venture agreements" (thỏa thuận liên doanh) để phát triển tài nguyên biển hiệu quả hơn (more efficiently), tức là sử dụng cẩn thận.', 39, 'R', v_reading_part4_id),
            ('Look at the four squares [ ] that indicate where the following sentence can be added to the passage. Walruses blow the clams loose with a jet of water, then suck them from their shells. Where would the sentence best fit?', '[A]', '[B]', '[C]', '[D]', 'A',
             'Câu cần thêm mô tả cách con moóc dùng tia nước để làm lỏng vỏ sò. Câu tiếp sau tại vị trí [A] bắt đầu bằng "This type of feeding" (Kiểu ăn này), do đó câu mô tả hành động ăn phải đứng trước đó.', 40, 'R', v_reading_part4_id);
    END
$$;