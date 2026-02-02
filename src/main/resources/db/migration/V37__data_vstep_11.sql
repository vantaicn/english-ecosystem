-- ================================================================================= --
-- SCRIPT TO INSERT VSTEP TEST 08 (Source: TEST 6 Content)
-- Audio path assumption: uploads/audios/vstep_tests/test6/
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
        VALUES ('VSTEP Sample Test 06/07', 'VSTEP')
        RETURNING id INTO v_test_id;

        -- Writing Topics
        INSERT INTO topics (name, type) VALUES ('Letter to Manager about Training Course', 'QUESTION') RETURNING id INTO v_topic_w1_id;
        INSERT INTO topics (name, type) VALUES ('Impacts of playing computer games', 'QUESTION') RETURNING id INTO v_topic_w2_id;

        -- Speaking Topics
        INSERT INTO topics (name, type) VALUES ('Hometown and Job/Work', 'QUESTION') RETURNING id INTO v_topic_s1_id;
        INSERT INTO topics (name, type) VALUES ('Phone for $500', 'QUESTION') RETURNING id INTO v_topic_s2_id;
        INSERT INTO topics (name, type) VALUES ('Describe a means of public transport', 'QUESTION') RETURNING id INTO v_topic_s3_id;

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
Write a letter to your manager asking for a training course, which you would like to attend. In your letter explain:
- What the course is
- Why it is required for your job
- How you will manage work while the course

You should write at least 120 words.',
                'Dear Mr. John,
I am Susan Smith, from Sales Department. I am writing this letter to ask you for a training course and I hope that you can help me.
I want to take part in an English communicative course. It is really necessary for my job. You know, the number of customers from English speaking countries is increasing these days and no one in our department can speak English well enough to be able to work with them. We have to hire a person to help us translate into Vietnamese, which wastes quite a lot of money. Moreover, if we can speak English well, we can develop our business more. We can expand our business into England and America. I am going to learn on Saturday and Sunday, which does not affect our work. However, the fee is quite high while I do not have enough money. Is it possible that you can pay the fee for me? I would be very grateful.
I look forward to hearing from you.
Thank you.',
                v_topic_w1_id, v_writing_section_id),
               ('2',
                'You should spend about 40 minutes on this task.
Write about the following topic:
Nowadays many people have access to computers on a wide basis and a large number of children play computer games. What are the positive and negative impacts of playing computer games and what can be done to minimize the bad effects?
Give reasons for your answer and include any relevant examples from your own experience or knowledge.',
                'We cannot deny that computers have helped us so much, they play an important part in our life. However, the number of children play computer games is increasing. There are both positive and negative impacts of playing computer games.
On the one hand, computer games can help children relax after long working hours. Moreover, children can learn a lot of computer skills that can be useful for their future work. Playing games also help children learn how to solve problems through many kinds of games. These games require not only intelligence but also various skills such as finger and eye movements, an overview analysis and so on.
On the other hand, however, playing computer games too much can extremely harm children''s health, especially their eyes and back as they have to sit at the table for long time and highly concentrate on the screen. Some children even skip their meals just because they do not want to stop the games or they just have something quickly. As a result, many children become overweight and their eyes are shortsighted. Some even have problems with their stomach.
To minimize the negative influences of computer games, parents should take a close look at what games their children are playing. They can allow children what game to play, when or how long they can play the game.
To sum up, computer games have both good and bad things but we can minimize the negative impacts if we wish.',
                v_topic_w2_id, v_writing_section_id);

        --- SPEAKING ---
        INSERT INTO vstep_speaking_parts (part_number, name, description, transcript_sample, topic_id, section_id)
        VALUES ('1', 'Social Interaction',
                'Let''s talk about Hometown.
    - Where are you from?
    - How far is it from your hometown?
    - What do you like about your hometown?

Now, let''s talk about Job/Work.
    - What do you do?
    - Do you earn much money from your job?
    - Do you choose a job because of high salary or other things?',
                'Hometown:
    - I come from Hanoi, which is a vibrant city in the North of Vietnam. It is famous for its rich history and delicious street food.
    - Well, currently I am living and working in Ho Chi Minh City, so my hometown is about 1,700 kilometers away from here. It usually takes me around 2 hours to fly back home.
    - There are many things I love about my hometown, but the best thing is definitely the food. Pho and Bun Cha in Hanoi have a very distinct and delicious taste that I cannot find anywhere else. Also, the autumn weather there is very romantic.

Job/Work:
    - I am currently working as a marketing executive for a local company. I have been doing this job for about 3 years.
    - To be honest, I don''t earn a fortune, but the salary is competitive enough to cover my daily expenses and save a little bit for the future. I am quite satisfied with my current income.
    - While a high salary is important to maintain a good standard of living, it’s not the only factor. I prioritize a professional working environment and opportunities for promotion. I want a job where I can learn new skills and feel happy every day.',
                v_topic_s1_id, v_speaking_section_id),
               ('2', 'Solution Discussion',
                'Situation: If you have $500, what phone would you buy?',
                'If I had $500 to buy a phone, I would act carefully because there are many options in the market. Between buying a second-hand iPhone, a brand new mid-range Samsung, or a cheap budget phone, I would definitely choose to buy a new mid-range Samsung phone (like the Galaxy A series).
There are two main reasons for my choice. Firstly, with $500 (about 12 million VND), I can get a brand-new Samsung with the latest features like a high-quality camera, long battery life, and a sharp screen. Being brand new means it comes with a full warranty, so I don''t have to worry about repair costs if something goes wrong. Secondly, these phones are very durable and suitable for my needs, which are mainly working, checking emails, and taking photos.
I wouldn''t choose a second-hand iPhone because although the brand is premium, old phones carry high risks of battery issues or hardware failures. On the other hand, I wouldn''t buy a very cheap phone either, because they often become slow and laggy after just a few months of use.
In summary, a $500 mid-range Samsung offers the best balance between quality, price, and safety for me.',
                v_topic_s2_id, v_speaking_section_id),
               ('3', 'Topic Development',
                'Describe a means of public transport.
You should say:
- What means of public transport it is
- Where is it popular?
- What do you like and dislike about it?',
                'I am going to talk about the Bus, which is the most common means of public transport in Vietnam and many other countries.
First of all, where is it popular? Buses are popular almost everywhere, especially in big metropolitan areas like Hanoi or Ho Chi Minh City. You can easily see them on every corner of the street. They are the primary mode of transport for students, elderly people, and workers who want to commute economically.
Secondly, let me share what I like about it. The biggest advantage of the bus is the cost. The fare is extremely cheap compared to booking a Grab or driving a private car. It helps me save a significant amount of money every month. Furthermore, using the bus is environmentally friendly. By sharing a vehicle with dozens of other people, we can help reduce the number of private motorbikes on the road, which lowers traffic congestion and exhaust fumes.
However, there are some things I dislike. The most annoying thing is that buses are often overcrowded during peak hours. It can be very suffocating and uncomfortable when you have to stand for a long time. Another drawback is the punctuality. Sometimes, buses arrive late due to heavy traffic, which might make me late for work or school.
In conclusion, despite some inconveniences, I think the bus is still a vital part of the city''s transport system, and I hope the service will be improved in the future.',
                v_topic_s3_id, v_speaking_section_id);

        -- ================================================================================= --
        -- SECTION 4: LISTENING CONTENT (Path: test8)
        -- ================================================================================= --

        -- Listening Part 1: Short Recordings
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Part 1: Short Recordings',
                '1. How will Mary travel to Scotland?
