-- ================================================================================= --
-- SCRIPT TO INSERT VSTEP TEST 09 (Source: TEST 7 Content)
-- Audio path assumption: uploads/audios/vstep_tests/test7/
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
        VALUES ('VSTEP Sample Test 07/07', 'VSTEP')
        RETURNING id INTO v_test_id;

        -- Writing Topics
        INSERT INTO topics (name, type) VALUES ('Complaint Letter to Restaurant Manager', 'QUESTION') RETURNING id INTO v_topic_w1_id;
        INSERT INTO topics (name, type) VALUES ('Impact of Tourism on Local Community', 'QUESTION') RETURNING id INTO v_topic_w2_id;

        -- Speaking Topics
        INSERT INTO topics (name, type) VALUES ('Seasons and Sports', 'QUESTION') RETURNING id INTO v_topic_s1_id;
        INSERT INTO topics (name, type) VALUES ('Recommend a Festival', 'QUESTION') RETURNING id INTO v_topic_s2_id;
        INSERT INTO topics (name, type) VALUES ('Free Time Activity', 'QUESTION') RETURNING id INTO v_topic_s3_id;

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
You recently went to eat in a restaurant and you were not satisfied with the food as well as the service there.
Write a letter to the manager of the restaurant to complain about what you have experienced.

You should write at least 120 words.',
                'Dear Sir/Madam,
I am writing to complain about a meal we had in your restaurant yesterday.
We had booked a table for six but when we arrived there were no free tables and we had to wait for more than 45 minutes to sit down.
From the menu of 12 dishes, only four were available and their quality was poor. The fish, in particular, tasted awful and the waiter was rude when we told him about this.
We have eaten in your restaurant several times in the past but this is the first time we have receive such bad treatment. I am not asking for a refund but I would like you to improve the quality of your dishes and service.
Yours faithfully,
[Your Name]',
                v_topic_w1_id, v_writing_section_id),
               ('2',
                'You should spend about 40 minutes on this task.
Organized tours to remote community and other countries are increasingly popular. Is it a positive or negative development for local people and the local environment?
Write an essay to an educated reader to discuss the effects of tourism. Include reasons and any relevant examples to support your answer.

You should write at least 250 words.',
                'We cannot deny that tourism plays an important part in our life. It has brought countries a lot of benefits. However, beside these benefits, tourism has some negative effects on local communities.
On the one hand, tourism is beneficial for the local communities. It creates good jobs for local people and helps them improve their life. They can do business and earn more money. In other words, the development of tourism can boost the economy. Tourism also helps local communities improve traffic system to meet the demand of the tourists. More roads are widened and resurfaced.
On the other hand, however, tourism destroys the environment. A big number of trees are cut down to build some resorts. More visitors mean more rubbish. People throw rubbish everywhere, which pollutes the air and water. This can seriously affect people''s health. In addition, the number of people who are related to social evils such as robbery, drug addiction, prostitution and so on, in these areas is much higher than other places. This can threaten local people''s life.
To sum up, the development can bring both good and bad effects to local communities. Personally, I believe that its benefits can outweigh the drawbacks.',
                v_topic_w2_id, v_writing_section_id);

        --- SPEAKING ---
        INSERT INTO vstep_speaking_parts (part_number, name, description, transcript_sample, topic_id, section_id)
        VALUES ('1', 'Social Interaction',
                '   - What season do you like best? Why?
   - Do you play sports?
   - How often do you play sports?
   - Why do you like sports?',
                '   - My favorite season is definitely Autumn. The main reason is the weather; it is pleasantly cool and crisp, unlike the scorching heat of summer or the freezing cold of winter. I also love the scenery when the leaves turn yellow and red, which creates a very romantic and peaceful atmosphere.
   - Yes, absolutely. I am quite an active person, so I play sports regularly. My go-to sport is badminton, but I also enjoy swimming or jogging in the park when I have spare time.
   - I try to maintain a routine of playing sports at least three times a week. Usually, I play badminton with my friends on Tuesday and Thursday evenings, and I go for a long run on Sunday mornings to recharge my battery.
   - I am passionate about sports for two reasons. Firstly, it helps me stay in shape and improve my physical health, specifically my stamina and immune system. Secondly, it is a fantastic stress-reliever. After a long day of working/studying, nothing beats the feeling of sweating it out on the court; it clears my mind completely.',
                v_topic_s1_id, v_speaking_section_id),
               ('2', 'Solution Discussion',
                'One of your foreign friends wants to get to know one festival in Vietnam. Tell her one',
                'If a foreign friend asked me to recommend a festival to understand Vietnamese culture, I would definitely introduce her to Tet Holiday (The Lunar New Year).
There are several compelling reasons why Tet is the best choice. First of all, it is the most important and grandest traditional festival in Vietnam. It marks the beginning of a new year based on the lunar calendar. By experiencing Tet, my friend can witness the true spirit of Vietnamese people, which centers around family reunions and paying respect to ancestors.
Secondly, Tet is a feast for the senses. During this time, the streets are decorated with colorful flowers like peach blossoms or apricot blossoms. More importantly, she can taste unique traditional dishes such as "Banh Chung" (sticky rice cake) or spring rolls, which are only prepared on special occasions.
Finally, the atmosphere is unique. People are extremely friendly and often exchange lucky money in red envelopes with best wishes.
In conclusion, Tet is the perfect occasion for any foreigner to immerse themselves in our culture, so I would highly recommend it to her.',
                v_topic_s2_id, v_speaking_section_id),
               ('3', 'Topic Development',
                'Describe the activity you do when you have free time
You should say
   - What activity it is?
   - How often do you do it?
   - Why do you like this activity?',
                'I am going to talk about reading books, which is my all-time favorite leisure activity whenever I have some spare time.
First of all, let me share what kind of activity it is and how often I do it. I am a bookworm, so I read various genres, from novels and biographies to self-help books. Reading has become a daily habit for me. I usually spend about 30 minutes reading before going to sleep. On weekends, I prefer finding a quiet corner in a coffee shop to enjoy a good book for hours without being disturbed.
Secondly, there are two main reasons why I am passionate about reading. The first reason is that books are an endless source of knowledge. They help me broaden my horizons and learn about different cultures, history, and perspectives without having to travel. For example, reading English books also helps me improve my vocabulary significantly.
The second reason is that reading is a fantastic form of escapism. Modern life is full of pressure, and diving into a story allows me to forget my worries and relax my mind. It is much more peaceful than browsing social media or playing video games.
In conclusion, reading books is an indispensable part of my life. It not only entertains me but also helps me become a better version of myself.',
                v_topic_s3_id, v_speaking_section_id);

        -- ================================================================================= --
        -- SECTION 4: LISTENING CONTENT (Path: test9)
        -- ================================================================================= --

        -- Listening Part 1: Short Recordings
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Part 1: Short Recordings',
                '1. Which box of chocolates do they buy?
