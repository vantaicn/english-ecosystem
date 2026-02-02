-- ================================================================================= --
-- SCRIPT TO INSERT VSTEP TEST 02/05
-- Đảm bảo đầy đủ nội dung: Đề bài, Transcript, Passage, Đáp án và Giải thích.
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

        -- IDs cho các phân phần (Sections)
        v_listening_section_id INTEGER;
        v_reading_section_id   INTEGER;
        v_writing_section_id   INTEGER;
        v_speaking_section_id  INTEGER;

        -- IDs cho các phần (Parts)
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
        -- SECTION 1: KHỞI TẠO TEST VÀ TOPICS
        -- ================================================================================= --

        INSERT INTO tests (name, test_label)
        VALUES ('VSTEP Sample Test 02/05', 'VSTEP')
        RETURNING id INTO v_test_id;

        -- Writing & Speaking Topics
        INSERT INTO topics (name, type) VALUES ('Email Reply to Daisy regarding Ha Long Bay trip', 'QUESTION') RETURNING id INTO v_topic_w1_id;
        INSERT INTO topics (name, type) VALUES ('Human workforce replaced by machinery', 'QUESTION') RETURNING id INTO v_topic_w2_id;
        INSERT INTO topics (name, type) VALUES ('Weather and Childhood Games', 'QUESTION') RETURNING id INTO v_topic_s1_id;
        INSERT INTO topics (name, type) VALUES ('Choosing a holiday type (Beach, Climbing, Sight-seeing)', 'QUESTION') RETURNING id INTO v_topic_s2_id;
        INSERT INTO topics (name, type) VALUES ('Music education in schools', 'QUESTION') RETURNING id INTO v_topic_s3_id;

        -- ================================================================================= --
        -- SECTION 2: KHỞI TẠO SECTIONS
        -- ================================================================================= --

        INSERT INTO vstep_sections (duration_minutes, name, skill, test_id) VALUES (40, 'Listening', 'L', v_test_id) RETURNING id INTO v_listening_section_id;
        INSERT INTO vstep_sections (duration_minutes, name, skill, test_id) VALUES (60, 'Reading', 'R', v_test_id) RETURNING id INTO v_reading_section_id;
        INSERT INTO vstep_sections (duration_minutes, name, skill, test_id) VALUES (60, 'Writing', 'W', v_test_id) RETURNING id INTO v_writing_section_id;
        INSERT INTO vstep_sections (duration_minutes, name, skill, test_id) VALUES (12, 'Speaking', 'S', v_test_id) RETURNING id INTO v_speaking_section_id;

        -- ================================================================================= --
        -- SECTION 3: NỘI DUNG WRITING & SPEAKING
        -- ================================================================================= --

        --- WRITING ---
        INSERT INTO vstep_writing_parts (part_number, description, sample, topic_id, section_id)
        VALUES ('1',
                'You should spend about 20 minutes on this task.
You live in Ho Chi Minh city. You just took a trip to Ha Long Bay with an English friend named Daisy. You received an email from her after she returned to London. Read part of her email below.

I hope you like the photos we took in Ha Long Bay. Did you get home all right?
I''m back at work now, but it''s a bit difficult to start again. I wish we were still on holiday.
Why don''t we plan another trip this spring if you''ve got time and money? Any suggestions where we could go?
Daisy

Write a reply to Daisy. In your email, you have to tell her that you really like the photos and the time you got together, describe a problem you had at the airport to her and suggest the time and place for the next trip.
You should write at least 120 words.
',
                'Dear Daisy,
It was so wonderful to hear from you! Thank you so much for the photos; they are absolutely stunning and perfectly capture the unforgettable moments we shared in Ha Long Bay. Although I made it home, I encountered a frustrating issue at the airport. I accidentally misplaced my carry-on bag at the security checkpoint, which caused a lot of stress before I finally recovered it.
I completely understand how hard it is to get back into the work routine. Planning a new trip for this spring sounds like a fantastic idea to keep our spirits up. I suggest we visit Sapa in April. The terraced rice fields are breathtaking during that season, and the weather is ideal for trekking. Since we both enjoy nature, it would be a perfect destination.
I can’t wait to hear your thoughts on this. Take care!
Warm regards, (Name)',
                v_topic_w1_id, v_writing_section_id),
               ('2',
                'You should spend about 40 minutes on this task.
Write about the following topic:
Recent advances in technology leads the fact that human workforce is gradually replaced with machinery.
What are some problems caused by this trend, and how could they be dealt with?
Give reasons for your answer and include any relevant examples from your own experience or knowledge.

You should write at least 250 words.',
                'The rapid advancement of technology has led to an increasing trend of machinery replacing the human workforce. While this shift enhances productivity, it also triggers several socio-economic issues that require effective solutions.
The most significant problem is the rise in unemployment rates, particularly in manufacturing and manual labor sectors. As automation becomes more cost-effective, many low-skilled workers face the risk of being redundant. Furthermore, this trend can widen the gap between the rich and the poor, as those who own the technology become wealthier while traditional workers struggle to earn a living.
To address these challenges, a multifaceted approach is necessary. Governments should implement policies that encourage lifelong learning and vocational retraining. By subsidizing education in fields like information technology and creative industries, the workforce can transition into roles that machines cannot easily replicate. Additionally, businesses should focus on "human-machine collaboration" rather than total replacement, ensuring that technology serves to assist humans rather than eliminate their roles entirely.
In summary, the transition toward an automated economy presents serious challenges such as job displacement. However, through proactive education and supportive government policies, society can successfully navigate this change.',
                v_topic_w2_id, v_writing_section_id);

        --- SPEAKING ---
        INSERT INTO vstep_speaking_parts (part_number, name, description, transcript_sample, topic_id, section_id)
        VALUES ('1', 'Social Interaction',
                'Let''s talk about weather:
    - What kind of weather do you like?
    - Does weather affect your mood/ feeling?
    - What do you usually do in hot/ cold weather?

Let''s talk about your favorite childhood game.
    - What game(s) did you enjoy playing when you were a child?
    - Who did you play with?
    - Did you need any skills to play the game?','Weather:
    - I have a strong preference for mild weather, particularly the crisp autumn days. I find the cool breeze and low humidity to be incredibly refreshing. It’s the perfect condition for outdoor activities without breaking a sweat.
    - Absolutely, I believe the weather has a profound impact on my emotional state. Bright, sunny days tend to uplift my spirits and make me feel productive. Conversely, gloomy, overcast days often make me feel a bit lethargic or down in the dumps.
    - When it''s scorching hot, I tend to seek refuge indoors with air conditioning or head to the swimming pool to cool off. On the other hand, in freezing weather, I love nothing more than cozying up with a warm blanket and a cup of hot cocoa to read a book.

Childhood Games:
    - Looking back, I hold fond memories of playing hide-and-seek. It was a classic game that never got old. The thrill of finding the perfect hiding spot and the anticipation of being found was purely exhilarating for a child.
    - I mainly played with my siblings and the neighborhood kids. We had a close-knit group, and every evening after school, we would gather in the local park or alleyway. It was a great way to strengthen our bonds.
    - It didn''t require any technical expertise, but it definitely demanded a certain level of stealth and agility. You had to be quiet as a mouse to avoid detection and quick on your feet if you needed to make a run for ''base''. It also encouraged strategic thinking to find the best spots.
',
                v_topic_s1_id, v_speaking_section_id),
               ('2', 'Solution Discussion',
                'Situation: You are planning your holiday. There are three suggestions: a beach holiday, a climbing holiday, and a sight-seeing holiday. Which do you think is the best choice for you?',
                'From my perspective, a beach holiday would be the most ideal option among the three suggestions. The primary reason is that it provides a perfect opportunity for relaxation and stress relief after a long period of work. While a climbing holiday might be too physically demanding and a sight-seeing holiday can be exhausting due to the packed itinerary, a beach trip offers a balance of leisure and water activities. Thus, it is the most suitable way to recharge my batteries.',
                v_topic_s2_id, v_speaking_section_id),
               ('3', 'Topic Development',
                'Topic: Music should be taught in schools.
    - Can be relaxing.
    - Improves memory.
    - Helps develop language and reasoning.
    - [Your own idea]
Follow-up questions:
    - Should children be encouraged to learn music early?
    - Do you agree that music can change people''s moods/ feelings?
    - How would life be like without music?',
                'It is widely recognized that music education plays a vital role in the school curriculum. Firstly, music serves as a therapeutic tool that helps students alleviate academic pressure. Secondly, learning to play an instrument or read music significantly enhances cognitive functions, particularly memory. Furthermore, music aids in the development of language and reasoning skills by improving auditory processing. In conclusion, integrating music into education contributes to the well-rounded development of children.',
                v_topic_s3_id, v_speaking_section_id);

        -- ================================================================================= --
        -- SECTION 4: LISTENING TRANSCRIPTS & PARTS
        -- ================================================================================= --

        -- Part 1: Short Announcements
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Short Announcements',
                '1. Hello, this is Gloria with Dr. Baum''s office. This is a reminder of your dental appointment for Thursday, May 22, at 1:00 p.m. Since you have several cavities to fill, please allow yourself at least three hours for the visit.