Speaker 1: Are you taking the train to Scotland tomorrow, Mary?
Speaker 2: No. I''m driving there. It''s cheaper.
Speaker 1: Why don''t you go by coach?
Speaker 2: Oh no. It takes 7 hours.

2. Where are the shoes?
Speaker 1: Mom. Have you seen my brown shoes?
Speaker 2: Yes. They''re under the table.
Speaker 1: No. They''re not. I left them on the chair this morning. But they''re not there now.
Speaker 2: There they are, under the window.

3. When will the football match start next week?
Speaker 1: Does the football match start at 12:15 every week?
Speaker 2: No. It was early this week. It usually begins at 2 o''clock.
Speaker 1: So it will be the usual time next week.
Speaker 2: Yes.

4. What is Sarah''s mother doing?
Speaker 1: When can we go out, Mom?
Speaker 2: In about half an hour, Sarah when I finish doing the washing up.

5. What luggage is the man taking on holiday?
Speaker 1: I thought you only took two suitcases on holiday with you.
Speaker 2: Well. I was. But I decided to take my overnight bag as well. I couldn''t get everything into two suitcases and there''s no way I could carry a third.

6. Where will the woman go first after work?
Speaker 1: Are you and Sarah going straight to the restaurant from work tonight?
Speaker 2: Actually I''m leaving work early because I need to do some shopping in the market. and I''m going to meet Sarah after that outside the cinema. She doesn''t know where the restaurant is, you see. You''re playing tennis after work, aren''t you?
Speaker 1: Yes. So see you at the restaurant.

7. What can festival visitors see every day?
The art centre in London is holding a festival of Irish culture from 4th to 12th of April. An exhibition of paintings is open daily and on some weekday evenings. The theatre has special events including plays and films. At the weekend, concert of Irish music will take place in the town hall.