Speaker 1: Which box of chocolate should we get Mom for her birthday?
Speaker 2: Those round boxes with the flowers are nice.
Speaker 1: yes. But that square box is cheaper.
Speaker 2: But it''s mom''s birthday. Let''s get the big round one. We''ve got enough money.
Speaker 1: Ok

2. When is Wendy''s birthday?
Speaker 1: Wendy, You''re 21 on Saturday, aren''t you?
Speaker 2: No. My birthday is on May 18th
Speaker 1: Well, Saturday isn''t 18th?
Speaker 2: No, it''s not. It''s the 16th

3. How much petrol does the woman want?
Speaker 1: Could you put 30 litres of petrol in my car please?
Speaker 2: Did you say 13 litres?
Speaker 1: No, 30 litres. Filling up please.

4. What time is the woman''s hair appointment?
Speaker 1: I''d like to make an appointment to have my hair cut, please. This Friday or Saturday in the morning if you manage it.
Speaker 2: Let me see. We can do Friday. At 10 or 11:30 then on Saturday, there''s 9:30 or 12 o''clock
Speaker 1: I''ll take the earlier one on Saturday, please.

5. Where is the TV guide?
Speaker 1: Have you seen the TV guide?
Speaker 2: Isn''t it on the top of the television? I had it while I was watching a film last night.
Speaker 1: I expect to have left by the chair then. Here it is, under the cushion when nobody can find it. You should put it back in its place by the telephone then we all know where it is

6. What does the man decide to take Tracy?
Speaker 1: I''m going to see Tracy in hospital. But I can''t think of what to take her. People always take flowers.
Speaker 2: So she has lots already for sure. I always think it''s nice to have something to read myself but as Tracy got her Walkman with her. What about something to listen to?
Speaker 1: What a good idea. It''s better than taking sweets certainly because I know she''s on special diet while she''s in hospital.

7. Which sport has the man just started?
Speaker 1: Hi. How was your holiday?
Speaker 2: Great. Really good windsurfing and sailing. You know how much I enjoy them and horse riding. I really want to go again. Now I''ve tried it. And the swimming pool was wonderful, too, much warmer than the one I usually swim in. Holidays are just too short.