2. Because the South Tower is undergoing renovations, the design team meeting scheduled for tomorrow morning has been moved to the North Tower conference room on the 12th floor. The meeting will still be held at 10:00.
3. Unfortunately, I must report that domestic sales have dropped by 17 percent over the last two quarters. Although the sluggish domestic economy is a factor, the primary cause of this worrying development is increasing competition in the retail clothing sector.
4. This weekend is the first outing of the in-line skating club for this season. Remember, you are not allowed to skate with the club unless you wear an approved safety helmet. You can ask Rea, the safety coordinator, if you are unsure about your gear.
5. As a woman and sports announcer, I''m often approached about giving speeches on women in sports.
6. Ricardo will be here in the U.S. for three months observing some of the managerial techniques and procedures we use at this office.
7. In order to improve customer service, we will be initiating a customer satisfaction survey. The survey will focus on several different areas, including courtesy and promptness by waiters or waitresses, cleanliness, and food quality and selection.
8. Investor confidence was bolstered by government data indicating inflation rose by barely two tenths of one percent last quarter, meaning that the National Bank is unlikely to raise interest rates.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, section_id)
        VALUES ('uploads/audios/vstep_tests/test9/p1.mp3', '1', v_listening_tran1_id, v_listening_section_id)
        RETURNING id INTO v_listening_part1_id;

        -- Part 2: Conversations
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Copier', 'W: Our copier has been acting strangely today. Could you come and take a look at it for us? M: Okay, but did you check to see if any paper is jammed inside? W: Yes, I did, but that''s not the problem. I think the problem may be more serious. M: All right, but I have to run across town this morning to fix a machine there, so I don''t think I can make it to your office until after lunch.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Library', 'W: Hi, there. I''m having trouble finding this certain book on medieval German nobility. M: Let me check on the computer. Hmm ... it appears that we don''t have it. W: Oh, no. It was really important for an essay I''m working on right now. M: Well, we have a central computer system that is connected to the other university libraries in the state. I can search them all to see where your book is, then order it from the nearest university. You could borrow it from another library. W: That would be great. How long will it take? M: We can usually get a book here in two or three days. But the lending period is shorter than for a normal book - only 10 days instead of two weeks. Not for up to five books. Any more than that, and you would have to pay a small service charge.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('James', 'M: What''s the matter, Jane? W: Oh, I was supposed to meet James for a study session at 4, but he''s late. M: James is like that. I always give myself an extra 15 minutes or so whenever I have an appointment with him. W: That''s not a bad idea. I remember once he was actually late for the exam. Nearly 20 minutes late. W: It''s about time. M: How long are you guys planning on studying? W: Pretty late. We have a big chemistry test tomorrow and I''m really behind.')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test9/p2.mp3', '2', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part2_id;

        -- Part 3: Talks
        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Paper Extension', 'W: Can you believe Professor Kensington postponed the due date for the term paper this morning? M: Yeah, it was crazy! I''ve been spending days and nights in the computer lab writing up that paper. W: Jessica and I stayed up half the night trying to finish it. M: You had Jessica to help you? At least you had someone to proofread. M: Well, as much as I''m unhappy with his last-minute decision, I think he did it so that we could have one more chance to look over our work. Besides, an extension of two days isn''t going to change anything drastic. W: I''m handing it in after the next class.')
        RETURNING id INTO v_listening_tran1_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Chemistry Experiment', 'W: Professor Atkins, could I get some help with my chemistry lab? P: Certainly, Julie. W: I tried the latest experiment by myself... but I seem to come up with really different results from what the textbook indicates. P: I''d expect your answer to be within 4 or 5% off the textbook. W: My answer was nearly 10% off. P: I''m sorry, but that would be a problem. I would have to lower your grade significantly. W: I guess I''m going to have to redo it. P: Very good. Before you start the experiment, wipe the test tubes with alcohol.')
        RETURNING id INTO v_listening_tran2_id;

        INSERT INTO vstep_listening_part_transcript (topic, transcript)
        VALUES ('Alaska', 'We''ll be looking into the largest state in America, Alaska. Alaska has a greater land area than California and Texas combined. Now, although there are many cities in Alaska, the population is so low that an average number of students in a middle school classroom is only about 10. Alaskans rely heavily on airplanes for transportation. Your textbook describes the explosion of the Alaskan volcano Mount Katmai in the early 20th century as one of the most famous. Anyway, earthquakes ... these occasional earthquakes generate seismic sea waves, called tsunamis.')
        RETURNING id INTO v_listening_tran3_id;

        INSERT INTO vstep_listening_parts (audio_url, part_number, paragraph1, paragraph2, paragraph3, section_id)
        VALUES ('uploads/audios/vstep_tests/test9/p3.mp3', '3', v_listening_tran1_id, v_listening_tran2_id, v_listening_tran3_id, v_listening_section_id)
        RETURNING id INTO v_listening_part3_id;

        -- ================================================================================= --
        -- SECTION 5: READING PASSAGES
        -- ================================================================================= --

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('1', 'Food Allergies',
                'Scientists do not yet thoroughly understand just how the body of an individual becomes sensitive to a substance that is harmless or even wholesome for the average person. Milk, wheat, and egg, for example, rank among the most healthful and widely used foods. Yet these foods can cause persons sensitive to them to suffer greatly. At first, the body of the individual is not harmed by coming into contact with the substance. After a varying interval of time, usually longer than a few weeks, the body becomes sensitive to it, and an allergy has begun to develop.
Sometimes it''s hard to figure out if you have a food allergy, since it can show up so many different ways. Your symptoms could be caused by many other problems. You may have rashes, hives, joint pains mimicking arthritis, headaches, irritability, or depression. The most common food allergies are to milk, eggs, seafood, wheat, nuts, seeds, chocolate, oranges, and tomatoes. Many of these allergies will not develop if these foods are not fed to an infant until her or his intestines mature at around seven months. Breast milk also tends to be protective.
Migraines can be set off by foods containing tyramine, phenethylamine, monosodium glutamate, or sodium nitrate. Common foods which contain these are chocolate, aged cheeses, sour cream, red wine, pickled herring, chicken livers, avocados, ripe bananas, cured meats, many Oriental and prepared foods (read the labels!). Some people have been successful in treating their migraines with supplements of B-vitamins, particularly B6 and niacin.
Children who are hyperactive may benefit from eliminating food additives, especially colorings, and foods high in salicylates from their diets. A few of these are almonds, green peppers, peaches, tea, grapes. This is the diet made popular by Benjamin Feingold, who has written the book Why Child is Hyperactive. Other researchers have had mixed results when testing whether the diet is effective.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part1_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('2', 'Women Entrepreneurs',
                'Until recently, most American entrepreneurs were men. Discrimination against women in business, the demands of caring for families, and lack of business training had kept the number of women entrepreneurs small. Now, however, businesses owned by women account for more than $40 billion in annual revenues, and this figure is likely to continue rising throughout the 1990s. As Carolyn Doppelt Gray, an official of the Small Business Administration, has noted, "The 1970s was the decade of women entering management, and the 1980s turned out to be the decade of the woman entrepreneur."
What are some of the factors behind this trend? For one thing, as more women earn advanced degrees in business and enter the corporate world, they are finding obstacles. Women are still excluded from most executive suites. Charlotte Taylor, a management consultant, had noted, "In the 1970s women believed if they got an MBA and worked hard they could become chairman of the board. Now they''ve found out that isn''t going to happen, so they go out on their own."
In the past, most women entrepreneurs worked in "women''s" fields—cosmetics and clothing, for example. But this is changing. Consider ASK Computer Systems, a $22-million-a-year computer software business. It was founded in 1973 by Sandra Kurtzig, who was then a housewife with degrees in math and engineering. When Kurtzig founded the business, her first product was software that let weekly newspapers keep tabs on their newspaper carriers and her office was a bedroom at home, with a shoebox under the bed to hold the company''s cash. After she succeeded with the newspaper software system, she hired several bright computer-science graduates to develop additional programs. When these were marketed and sold, ASK began to grow. It now has 200 employees, and Sandra Kurtzig owns $66.9 million of stock.
Of course, many women who start their own businesses fail, just as men often do. They still face hurdles in the business world, especially problems in raising money; the banking and finance world is still dominated by men, and old attitudes die hard. Most businesses owned by women are still quite small. But the situation is changing; there are likely to be many more Sandra Kurtzigs in the years ahead.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part2_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('3', 'Symbiosis',
                'Symbiosis is a close ecological relationship between two dissimilar organisms. They assist each other with feeding, defending, and reproducing. In symbiosis, at least one of the pair benefits from the relationship. The other may be injured (parasitism), unaltered (commensalism), or may also benefit (mutualism).
An interesting mutually dependent relationship exists between the pine and the pinon jay. Blue pinon jays settle on the tops of pine trees and pick at the dark round seeds from the sticky cones. They store the seeds in their throats, fly off and hide them somewhere, and then return to repeat the process again. It seems the reproductive cycle of a pine jay corresponds with the ripening of the pine''s seed. Similarly, the pine is dependent on the pinon jays for distribution of the seeds. Seeds are stored in the bark of a tree or in the ground. Using their long bills, pinon jays plant and store them for later consumption. Their throats can expand to hold a large number of seeds; one pinon jay has been reported carrying 50 seeds in one trip. After they have planted the seeds, they return to eat them. Using their bills like a woodpecker, they hammer the seed until the shell breaks. Any unrecovered nuts are then grown into new trees. This fascinating relationship has been ongoing for thousands of years.
When both species benefit each other, this is called mutualism. An example of mutualism is a plant and fungi. The fungus occupies the cortex cells of the secondary roots of the plant. This relationship is called a ''mycorrhiza.'' It helps the plant absorb inorganic nitrogen and phosphorus from the soil. Some fungi also produce antibiotics which may prevent the invasion of parasitic fungi and bacteria. Another example of mutualism is pollination. Bees carry pollen from one plant to the next when they seek out plants for nectar. They feed themselves on the nectar, and the plants reproduce after fertilization by the pollen from other plants.
Mutualism can also bring together two very different organisms, for example, a buffalo and an ox bird. These birds journey on the backs of African buffalo eating their parasites. The bird receives food, and the buffalo is rid of irritating insects. There are also a number of fish that provide an excellent example of mutualism. Known as ''cleaner fish,'' these fish get rid of parasites and dead skin found on other fish. The best-known example is the ''cleaner wrasse,'' which dwells in the Pacific and Indian oceans. They clean large predatory fish by eating tissue and parasites off their skin. This relationship provides food and protection for the wrasse and several health benefits for the other fish.
The other two types of symbiosis, besides mutualism, are commensalism and parasitism. [A] Commensalism refers to a symbiotic relationship where one organism eats the unused food of another. [B] One benefits, but the other is not affected. Examples include the remora and the shark. The remora attaches itself to the shark, when the shark feeds itself, the remora picks up scraps. [C] One example of commensalism in humans is bacteria living in our intestines that feed on food in our gut. [D]
In parasitism, one organism benefits and the other is harmed. Parasites live off the body of other organisms and receive nourishment from their tissues, while also inflicting damage on their hosts. Plants are parasitized by bacteria, fungi, and a handful of other plants. Parasites cause harm by entering the tissue of the host for their own nutritional benefit. None of these relationships are fixed, and it is likely that what starts as a parasitic relationship may gradually evolve into a mutualistic one. For example, in 1966, amebas were discovered that had become infected with bacteria. However, after five years, it was found that the core of the amebas had become dependent on the bacteria; thus, parasitism had evolved into mutualism. Unfortunately, the inverse is also possible; mutualistic associations may evolve into parasitic ones.',
                v_reading_section_id)
        RETURNING id INTO v_reading_part3_id;

        INSERT INTO vstep_reading_parts (part_number, topic, passage, section_id)
        VALUES ('4', 'Earth''s Layers',
                'Earth has several distinct layers; the outermost of these is the crust, which has an inconsistent thickness of 35-70 km in the continents and 5-10 km in the ocean basins. The second layer is known as the mantle, which is about 2900 km thick, and divided into an upper and lower mantle. Most of Earth''s internal heat is situated here. The upper mantle has an area known as the low-velocity zone, where secondary waves decrease rapidly and then gradually increase.
The last layer is the core. This is a thick ball of iron and nickel divided into two layers, the inner core and the outer core. The inner core is solid, whereas the outer core is so hot that the metal is always molten. However, because the force at the inner core is so immense, it cannot melt. Due to Earth''s rotation, the outer core spins around the inner core, which causes the Earth''s magnetism. The inner core consists of iron, nickel and other elements, probably a mix of carbon, oxygen, sulphur, silicon, and potassium. The temperature is extremely high, and due to pressure, the core is solid. Because the outer core is liquid, mainly consisting of iron, nickel and about 10% oxygen and sulphur, here the temperature is not as high.
Both the outer and inner cores together create the Earth''s magnetism. The core has a huge influence on Earth. Because it is so hot, it radiates a natural heat to the upper layers, setting off a current of heat, which in turn causes the movement of the tectonic plates. Because of Earth''s rotation, the outer core spins, but the inner core does not because it is solid. This provides a sort of dynamo effect and causes the Earth''s magnetic force.
A seismic wave is a wave that travels through Earth; it is often the result of a tectonic earthquake. There are two kinds of seismic waves, "body waves" and "surface waves." Body waves travel through the center of Earth, following ray paths which are bent by the unstable density and stiffness of Earth''s interior. These differ according to temperature, phase, and structure. Body waves send out the first tremors of an earthquake as well as any later ones.
There are two kinds of body waves, "primary" and "secondary" waves. Primary waves are compression waves, meaning the ground is alternately compressed and expanded in the direction of propagation. These waves can travel slightly faster through solids than secondary waves can, and are also able to travel through any type of material. Through air, they take the form of sound waves and so travel at the speed of sound. Primary waves, when created by an earthquake, are less destructive than sound waves due to their minor amplitudes.
Secondary waves are tilted waves; in other words, the ground is shifted vertically in the direction of transmission. Here, the ground moves from one side to the other. Secondary waves are only able to travel through solids, not liquids or gases, and thus are unable to travel through Earth''s core. Primary waves are faster than secondary waves. Primary and secondary waves are usually produced by earthquakes and volcanoes.
Surface waves are comparable to water waves traveling just under Earth''s surface. They travel at slower speeds than body waves. Surface waves can be the most devastating type of seismic wave due to their low frequency, long duration, and large amplitude. In theory, they are understood as a system which relates to primary and secondary waves.
[A] The moment an earthquake occurs, seismographs try to record its primary and secondary waves, but often they cannot detect the secondary waves of a distant earthquake. [B] This may be due to the fact that secondary waves are unable to pass through liquids. [C] This information about wave travel helps scientists determine the internal structure of the planet. [D]',
                v_reading_section_id)
        RETURNING id INTO v_reading_part4_id;

        -- ================================================================================= --
        -- SECTION 6: INSERT MULTIPLE CHOICE QUESTIONS (LISTENING & READING)
        -- ================================================================================= --

        --- LISTENING QUESTIONS (1-35) ---
        INSERT INTO multiple_choice_questions (question, explanation, option_a, option_b, option_c, option_d, correct_answer, question_number, type, part_id)
        VALUES
            -- Part 1
            ('Who is probably talking on the phone?',
             '1. Hello, this is Gloria with Dr. Baum''s office. This is a reminder of your dental appointment for Thursday, May 22, at 1:00 p.m. Since you have several cavities to fill, please allow yourself at least three hours for the visit.', 'Receptionist at hotel', 'Receptionist at dentist''s', 'Travel agent', 'Real estate agent', 'B', 1, 'L', v_listening_part1_id),
            ('Why has the meeting been relocated?',
             '2. Because the South Tower is undergoing renovations, the design team meeting scheduled for tomorrow morning has been moved to the North Tower conference room on the 12th floor. The meeting will still be held at 10:00.','Building renovated', 'North Tower painted', 'South Tower sold', 'North Tower spacious', 'A', 2, 'L', v_listening_part1_id),
            ('Main cause of decreased domestic sales?',
             '3. Unfortunately, I must report that domestic sales have dropped by 17 percent over the last two quarters. Although the sluggish domestic economy is a factor, the primary cause of this worrying development is increasing competition in the retail clothing sector.','Weak economy', 'Competition', 'Retail clothing sector', 'Domestic economy', 'B', 3, 'L', v_listening_part1_id),
            ('What should listeners do before skating?',
             '4. This weekend is the first outing of the in-line skating club for this season. Remember, you are not allowed to skate with the club unless you wear an approved safety helmet. You can ask Rea, the safety coordinator, if you are unsure about your gear.','Get permission', 'Wear safety equipment', 'Pay fee', 'Membership cards', 'B', 4, 'L', v_listening_part1_id),
            ('What profession does the speaker work in?',
             '5. As a woman and sports announcer, I''m often approached about giving speeches on women in sports.','Sports therapy', 'Sports broadcasting', 'Physical training', 'Sports fashion', 'B', 5, 'L', v_listening_part1_id),
            ('Purpose of Ricardo''s visit?',
             '6. Ricardo will be here in the U.S. for three months observing some of the managerial techniques and procedures we use at this office.','Train staff', 'Oversee project', 'Learn business methods', 'See client', 'C', 6, 'L', v_listening_part1_id),
            ('What kind of business announcement?',
             '7. In order to improve customer service, we will be initiating a customer satisfaction survey. The survey will focus on several different areas, including courtesy and promptness by waiters or waitresses, cleanliness, and food quality and selection.','Gas station', 'Hotel', 'Restaurant', 'Store', 'C', 7, 'L', v_listening_part1_id),
            ('Why has confidence increased?',
             '8. Investor confidence was bolstered by government data indicating inflation rose by barely two tenths of one percent last quarter, meaning that the National Bank is unlikely to raise interest rates.','Increased investment', 'Low inflation', 'Higher production', 'Government data', 'B', 8, 'L', v_listening_part1_id);
            -- Part 2

        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer, question_number, type, part_id)
        VALUES
            ('What is the problem?', 'Path unknown', 'Copier not working', 'Late appointment', 'Can''t go to office', 'B', 9, 'L', v_listening_part2_id),
            ('Who is the man?', 'Mechanic', 'Technician', 'Assistant', 'Coffee owner', 'B', 10, 'L', v_listening_part2_id),
            ('What man asks woman to do?', 'Clinic check-up', 'Turn off machine', 'Check inside paper jam', 'Call another', 'C', 11, 'L', v_listening_part2_id),
            ('When man gets to office?', 'Morning', 'Lunch', 'Afternoon', 'Evening', 'C', 12, 'L', v_listening_part2_id),
            ('Woman''s problem?', 'Lost book', 'Unknown Germany', 'Library lacks book', 'Won''t sign out', 'C', 13, 'L', v_listening_part2_id),
            ('Why woman needs book?', 'For friend', 'For essay', 'Learn computer', 'Collect it', 'B', 14, 'L', v_listening_part2_id),
            ('Man offers to do?', 'Locate from other libraries', 'Ask friends', 'Go to nearest', 'Go to book store', 'A', 15, 'L', v_listening_part2_id),
            ('If borrow more than 5 books?', 'Return earlier', 'Pay service charge', 'Fill form', 'Deposit', 'B', 16, 'L', v_listening_part2_id),
            ('Supposed to meet James?', 'Noon', '4 o''clock', '4:15', '10 o''clock', 'B', 17, 'L', v_listening_part2_id),
            ('Inferred about James?', 'Lazy', 'Punctual', 'Not punctual', 'Busy', 'C', 18, 'L', v_listening_part2_id),
            ('True about man?', 'Friend of Jane/James', 'Teacher', 'Doesn''t know James', 'Irresponsible', 'A', 19, 'L', v_listening_part2_id),
            ('Why Jane appointment?', 'Meet friends', 'Complain', 'Prepare exam', 'Interview', 'C', 20, 'L', v_listening_part2_id),
            -- Part 3
            ('What woman did last night?', 'Studied final', 'Worked on paper', 'Computer lab', 'Turned in early', 'B', 21, 'L', v_listening_part3_id),
            ('True about woman?', 'Extension asked', 'Friend helped', 'Plenty time', 'Completed alone', 'B', 22, 'L', v_listening_part3_id),
            ('Inferred about man?', 'Unhappy', 'Extension unnecessary', 'Understands reasoning', 'Handing in today', 'C', 23, 'L', v_listening_part3_id),
            ('Extension time?', '1 day', '2 days', '1 week', '2 weeks', 'B', 24, 'L', v_listening_part3_id),
            ('Woman probably do next?', 'Revise', 'Talk professor', 'Submit paper', 'Prepare exam', 'C', 25, 'L', v_listening_part3_id),
            ('Who is Atkins?', 'Math teacher', 'Physics teacher', 'Chemistry teacher', 'Lab manager', 'C', 26, 'L', v_listening_part3_id),
            ('Acceptable range?', '4% or 5%', '10%', 'Less than 10%', '45%', 'A', 27, 'L', v_listening_part3_id),
            ('Woman likely do?', 'Redo experiment', 'Ask more time', 'Hand in as is', 'Lower results', 'A', 28, 'L', v_listening_part3_id),
            ('Due day?', 'Tomorrow', 'Next week', 'Tuesday', 'Friday', 'D', 29, 'L', v_listening_part3_id),
            ('Professor advise?', 'More lab time', 'Clean with alcohol', 'Ask help', 'Meet after class', 'B', 30, 'L', v_listening_part3_id),
            ('True about Alaska?', '2nd largest', 'Canada on East', 'Smaller than TX/CA', 'Populous', 'B', 31, 'L', v_listening_part3_id),
            ('Average students?', '10', '15', '20', '25', 'A', 32, 'L', v_listening_part3_id),
            ('Transportation system?', 'Airplanes', 'Ships', 'Railways', 'Highways', 'A', 33, 'L', v_listening_part3_id),
            ('Next class talk?', 'Mt Katmai', 'Airplanes', 'Food import', 'Tsunamis', 'A', 34, 'L', v_listening_part3_id),
            ('Feel about Alaska?', 'Fantastic', 'Not desirable', 'Doesn''t know', 'Peaceful', 'B', 35, 'L', v_listening_part3_id);

        --- READING QUESTIONS (1-40) ---
        INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, correct_answer, explanation, question_number, type, part_id)
        VALUES
            -- Passage 1
            ('The topic of this passage is', 'reactions to foods', 'food and nutrition', 'infants and allergies', 'a good diet', 'A', 'Đoạn văn thảo luận về các phản ứng của cơ thể đối với thực phẩm (dị ứng, đau nửa đầu, tăng động ở trẻ em)', 1, 'R', v_reading_part1_id),
            ('Difficulty in diagnosing allergies is due to', 'vast number of foods', 'lack of treatment', 'similarity of symptoms to other problems', 'prepared formula', 'C', 'Dẫn chứng: "Your symptoms could be caused by many other problems" (Các triệu chứng của bạn có thể do nhiều vấn đề khác gây ra). Điều này làm cho việc chẩn đoán trở nên khó khăn.', 2, 'R', v_reading_part1_id),
            ('Word "symptoms" is closest in meaning to', 'indications', 'diet', 'diagnosis', 'prescriptions', 'A', ' "Symptoms" là các triệu chứng, dấu hiệu cho thấy sự tồn tại của bệnh tật, tương đồng với "indications".', 3, 'R', v_reading_part1_id),
            ('Phrase "set off" is closest in meaning to', 'relieved', 'identified', 'avoided', 'triggered', 'D', 'Trong ngữ cảnh bệnh lý, "set off" có nghĩa là khởi phát hoặc kích hoạt một cơn đau, tương đương với "triggered".', 4, 'R', v_reading_part1_id),
            ('Inferred about babies?', 'Eat almost anything', 'Restricted diet as infants', 'Little benefit breast fed', 'Hyperactive solid too early', 'B', 'Bài đọc khuyên không nên cho trẻ ăn dặm quá sớm cho đến khi đường ruột hoàn thiện ("until... intestines mature at around seven months"), do đó cần một chế độ ăn hạn chế cẩn thận.', 5, 'R', v_reading_part1_id),
            ('Word "hyperactive" means', 'overly active', 'low activity', 'excited', 'inquisitive', 'A', '"Hyperactive" nghĩa là tăng động, mô tả trạng thái hoạt động quá mức bình thường ("overly active").', 6, 'R', v_reading_part1_id),
            ('Reason infants avoid certain foods?', 'Lack of teeth', 'Metabolism', 'Underdeveloped intestinal tract', 'Swallow solid', 'C', 'Dẫn chứng: "until her or his intestines mature at around seven months". Trẻ cần tránh thực phẩm gây dị ứng vì đường ruột chưa phát triển hoàn thiện.', 7, 'R', v_reading_part1_id),
            ('Word "these" refers to', 'additives', 'colorings', 'innutritious', 'high in salicylates', 'D', '"These" đứng ngay sau cụm từ "foods high in salicylates" và trước các ví dụ như "almonds, green peppers...", nên nó thay thế cho nhóm thực phẩm này.', 8, 'R', v_reading_part1_id),
            ('Suggested treatment for migraines?', 'Ripe bananas', 'Avoiding Oriental', 'Sodium nitrate', 'Vitamin B', 'D', 'Dẫn chứng: "treating their migraines with supplements of B-vitamins". Bài viết gợi ý sử dụng vitamin B kết hợp với chế độ ăn phù hợp.', 9, 'R', v_reading_part1_id),
            ('Feingold diet is NOT', 'Verified consistently effective', 'Book form', 'Beneficial hyperactive', 'Eliminate additives', 'A', 'Dẫn chứng: "Other researchers have had mixed results when testing whether the diet is effective" (Các nhà nghiên cứu khác có kết quả lẫn lộn/không đồng nhất). Vậy nó không được xác nhận là luôn có hiệu quả.', 10, 'R', v_reading_part1_id),
            -- Passage 2
            ('Main idea?', 'Better educated', 'Computer lucrative', 'Better at small business', 'Opening more businesses of own', 'D', 'Toàn bộ bài viết tập trung vào xu hướng phụ nữ Mỹ tự mở doanh nghiệp riêng thay vì làm thuê trong các tập đoàn.', 11, 'R', v_reading_part2_id),
            ('Word "excluded" means', 'not permitted in', 'invited', 'decorators', 'charged', 'A', '"Excluded from" có nghĩa là bị loại trừ, không được cho phép gia nhập ("not permitted in").', 12, 'R', v_reading_part2_id),
            ('Detriments EXCEPT', 'Stay home', 'Lacked ability', 'Discrimination', 'Not trained', 'B', 'Bài viết nhắc đến phân biệt đối xử (discrimination), yêu cầu chăm sóc gia đình (caring for families), và thiếu đào tạo (lack of training). Tuy nhiên, bài không nói phụ nữ "thiếu khả năng" (lacked ability) làm việc.', 13, 'R', v_reading_part2_id),
            ('Word "that" refers to', 'chairman of board', 'working hard', 'degrees', 'place for them', 'A', ' "That" thay thế cho ý tưởng ở câu trước: "become chairman of the board" (trở thành chủ tịch hội đồng quản trị).', 14, 'R', v_reading_part2_id),
            ('Taylor believes women in 1970s', 'unrealistic', 'education', 'fewer obstacles', 'hard work', 'A', ' Charlotte Taylor cho rằng phụ nữ những năm 70 tin rằng có bằng MBA và làm việc chăm chỉ là sẽ thăng tiến, nhưng thực tế họ gặp phải "rào cản" (obstacles), cho thấy sự kỳ vọng ban đầu là thiếu thực tế.', 15, 'R', v_reading_part2_id),
            ('Mention "shoebox" to', 'frugality', 'resourcefulness', 'limited financial resources', 'expand', 'C', 'Chi tiết "shoebox under the bed" để đựng tiền mặt của công ty cho thấy quy mô tài chính ban đầu rất khiêm tốn và hạn hẹp.', 16, 'R', v_reading_part2_id),
            ('Word "this" refers to', 'entrepreneurs', 'cosmetics', 'women''s fields', 'stay home', 'C', '"This" thay thế cho toàn bộ ý "working in women''s fields—cosmetics and clothing" ở câu trước đó.', 17, 'R', v_reading_part2_id),
            ('Expression "keep tabs on" means', 'recognize', 'keep records of', 'transportation', 'salaries', 'B', ' "Keep tabs on" là một thành ngữ nghĩa là theo dõi, ghi chép hoặc kiểm soát thông tin ("keep records of").', 18, 'R', v_reading_part2_id),
            ('Businesses owned by women are small because', 'intimate setting', 'money', 'borrowing money difficult', 'fail large', 'C', 'Dẫn chứng ở đoạn cuối: "especially problems in raising money; the banking and finance world is still dominated by men". Phụ nữ khó vay vốn nên doanh nghiệp thường nhỏ.', 19, 'R', v_reading_part2_id),
            ('Future attitude?', 'skeptical', 'optimistic', 'frustrated', 'negative', 'B', 'Tác giả kết luận: "the situation is changing; there are likely to be many more Sandra Kurtzigs in the years ahead", thể hiện thái độ lạc quan (optimistic).', 20, 'R', v_reading_part2_id),
            -- Passage 3
            ('Pinon jay for pine tree?', 'nutrition', 'seed dissemination', 'free parasites', 'larger seeds', 'B', 'Chim pinon jay giúp cây thông phát tán hạt ("dependent on the pinon jays for distribution of the seeds").', 21, 'R', v_reading_part3_id),
            ('Word "corresponds" means', 'matches', 'includes', 'exposes', 'protects', 'A', '"Corresponds with" nghĩa là tương ứng hoặc phù hợp với ("matches"). Chu kỳ sinh sản của chim khớp với lúc hạt thông chín.', 22, 'R', v_reading_part3_id),
            ('How jay store seeds?', 'mouth', 'burying in ground', 'nest', 'new trees', 'B', ' Dẫn chứng: "hide them somewhere... store them in the bark of a tree or in the ground". Những hạt không được ăn sẽ mọc thành cây mới.', 23, 'R', v_reading_part3_id),
            ('Word "It" refers to', 'bacteria', 'mutualism', 'mycorrhiza', 'fungus', 'C', '"It" thay thế cho danh từ "mycorrhiza" (sự kết hợp giữa nấm và rễ cây) được nhắc đến ở câu trước.', 24, 'R', v_reading_part3_id),
            ('Mutual relationship example?', 'Eating parasites', 'Licking', 'Protection', 'Awake', 'A', 'Đoạn 4 nêu ví dụ về chim ox bird ăn ký sinh trùng trên lưng trâu và cá cleaner wrasse ăn mô chết/ký sinh trùng trên cá khác. Đây là hành động làm sạch mang lại lợi ích cho cả hai.', 25, 'R', v_reading_part3_id),
            ('Remora/shark mention to', 'mutualist', 'active picker', 'one benefit from another''s acts', 'suffering', 'C', 'Ví dụ về cá ép (remora) đi theo cá mập để ăn thức ăn thừa minh họa cho mối quan hệ hội sinh (commensalism) – một bên có lợi từ hành động của bên kia mà không gây hại.', 26, 'R', v_reading_part3_id),
            ('Essential in highlighted sentence?', 'Developed creatures', 'Parasites harmful to hosts', 'Selfish animals', 'Depend die', 'B', 'Câu được làm nổi bật nói về ký sinh trùng gây hại cho vật chủ bằng cách xâm nhập mô để lấy dinh dưỡng. Đáp án B phản ánh sát nghĩa nhất.', 27, 'R', v_reading_part3_id),
            ('Word "gradually" means', 'slowly', 'increasingly', 'constantly', 'rapidly', 'A', '"Gradually" có nghĩa là dần dần, từ từ ("slowly").', 28, 'R', v_reading_part3_id),
            ('NOT mutualism?', 'Plant/fungi', 'Pollen', 'Remora/shark', 'Buffalo/ox bird', 'C', 'Như đã giải thích ở câu 26, mối quan hệ giữa remora và shark là "commensalism" (hội sinh), không phải "mutualism" (tương lợi).', 29, 'R', v_reading_part3_id),
            ('Sentence fit?', '[A]', '[B]', '[C]', '[D]', 'D', 'Câu cần thêm nói về vi khuẩn trong ruột người là hoàn toàn an toàn và có thể giúp ích (hội sinh). Vị trí [D] sau ví dụ về vi khuẩn trong ruột là vị trí logic nhất.', 30, 'R', v_reading_part3_id),
            -- Passage 4
            ('Presence of low-velocity zone?', 'frequency', 'fault', 'oscillations', 'above lower crustal boundary', 'D', 'Trong đoạn 1, "low-velocity zone" nằm ở lớp manti trên (upper mantle), ngay phía dưới lớp vỏ (crust).', 31, 'R', v_reading_part4_id),
            ('Word "immense" means', 'compressed', 'dilated', 'immeasurable', 'varied', 'C', '"Immense" nghĩa là cực kỳ lớn, bao la, không thể đo đếm được ("immeasurable").', 32, 'R', v_reading_part4_id),
            ('NOT true about inner core?', 'magnetic', 'molten and liquid', 'pressure', 'iron/nickel', 'B', ' Bài viết nêu: "The inner core is solid" (Lõi trong là chất rắn). Vì vậy, nói nó "luôn nóng chảy và ở dạng lỏng" là sai.', 33, 'R', v_reading_part4_id),
            ('Reason for tectonic movement?', 'Convection of heat', 'Gravitational', 'Magnetic', 'Spinning', 'A', 'Dẫn chứng: "it radiates a natural heat... setting off a current of heat, which in turn causes the movement of the tectonic plates" (Sự đối lưu nhiệt từ lõi gây ra sự di chuyển của các mảng kiến tạo).', 34, 'R', v_reading_part4_id),
            ('Mention "tectonic earthquake" to', 'P waves', 'demonstrate effect seismic', 'understand structure', 'detection', 'B', 'Tác giả nhắc đến động đất kiến tạo để giới thiệu về các loại sóng địa chấn và cách chúng truyền qua các lớp của Trái Đất.', 35, 'R', v_reading_part4_id),
            ('Word "phase" means', 'change', 'period', 'heat', 'construction', 'B', '"Phase" trong ngữ cảnh địa chất và sóng địa chấn thường chỉ một giai đoạn hoặc trạng thái vật chất (period/state).', 36, 'R', v_reading_part4_id),
            ('Word "devastating" means', 'faint', 'destructive', 'productive', 'quiet', 'B', '"Devastating" nghĩa là gây tàn phá khủng khiếp ("destructive").', 37, 'R', v_reading_part4_id),
            ('Essential in highlighted sentence?', 'Secondary waves not detected distance', 'Small', 'Nonlinear', 'P wave powerful', 'A', 'Câu làm nổi bật giải thích rằng máy địa chấn ghi lại cả sóng P và S, nhưng thường không phát hiện được sóng S từ khoảng cách xa vì chúng không đi qua được chất lỏng (lõi ngoài).', 38, 'R', v_reading_part4_id),
            ('Believe about earthquakes?', 'Volcanoes', 'P waves', 'Heat from core', 'No more destructive', 'C', 'Tác giả nhấn mạnh nhiệt độ từ lõi gây ra dòng nhiệt, dẫn đến chuyển động mảng kiến tạo, từ đó gây ra động đất.', 39, 'R', v_reading_part4_id),
            ('Sentence fit?', '[A]', '[B]', '[C]', '[D]', 'D', 'Câu cần thêm đưa ra ví dụ về việc sử dụng sóng S để xác định lõi ngoài là chất lỏng. Vị trí [D] sau khi đã giải thích về đặc tính của các loại sóng là hợp lý nhất để kết luận về ứng dụng khoa học.', 40, 'R', v_reading_part4_id);
    END
$$;