8. What souvenir will the boy''s mother bring?
Speaker 1: What color of T-shirt shall I bring you from New York, Fred?
Speaker 2: I prefer black but actually a baseball cap would be a good idea.
Speaker 1: What about another model car for your collection. I can get you a New York taxi.
Speaker 2: Great. I really like the sports car you bought me last time.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, section_id)
        VALUES ('uploads/audios/vstep_tests/test6/p1.mp3', '1', v_listening_tran1_id, v_listening_section_id)
        RETURNING id INTO v_listening_part1_id;

        -- Listening Part 2: Conversations
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 1: Waterside Shopping Center', 'Presenter: In today''s programme, David Green has come along to tell us all about Waterside Shopping Center near Northport. Good morning, David.
David: Good morning. Well, I visited Waterside last week and I think it has something for everyone and I would recommend it for a day out. It''s taken three years to build and finally opened three weeks ago, two months later than planned. Firstly, getting there; there are organized coach trips from most towns in the area but they leave early and come home very late, so I drove. There are 12,000 free parking spaces, so parking is no problem. You can also get there by train, but the station is 15 minutes from Waterside by bus, and the buses are really crowded so you sometimes have a long wait.
Presenter: And what about opening times?
David: Well, one thing to remember is that the shops don''t open till 10.00 in the morning except on Saturday when they open at 9.00. So don''t get there too early on a weekday. They close at 8 o''clock every day except Friday when they''re open until 9 pm.
Presenter: Can you tell us some more about the facilities at the shopping center?
David: Yes, it''s arranged on three levels. You''ll find all your favourites here. In fact if you want to buy a pair of shoes there are 15 different shops to choose from on level one and two. When you run out of money there are seven different banks, but collect your money before you get to the third level as there aren''t any banks up there. On that level, however, there are several restaurants as well as cinema with seven screens. And don''t get lost like I did, go to the information desk on the first level and get a map.
Presenter: What else can you do at Waterside?
David: Before you go back to your car or the bus - and in fact it might be better to do this before you go shopping and have too much to carry - go and see the lake. Take a walk or have a go at fishing, sailing or wind surfing if you have time. Or you can rest your tired feet and watch the birds and ducks, but you are asked not to feed them.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 2: Paradise Wildlife Park', 'Interviewer: OK, now I understand that the Park is involved in one or two projects at the moment.
Wildlife park representative: That''s right. Since 1994, we''ve been working with various partners to raise money and help co-ordinate something called Project Life Lion. This project involves sending teams to villages which border the Serengeti National Park in East Africa to vaccinate domestic dogs against canine distemper virus (CDV) and rabies. In 1994 over one third of the Serengeti lions died as a result of CDV, which had passed from domestic dogs to the wild animal population. In addition to that, we are currently taking part in the Atlantic Rainforest Project and supporting the Community Conservation Project.
Interviewer: So you''re obviously concerned about environmental issues.
Wildlife park representative: Yes, the Park continuously monitors its environmental impact. To do that, we have our own independently-written Environmental Management System, which is now being used as a model by other organizations across the UK so that they can establish their own.
Interviewer: Now, apart from the day-to-day business of visitors to the Park, you also put on events, don''t you?
Wildlife park representative: Yes, the Park is a venue for all manner of corporate events, such as product launches, team-building, special events, barbecues - the list is endless. And we play host to many charity and fund-raising events each year. For them, we are happy to help with discounted tickets and competition prizes.
Interviewer: Now, tell me about the Center for Television and Radio Training. I gather you''re connected with that.
Wildlife park representative: Yes, it''s our sister''s company. If you''ve always dreamed of being a radio presenter, we offer you the opportunity to take the first steps.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 3: Holiday Home Heater', 'Man: Hello?
Woman: Hi. It''s Laura Carlton here. We''ve just arrived at the holiday flat, but I can''t get the hot water and heating to work.
Man: Oh right! That''s easy. Don''t worry. In the upstairs cupboard, you''ll find the water heater. You''ll see three main controls on the left at the bottom of the heater. The first one the round one on the far left - is the most important one for the heating and hot water. It''s the main control switch. Make sure it''s in the ''on'' position. The switch itself doesn''t light up, but the little square below will be black if the switch is ''off''. That''s probably what''s happened - it''s got switched off by mistake. The middle one of these three controls - you''ll see it''s slightly larger than the first one - controls the radiators. If you feel cold while you''re there and need the radiators on, this needs to be turned to maximum. The last of the three controls the one on the right is usually on about a number four setting which for the water in the taps is usually quite hot enough.
Below the heating controls in the middle is a small round plastic button. If there isn''t enough water in the pipes, sometimes the heater goes out. If this happens you''ll need to press this button to reset the heater. Hold it in for about five seconds and the heater should come on again. Then there''s a little square indicator under the third knob that''s a kind of alarm light. It''ll flash if you need to reset the heater.
Woman: It sounds complicated.
Man: I''m sure you won''t have any problem with it. There should be some more instructions on the side of the heater. Call me back if you can''t make it work.
Woman: Okay.')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test6/p2.mp3', '2', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part2_id;

        -- Listening Part 3: Talks
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 1: Jubilee Arts Centre Trip', 'Right, everyone- about the trip to the Jubilee Arts Centre next Wednesday. As you know, we have tickets for the Centre''s two theatres and the concert hall. Those of you with concert tickets will hear piano music by Chopin and Schumann. Those with tickets for the main theatre will see Shakespeare''s Twelfth Night, while people going to the smaller theatre will see The Wild Duck by Ibsen. Although all the theatre and concert tickets have gone, if anyone else would like to join us on the trip I can get tickets for the Arts Centre cinema to see the Australian comedy film, Spider and Rose.
The shows begin at half past seven, but we''ll leave early so you can spend time looking around the Arts Centre. The couch will leave here at 3:30 and arrive at the Arts Centre at about a quarter to five. Let me tell you what you can do there.
The Centre has a lot of art lovers. In the Art Gallery there''s an exhibition of the history of Russian ballet. It has dresses and shoes worn by famous dancers and photos of past performances. With your student card, you can get in very cheaply. There are also some interesting free exhibitions. On the ground floor you can see prize winning paintings from children''s competition, and gold jewellery made by Scottish artists. On the first floor there''s an exhibition of South American photographs, and there''s no charge for that either.
I know some of you hope to do some shopping. The Centre has a bookshop on the first floor and there''s a souvenir shop by the ticket office. If you''re more interested in clothes and shoes there''s a large shopping centre five minutes'' walk from the Arts Centre.
You''ll probably want to eat before the show. The Balcony Restaurant has a menu with a wide range of meals and waiter service, but it is rather expensive. Or there''s the Fountain Restaurant whose special three- course dinner is good value for money. There''s also Charlie''s coffee bar which serves coffee, sandwiches and cakes. You can get fruit juices and ice cream from the cinema kiosk.
After the shows the coach will pick us up at the Bridge Street exit. Everyone should be there by twenty past ten. The two plays will finish at around 10.10 or 10.15. I''m afraid concert-goers will have to wait, as the concert finishes earlier, at ten to ten.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 2: Walking Bags', 'Announcer:
And now for a few tips of you who are going to go walking this summer. Let''s look first of all at the type of bag that you should take with you. Rod Smith works in a shop that sells camping equipment and he feels he has a bag for every type of walking holiday. Rod, does it really make a difference what type of bag you use?
Rod: Yes, Jill, it certainly does. Bags come in every shape, colour and size now so it makes sense to pick one that is right for your needs. A backpack, for example, could quite rapidly ruin an otherwise good walking holiday if it doesn''t fit your back. In fact the fit is critical but the choice is so large now that it''s difficult to know how to make the right one. So- here are a few things to look for.
First of all size. A bag that holds thirty- five litres and has three outside pockets should be plenty big enough for a day- trip. For a four to five-day walking tour I would recommend a bag that holds seventy litres for a man and fifty to sixty litres for a woman. That''s along with a tent and a sleeping bag. An upright bag- that''s one that closes at the top- is better if you intend to climb a lot of hills.
What about the contents? Well, in order to really avoid the inconvenience of broken containers or crushed clothes, I suggest you go for a bag with a solid bottom. The best ones- but these are probably the most expensive- have a leather base that is particularly resistant to wear and tear. A bag that has two compartments inside will allow you to find things more easily and separate out items such as creams that could leak in hot weather. Extra pockets on the outside of the bag are also useful if you want to carry any tools for climbing that are sharp or get dirty when you use them.
When you have to think about carrying your bag. If it''s a backpack, a wide cushioned belt will ease the strain on your back and hops and leave you with more energy for your walking activities. Shoulder straps also help lighten the load and these should be easy to adjust. There are many different types of strap on the market that can be adjusted in various different ways. Try several and compare them. It''s also a good idea to make sure there''s a horizontal bar that goes across your shoulders and stops the straps from falling off.
Well, if you choose your bag carefully and think about some of the things I''ve mentioned, you shouldn''t waste your money. Finally, make sure there are plenty of air holes in the padded part of your bag that touches your body. These are essential to allow sweat to escape and to make your walking or climbing holiday a comfortable one.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 3: PS Camping', 'Thank you all for coming to my talk this evening. It''s nice to see so many people in the audience. For those of you who don''t know very much about PS Camping let me start by giving some background information about the company.
The company started twenty- five years ago. It actually opened as a retail chain selling camping equipment, and then twenty years ago, it bought a small number of campsites in the UK, and began offering camping holidays. The company grew rapidly and has been providing holidays in continental Europe for the last fifteen years.
If you book a camping holiday with us, you''ll have a choice of over hundred sites. In Italy we now have some 64 sites that we either own, or have exclusive use of. France is where we have a number of sites in Northern Spain, particularly in the mountainous region of Picos de Europa. We''ve upgraded all these Spanish sites, and improved them considerably from their original three- star rating.
We believe holidays after superb facilities for the whole family. Parents who want their children to be fully occupied for all or part of the day can take advantage of our children''s activities. These are organized by our well- qualified and enthusiastic staff. Each day kicks off with a sports match, perhaps football, or volleyball, followed by an hour of drama for everyone. This may include singing or dancing, mime or other activities. In the afternoon, there''s a different art activity for each day of the week including a poster competition or modal making. What''s more, our sites are truly child-friendly, and, with this in mind, we operate a no- noise rule in the evenings. Children''s evening activities usually finished at 9:30, or occasionally 10, and from 10:30 holiday- makers are expected to be quiet in the areas where there are tents.
We want nothing to go wrong on a PS Camping holiday, but if it does, we also want all customers to be insured. If you haven''t organized an annual insurance policy of your own you''ll need to take out the low-cost cover we offer and we require that you arrange this when you make your holiday reservation.
There are many advantages to choosing PS Camping, and to recommending it to others. As a regular customer, you''ll be kept informed of special offers, and your friends can benefit from ten percent off their holidays, or book a luxury tent for the price of a standard one. In return, we''ll send you a thank- you present, which you can choose from a list of high-quality items.')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test6/p3.mp3', '3', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part3_id;

        -- ================================================================================= --
        -- SECTION 5: READING PASSAGES
        -- ================================================================================= --

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('1', 'TV Review',
                'Lucy Chang tells you what''s new (and not so new!) on your screens this summer.
I always look forward to this time of year, and I''m always disappointed! It''s the time of year when the TV channels tell us their plans for the summer and every year I tell myself that it might be different. It never is. Take SuperTV, for example. This channel, on our screens for five years now, broadcasts a depressing mix of game shows and music videos. So what do we find in the new schedule? I''m The One, a game show with holidays as prizes, and VJ-TV, yet another music video programme with brainless presenters. They''re also planning to repeat the dreadful chat show Star Quality, which is about as entertaining as watching grass grow. Why can''t they come up with new ideas? Channel 9 does a little better. Now that Train Driver has finished, they''ve decided to replace it with Staff Room, a reality show that follows teachers around all day. It should be the hit of the summer, giving us an idea of what really goes on when the lesson is over. Who doesn''t want to see and hear what teachers say about their students at the end of the school day? Great stuff! Together with Life in Aylesford Street, the soap opera that everyone''s talking about, it looks like Channel 9 could be the channel to watch this summer.
Over on BTV1, Max Read is back with Joke-a-Cola, the comedy show. The first series was slightly amusing, the second hilarious. Let''s wait and see what the third series is like. Comedy is difficult to get right, but it ought to be great. I wish I could say the same about the sitcom, Oh! Those Kids! It''s enough to look at the expressions on the faces of the cast! It''s obvious they know it''s rubbish and the script is just so badly written! Oh! Those writers!
The programme makers must think we''ll watch anything. That''s just not true. People might have hundreds of channels on their TV or might live near a cinema with a dozen screens. There is so much choice of entertainment these days - TV, the cinema, the theatre, even the internet that they have to work hard to keep their audience. What they should be doing is making new, exciting programmes. Where are the programmes that make people think they must stay in to watch them?
We have to ask ourselves what entertainment is. We have to think about what people do with their leisure time. Television has been popular for about 50-60 years but it might not be popular forever. More people are going to the cinema and theatre than ever before. More people are surfing the internet or playing computer games than ever before. If Oh! Those Kids! is all that the TV can offer, why should we watch it? With one or two exceptions, this summer''s programmes will make more people turn off than turn on.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part1_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('2', 'Aaron Green',
                'The reluctant hero
The most endearing thing about Aaron Green and there are many is his refusal to accept how famous he''s about to become. ''I can walk down the street and not be hassled, which is really nice. I kind of hope that continues and I''m sure it will,'' he says earnestly. He seems genuinely to believe that the job won''t change his life. ''There''s nothing fascinating about my life, and there''s absolutely no reason why that should start happening.'' You can only wish him well.
How lovely if this turned out to be true, but the chances are it won''t, and he must know this. Aaron has been cast as the hero in the latest fantasy blockbuster that will hit our screens next year. The first photo of him in his costume was released last week to Internet frenzy.
After an award nomination for his last film, Aaron is having the biggest year of his life, but it hasn''t gone to his head. ''It''s nice if your work is praised, but it''s all very new to me, this,'' he says. ''I really like working in this profession and exploring its possibilities. Who knows what the future holds? Wecould dream about what might happen next, but there''s not much point. I''m just enjoying my job and want to do well in it in the future, but that''s kind of it, really. No big hassles.''
Of all the characters in his last film, which is based on a true story about a group of university students who start an influential blog, Aaron''s character is the one who emerges as most likeable. But he insists that the plot is not as straightforward as it might appear. ''What''s wonderful about this film is that everyone feels they are the good guy. I don''t think anyone in the cast felt they were playing the villain. It was just a group of human beings that had different opinions.''
It''s a typically thoughtful answer from the 27-year-old, who seems to be a bit of a worrier and prefers to avoid watching himself on screen. Doubtless he doesn''t care for interviews either, but he is so open and engaging that you wouldn''t know it. He felt ''a heightened sense of responsibility'' playing a real-life person in his last film, but had no contact with the person concerned. These people are living and breathing somewhere of course that has a great effect on the care with which you approach your work. I kept wondering if he''d come and see the film, if he''d recognize himself in my performance or be angered by it.''
His performance has a vulnerability about it that is almost painful to watch. Does he seek out those parts or do directors see that quality in him? ''I don''t know, I think it''s probably a bit of both. I certainly have that unwillingness to lose naivety; to lose that childlike way of looking at the world. I find it a very real and profound theme in my life and, talking to other people my age, I think it''s universal.''',
                v_reading_section_id)
        RETURNING id INTO v_reading_part2_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('3', 'Advertising',
                'ADVERTISING - ART OR POLLUTION?
How many adverts do you think you''ll see today? 10? 30? According to the market research firm Yankelovich, some of us see as many as 2,000-5,000 adverts a day! There are adverts all around us. Most of the time we''re not even consciously aware of them. But think about your town or city. How many billboards, shop signs and posters does it have?
Tokyo, in Japan, takes urban advertising to the extreme. Although the city temples may still lay claim to being more impressive, the explosion of sound and colour in the commercial centre can take your breath away. Whether you find the overall effect stunning or nightmarish is a question of personal taste. However, it would be hard not to admire the advertisers'' ingenuity. Recent innovations include interactive games projected onto walls for people to play. ''Smellvertising'' is also catching on - that''s the idea of using pleasant smells like chocolate to attract consumers'' attention!
Innovations in Tokyo are of huge significance in the world of advertising because where Tokyo leads, other cities soon follow. Big cities from New York to London already have outdoor television screens. Although Tokyo is far from being universally admired, many urban authorities find its approach to advertising exciting and dynamic. So what''s the problem?
If every city copied Tokyo, it would be absolutely terrible!'' exclaims Roberta Calvino of the advertising watchdog group, Ad Alert. ''At the moment, Tokyo''s futuristic style sets it apart. It invites our attention because there''s simply nothing like it. But we don''t need 100 poor imitations. In many cities, advertising is as bad as litter or vandalism it spoils our environment. Go beyond the city outskirts and you''ll find that advertising is taking over the countryside, too. The world''s biggest advert was actually in a field in Austria, below the flight path to Vienna airport. It was the size of 50 football pitches!''
According to Roberta, advertising can also influence the way we think and feel. ''Advertisers want to convince us that their products will make us happy or successful. Unfortunately, that''s all an illusion - you can''t simply "buy" a celebrity lifestyle at the shops! Nevertheless, advertisers work hard to get us to swallow this message. For instance, fashion brands prefer to advertise using images of glamorously made-up supermodels because they want "ordinary" girls to feel inadequate in comparison as the more dissatisfied we feel with our lives, the more we''ll spend to cheer ourselves up! Although outdoor advertising may seem to make less of an immediate impression than TV commercials, its message can have greater force.
In 2007, one Brazilian city made a radical protest. Gilberto Kassab, the mayor of São Paulo, ordered the removal of more than 15,000 adverts! In justification, he condemned urban advertising in very strong terms as ''visual pollution''. Unsurprisingly, this made many local businesses unhappy. One marketing executive argued that adverts ''are more like works of art, hiding grey office blocks and industrial estates,'' However, a more typical response can be summed up in this statement from Isuara dos Santos, 19. ''If we''d known what a difference it would make, we''d have got rid of the adverts years ago. Now we can see the real São Paulo, and it''s wonderful!''',
                v_reading_section_id)
        RETURNING id INTO v_reading_part3_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('4', 'Aborigines in Australia',
                'Until fairly recently explaining the presence of human beings in Australia was not such a problem. At the beginning of the twentieth century, it was thought that Aborigines had been on the continent for no more than 400 years. As recently as the 1960s, the time-frame was estimated to be perhaps 8,000 years. Then in 1969 a geologist from the Australian National University in Canberra was poking around on the shores of a long-dried lake bed called Mungo in a dry and lonely corner of New South Wales when something caught his eye. It was the skeleton of a woman sticking out slightly from a sandbank. The bones were collected and sent off for carbon dating. When the report came back, it showed that the woman had died 23,000 years ago. Since then, other finds have pushed the date back further. Today the evidence points to an arrival date of at least 45,000 years ago but probably more like 60,000. (A)
The first occupants of Australia could not have walked there because at no point in human times has Australia not been an island. They could not have arisen independently because Australia has no apelike creatures from which humans could have descended. The first arrivals could only have come by sea, presumably from Timor or the Indonesian archipelago, and here is where the problems arise. (B)
In order to put Homo sapiens in Australia you must accept that at a point in time so remote that it precedes the known rise of behaviourally modern humans, there lived in southern Asia a people so advanced that they were fishing inshore waters from boats of some sort. Never mind that the archaeological record shows no one else on earth doing this for another 30,000 years.
Next we have to explain what led them to cross at least sixty miles of open sea to reach a land they could hardly have known was there. The scenario that is usually described is of a simple fishing craft - probably little more than a floating platform - accidentally earned out to sea probably in one of the sudden storms that are characteristic of this area. This craft then drifted helplessly for some days before washing up on a beach in northern Australia. So far, so good. (C)
The question that naturally arises - but is seldom asked - is how you get a new population out of this. If it''s a lone fisherman who is carried off to Australia, then clearly he must find his way back to his homeland to report his discovery and persuade enough people to come with him to start a colony. This suggests, of course, the possession of considerable sailing skills.
By any measure this is a staggeringly momentous achievement. And how much notice is paid to it? Well, ask yourself when was the last time you read anything about it. When was the last time in any context concerning human movements and the rise of civilizations that you saw even a passing mention of the role of Aborigines? They are the planet''s invisible people. A big part of the problem is that for most of us it is nearly imposible to grasp what an extraordinary span of time we are considering here. Assume for the sake of argument that the Aborigines arrived 60.000 years ago (that is the figure used by Roger Lewin of Harvard in Principles of Evolution, a standard text). On that scale, the total period of European occupation of Australia represents about 0.3 per cent of the total. (D)',
                v_reading_section_id)
        RETURNING id INTO v_reading_part4_id;

        -- ================================================================================= --
        -- SECTION 6: INSERT MULTIPLE CHOICE QUESTIONS (LISTENING & READING)
        -- ================================================================================= --

        --- LISTENING QUESTIONS (1-35) ---
        INSERT INTO multiple_choice_questions (question, explanation, option_a, option_b, option_c, option_d, correct_answer, question_number, type, part_id)
        VALUES
            -- Part 1
            ('How will Mary travel to Scotland?', '1. How will Mary travel to Scotland?
Speaker 1: Are you taking the train to Scotland tomorrow, Mary?
Speaker 2: No. I''m driving there. It''s cheaper.
Speaker 1: Why don''t you go by coach?
Speaker 2: Oh no. It takes 7 hours.', 'bus', 'car', 'train', 'plane', 'B', 1, 'L', v_listening_part1_id),
            ('Where are the shoes?', '2. Where are the shoes?
Speaker 1: Mom. Have you seen my brown shoes?
Speaker 2: Yes. They''re under the table.
Speaker 1: No. They''re not. I left them on the chair this morning. But they''re not there now.
Speaker 2: There they are, under the window.', 'under the window', 'under the table', 'on the chair', 'by the door', 'A', 2, 'L', v_listening_part1_id),
            ('When will the football match start next week?', '3. When will the football match start next week?
Speaker 1: Does the football match start at 12:15 every week?
Speaker 2: No. It was early this week. It usually begins at 2 o''clock.
Speaker 1: So it will be the usual time next week.
Speaker 2: Yes.', '11.45 a.m', '12.15 p.m', '02.00 p.m', '04.25 p.m', 'C', 3, 'L', v_listening_part1_id),
            ('What is Sarah''s mother doing?', '4. What is Sarah''s mother doing?
Speaker 1: When can we go out, Mom?
Speaker 2: In about half an hour, Sarah when I finish doing the washing up.', 'going out', 'cooking', 'washing-up', 'cleaning the house', 'C', 4, 'L', v_listening_part1_id),
            ('What luggage is the man taking on holiday?', '5. What luggage is the man taking on holiday?
Speaker 1: I thought you only took two suitcases on holiday with you.
Speaker 2: Well. I was. But I decided to take my overnight bag as well. I couldn''t get everything into two suitcases and there''s no way I could carry a third.', 'two suitcases and a bag', 'two bags and a suitcase', 'two suitcases', 'one suitcase and a bag', 'A', 5, 'L', v_listening_part1_id),
            ('Where will the woman go first after work?', '6. Where will the woman go first after work?
Speaker 1: Are you and Sarah going straight to the restaurant from work tonight?
Speaker 2: Actually I''m leaving work early because I need to do some shopping in the market. and I''m going to meet Sarah after that outside the cinema. She doesn''t know where the restaurant is, you see. You''re playing tennis after work, aren''t you?
Speaker 1: Yes. So see you at the restaurant.', 'the restaurant', 'the market', 'the cinema', 'tennis court', 'B', 6, 'L', v_listening_part1_id),
            ('What can festival visitors see everyday?', '7. What can festival visitors see every day?
The art centre in London is holding a festival of Irish culture from 4th to 12th of April. An exhibition of paintings is open daily and on some weekday evenings. The theatre has special events including plays and films. At the weekend, concert of Irish music will take place in the town hall.', 'plays', 'paintings', 'films', 'concerts', 'B', 7, 'L', v_listening_part1_id),
            ('What souvernir will the boy''s mother bring?', '8. What souvenir will the boy''s mother bring?
Speaker 1: What color of T-shirt shall I bring you from New York, Fred?
Speaker 2: I prefer black but actually a baseball cap would be a good idea.
Speaker 1: What about another model car for your collection. I can get you a New York taxi.
Speaker 2: Great. I really like the sports car you bought me last time.', 'a T-shirt', 'baseball cap', 'a taxi', 'sports car', 'C', 8, 'L', v_listening_part1_id),

            -- Part 2
            ('When was the center first opened?', NULL, 'three years ago', 'three weeks ago', 'two months ago', 'two weeks ago', 'B', 9, 'L', v_listening_part2_id),
            ('How can you get to the center?', NULL, 'by car and taxi', 'by train and taxi', 'by car, taxi and train', 'by car, train and coach', 'D', 10, 'L', v_listening_part2_id),
            ('What time do the shops close on Saturday?', NULL, '9:00 am', '10:00 am', '8:00 pm', '9:00 pm', 'C', 11, 'L', v_listening_part2_id),
            ('What should people do before shopping in the center?', NULL, 'collect money from the bank', 'Watch a movie', 'Rest by the lake', 'Buy a map', 'C', 12, 'L', v_listening_part2_id),
            ('Why did Serengeti lions die?', NULL, 'attacked by domestic dogs', 'infected with a disease from domestic dogs', 'killed by other wild animals', 'sent to villages', 'B', 13, 'L', v_listening_part2_id),
            ('What events are NOT organized in the park?', NULL, 'product introduction', 'charity events', 'family camping', 'barbecue', 'C', 14, 'L', v_listening_part2_id),
            ('You can try this when coming to the park', NULL, 'introducing programs on the radio', 'deliver discounted tickets', 'organize competition', 'host an event', 'A', 15, 'L', v_listening_part2_id),
            ('Which one is not a programme of the park?', NULL, 'Project Life Lion', 'Atlantic Rainforest Project', 'Discounted Tickets', 'None of the above', 'C', 16, 'L', v_listening_part2_id),
            ('How many main controls are there on the heater?', NULL, 'two', 'three', 'four', 'none', 'B', 17, 'L', v_listening_part2_id),
            ('What is the reason for the problem of the heater?', NULL, 'the switch doesn''t light up', 'the little square is black', 'the switch is off', 'the switch is on', 'C', 18, 'L', v_listening_part2_id),
            ('When does the woman have to restart the heater?', NULL, 'When there isn''t enough water', 'when the water is too hot', 'when the heater is switched off.', 'When there is no light', 'A', 19, 'L', v_listening_part2_id),
            ('How does the woman feel after listening to the instruction?', NULL, 'confused', 'motivated', 'interested', 'encouraged', 'A', 20, 'L', v_listening_part2_id),

            -- Part 3
            ('There are still tickets for', NULL, 'The piano concert.', 'The movie.', 'Twelfth Night', 'Spider and Rose', 'D', 21, 'L', v_listening_part3_id),
            ('The coach will leave at 3.30 because', NULL, 'It''s the earliest.', 'They don''t want to miss the shows.', 'They want free time at the Arts Centre.', 'It''s long journey to the Arts Centre.', 'C', 22, 'L', v_listening_part3_id),
            ('You have to pay to see', NULL, 'The Russian ballet exhibition.', 'The shoes store.', 'The Scottish jewellery.', 'The South American photographs.', 'A', 23, 'L', v_listening_part3_id),
            ('You can buy clothes', NULL, 'On the first floor.', 'On the second floor.', 'In the souvenir shop.', 'Close to the Arts Centre.', 'D', 24, 'L', v_listening_part3_id),
            ('If you want a snack and a hot drink, try', NULL, 'The nearby café.', 'The fountain.', 'Charlie''s.', 'The cinema kiosk.', 'C', 25, 'L', v_listening_part3_id),
            ('Rod''s shop sells bags and', NULL, 'Camping equipment.', 'Hiking clothes.', 'Walking holiday stuffs.', 'No information', 'A', 26, 'L', v_listening_part3_id),
            ('A 35-litre bag is good for', NULL, 'a day trip', 'four day trip', 'five day trip', 'six day trip.', 'A', 27, 'L', v_listening_part3_id),
            ('The bag that allows you to separate your belongings', NULL, 'One with a solid bottom.', 'One has a leather base.', 'One has two compartments inside.', 'One has pockets bags outside.', 'C', 28, 'L', v_listening_part3_id),
            ('It''s important that shoulder straps are', NULL, 'Light.', 'Flexible.', 'Fashionable.', 'Strong.', 'B', 29, 'L', v_listening_part3_id),
            ('Another essential part of the bags includes', NULL, 'Straps.', 'Air holes.', 'Sweat absorption', 'Cooler tool.', 'B', 30, 'L', v_listening_part3_id),
            ('PS Camping has been organising holidays for', NULL, '15 years.', '20 years.', '25 years.', '30 years.', 'A', 31, 'L', v_listening_part3_id),
            ('The company has most camping sites in', NULL, 'France.', 'Italy.', 'Europe', 'Switzerland.', 'B', 32, 'L', v_listening_part3_id),
            ('Which organized activity can children do every day of the week?', NULL, 'Singing and dancing.', 'Football.', 'Drama.', 'Model making.', 'D', 33, 'L', v_listening_part3_id),
            ('Some areas of the sites have a "no-noise" rule after', NULL, '9.30 pm', '10.00 pm', '10.30 pm', '11.30 pm', 'C', 34, 'L', v_listening_part3_id),
            ('Customers who recommend PS Camping to friends will receive', NULL, 'a free gift', 'an upgrade to a luxury tent', 'a discount', 'an insurance', 'A', 35, 'L', v_listening_part3_id);

        --- READING QUESTIONS (1-40) ---
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer, explanation, question_number, type, part_id)
        VALUES
            -- Passage 1
            ('At this time of year', 'the TV channels change all their programmes.', 'the writer disappoints the TV channels with her reviews.', 'the writer hopes for something that never happens.', 'the writer''s favourite programmes often disappear.', 'C', 'Tác giả nói "I tell myself that it might be different. It never is" (Tôi tự nhủ mọi thứ có thể sẽ khác. Nhưng không bao giờ như vậy), thể hiện sự hy vọng vào điều không xảy ra.', 1, 'R', v_reading_part1_id),
            ('How does the writer describe the current programmes on SuperTV?', 'exciting', 'informative', 'strange', 'disappointing', 'D', 'Các chương trình được mô tả bằng từ ngữ tiêu cực: "depressing" (chán nản), "brainless" (vô tri), "dreadful" (khủng khiếp).', 2, 'R', v_reading_part1_id),
            ('What does ''They'' in line 7 refer to?', 'SuperTV', 'the TV channels', 'the presenters of VJ-TV', 'TV viewers', 'A', '"They" thay thế cho chủ ngữ "SuperTV" được nhắc đến ngay trước đó trong câu "Take SuperTV, for example...".', 3, 'R', v_reading_part1_id),
            ('The writer says that Staff Room will probably', 'be successful.', 'shock students.', 'be worse than Train Driver.', 'be on instead of Life in Aylesford Street.', 'A', 'Tác giả dự đoán chương trình "should be the hit of the summer" (sẽ là cú hích của mùa hè), tức là sẽ thành công (be successful).', 4, 'R', v_reading_part1_id),
            ('Characters of the show Staff Room are', 'students', 'teachers', 'travelers', 'Channel 9''s audience', 'B', 'Chương trình Staff Room "follows teachers around all day" (theo chân giáo viên cả ngày), nên nhân vật là Teachers.', 5, 'R', v_reading_part1_id),
            ('The word "hilarious" in line 15 can be best replaced by', 'amusing', 'informative', 'strange', 'up-to-date', 'A', '"Hilarious" (vui nhộn/hài hước) có nghĩa gần nhất với "Amusing" (gây cười) trong ngữ cảnh này.', 6, 'R', v_reading_part1_id),
            ('The writer thinks that Joke-a-Cola is now', 'more difficult to understand.', 'more popular with viewers.', 'funnier than before.', 'more like a sitcom.', 'C', 'Phần 1 "slightly amusing" (hơi vui), phần 2 "hilarious" (cực vui). Tức là phần mới vui hơn trước (funnier than before).', 7, 'R', v_reading_part1_id),
            ('Because of the various choice of entertainment', 'people watch more television.', 'people move to areas with more facilities.', 'programme makers have to tell lies.', 'programmes have to be more exciting.', 'D', 'Vì có quá nhiều lựa chọn giải trí (so much choice), nhà sản xuất phải làm ra các chương trình thú vị hơn (exciting programmes).', 8, 'R', v_reading_part1_id),
            ('The writer thinks that television', 'will never be as popular as the theatre is.', 'should show more programmes about hobbies.', 'could lose its popularity in the future.', 'ought to provide more than just entertainment.', 'C', 'Tác giả cảnh báo "might not be popular forever" (có thể không phổ biến mãi mãi) vì mọi người chuyển sang xem rạp hoặc internet.', 9, 'R', v_reading_part1_id),
            ('Which of the following channels would the author most probably recommend viewers to watch?', 'SuperTV', 'Channel 9', 'BTV1', 'All of them', 'B', 'Tác giả chê SuperTV, nghi ngờ BTV1, nhưng khen Channel 9 là "could be the channel to watch" (kênh đáng xem).', 10, 'R', v_reading_part1_id),

            -- Passage 2
            ('According to the text, what does Aaron think about his job?', 'It helps him become famous.', 'It can''t make his life change.', 'It''s a boring job.', 'It brings him many opportunities.', 'B', 'Aaron tin rằng công việc "won''t change his life" (sẽ không làm thay đổi cuộc sống của anh ấy).', 11, 'R', v_reading_part2_id),
            ('The word "fascinating" in line 4 can be best replaced by', 'modern', 'ordinary', 'frightening', 'interesting', 'D', '"Fascinating" (hấp dẫn/lôi cuốn) đồng nghĩa với "Interesting" (thú vị).', 12, 'R', v_reading_part2_id),
            ('In the first paragraph, the writer suggests that he thinks Aaron', 'has a sensible attitude towards fame.', 'seems confident that he can deal with fame.', 'seems unaware that he''s about to become famous.', 'has unrealistic ideas about what it''s like to be famous.', 'D', 'Tác giả nhận xét "How lovely if this turned out to be true, but the chances are it won''t" (Sẽ thật đẹp nếu là thật, nhưng khả năng cao là không), ám chỉ Aaron có suy nghĩ thiếu thực tế.', 13, 'R', v_reading_part2_id),
            ('According to the text, when will Aaron''s latest film probably be released?', 'at the end of this year', 'next year', 'in the next 2 years', 'in the next 5 years', 'B', 'Bài đọc nêu phim sẽ "hit our screens next year" (ra mắt vào năm sau).', 14, 'R', v_reading_part2_id),
            ('The phrase ''hasn''t gone to his head'' (line 9) suggests that Aaron', 'doesn''t think much about his achievements.', 'is used to receiving so much praise.', 'is doubtful whether he will win an award.', 'would like to receive great attention.', 'A', 'Cụm từ "hasn''t gone to his head" (không khiến anh ấy tự mãn) nghĩa là anh ấy không quá quan trọng hóa thành tích của mình.', 15, 'R', v_reading_part2_id),
            ('What does Aaron say about his last film?', 'There are clear heroes in it.', 'The plot is not as simple as it may appear.', 'He knows why people liked his character best.', 'There were often disagreements between the actors.', 'B', 'Aaron nói cốt truyện "not as straightforward as it might appear" (không thẳng tuột/đơn giản như vẻ bề ngoài).', 16, 'R', v_reading_part2_id),
            ('What makes the writer think that Aaron is a bit of a worrier?', 'He avoids watching his own films.', 'He doesn''t like giving interviews.', 'He feels responsible for the character he plays.', 'He thinks carefully before answering a question.', 'A', 'Tác giả gọi anh là người hay lo lắng vì anh ấy "prefers to avoid watching himself on screen" (tránh xem lại mình trên màn ảnh).', 17, 'R', v_reading_part2_id),
            ('How did Aaron feel when playing a real-life person in his last film?', 'curious', 'fantastic', 'confused', 'highly responsible', 'D', 'Khi đóng vai nhân vật có thật, anh cảm thấy "a heightened sense of responsibility" (tinh thần trách nhiệm cao độ).', 18, 'R', v_reading_part2_id),
            ('What does Aaron say about playing a real-life person on screen?', 'He was disappointed that he never met that person.', 'He was sure that person wouldn''t want to see the film.', 'He was concerned that the person might feel angry.', 'He was pleased that the person approved of the fact he was playing it.', 'C', 'Aaron lo lắng nhân vật đời thực sẽ xem phim và "be angered by it" (tức giận vì bộ phim).', 19, 'R', v_reading_part2_id),
            ('According to the final paragraph, what do Aaron and the directors of his films have in common?', 'the fame', 'the professionalism', 'the appearance', 'the unwillingness to lose naivety', 'D', 'Điểm chung là "unwillingness to lose naivety" (không muốn đánh mất sự ngây thơ), điều mà Aaron thấy là "universal" (phổ quát).', 20, 'R', v_reading_part2_id),

            -- Passage 3
            ('What is the main point of the first paragraph?', 'We see more adverts than we realise.', 'Many people are annoyed by television advertising.', 'We do not pay enough attention to adverts.', 'Advertising has increased in towns and cities.', 'A', 'Chúng ta xem 2000-5000 quảng cáo mỗi ngày nhưng "not even consciously aware" (thậm chí không nhận ra), tức là xem nhiều hơn mình tưởng.', 21, 'R', v_reading_part3_id),
            ('Yankelovich is', 'A marketing company', 'A manufacturing company', 'A market research company', 'A consulting firm', 'C', 'Yankelovich được giới thiệu là "market research firm" (công ty nghiên cứu thị trường).', 22, 'R', v_reading_part3_id),
            ('What do we learn about the writer''s opinion of advertising in Tokyo in the second paragraph?', 'It lacks a personal appeal for him.', 'He thinks that it is very creative.', 'It seems excessive to him.', 'He thinks it is Tokyo''s main attraction.', 'C', 'Tác giả mô tả quảng cáo ở Tokyo là "extreme" (thái quá), "nightmarish" (ác mộng), mang nghĩa Excessive (quá mức).', 23, 'R', v_reading_part3_id),
            ('Why do advertisers see Tokyo as important?', 'It sets trends which are often copied.', 'Its distinctive style is popular with everyone.', 'It reflects trends that are popular elsewhere.', 'Its style is imitated in every city.', 'A', 'Tokyo quan trọng vì "where Tokyo leads, other cities soon follow" (Tokyo dẫn đầu, các nơi khác theo sau), tức là tạo xu hướng.', 24, 'R', v_reading_part3_id),
            ('What does the writer mean by ''sets it apart'' in line 16?', 'makes it seem individual and different.', 'is something which visitors find very inviting', 'gives it something in common with other cities', 'lends it a highly unattractive appearance', 'A', '"Sets it apart" nghĩa là làm cho nó khác biệt, độc đáo (individual and different) so với nơi khác.', 25, 'R', v_reading_part3_id),
            ('In the fourth paragraph, Roberta Calvino suggests that', 'the largest adverts can usually be found in rural areas.', 'advertising is a particularly bad problem in Austria.', 'outdoor advertising extends beyond urban areas.', 'modern adverts are continuing to grow in size.', 'C', 'Quảng cáo đang lan ra "beyond the city outskirts... taking over the countryside" (vượt ra ngoại ô, chiếm lĩnh cả nông thôn).', 26, 'R', v_reading_part3_id),
            ('What does Roberta tell us about urban advertising in the fifth paragraph?', 'It can be rather unconvincing.', 'It helps us to fulfil our dreams.', 'It particularly affects women.', 'It can lower our self-confidence.', 'D', 'Quảng cáo khiến người xem cảm thấy "inadequate" (kém cỏi) và "dissatisfied" (không hài lòng), làm giảm sự tự tin.', 27, 'R', v_reading_part3_id),
            ('What comparison does Roberta make between urban advertising and TV advertising?', 'TV advertising is more effective in the long term.', 'It is easier to ignore urban advertising.', 'Urban advertising can have more impact.', 'There is greater variety in urban advertising.', 'C', 'Dù quảng cáo ngoài trời ít ấn tượng tức thì hơn TV, nhưng "message can have greater force" (thông điệp có sức nặng hơn/tác động mạnh hơn).', 28, 'R', v_reading_part3_id),
            ('What did the mayor of São Paulo do in 2007?', 'He ordered the removal of more than ten thousand adverts.', 'He encourages the establishment of advertising companies in the area.', 'He wrote an article about urban advertising.', 'He was strongly impressed by the development of advertising firms in the area.', 'A', 'Thị trưởng đã "ordered the removal" (ra lệnh gỡ bỏ) hơn 15.000 biển quảng cáo.', 29, 'R', v_reading_part3_id),
            ('What response did the mayor get when he removed advertising from Sao Paulo?', 'The majority of private individuals and commercial people supported him.', 'Advertisers were willing to display fewer advertisements in the city.', 'Local artists were unsure how attractive the office blocks would look.', 'Most of the people who lived in the city welcomed his decision.', 'D', 'Người dân phản hồi "it''s wonderful" (thật tuyệt vời), cho thấy họ hoan nghênh quyết định này.', 30, 'R', v_reading_part3_id),

            -- Passage 4
            ('According to the text, Aborigines arrived in Australia', '400 years ago', '8,0000 years ago', '23,000 years ago', 'more than 45,000 years ago', 'D', 'Bằng chứng hiện nay chỉ ra ngày đến là "at least 45,000 years ago" (ít nhất 45.000 năm trước).', 31, 'R', v_reading_part4_id),
            ('What did the discovery of the skeleton show?', 'Aborigines used to live in very remote parts of Australia.', 'The area called Mungo, now dry, was once a lake.', 'Aborigines have been in Australia far longer than previously thought.', 'The Aborigine population was larger than originally thought.', 'C', 'Bộ xương 23.000 năm tuổi và các phát hiện khác đã đẩy ngày tháng lùi xa hơn, chứng tỏ họ ở đó lâu hơn suy nghĩ trước đây.', 32, 'R', v_reading_part4_id),
            ('Which of the following statements is NOT true, according to the text?', 'Australia has always been an island since people existed.', 'Australian apes became extinct before human times.', 'Aborigines probably originated in Timor or Indonesia.', 'Aborigines must have arrived in Australia by sea.', 'A', 'Bài đọc nói "at no point in human times" (trong thời đại loài người), trong khi đáp án A khẳng định "always... since people existed" (luôn luôn... từ khi loài người tồn tại). Sự khác biệt về phạm vi "thời đại loài người tại Úc" và "từ khi loài người tồn tại trên trái đất" khiến câu A trở thành mệnh đề không chính xác theo văn bản.', 33, 'R', v_reading_part4_id),
            ('Why is it so surprising that Homo sapiens got to Australia?', 'It required skills that people generally developed very much later.', 'People in that area were less advanced than other peoples at this time.', 'Only much smaller boats have been found elsewhere from this period.', 'Aborigines are not particularly known for their sailing skills.', 'A', 'Họ có kỹ năng đi biển mà "no one else on earth doing this for another 30,000 years" (không ai khác làm được trong 30.000 năm sau đó).', 34, 'R', v_reading_part4_id),
            ('What usually provides the explanation for the Aborigines'' arrival in Australia?', 'their curiosity', 'bad weather', 'a desire for better fishing', 'hunger for land', 'B', 'Lý do thường được đưa ra là do "sudden storms" (những cơn bão bất ngờ) cuốn trôi, tức là Bad weather.', 35, 'R', v_reading_part4_id),
            ('This author is puzzled by how...', 'the boat managed to travel across such dangerous seas', 'the aborigines got enough food and water to survive the crossing', 'enough people got there to found a settlement', 'the Aborigines chose not to return to their homeland', 'C', 'Câu hỏi đặt ra là làm sao thuyết phục đủ người đi cùng để "start a colony" (thành lập khu định cư/cộng đồng mới).', 36, 'R', v_reading_part4_id),
            ('Which word could replace ''staggeringly'' in line 33 without changing the meaning?', 'extraordinarily', 'shockingly', 'wonderfully', 'desperately', 'A', '"Staggeringly" (gây sửng sốt) đồng nghĩa với "Extraordinarily" (phi thường/lạ thường).', 37, 'R', v_reading_part4_id),
            ('What does the writer seem most surprised by at the end of this extract?', 'the way that Aborigines managed to establish themselves in Australia', 'how badly European settlers treated Australian Aborigines', 'how long Australian Aborigines have lived on the continent', 'the fact that so little attention is paid to this aspect of human history', 'D', 'Tác giả ngạc nhiên vì "how much notice is paid to it?" (có bao nhiêu sự chú ý dành cho nó?) và gọi họ là "invisible people" (những người vô hình).', 38, 'R', v_reading_part4_id),
            ('In which space (marked (A), (B), (C) and (D) in the passage) will the following sentence fit? In other words, for the first 99.7 per cent of its inhabited history, the Aborigines had Australia to themselves. They have been there an unimaginably long time.', '(A)', '(B)', '(C)', '(D)', 'D', 'Câu cần điền khớp với vị trí D, giải thích cho con số "0.3 per cent" (thời gian người châu Âu chiếm đóng) so với 99.7% thời gian của thổ dân.', 39, 'R', v_reading_part4_id),
            ('What is the main point the writer is making in the last paragraph?', 'The Europeans had no right to take over Aborigine land in Australia.', 'No one can be exactly certain as to when the Aborigines first arrived in Australia.', 'The Aborigines have inhabited Australia for much longer than the Europeans have Europe.', 'The Aborigines were the only people in Australia for most of the time since it was settled.', 'D', 'Đoạn cuối nhấn mạnh khoảng thời gian thổ dân ở Úc là "extraordinary span of time" (quãng thời gian phi thường) so với người châu Âu, tức là họ là những người duy nhất ở đó trong phần lớn lịch sử.', 40, 'R', v_reading_part4_id);
    END
$$;