8. What was damaged in the storm?
Speaker 1: Was the roof of your house alright after the storm, Anna? I saw a workman there with a ladder today.
Speaker 2: I had the roof repaired recently so that wasn''t a problem. The workman was putting some new glass in an upstairs window. I think a branch from a tree broke it when it fell off in the wind. I was quite lucky it didn''t damage my car which was parked right under the tree.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, section_id)
        VALUES ('uploads/audios/vstep_tests/test7/p1.mp3', '1', v_listening_tran1_id, v_listening_section_id)
        RETURNING id INTO v_listening_part1_id;

        -- Listening Part 2: Conversations
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 1: Singing Lesson', 'Louise: John
John: Oh Louise. Hi.
Louise: I''ve just arrived for my singing lesson with Mrs Thompson. What are you doing here?
John: I''ve come for a singing lesson too.
Louise: Well, if it''s a secret I won''t tell anyone
John: It''s OK, Louise. I''m going to be in a musical show, so everyone will know soon.
Louise: Really! But can you actually sing then?
John: Well, I was taught to sing at school you know, but now I''m in the show I thought I''d better have a few more lessons.
Louise: Good idea. What do you think of Mrs Thompson? She''s really strict, isn''t she?
John: She is, but I think if you want to sing properly, then she''s the best teacher. You don''t have to like her to see that she''s really brilliant.
Louise: Oh, I suppose so, it''s just that she makes me feel so nervous. How did you get chosen for the show?
John: Well, I went to see a few musical shows before Christmas. I don''t know why, because I''d never really liked them before, and I thought I''d like to do that so I tried for a part in the show at The Regent Theatre and got it.
Louise: Well done... so have you actually done a show yet?
John: Yes, we''ve done a practice show just for family and friends.
Louise: So, how did you feel?
John: Well, when we''d finished I wanted to cry because I was so delighted that I''d actually got through it without making any big mistakes.
Louise: But did people like it?
John: Yes they did, and it was great to have an audience.
Louise: I would love to be able to sing and have everybody listen and clap
John: It''s quite hard to do a musical show, actually. You have to dance as well as sing. It''s hard work to get it right
Louise: Oh, I wouldn''t be keen on that. I''m only a singer really. When does the show open?
John: On the 9th of October. Would you like a couple of free tickets?
Louise: Oh yes! Thanks!')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 2: Child Actors', 'Interviewer: I''m talking to Jackie Gould, who''s a very proud mother. Both of her daughters - Olivia, aged 12, and Alicia, seven are currently appearing on the stage of the world-famous London Palladium theatre, in the musical The Sound of Music. Olivia and Alicia survived six auditions to be picked from 1.000 hopefuls for the group of seven children playing the Von Trapp family in the show. So how did it all come about?
Jackie: Well, until last year, the idea of them appearing at the London Palladium would have been unthinkable for our family. Things started to happen when Olivia auditioned for a production of the show Annie at the local theatre. She auditioned for the chorus and, by chance, got the leading role instead.
Interviewer: That''s a very big role, the leading one in Annie, isn''t it?
Jackie: Yes, for Annie, Olivia had to learn more than 200 lines. She was on stage for most the two-hour show. It was a big script, and I decided that we''d do ten pages a night. After memorizing it, I gave her a random line. She would have to tell me what the next line was. She picked it all up even better than her homework.
Interviewer: And she did well in the part, presumably?
Jackie: She was great in the part. Everyone was astonished by her performance, including us. She had always been very shy, and she suddenly came out of her shell. We found that she could really sing. A member of the stage management team for the show was taking over a local agency and asked her to sign up. So then she had an agent to represent her and try to get roles for her.
Interviewer: OK, so what happened next?
Jackie: Well, Olivia was turned down for a part in the musical Mary Poppins. She reached the last ten for the role of Jane Banks. She didn''t get the part and was distraught. But she quickly picked herself up and then we took both children to the Palladium auditions for The Sound of Music.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Conversation 3: Student Course', 'Paul: Hello, Kira, how are you?
Kira: Fine thanks, Paul, how are you?
Paul: Well, thanks. It''s good to see you. It must be twelve months since you did our course?
Kira: That''s right. It''s nice to come back and say hello.
Paul: What course did you enroll in?
Kira: Actually, I went straight into third year Pharmacy. They credited me with two years, which probably made it more difficult for me.
Paul: On the other hand, you were lucky to be granted credits. Is that why you chose the course?
Kira: Yes. And, as I''d already finished a course in it in my country. I thought it would be easier if I studied something I already knew.
Paul: I didn''t realise you went into third year. I thought you started in first year. No wonder it was so hard! And what do you think is one of the big differences between studying at a university here and studying in your country?
Kira: Well, I''ve found it very difficult to write assignments, because I wasn''t familiar with that aspect of the system here. The main problem is that the lecturers expect you to be critical. That made me feel really terrible. I thought ''How can I possibly do it? How can I comment on someone else''s research when they probably spent five years doing it?'' I think a lot of people who come from overseas countries have similar problems. But after a while it became easier for me. People expect you to have problems with the process of reading and writing but, in fact, it is more a question of altering your viewpoint towards academic study.
Paul: how was the content of the lectures? Was it easy for you?
Kira: I didn''t really have many problems understanding lectures. The content was very similar to what I''d studied before.
Paul: And what about the lecturers themselves? Are they essentially the same as lecturers in your country?
Kira: Well actually, no. Here, they''re much easier to approach. After every lecture you can go and ask them something you didn''t understand. Or you can make an appointment and talk to them about anything in the course.')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test7/p2.mp3', '2', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part2_id;

        -- Listening Part 3: Talks
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 1: University Application', 'If you want to take an undergraduate course of study, you require a letter of recommendation from your principle and copies of your school records and exam results. You must of course demonstrate ability to communicate effectively in English. Different majors require different abilities in English. Undergraduate courses in science often require you to do a foundation year before you start the course so that you achieve the requisite knowledge before you begin the courses. Degrees generally last three years, though the first year doesn''t count towards your final marks. Application is always via UCAS, an organization that handles all undergraduate students. Postgraduate application is via direct application to universities. They will require a minimum pass in your degree, certainly above average and as with undergraduate courses require a minimum level in your English ability. Most Master courses take one year, but some take two, so be sure to take this into account when choosing. There are two systems of ranking: for universities overall achievement and for each of their separate departments. Other kinds of information are available, like graduate employment statistics. Generally British universities are generally respected globally and there is an international ranking system that lists all the top universities in the world for you to check where your university places.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 2: Pedal Power Charity', 'My name is Dan Pearman and I''d like to talk about the work of Pedal Power, a small charity based mainly in the UK. I''ll be giving our contact details at the end, if anyone would like to find out more about how to support us.
But first, how the charity began. I got the idea of exporting bicycles to developing countries while I was in Ecuador. I went there in 1993 just after graduating from university. After 3 years of studying, I wanted adventure. I loved travelling, so I decided to join a voluntary organization and was sent to Ecuador to carry out land surveys. The project came to an end after 5 years and when I returned to the UK in 1998, I started planning Pedal Power.
Where I lived in Ecuador was a very rural area. My neighbor had the only bicycle in the village, whereas everyone else walked everywhere. My neighbour''s business was unusually successful, and for years I couldn''t understand why. Then I realized having a bike means he could get where he wanted to go without much trouble. Other local carpenters could only accept jobs in a three-kilometre radious, so no matter how skilled they were, they could never do as many jobs as my neighbour.
At Pedal Power, we collect second-hand bikes in the UK and send them to some of the poorest regions in the world. When we distribute bikes overseas we don''t give them away for free. We''d like to, but long term that doesn''t really help the local economy. The demand for bikes is enormous which makes them very expensive locally. So we sell them for 5% of the normal price. But in order to continue operating we need to have a constant supply of bikes which we send out every six months.
One example of a town that''s received bicycles from Pedal Power is Rivas. It was the first place I sent a full container of bicycles to. Most people there now own a bicycle. The local economy has developed so much, you couldn''t recognize it as the same place. In fact, there are more bikes than on the streets of Amsterdam, if you''ve ever been there.
But Pedal Power still needs your help. You may have read about some of our recent problems in the British medal. In August 2000 we simple ran out of money. We had containers of bikes ready to send, but no money to pay the bills. It was a terrible situation. We managed to ensure the bikes went out on time, but the other problems carried on for several months.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Talk 3: Back Pain', 'ANNOUNCER: Today''s Health Counsel is presented by Paula Clayburg, who is the chief Counsellor at Liverpool''s famous pain clinic. The Wilton Clinic Paula....
PAULA CLAYBURG: Do you know what Prince Charles, Steve Ballesteros and Elizabeth Taylor have in common? They all suffer from chronic back pain. In fact, bad backs are one of the most common health problems today, affecting people in all walks of life. The most recent available figures show that about a quarter of a million people are incapacitated with back pain every day.
And many sufferers don''t know the cause of the solution to their problem. The majority of our patients at the clinic tend to be women. They are especially vulnerable because of pregnancy but also because of osteoporosis, which I personally believe to be the major cause of problems for women. I have many women patients who say they have completely given up exercise because the pain makes them so miserable. But of course that starts up a vicious circle. Bed rest, giving up exercise and pain killers are traditional responses to back pain but, although there are many excellent drugs on the market, at our clinic we are beginning to realise the unique benefits of relaxation therapy. Other specialists in the field make a strong case for certain types of exercise, but in our experience they are easily mishandled and can lead to more harm than good.
Now, let''s look at some of the reasons why back pain is developing into such a unique menace. In general, the body is pretty good at self-repaired. A strain or a blow to a limb, though painful at the time, generally resolves itself. But the body''s response to back injury can be very counter-productive. When pain strikes, we attempt to keep the back as immobile as possible, which makes the muscles tense up. Research shows that they often go into spasm, which causes further twisting of the spine. A vicious circle is underway. The second mistake we often make when stricken with extreme back pain is to go to bed and stay there. Although at the clinic we recognise that a short rest in bed can be helpful...up to two days ... any longer makes our back muscles become weaker and unable to hold up our spine. The pain therefore becomes worse.
Another problem is being overweight. Anyone a stone or more over-weight who already has back pain is not doing himself any favor though it won''t actually set it off in the first place, the weight will increase the strain and make things worse. The British diet could be partially to blame for the increase in back pain ....')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test7/p3.mp3', '3', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part3_id;

        -- ================================================================================= --
        -- SECTION 5: READING PASSAGES
        -- ================================================================================= --

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('1', 'Baseball',
                'Baseball, hot dogs, apple pie... you just can''t get more American than that! Frank Bell gives us a look at baseball, no longer just America''s favourite sport!
Baseball is sometimes called a national pastime in America because it is a much loved national sport. Of course, baseball is not limited to the USA. It has played for many years in the countries of South America and is very popular in Japan. Europe is another matter, not many baseball teams exist in Europe today. That, however, is slowly changing. Since baseball is an Olympic sport, more and more countries are putting together teams and joining the game! (A)
Going to baseball games is a way of life for many fans. They sit in the stands on hot and sunny spring and summer days, eat hot dogs or popcorn, sip cola or lemonade and enjoy the game. Adults and children alike attend games, and it''s a sport that everyone seems to love. Baseball is such a part of American life that nearly everyone''s favourite childhood memory includes a day at the ballpark. When and where did the game of baseball start? Well, people have been playing games with a stick and a ball for hundreds of years! Modern baseball, however, about 150 years ago in New York, USA and has been a popular sport ever since. It has changed a little bit over the years but the basic game remains the same.
Baseball is played with a bat, which a stick about 100 cm long is made of metal or wood, and a small hard ball. Each player also wears one heavy leather glove to catch the ball. Baseball gear usually consists of a lightweight shirt and trousers that come down just past the knees. (B) Baseball is played on a special outdoor field which has two parts, the infield and the outfield. In the infield is an area shaped like a diamond that indicates the boundaries of the playing area. On the diamond, there are also the three bases that the players must run over to score. The outfield is an open grassy area where players wail to catch balls that are hit by other players.
The game of baseball is divided into nine parts, called innings. During an inning, each of the two teams takes its turn to bat, which means trying to hit the ball that is thrown to them by the pitcher of the other team. After the ball is hit, the player tries to run and touch three different bases before running to home base. The team not batting tries to catch the balls that are hit and stop the runners before they score. The team that scores the most runs by the end of the ninth inning wins. It''s a game that can go very slowly for a while then suddenly have a series of fast and exciting moves!)
Fans love baseball games! The stands are usually filled for the games. People enjoy a day at the ballpark cheering on their favourite team and relaxing in the summer sun. So what are you waiting for? Put on your baseball cap and give it a try! (D)',
                v_reading_section_id)
        RETURNING id INTO v_reading_part1_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('2', 'Decathlon',
                'Ten Events, One Champion: THE DECATHLON
Fay Webster takes a look at the world of athletics and finds out what it takes to be a true champion.
The Olympic Games have changed a lot since their origins in Ancient Greece. Today, athletes from countries all over the world take part and the Olympics are big business, watched by millions on television. Some things, though, have stayed the same. The athletes then could make a lot of money from winning, just like today''s competitors. In the ancient Games, a great champion might have received as much as a year''s pay for winning a race.
Another thing that hasn''t changed is the search for an all-round champion, somebody who can defeat their opponents at a number of different sporting events. In the ancient Olympics, athletes competed in the pentathlon. This consisted of the long jump, the discus, the javelin, a running race and wrestling. The first winner, in 708 BC, was Lampis of Sparta, who must have been a great athlete to beat so many others from all over the Hellenic world. The pentathlon was an important part of the Olympics until Emperor Theodosius of Rome banned the Games in 393 AD.
The Stockholm Olympics of 1912 brought back this tradition of the search for all round greatness. The modern pentathlon was included (shooting, swimming, fencing, riding and running) and so was the modern decathlon (ten events), with the heptathlon (seven events) for women being introduced later. So what drives someone to take on this running, throwing, jumping challenge and push their body to its limits? I met American decathlete Bruce Thorpe in New York and told him he must have been crazy to take up the decathlon. He laughed.
''Yes, I think I probably was. I could have done lots of different sports, but I chose the decathlon. It''s very tough and it demands a lot of different skills. You have to train just as hard as other athletes, only you have to do it in ten different events! I think we''re probably all a little crazy, but it''s very satisfying in the end,'' he said. I asked him to explain what happens in the decathlon.
''The way it works is you complete each event and you get points, depending on how well you do in that event. At the end of two days, the person with the most points is the champion and takes the gold medal, the second person gets the silver and the third the bronze medal. We start with the 100 metres, the long jump, the shot put, the high jump and the 400 metres. The second day, it''s the 110 metre hurdles, the discus, the javelin, the pole vault and the one that we all dread, the 1500 metres.'' I asked him what made the 1500 metres such a struggle. ''All the other events demand speed or strength. With the long race, it''s stamina. Really, decathletes aren''t built for that event.''
So what tips does Bruce have for those of you thinking of taking up the decathlon? ''Start as early as you can and join a good club,'' he said. ''It takes a long time to master ten different events, or seven for the heptathlon, and you need expert help. And don''t expect to have much free time!''
Ten events, one champion. Think you might be the one? If you''re Interested in finding out more about the decathlon, contact your local athletics club.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part2_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('3', 'Skateboard Journey',
                'COAST TO COAST
A 27-year-old graphic designer from Oxfordshire in England completed a record-breaking journey across Australia yesterday. It was a 5,800 kilometre odyssey - and he travelled the whole distance on a skateboard. David Cornthwaite, who started skateboarding less than two years ago, decided on his epic journey after waking up one morning and realising he hated his job. ''I thought, the only thing keeping me going is the skate to and from work. I was a bit disillusioned and I was looking for something new,'' he said. ''I saw a Lonely Planet guide to Australia. There was a map on the back. Perth was on one side and Brisbane on the other and I thought, "that''ll do".''
He decided to prepare by skateboarding from John O''Groats to Lands End: the two points furthest apart on the British mainland. That 1.442 kilometre trek, which he finished in June, took just over a month, during which an infected blister swelled to the ''size of a tennis ball''.
Crossing Australia on a skateboard brought unique challenges. The wind caused by huge road trains, the articulated lorries that thunder across the Outback, was so powerful that he was sometimes blown off his board. Multiple blisters and aching ankles, toes and feet, have kept him in almost constant pain for the last six weeks. ''I feel like an old man. I''m not sure that anyone has ever had this many blisters,'' he said. Temperatures of 40°C and above mean that he has used more than a dozen tubes of factor 30 sunscreen. ''There have been moments where I thought "this is ridiculous, I have to rest", but I never contemplated giving up.'' He has worn through 13 pair of shoes and has an over-developed right calf muscle which he compares to ''a giant chicken fillet''.
Skating an average of 50 kilometres a day and hitting speeds of up to 50kph on downhill runs, he left Perth, Western Australia, and skated across the fearsome Nullarbor Plain into South Australia. After reaching Adelaide he made his way to Melbourne and from there to Sydney. A support team of seven people trailed him all the way in a four-wheel drive vehicle, which included camping equipment for night stops. The journey has smashed the previous record for a long-distance skateboard, set by an American, Jack Smith, who covered 4,800 kilometres across the US in 2003.
David Cornthwaite was less than three kilometres from the end of his epic journey when he hit a hole and was so thrown off his skateboard, suffering cuts and bruises to his shoulders, knees, hips and elbows. ''I was only going at 40km at the time, so although it wasn''t pretty, it could have been a lot worse,'' he said.
In the short term, he hopes to spend the next few days surfing on the Gold Coast, south of Brisbane, to build up some much-needed upper body strength. ''I''ve got huge legs but a skinny body it''s a bit ridiculous. I need to give my body a chance to warm down and surfing sounds ideal. For the time being I''m hanging up my skateboard.'' In the longer term, he plans to give motivational speeches and write a book. Another long-distance journey is also on the cards. ''I''m certainly not going back to the day job,'' he said.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part3_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('4', 'LSO Orchestra',
                'On Tour with the London Symphony Orchestra
''Footballers and musicians are in the same business. They both do stressful jobs in front of critical audiences. The only difference is that football crowds are noisier.'' So says Rod Franks. And he should know. Franks started his working life with Leeds United Football Club, neatly changed direction, started playing the trumpet instead of football, and is now principal trumpeter with the LSO (London Symphony Orchestra). Franks might have made a further observation about the similarities between orchestras and football clubs: it is playing away that presents the real challenges.
London''s oldest orchestra has been playing away since it was formed almost a century ago. Nowadays, the orchestra''s trips abroad are kept to tours of a maximum of two and a half weeks. But since touring is clearly expensive and presents major organisational and technical problems, why bother to tour at all? Clive Gillinson, the managing director, says: ''A great international orchestra needs to work with the greatest conductors and soloists. No recording company will record a conductor or soloist if he or she is only known in one territory - they need an international reputation. So for the recording side to work, you have to visit the key markets; you need to tour.''
By touring with projects or festivals, Gillinson is able to create an event, not just provide a series of concerts. It is more expensive to do, but when you leave town you are not so easily forgotten. For Sue Mallet, the orchestra''s administrator, the difficulties of her job lie in getting a symphony orchestra and its instruments on stage, on time and in one piece. However well she plans each tour, and she does her planning with scientific accuracy, events sometimes take an upper hand. On one occasion a concert had been advertised for the wrong night, and on another the lorry carrying the instruments from the airport to the concert hall broke down and got stuck in snow.
It is a tiring and stressful business flying around the world, and yet on balance it is one of the rewards of the job. Certain moments are unforgettable. At the end of a concert in Moscow an enthusiastic audience had brought the orchestra to its feet. As one of the musicians was about to sit down, an elderly lady in the front row pressed a piece of paper into his hand. It said, in words of simple English, what lovely music the orchestra had made.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part4_id;

        -- ================================================================================= --
        -- SECTION 6: INSERT MULTIPLE CHOICE QUESTIONS (LISTENING & READING)
        -- ================================================================================= --

        --- LISTENING QUESTIONS (1-35) ---
        INSERT INTO multiple_choice_questions (question, explanation, option_a, option_b, option_c, option_d, correct_answer, question_number, type, part_id)
        VALUES
            -- Part 1
            ('Which box of chocolates do they buy?', '1. Which box of chocolates do they buy?
Speaker 1: Which box of chocolate should we get Mom for her birthday?
Speaker 2: Those round boxes with the flowers are nice.
Speaker 1: yes. But that square box is cheaper.
Speaker 2: But it''s mom''s birthday. Let''s get the big round one. We''ve got enough money.
Speaker 1: Ok', 'the small round one', 'the big round one', 'the square one', 'the oval one', 'B', 1, 'L', v_listening_part1_id),
            ('When''s Wendy''s birthday?', '2. When is Wendy''s birthday?
Speaker 1: Wendy, You''re 21 on Saturday, aren''t you?
Speaker 2: No. My birthday is on May 18th
Speaker 1: Well, Saturday isn''t 18th?
Speaker 2: No, it''s not. It''s the 16th', '16th May', '18th May', '21st May', '26th May', 'A', 2, 'L', v_listening_part1_id),
            ('How much petrol does the woman want?', '3. How much petrol does the woman want?
Speaker 1: Could you put 30 litres of petrol in my car please?
Speaker 2: Did you say 13 litres?
Speaker 1: No, 30 litres. Filling up please.', '13 litres', '30 litres', '33 litres', '43 litres', 'B', 3, 'L', v_listening_part1_id),
            ('What time is the woman''s hair appointment?', '4. What time is the woman''s hair appointment?
Speaker 1: I''d like to make an appointment to have my hair cut, please. This Friday or Saturday in the morning if you manage it.
Speaker 2: Let me see. We can do Friday. At 10 or 11:30 then on Saturday, there''s 9:30 or 12 o''clock
Speaker 1: I''ll take the earlier one on Saturday, please.', 'Saturday at 9.30 am', 'Saturday at 12.00', 'Friday at 10.00', 'Friday at 11.30', 'A', 4, 'L', v_listening_part1_id),
            ('Where''s the TV guide?', '5. Where is the TV guide?
Speaker 1: Have you seen the TV guide?
Speaker 2: Isn''t it on the top of the television? I had it while I was watching a film last night.
Speaker 1: I expect to have left by the chair then. Here it is, under the cushion when nobody can find it. You should put it back in its place by the telephone then we all know where it is', 'top of the TV', 'by the chair', 'under the cushion', 'by the telephone', 'C', 5, 'L', v_listening_part1_id),
            ('What does the man decide to take Tracy?', '6. What does the man decide to take Tracy?
Speaker 1: I''m going to see Tracy in hospital. But I can''t think of what to take her. People always take flowers.
Speaker 2: So she has lots already for sure. I always think it''s nice to have something to read myself but as Tracy got her Walkman with her. What about something to listen to?
Speaker 1: What a good idea. It''s better than taking sweets certainly because I know she''s on special diet while she''s in hospital.', 'flowers', 'a CD', 'sweets', 'fruit', 'B', 6, 'L', v_listening_part1_id),
            ('Which sport has the man just started?', '7. Which sport has the man just started?
Speaker 1: Hi. How was your holiday?
Speaker 2: Great. Really good windsurfing and sailing. You know how much I enjoy them and horse riding. I really want to go again. Now I''ve tried it. And the swimming pool was wonderful, too, much warmer than the one I usually swim in. Holidays are just too short.', 'windsurfing', 'sailing', 'horse-riding', 'swimming', 'C', 7, 'L', v_listening_part1_id),
            ('What was damaged in the storm?', '8. What was damaged in the storm?
Speaker 1: Was the roof of your house alright after the storm, Anna? I saw a workman there with a ladder today.
Speaker 2: I had the roof repaired recently so that wasn''t a problem. The workman was putting some new glass in an upstairs window. I think a branch from a tree broke it when it fell off in the wind. I was quite lucky it didn''t damage my car which was parked right under the tree.', 'the house roof', 'window glass', 'a car', 'a tree', 'B', 8, 'L', v_listening_part1_id),

            -- Part 2
            ('What are they both doing here?', NULL, 'to meet Mrs Thompson', 'to listen to John singing', 'to attend singing class', 'to dance in a musical show', 'C', 9, 'L', v_listening_part2_id),
            ('What does John think of Mrs Thompson?', NULL, 'she isn''t strict', 'she can sing well', 'she is a good teacher', 'she makes him nervous', 'C', 10, 'L', v_listening_part2_id),
            ('What does John imply about his performance?', NULL, 'He does well in a real show', 'He practices it well', 'He really likes it', 'He makes some big mistakes', 'B', 11, 'L', v_listening_part2_id),
            ('What does Louise think of a musical show?', NULL, 'she is not interested', 'she is keen on that', 'she thinks she will try it', 'she would love it.', 'A', 12, 'L', v_listening_part2_id),
            ('How many children competed for roles in the show?', NULL, '6', '1.000', '7', 'a few hundreds', 'B', 13, 'L', v_listening_part2_id),
            ('What was the first success of Olivia?', NULL, 'When they came to London', 'When they visit Palladium', 'When she got the leading role', 'After she visited the local theatre', 'C', 14, 'L', v_listening_part2_id),
            ('How did Olivia practice for the role in Annie?', NULL, 'Learned 200 pages', 'Practiced two hours a day', 'Her mother helped her.', 'Learned it with her homework', 'C', 15, 'L', v_listening_part2_id),
            ('What did Jackie feel about her daughter''s performance?', NULL, 'She was ashamed', 'She was amazed', 'She didn''t like it much', 'She couldn''t sing', 'B', 16, 'L', v_listening_part2_id),
            ('What is true about Kira?', NULL, 'She went home last year', 'She started a course in Pharmacy over again.', 'She is a third year student', 'She will finish her course in 12 months', 'C', 17, 'L', v_listening_part2_id),
            ('What does she think about her course now?', NULL, 'it is difficult', 'it is similar to the course she did', 'It is easier', 'she doesn''t like it', 'C', 18, 'L', v_listening_part2_id),
            ('Why does she say her assignment is difficult?', NULL, 'she is not familiar with it', 'she is expected to be critical', 'she feels terrible', 'her lecturer is terrible', 'B', 19, 'L', v_listening_part2_id),
            ('What does she mean about lecturers in her country?', NULL, 'They are horrible', 'You can talk to them easily', 'They are knowledgeable', 'It''s hard to discuss with them', 'D', 20, 'L', v_listening_part2_id),

            -- Part 3
            ('You do not have to provide...', NULL, 'a letter of recommendation.', 'school records.', 'exam results.', 'health certificate.', 'D', 21, 'L', v_listening_part3_id),
            ('Your required English level depends on........', NULL, 'your age.', 'your chosen course.', 'your grades.', 'your nationality.', 'B', 22, 'L', v_listening_part3_id),
            ('Some science courses require you to....', NULL, 'take an exam.', 'complete a foundation year.', 'do extra personal study.', 'have a higher level of English.', 'B', 23, 'L', v_listening_part3_id),
            ('Application for undergraduate courses is..', NULL, 'always via UCAS.', 'direct with universities.', 'either via UCAS or direct with universities.', 'via a placement agency.', 'A', 24, 'L', v_listening_part3_id),
            ('British universities.......', NULL, 'are the best in the world.', 'rank among the top universities in the world.', 'are all well respected.', 'are generally well respected.', 'D', 25, 'L', v_listening_part3_id),
            ('In 1993 Dan Pearman went to Ecuador', NULL, 'as a tour guide.', 'as part of his studies.', 'as a voluntary worker.', 'a student.', 'C', 26, 'L', v_listening_part3_id),
            ('Dan''s neighbour was successful in business because he', NULL, 'employed carpenters from the area.', 'was the most skilled craftsman in the town.', 'found it easy to reach customers.', 'worked very hard.', 'C', 27, 'L', v_listening_part3_id),
            ('Dan says the charity relies on', NULL, 'getting enough bicycles to send regularly.', 'finding new areas which need the bicycles.', 'charging for the bicycles it sends abroad.', 'getting the second-hand bikes from the rich.', 'A', 28, 'L', v_listening_part3_id),
            ('What does Dan say about the town of Rivas?', NULL, 'It has received the greatest number of bikes.', 'It has almost as many bikes as Amsterdam.', 'Its economy has been totally transformed.', 'Everyone there owns a bicycle.', 'C', 29, 'L', v_listening_part3_id),
            ('What problem did the charity face in August 2000?', NULL, 'It couldn''t meet its overheads.', 'It had to delay sending the bikes.', 'It was criticized in British media.', 'It didn''t get enough bikes ready to send.', 'A', 30, 'L', v_listening_part3_id),
            ('According to the speaker, the main cause of back pain in women is', NULL, 'pregnancy.', 'osteoporosis.', 'lack of exercise.', 'too much exercise.', 'B', 31, 'L', v_listening_part3_id),
            ('As treatment for back pain the Clinic mainly recommends', NULL, 'pain killers.', 'relaxation therapy.', 'exercise routines.', 'bed rest.', 'B', 32, 'L', v_listening_part3_id),
            ('The back is different from other parts of the body because', NULL, 'it is usually better at self-repair.', 'a back injury is usually more painful.', 'its response to injury often results in more damage.', 'it is worse if we keep the back as immobile as possible.', 'C', 33, 'L', v_listening_part3_id),
            ('Bed rest is advised', NULL, 'for a maximum of two days.', 'for less than two days.', 'for pain lasting more than two days.', 'for extreme pain only.', 'A', 34, 'L', v_listening_part3_id),
            ('Being overweight', NULL, 'is a major source of back pain.', 'worsens existing back pain.', 'reduces the effectiveness of exercise.', 'is the only cause of back pain.', 'B', 35, 'L', v_listening_part3_id);

        --- READING QUESTIONS (1-40) ---
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer, explanation, question_number, type, part_id)
        VALUES
            -- Passage 1
            ('The writer says that baseball..', 'is played only in America.', 'is not popular in countries like Japan.', 'started in South America.', 'is becoming more popular all over the world.', 'D', 'Bài đọc nêu "That, however, is slowly changing... more and more countries are putting together teams" (Tuy nhiên điều đó đang thay đổi... ngày càng nhiều quốc gia lập đội), cho thấy bóng chày đang trở nên phổ biến hơn trên toàn thế giới.', 1, 'R', v_reading_part1_id),
            ('According to the text, baseball is played in more and more countries because', 'it is an exciting game.', 'it is included in the Olympic Games.', 'Many American people live there.', 'It is easy to play.', 'B', 'Lý do được đưa ra là "Since baseball is an Olympic sport" (Vì bóng chày là một môn thể thao Olympic).', 2, 'R', v_reading_part1_id),
            ('Which sentence isn''t true about baseball?', 'It was first played during the 1850s.', 'It is an Olympic sport.', 'The rules have changed quite a lot over the years.', 'It started in New York.', 'C', 'Bài đọc nói "It has changed a little bit... but the basic game remains the same" (Nó thay đổi một chút... nhưng cơ bản vẫn giữ nguyên). Do đó, câu C nói rằng luật chơi thay đổi "quite a lot" (khá nhiều) là KHÔNG đúng.', 3, 'R', v_reading_part1_id),
            ('Which piece of equipment is not mentioned in the text?', 'bat', 'ball', 'glove', 'mask', 'D', 'Bài đọc liệt kê: bat (gậy), ball (bóng), glove (găng tay). Không nhắc đến "mask" (mặt nạ).', 4, 'R', v_reading_part1_id),
            ('In which space (marked (A), (B), (C) and (D) in the passage) will the following sentence fit? Players wear shoes with spikes to help them run, just as football players do, and a baseball cap, which is something everyone is familiar with!', '(A)', '(B)', '(C)', '(D)', 'B', 'Câu cần điền nói về giày và mũ (trang phục/dụng cụ). Vị trí (B) nằm ngay sau câu giới thiệu về "Baseball gear" (Dụng cụ/Trang phục bóng chày).', 5, 'R', v_reading_part1_id),
            ('What is the baseball field like?', 'It has an infield, an outfield and a middle field.', 'There are three diamonds on the ground.', 'There are three bases on the diamond.', 'It is usually in an indoor stadium.', 'C', 'Bài đọc mô tả sân đấu: "On the diamond, there are also the three bases" (Trên hình kim cương cũng có 3 gôn).', 6, 'R', v_reading_part1_id),
            ('The game is divided into', 'two halves.', 'nine innings.', 'three bases.', 'an infield and an outfield.', 'B', '"The game of baseball is divided into nine parts, called innings" (Trận đấu bóng chày được chia làm 9 phần, gọi là hiệp).', 7, 'R', v_reading_part1_id),
            ('The object of the game is to', 'catch as many balls as you can.', 'hit the ball the farthest.', 'score the most runs.', 'bat as often as you can.', 'C', 'Mục tiêu là "score the most runs" (ghi được nhiều điểm chạy nhất) để chiến thắng.', 8, 'R', v_reading_part1_id),
            ('What is true about a baseball match?', 'It''s slow.', 'It often takes place on hot summer days.', 'Spectators are not allowed to bring foods to the ballpark.', 'The speed of the match may change suddenly.', 'D', 'Bài đọc mô tả trận đấu có thể diễn ra chậm nhưng sau đó "suddenly have a series of fast and exciting moves" (bất ngờ có những chuỗi chuyển động nhanh và hào hứng).', 9, 'R', v_reading_part1_id),
            ('According to the text, most American people have .............', 'childhood memory at a ballpark.', 'a baseball gear.', 'experience of participating in at least a baseball inning.', 'all of them', 'A', 'Bài đọc nói "nearly everyone''s favourite childhood memory includes a day at the ballpark" (gần như ký ức tuổi thơ yêu thích của mọi người đều bao gồm một ngày ở sân bóng chày).', 10, 'R', v_reading_part1_id),

            -- Passage 2
            ('In the first paragraph, the writer says that athletes today', 'are more popular than in ancient times.', 'are much better than in ancient times.', 'treat the Olympics like a business.', 'can become wealthy through sport.', 'D', 'Đoạn 1 so sánh vận động viên xưa và nay: "could make a lot of money... just like today''s competitors" (có thể kiếm nhiều tiền... giống như vận động viên ngày nay). Tức là họ có thể trở nên giàu có.', 11, 'R', v_reading_part2_id),
            ('What does the word "This" in line 8 refer to?', 'the champion', 'the running race', 'Greece', 'the pentathlon', 'D', 'Từ "This" thay thế cho danh từ được nhắc đến ở câu trước: "athletes competed in the pentathlon" (vận động viên thi đấu môn 5 môn phối hợp).', 12, 'R', v_reading_part2_id),
            ('The ancient pentathlon didn''t test athletes'' abilities to', 'throw things.', 'jump high.', 'run fast.', 'jump far.', 'B', 'Môn 5 môn phối hợp cổ đại gồm: long jump (nhảy xa), discus (ném đĩa), javelin (ném lao), running (chạy), wrestling (đấu vật). Không có "high jump" (nhảy cao).', 13, 'R', v_reading_part2_id),
            ('Lampis of Sparta was', 'the organizer of the first ancient Olympics', 'Emperor Theodosius of Rome', 'the first winner of the ancient Olympics', 'the greatest athlete in history', 'C', 'Lampis of Sparta là "The first winner, in 708 BC" (người chiến thắng đầu tiên năm 708 TCN).', 14, 'R', v_reading_part2_id),
            ('According to the passage, the heptathlon for women', 'became an Olympic event after 1912.', 'similar to the ancient pentathlon.', 'tests the ability to ride a horse.', 'is much easier than the decathlon.', 'A', 'Heptathlon (7 môn phối hợp) cho nữ được "introduced later" (giới thiệu sau này), tức là sau năm 1912 khi Decathlon hiện đại xuất hiện.', 15, 'R', v_reading_part2_id),
            ('How many sporting events were included in the modern decathlon of Stockholm Olympics in 1912?', 'only one', 'five', 'seven', 'ten', 'D', 'Đoạn 3 ghi rõ: "modern decathlon (ten events)" (10 môn phối hợp hiện đại gồm mười nội dung).', 16, 'R', v_reading_part2_id),
            ('What did Bruce Thorpe say about decathlon?', 'It is challenging and requires athletes to have various skills.', 'There''s no need for participants to train hard.', 'It has only seven events.', 'It takes one day to decide the winner.', 'A', 'Bruce Thorpe nói: "It''s very tough and it demands a lot of different skills" (Nó rất khắc nghiệt và đòi hỏi nhiều kỹ năng khác nhau).', 17, 'R', v_reading_part2_id),
            ('What do you have to do to win a gold medal in the decathlon?', 'Score more points than all the other competitors.', 'Beat the other competitors in at least three events.', 'Finish each event in the top three.', 'Complete the events in the right order.', 'A', 'Người chiến thắng là "the person with the most points" (người có nhiều điểm nhất).', 18, 'R', v_reading_part2_id),
            ('What does Bruce say about the events?', 'The 1500 metres should be on the first day.', 'The first day is tougher than the second.', 'The 1500 metres is different from the other events.', 'It looks easier than it actually is.', 'C', 'Bruce nói các môn khác cần tốc độ hoặc sức mạnh, riêng 1500m cần "stamina" (sức bền), nên nó khác biệt và là nỗi ám ảnh.', 19, 'R', v_reading_part2_id),
            ('What is Bruce''s advice for people thinking of becoming decathletes?', 'Get a trainer to guide you.', 'Get up early to start training', 'Take up the heptathlon instead.', 'Try to get a good time in all the events.', 'A', 'Lời khuyên là "join a good club... you need expert help" (tham gia CLB tốt... bạn cần sự giúp đỡ của chuyên gia/huấn luyện viên).', 20, 'R', v_reading_part2_id),

            -- Passage 3
            ('Why did David Cornthwaite decide to skateboard across Australia?', 'He was an experienced skateboarder', 'He wanted to break a world record', 'He was bored with his life and wanted to try something different', 'Somebody gave him a guidebook about Australia', 'C', 'David quyết định đi vì "hated his job... disillusioned... looking for something new" (chán ghét công việc... vỡ mộng... tìm kiếm thứ gì mới mẻ).', 21, 'R', v_reading_part3_id),
            ('The word "disillusioned" in line 5 can be best replaced by', 'disappointed', 'embarrassed', 'fascinated', 'delighted', 'A', '"Disillusioned" (vỡ mộng) trong ngữ cảnh chán nản với công việc mang nghĩa gần nhất với "Disappointed" (thất vọng).', 22, 'R', v_reading_part3_id),
            ('His preparation in Britain was', 'successful, but painful', 'successful, but more time-consuming than planned', 'successful, but more difficult than he had realised', 'unsuccessful because he got injured', 'A', 'Anh ấy hoàn thành chuyến đi ở Anh trong hơn 1 tháng (thành công) nhưng bị "infected blister" (vết phồng rộp nhiễm trùng) gây đau đớn.', 23, 'R', v_reading_part3_id),
            ('What made David fall off his skateboard several times in Australia?', 'thunderstorms in the Outback', 'the trains that race across the Outback', 'the injuries on his feet', 'the wind created by huge lorries going past', 'D', 'Nguyên nhân ngã là "The wind caused by huge road trains... was so powerful" (Gió tạo ra bởi xe tải đường dài quá mạnh).', 24, 'R', v_reading_part3_id),
            ('At times, David felt as though he', 'needed to stop for a while.', 'wanted to give up completely.', 'wanted to get out of the sun.', 'needed a new pair of shoes.', 'A', 'Có những lúc anh ấy nghĩ "I have to rest" (tôi phải nghỉ ngơi), tức là cần dừng lại một chút.', 25, 'R', v_reading_part3_id),
            ('During the journey, where did David sleep at night?', 'in a four-wheel drive vehicle', 'in a tent', 'outdoors on the Nullarbor Plain', 'in the homes of his supporters', 'B', 'Đội hỗ trợ mang theo "camping equipment" (dụng cụ cắm trại), suy ra anh ấy ngủ trong lều (tent).', 26, 'R', v_reading_part3_id),
            ('David fell off his skateboard because', 'he was going too fast his journey', 'he was exhausted and in pain', 'he didn''t see a hole in the road', 'he was thinking about finishing his journey', 'C', 'David ngã khi gần về đích vì "hit a hole" (đâm phải một cái hố) trên đường.', 27, 'R', v_reading_part3_id),
            ('Why does David think surfing is a good thing to do after his journey', 'He can stay close to Brisbane.', 'He''s always wanted to surf on the Gold Coast.', 'He wants to strengthen the top half of his body.', 'He needs to keep his legs strong.', 'C', 'Anh ấy muốn lướt sóng để "build up some much-needed upper body strength" (xây dựng sức mạnh thân trên đang rất thiếu).', 28, 'R', v_reading_part3_id),
            ('What does David hope to do eventually?', 'encourage other people to feel more positive about themselves', 'put his skateboard away', 'return to work as a designer', 'persuade other people to make long-distance journeys', 'A', 'Kế hoạch dài hạn là "give motivational speeches" (diễn thuyết truyền cảm hứng), tức là khuyến khích người khác tích cực hơn.', 29, 'R', v_reading_part3_id),
            ('According to the text, in some days, David plans to skate on', 'Perth', 'Adelaide', 'Melbourne', 'Gold Coast', 'D', 'Bài đọc nói anh ấy dự định "spend the next few days surfing on the Gold Coast". Dù văn bản nói là lướt sóng (surfing) nhưng địa điểm tiếp theo anh ấy hướng đến là Gold Coast.', 30, 'R', v_reading_part3_id),

            -- Passage 4
            ('What do footballers and musicians have in common?', 'Their work abroad earns a lot of praise.', 'They receive too much unfair criticism.', 'They enjoy extremely noisy audiences.', 'They experience tension in their work.', 'D', 'Cả cầu thủ và nhạc sĩ đều làm "stressful jobs" (công việc căng thẳng/áp lực).', 31, 'R', v_reading_part4_id),
            ('What are we told about Rod Franks?', 'He used to be the director of a football club.', 'He switched from one career to another.', 'He used to be a professional trumpeter.', 'He disliked his original choice of career.', 'B', 'Rod Franks bắt đầu ở CLB bóng đá rồi "changed direction" (đổi hướng) sang chơi kèn. Tức là chuyển nghề.', 32, 'R', v_reading_part4_id),
            ('Before joining London Symphony Orchestra, Rod Franks worked for', 'a football club', 'a travel agency', 'a consulting firm', 'an event organizing firm', 'A', 'Trước khi chơi nhạc, ông ấy làm việc tại "Leeds United Football Club" (Câu lạc bộ bóng đá Leeds United).', 33, 'R', v_reading_part4_id),
            ('The word "principal" in line 4 can be best replaced by', 'original', 'main', 'prime', 'initial', 'B', '"Principal" trong chức danh nghề nghiệp nghĩa là người đứng đầu/chính, đồng nghĩa với "Main".', 34, 'R', v_reading_part4_id),
            ('The LSO began playing abroad', 'only fairly recently.', 'over a hundred years ago.', 'when it was first set up.', 'when it needed money.', 'C', 'Dàn nhạc bắt đầu lưu diễn (playing away) "since it was formed" (từ khi nó được thành lập).', 35, 'R', v_reading_part4_id),
            ('Orchestras have to travel abroad', 'to play with foreign conductors.', 'to record with foreign companies.', 'to make themselves better known.', 'to record with new solo players.', 'C', 'Phải đi lưu diễn để có "international reputation" (danh tiếng quốc tế), tức là để làm mình nổi tiếng hơn (make themselves better known).', 36, 'R', v_reading_part4_id),
            ('What does ''It'' in line 15 refer to?.', 'organising a number of recordings', 'visiting the most important markets', 'the expense of touring in a country', 'providing more than just concerts', 'D', '"It" thay thế cho ý tưởng ở câu trước: "create an event, not just provide a series of concerts" (tạo ra một sự kiện, chứ không chỉ cung cấp chuỗi hòa nhạc).', 37, 'R', v_reading_part4_id),
            ('Sue Mallet''s arrangements for the LSO can be', 'affected by external circumstances.', 'made difficult by awkward players.', 'spoilt by overlooking tiny details.', 'spoilt by very careless planning.', 'A', 'Kế hoạch của Sue Mallet đôi khi bị ảnh hưởng bởi "events sometimes take an upper hand" (sự cố bất ngờ chiếm ưu thế - như nhầm lịch, xe hỏng...), tức là các yếu tố bên ngoài (external circumstances).', 38, 'R', v_reading_part4_id),
            ('What does the phrase ''with scientific accuracy'' (line 18) suggest about Sue Mallet''s planning?', 'It''s very neat and tidy...', 'Her figures are correct.', 'She used to be a scientist.', 'The details are excellent.', 'D', 'Cụm từ "scientific accuracy" (độ chính xác khoa học) ám chỉ việc lập kế hoạch cực kỳ tỉ mỉ, chi tiết và xuất sắc.', 39, 'R', v_reading_part4_id),
            ('According to the writer, what made a certain moment ''unforgettable'' (line 23)?', 'the fact that the orchestra stood up', 'an individual''s appreciation', 'the enthusiastic applause', 'the fact that a message was in English', 'B', 'Khoảnh khắc khó quên là khi một bà cụ viết thư tay khen ngợi. Đó là sự trân trọng của một cá nhân (an individual''s appreciation).', 40, 'R', v_reading_part4_id);
    END
$$;