--========= grammar exercise ==============
-- =================================================================
INSERT INTO topics (name, type) VALUES
       ('Daily Routines', 'EXERCISE'),
       ('Weather', 'EXERCISE'),
       ('Food and Drinks', 'EXERCISE'),
       ('Travel', 'EXERCISE'),
       ('Shopping', 'EXERCISE'),
       ('School Life', 'EXERCISE'),
       ('Hobbies', 'EXERCISE'),
       ('Health', 'EXERCISE'),
       ('Jobs and Careers', 'EXERCISE'),
       ('Family', 'EXERCISE'),
       ('Technology', 'EXERCISE'),
       ('Sports', 'EXERCISE'),
       ('Environment', 'EXERCISE'),
       ('Transportation', 'EXERCISE'),
       ('Entertainment', 'EXERCISE'),
       ('Holidays', 'EXERCISE'),
       ('Animals', 'EXERCISE'),
       ('News and Media', 'EXERCISE'),
       ('Culture', 'EXERCISE'),
       ('Future Plans', 'EXERCISE');

-- =========================
-- Topic: Daily Routines (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I wake up at seven o''clock.', 'I wake up at _____ o''clock.', 'seven', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She drinks coffee in the morning.', 'She drinks _____ in the morning.', 'coffee', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He goes to work by bus.', 'He goes to work by _____.', 'bus', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They eat dinner at eight.', 'They eat _____ at eight.', 'dinner', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I read a book before bed.', 'I read a _____ before bed.', 'book', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He usually prepares his own lunch to take to the office.', 'He usually _____ his own lunch to take to the office.', 'prepares', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'After finishing her homework, she relaxes by listening to music.', 'After finishing her homework, she _____ by listening to music.', 'relaxes', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They try to exercise at least three times a week.', 'They try to _____ at least three times a week.', 'exercise', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I have a team meeting every Monday morning to plan the week.', 'I have a team _____ every Monday morning to plan the week.', 'meeting', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She rarely watches TV because she prefers reading.', 'She _____ watches TV because she prefers reading.', 'rarely', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'He dedicates an hour each morning to meditation and mindfulness.', 'He _____ an hour each morning to meditation and mindfulness.', 'dedicates', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Her meticulous planning ensures all household chores are completed efficiently.', 'Her _____ planning ensures all household chores are completed efficiently.', 'meticulous', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Balancing a demanding career with personal commitments requires strict time management.', 'Balancing a _____ career with personal commitments requires strict time management.', 'demanding', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They often procrastinate on tasks they find mundane.', 'They often _____ on tasks they find mundane.', 'procrastinate', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She streamlines her morning routine to maximize her productivity.', 'She _____ her morning routine to maximize her productivity.', 'streamlines', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'He gets dressed.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I walk my dog.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She goes to school.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'We have breakfast.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'They watch TV at night.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I check my emails as soon as I get to the office.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'On weekends, he enjoys catching up on his hobbies.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She commutes for about forty minutes each way.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'They take turns cooking dinner for the family.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'I try to disconnect from work after six p.m.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'He finds it imperative to allocate time for deep work without interruptions.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Her evening is often occupied with professional development courses.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'They adhere to a disciplined regimen to maintain their health.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The synchronization of their schedules is crucial for family cohesion.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'She consciously avoids digital distractions during her morning focus block.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Weather (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'It is cold and windy today.', 'It is cold and _____ today.', 'windy', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I like sunny days.', 'I like _____ days.', 'sunny', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'It rained a lot last night.', 'It _____ a lot last night.', 'rained', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'What is the temperature?', 'What is the _____?', 'temperature', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'It might snow tomorrow.', 'It might _____ tomorrow.', 'snow', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The forecast mentioned a chance of scattered thunderstorms.', 'The forecast mentioned a chance of _____ thunderstorms.', 'scattered', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The humidity is making it feel much hotter than it is.', 'The _____ is making it feel much hotter than it is.', 'humidity', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'A cold front is expected to move in overnight.', 'A cold _____ is expected to move in overnight.', 'front', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We had to cancel the picnic due to the poor weather.', 'We had to _____ the picnic due to the poor weather.', 'cancel', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Visibility is low because of the dense fog.', '_____ is low because of the dense fog.', 'Visibility', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'Meteorologists are predicting record-breaking temperatures this summer.', '_____ are predicting record-breaking temperatures this summer.', 'Meteorologists', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The prolonged drought has had a devastating effect on agriculture.', 'The prolonged _____ has had a devastating effect on agriculture.', 'drought', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This region is susceptible to extreme weather events.', 'This region is _____ to extreme weather events.', 'susceptible', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Atmospheric pressure is dropping, indicating an approaching storm.', '_____ pressure is dropping, indicating an approaching storm.', 'Atmospheric', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The precipitation forecast includes sleet and freezing rain.', 'The _____ forecast includes sleet and freezing rain.', 'precipitation', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The sky is blue.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I need my umbrella.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'It is very hot.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The leaves are falling.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'Do you like the snow?', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The weather has been quite unpredictable lately.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'They issued a severe weather warning for the coastal area.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Temperatures are expected to rise significantly next week.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The city experienced heavy rainfall and flash floods.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'A light breeze is blowing from the west.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'Climate change is exacerbating the frequency of anomalous weather patterns.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The isobar map shows a significant pressure gradient.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'This phenomenon is attributed to shifting ocean currents.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Inconsistencies in the data complicate long-term climate modeling.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The socioeconomic impact of such weather phenomena is profound.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Food and Drinks (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I am hungry.', 'I am _____.', 'hungry', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She likes apples and bananas.', 'She likes _____ and bananas.', 'apples', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He eats rice for dinner.', 'He eats _____ for dinner.', 'rice', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Can I have some water, please?', 'Can I have some _____, please?', 'water', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This soup is very good.', 'This _____ is very good.', 'soup', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'This restaurant is famous for its spicy curry.', 'This restaurant is _____ for its spicy curry.', 'famous', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I am trying to eat a more balanced diet.', 'I am trying to eat a more _____ diet.', 'balanced', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is allergic to peanuts and shellfish.', 'She is _____ to peanuts and shellfish.', 'allergic', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We decided to order dessert after the main course.', 'We decided to order _____ after the main course.', 'dessert', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Have you ever tried traditional Vietnamese pho?', 'Have you ever _____ traditional Vietnamese pho?', 'tried', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The chef is renowned for his innovative fusion cuisine.', 'The chef is _____ for his innovative fusion cuisine.', 'renowned', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'That dish has a complex flavor profile with subtle herbal notes.', 'That dish has a complex _____ profile with subtle herbal notes.', 'flavor', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Nutritional science emphasizes the importance of micronutrients.', '_____ science emphasizes the importance of micronutrients.', 'Nutritional', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The fermentation process enhances the food''s digestibility.', 'The _____ process enhances the food''s digestibility.', 'fermentation', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is a connoisseur of fine wines and artisanal cheeses.', 'He is a _____ of fine wines and artisanal cheeses.', 'connoisseur', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I like bread.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He drinks milk.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'What is for lunch?', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The food is delicious.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I want a sandwich.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'We should buy more groceries on the way home.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She prefers organic vegetables whenever possible.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is experimenting with a new recipe he found online.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'This sauce needs a little more seasoning.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'They enjoyed the atmosphere at the new cafe.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'Gastronomy is the study of the relationship between culture and food.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The restaurant prides itself on sourcing local and sustainable ingredients.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'This culinary technique requires precision and patience.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Many processed foods contain an abundance of sodium and preservatives.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The sommelier recommended a robust red wine to complement the steak.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Travel (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I need to pack my suitcase.', 'I need to _____ my suitcase.', 'pack', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Where is the train station?', 'Where is the _____ station?', 'train', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We bought our tickets online.', 'We bought our _____ online.', 'tickets', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The hotel is near the beach.', 'The hotel is near the _____.', 'beach', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He loves to visit new countries.', 'He loves to visit new _____.', 'countries', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'Our flight was delayed by two hours due to bad weather.', 'Our flight was _____ by two hours due to bad weather.', 'delayed', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'You must show your passport at immigration.', 'You must show your _____ at immigration.', 'passport', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We rented a car to explore the countryside.', 'We _____ a car to explore the countryside.', 'rented', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She booked her accommodation well in advance.', 'She booked her _____ well in advance.', 'accommodation', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'It''s important to have good travel insurance.', 'It''s important to have good travel _____.', 'insurance', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The detailed itinerary includes several guided historical tours.', 'The detailed _____ includes several guided historical tours.', 'itinerary', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Overtourism is becoming a significant issue for many popular destinations.', '_____ is becoming a significant issue for many popular destinations.', 'Overtourism', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He prefers backpacking to immerse himself in the local culture.', 'He prefers backpacking to _____ himself in the local culture.', 'immerse', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Navigating the visa application process can be quite complicated.', '_____ the visa application process can be quite complicated.', 'Navigating', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The consulate requires biometric data for all applicants.', 'The _____ requires biometric data for all applicants.', 'consulate', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I am on vacation.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The plane is big.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is at the airport.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She took a taxi.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I like to travel.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'Checking in online saved us a lot of time at the airport.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'They decided to take a spontaneous trip to the mountains.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'I always try to learn a few basic phrases in the local language.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The tour guide was very knowledgeable about the city''s history.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'We had to go through a security checkpoint.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'Sustainable tourism aims to minimize the negative impacts on the environment.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'His passport has stamps from over fifty different principalities.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Cultural assimilation can be a challenge for long-term expatriates.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The travel advisory warned against all non-essential travel to the region.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Geopolitical instability can severely disrupt international travel plans.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Shopping (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I need to buy some milk.', 'I need to _____ some milk.', 'buy', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The store is closed now.', 'The _____ is closed now.', 'store', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'How much does this cost?', 'How much does this _____?', 'cost', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She paid with a credit card.', 'She paid with a credit _____.', 'card', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They sell shoes and shirts.', 'They sell _____ and shirts.', 'shoes', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I am looking for a gift for my friend''s birthday.', 'I am looking for a _____ for my friend''s birthday.', 'gift', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This item is currently on sale for half price.', 'This item is currently on _____ for half price.', 'sale', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Do you have this in a larger size?', 'Do you have this in a _____ size?', 'larger', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'You need to keep the receipt if you want a refund.', 'You need to keep the _____ if you want a refund.', 'receipt', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Many people prefer online shopping for its convenience.', 'Many people prefer online shopping for its _____.', 'convenience', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The store''s return policy is unnecessarily restrictive.', 'The store''s return _____ is unnecessarily restrictive.', 'policy', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Consumers are increasingly conscious of ethical sourcing.', 'Consumers are increasingly _____ of ethical sourcing.', 'conscious', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He haggled with the vendor to get a better price.', 'He _____ with the vendor to get a better price.', 'haggled', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'That brand is synonymous with luxury and exclusivity.', 'That brand is _____ with luxury and exclusivity.', 'synonymous', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Supply chain disruptions have led to widespread shortages.', 'Supply chain _____ have led to widespread shortages.', 'disruptions', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I like this red dress.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'Where is the cashier?', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'It is too expensive.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I will pay in cash.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The mall is very big.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I am just browsing, thank you.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She returned the jacket because it didn''t fit properly.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'They always compare prices online before buying electronics.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The grocery store was extremely crowded this afternoon.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'This coupon is valid until the end of the month.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The proliferation of e-commerce has transformed the retail landscape.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'That boutique specializes in bespoke, handcrafted leather goods.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Dynamic pricing algorithms adjust costs based on real-time demand.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The warranty for this appliance does not cover accidental damage.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'She is a discerning shopper who values quality over quantity.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: School Life (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I am a student at a big school.', 'I am a _____ at a big school.', 'student', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'My favorite subject is Math.', 'My favorite _____ is Math.', 'subject', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The teacher is very nice.', 'The _____ is very nice.', 'teacher', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We have a test tomorrow.', 'We have a _____ tomorrow.', 'test', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He plays with friends at recess.', 'He plays with friends at _____.', 'recess', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She has to write a long essay for her history class.', 'She has to write a long _____ for her history class.', 'essay', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He joined the basketball team and practices after school.', 'He joined the basketball _____ and practices after school.', 'team', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The university library is a quiet place to study.', 'The university _____ is a quiet place to study.', 'library', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are preparing for their final examinations.', 'They are _____ for their final examinations.', 'preparing', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'You must submit your assignment by the deadline.', 'You must _____ your assignment by the deadline.', 'submit', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The professor''s lecture on quantum physics was fascinating.', 'The professor''s _____ on quantum physics was fascinating.', 'lecture', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is writing her doctoral dissertation on medieval literature.', 'She is writing her doctoral _____ on medieval literature.', 'dissertation', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He was awarded a prestigious scholarship for his academic achievements.', 'He was awarded a _____ scholarship for his academic achievements.', 'prestigious', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The curriculum emphasizes critical thinking and analytical skills.', 'The _____ emphasizes critical thinking and analytical skills.', 'curriculum', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Plagiarism is a serious academic offense with severe consequences.', '_____ is a serious academic offense with severe consequences.', 'Plagiarism', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I like my school.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'We read many books.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'My homework is easy.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The bell is ringing.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'Lunch is at twelve.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I have to give a presentation in my English class tomorrow.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Extracurricular activities are important for personal development.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is struggling to keep up with the coursework.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He applied for an internship to gain practical experience.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The semester ends in three weeks.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The university''s pedagogical approach fosters independent, inquiry-based learning.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'His research proposal was approved by the ethics committee.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'She is a diligent student who consistently achieves high grades.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Interdisciplinary studies are becoming increasingly popular.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He found the prerequisite for the advanced course to be very challenging.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Hobbies (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'My hobby is reading books.', 'My hobby is _____ books.', 'reading', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She likes to paint pictures.', 'She likes to _____ pictures.', 'paint', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He plays the guitar every day.', 'He plays the _____ every day.', 'guitar', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They enjoy gardening on weekends.', 'They enjoy _____ on weekends.', 'gardening', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We go hiking in the mountains.', 'We go _____ in the mountains.', 'hiking', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She collects rare stamps from different countries.', 'She _____ rare stamps from different countries.', 'collects', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is passionate about landscape photography.', 'He is _____ about landscape photography.', 'passionate', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I find cooking to be very relaxing and creative.', 'I find cooking to be very _____ and creative.', 'relaxing', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They joined a local chess club to improve their skills.', 'They joined a local _____ club to improve their skills.', 'chess', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'My new hobby is learning how to code.', 'My new hobby is _____ how to code.', 'learning', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'He finds solace in the meticulous art of bonsai cultivation.', 'He finds _____ in the meticulous art of bonsai cultivation.', 'solace', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Her interest in amateur astronomy has grown exponentially.', 'Her interest in _____ astronomy has grown exponentially.', 'amateur', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are restoring a vintage car, which is a laborious process.', 'They are _____ a vintage car, which is a laborious process.', 'restoring', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She pursues genealogy, tracing her ancestry back several centuries.', 'She pursues _____, tracing her ancestry back several centuries.', 'genealogy', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'His dedication to mountaineering requires significant physical conditioning.', 'His _____ to mountaineering requires significant physical conditioning.', 'dedication', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'He likes to swim.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I play video games.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She listens to music.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'They go fishing.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'What are your hobbies?', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I took up yoga to reduce stress and improve flexibility.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He spends a lot of his free time building model airplanes.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is attending a pottery class every Tuesday evening.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'They love board games and have a large collection.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Birdwatching requires a lot of patience.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'His avocation as a luthier involves crafting stringed instruments by hand.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'She finds the intricate process of lacemaking to be meditative.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'They participate in historical reenactments with meticulous attention to detail.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'His foray into speculative fiction writing has been surprisingly successful.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Her weekends are devoted to competitive ballroom dancing.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Health (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'You should eat fruits and vegetables.', 'You should eat fruits and _____.', 'vegetables', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I need to see a doctor.', 'I need to see a _____.', 'doctor', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He feels sick today.', 'He feels _____ today.', 'sick', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She sleeps eight hours every night.', 'She _____ eight hours every night.', 'sleeps', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Drink plenty of water.', 'Drink plenty of _____.', 'water', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'Regular exercise is beneficial for your heart.', 'Regular exercise is _____ for your heart.', 'beneficial', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is trying to reduce his sugar intake.', 'He is trying to _____ his sugar intake.', 'reduce', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Mental health is just as important as physical health.', '_____ health is just as important as physical health.', 'Mental', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She made an appointment with her dentist.', 'She made an _____ with her dentist.', 'appointment', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Getting enough sleep is crucial for recovery.', 'Getting enough sleep is _____ for recovery.', 'crucial', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'He was diagnosed with a chronic respiratory condition.', 'He was _____ with a chronic respiratory condition.', 'diagnosed', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Preventative healthcare can significantly reduce medical costs.', '_____ healthcare can significantly reduce medical costs.', 'Preventative', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The vaccination provides immunity against the virus.', 'The vaccination provides _____ against the virus.', 'immunity', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is recovering from a surgical procedure.', 'She is recovering from a _____ procedure.', 'surgical', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The study examines the correlation between diet and disease.', 'The study examines the _____ between diet and disease.', 'correlation', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I feel fine.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'My head hurts.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He broke his leg.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'Wash your hands.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She has a cold.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'You should try to avoid processed foods.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He needs a prescription for this medication.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Stress can have a negative impact on your health.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She maintains a very active lifestyle.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'A balanced diet includes all the major food groups.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'Epidemiological studies help track the spread of diseases.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The patient''s symptoms are consistent with a bacterial infection.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Holistic medicine considers the whole person, not just the symptoms.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He is genetically predisposed to certain cardiovascular issues.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Technological advancements have revolutionized modern healthcare.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Jobs and Careers (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'He is a doctor.', 'He is a _____.', 'doctor', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She works in an office.', 'She works in an _____.', 'office', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I am looking for a new job.', 'I am looking for a new _____.', 'job', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'My boss is very friendly.', 'My _____ is very friendly.', 'boss', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He works hard every day.', 'He works _____ every day.', 'hard', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She submitted her resume for the marketing position.', 'She submitted her _____ for the marketing position.', 'resume', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He has a job interview tomorrow afternoon.', 'He has a job _____ tomorrow afternoon.', 'interview', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are offering a competitive salary and good benefits.', 'They are offering a competitive _____ and good benefits.', 'salary', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She was promoted to team leader last month.', 'She was _____ to team leader last month.', 'promoted', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Networking is important for career development.', '_____ is important for career development.', 'Networking', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'He negotiated a comprehensive severance package before resigning.', 'He _____ a comprehensive severance package before resigning.', 'negotiated', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The company is undergoing a major corporate restructuring.', 'The company is undergoing a major corporate _____.', 'restructuring', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She possesses a unique skill set that is in high demand.', 'She possesses a unique _____ set that is in high demand.', 'skill', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'His career trajectory has been impressive.', 'His career _____ has been impressive.', 'trajectory', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The organization fosters a collaborative and inclusive work environment.', 'The organization _____ a collaborative and inclusive work environment.', 'fosters', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I start work at nine.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She is a teacher.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He likes his job.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'My salary is good.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I have a meeting.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He works flexible hours, which allows him to avoid traffic.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is responsible for managing the entire department.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'I need to update my portfolio with my recent projects.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The company provides excellent opportunities for promotion.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He decided to change careers and become a web developer.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'Professional development is subsidized by the firm.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'She is collaborating with international stakeholders on this initiative.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The performance appraisal system is currently under review.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He is contemplating a transition into a senior leadership role.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Entrepreneurship involves significant risk but offers high potential rewards.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Family (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I have one brother and one sister.', 'I have one _____ and one sister.', 'brother', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'My mother is a nurse.', 'My _____ is a nurse.', 'mother', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'My father likes to cook.', 'My _____ likes to cook.', 'father', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We live in a small house.', 'We live in a small _____.', 'house', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I love my family.', 'I _____ my family.', 'love', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'We are having a large family reunion next summer.', 'We are having a large family _____ next summer.', 'reunion', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'My parents are celebrating their 20th anniversary.', 'My parents are celebrating their 20th _____.', 'anniversary', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is very close to her grandparents.', 'She is very _____ to her grandparents.', 'close', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He looks very similar to his older brother.', 'He looks very _____ to his older brother.', 'similar', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They adopted a child two years ago.', 'They _____ a child two years ago.', 'adopted', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'Family dynamics can be complex and multifaceted.', 'Family _____ can be complex and multifaceted.', 'dynamics', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is researching her family''s genealogy.', 'She is researching her family''s _____.', 'genealogy', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They have to navigate the challenges of a blended family.', 'They have to _____ the challenges of a blended family.', 'navigate', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He feels a strong sense of obligation to his elderly parents.', 'He feels a strong sense of _____ to his elderly parents.', 'obligation', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Intergenerational conflicts are common in many households.', '_____ conflicts are common in many households.', 'Intergenerational', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'He is my cousin.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She has two children.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'My grandmother is old.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'We eat dinner together.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'My uncle lives in London.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'My siblings and I have very different personalities.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She relies on her extended family for support.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is trying to balance work and family responsibilities.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'We have a strong family tradition of celebrating holidays together.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Raising teenagers can be challenging.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The family''s socioeconomic status significantly impacts the children''s opportunities.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'They are the primary caregivers for their aging relatives.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Her research focuses on the evolution of the nuclear family.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He inherited his musical talent from his maternal grandfather.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Establishing clear boundaries is essential for healthy family relationships.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Technology (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Technology' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I have a new smartphone.', 'I have a new _____.', 'smartphone', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He uses his laptop for work.', 'He uses his _____ for work.', 'laptop', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The internet is very fast here.', 'The _____ is very fast here.', 'internet', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She sent me an email.', 'She sent me an _____.', 'email', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I like to play video games.', 'I like to play video _____.', 'games', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'You need to download the latest software update.', 'You need to _____ the latest software update.', 'download', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Artificial intelligence is changing many industries.', '_____ intelligence is changing many industries.', 'Artificial', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She forgot her password and can''t log in.', 'She forgot her _____ and can''t log in.', 'password', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This app is very useful for learning languages.', 'This _____ is very useful for learning languages.', 'app', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is a software developer for a large tech company.', 'He is a software _____ for a large tech company.', 'developer', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'Quantum computing has the potential to solve complex problems.', '_____ computing has the potential to solve complex problems.', 'Quantum', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The company is investing heavily in cybersecurity measures.', 'The company is investing heavily in _____ measures.', 'cybersecurity', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Machine learning algorithms require vast amounts of data.', 'Machine learning _____ require vast amounts of data.', 'algorithms', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Blockchain technology offers decentralized and secure transactions.', '_____ technology offers decentralized and secure transactions.', 'Blockchain', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The user interface is not very intuitive.', 'The user _____ is not very intuitive.', 'interface', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'My phone is new.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The computer is slow.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I use the web.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He has a tablet.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She likes technology.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I need to charge my phone; the battery is low.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Social media has dramatically changed how we communicate.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'I am having trouble connecting to the Wi-Fi network.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He backed up all his important files to the cloud.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'This program helps you edit photos and videos.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The integration of IoT devices has automated many household functions.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Data encryption is essential for protecting sensitive information.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Augmented reality overlays digital information onto the real world.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The scalability of the new system architecture is a major concern.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Biometric authentication is becoming increasingly commonplace.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Sports (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Sports' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'He plays football on weekends.', 'He plays _____ on weekends.', 'football', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is a good swimmer.', 'She is a good _____.', 'swimmer', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They watch basketball on TV.', 'They watch _____ on TV.', 'basketball', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I like to run in the park.', 'I like to _____ in the park.', 'run', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Our team won the game.', 'Our team _____ the game.', 'won', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He has been training for the marathon for six months.', 'He has been _____ for the marathon for six months.', 'training', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She scored the final goal in the last minute.', 'She _____ the final goal in the last minute.', 'scored', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The athlete broke a world record.', 'The _____ broke a world record.', 'athlete', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They lost the championship by only one point.', 'They lost the _____ by only one point.', 'championship', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Good nutrition is essential for professional athletes.', 'Good _____ is essential for professional athletes.', 'nutrition', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The player was suspended for violating anti-doping regulations.', 'The player was _____ for violating anti-doping regulations.', 'suspended', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'His physiotherapy regimen is crucial for his recovery.', 'His _____ regimen is crucial for his recovery.', 'physiotherapy', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The team''s new strategy was overwhelmingly successful.', 'The team''s new _____ was overwhelmingly successful.', 'strategy', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is a versatile player, capable of playing multiple positions.', 'He is a _____ player, capable of playing multiple positions.', 'versatile', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Endurance athletes must manage their exertion levels carefully.', '_____ athletes must manage their exertion levels carefully.', 'Endurance', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I like sports.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is on a team.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She can swim fast.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'They play tennis.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The game was exciting.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He goes to the gym almost every day.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The stadium was completely full of enthusiastic fans.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She suffered a minor injury during practice.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is considered one of the best players of his generation.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Teamwork is more important than individual skill.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The club''s acquisition of the star player dominated headlines.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Psychological resilience is a key determinant of athletic success.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The biomechanics of his technique are analyzed by experts.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The controversy surrounding the referee''s decision lingered for weeks.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Advanced analytics are fundamentally changing sports management.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Environment (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Environment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'We must protect our planet.', 'We must _____ our planet.', 'protect', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Please recycle your paper and plastic.', 'Please _____ your paper and plastic.', 'recycle', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She loves trees and flowers.', 'She loves _____ and flowers.', 'trees', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Pollution is a big problem.', '_____ is a big problem.', 'Pollution', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We need to save water.', 'We need to _____ water.', 'save', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'Climate change is causing global temperatures to rise.', '_____ change is causing global temperatures to rise.', 'Climate', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Many animal species are in danger of extinction.', 'Many animal species are in danger of _____.', 'extinction', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We should use renewable energy sources like solar power.', 'We should use _____ energy sources like solar power.', 'renewable', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Reducing your carbon footprint is very important.', 'Reducing your carbon _____ is very important.', 'footprint', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They organized a campaign to clean up the local beach.', 'They organized a _____ to clean up the local beach.', 'campaign', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'Deforestation has severe consequences for biodiversity.', '_____ has severe consequences for biodiversity.', 'Deforestation', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Sustainable agriculture aims to minimize environmental impact.', '_____ agriculture aims to minimize environmental impact.', 'Sustainable', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The government implemented new policies to curb carbon emissions.', 'The government implemented new policies to _____ carbon emissions.', 'curb', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Ocean acidification threatens marine ecosystems.', 'Ocean _____ threatens marine ecosystems.', 'acidification', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Conservation efforts are crucial for protecting endangered habitats.', '_____ efforts are crucial for protecting endangered habitats.', 'Conservation', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The world is beautiful.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'Do not waste energy.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The river is dirty.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I use a reusable bag.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He planted a tree.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'We all have a responsibility to protect the environment.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Plastic waste is a major threat to wildlife.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Switching to electric cars can help reduce air pollution.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Many communities are focusing on local recycling programs.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The ice caps are melting at an alarming rate.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'International cooperation is indispensable for addressing global climate change.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The transition to a green economy presents both challenges and opportunities.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Ecological imbalances can lead to catastrophic consequences.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Microplastics have been found in the most remote ecosystems on Earth.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Biodiversity is fundamental to the resilience of all life systems.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Transportation (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Transportation' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I take the bus to school.', 'I take the _____ to school.', 'bus', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He can drive a car.', 'He can _____ a car.', 'drive', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The train is very fast.', 'The _____ is very fast.', 'train', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She rides her bicycle to work.', 'She rides her _____ to work.', 'bicycle', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We are waiting for a taxi.', 'We are waiting for a _____.', 'taxi', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The subway system in this city is very efficient.', 'The _____ system in this city is very efficient.', 'subway', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Traffic congestion is a serious problem during rush hour.', 'Traffic _____ is a serious problem during rush hour.', 'congestion', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He prefers public transportation to driving.', 'He prefers public _____ to driving.', 'transportation', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'You need to buy a ticket before you board the train.', 'You need to buy a ticket before you _____ the train.', 'board', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The ferry crosses the river every thirty minutes.', 'The _____ crosses the river every thirty minutes.', 'ferry', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The city is investing in sustainable urban mobility solutions.', 'The city is investing in _____ urban mobility solutions.', 'sustainable', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The existing infrastructure is inadequate for the growing population.', 'The existing _____ is inadequate for the growing population.', 'infrastructure', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Autonomous vehicles are expected to revolutionize transportation.', '_____ vehicles are expected to revolutionize transportation.', 'Autonomous', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Logistical challenges delayed the shipment of goods.', '_____ challenges delayed the shipment of goods.', 'Logistical', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'High-speed rail networks connect major metropolitan areas.', 'High-speed _____ networks connect major metropolitan areas.', 'rail', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The car is red.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I walk to the park.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The bus stop is here.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He has a blue bike.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The train is late.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'My daily commute usually takes about an hour.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The government is encouraging people to use public transport.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'We were stuck in traffic for over an hour.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The airport is located about twenty kilometers from the city center.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She missed her flight because she was late.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'Urban planners are designing cities to be more pedestrian-friendly.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The implementation of this new traffic system has been controversial.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The aviation industry is under pressure to reduce its carbon emissions.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Intermodal transportation combines different modes of transit.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The proliferation of ride-sharing services has disrupted the taxi industry.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Entertainment (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'She loves watching movies.', 'She loves watching _____.', 'movies', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is listening to music.', 'He is listening to _____.', 'music', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are going to a concert.', 'They are going to a _____.', 'concert', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'That TV show is very funny.', 'That TV show is very _____.', 'funny', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I read a book for fun.', 'I read a _____ for fun.', 'book', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The film received excellent reviews from critics.', 'The film received excellent _____ from critics.', 'reviews', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is a very talented actor and comedian.', 'He is a very talented _____ and comedian.', 'actor', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She subscribes to several streaming services.', 'She _____ to several streaming services.', 'subscribes', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The band''s latest album was a huge success.', 'The band''s latest _____ was a huge success.', 'album', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We went to the theater to see a play.', 'We went to the _____ to see a play.', 'theater', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The director''s cinematic style is instantly recognizable.', 'The director''s _____ style is instantly recognizable.', 'cinematic', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The screenplay was praised for its witty dialogue.', 'The _____ was praised for its witty dialogue.', 'screenplay', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'That artist''s work challenges conventional boundaries.', 'That artist''s work _____ conventional boundaries.', 'challenges', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The novel was adapted into a critically acclaimed miniseries.', 'The novel was _____ into a critically acclaimed miniseries.', 'adapted', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'His performance was a masterpiece of subtlety and nuance.', 'His performance was a masterpiece of _____ and nuance.', 'subtlety', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The movie was sad.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I like pop music.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is a famous singer.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'Let''s go to the cinema.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She is dancing.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The museum has a new exhibition on modern art.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The plot of the movie was too complicated.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'I''m not a big fan of reality TV shows.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The special effects in that film were amazing.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Tickets for the show sold out in minutes.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The film''s ambiguous ending sparked considerable debate among viewers.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The orchestra''s rendition of the symphony was breathtaking.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'This documentary provides an uncompromising look at the issue.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The choreography was intricate and flawlessly executed.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'That author''s prose is known for its eloquence and complexity.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Holidays (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Holidays' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'We are going on holiday next week.', 'We are going on _____ next week.', 'holiday', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They celebrate Christmas every year.', 'They _____ Christmas every year.', 'celebrate', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'It is a national holiday, so the banks are closed.', 'It is a _____ holiday, so the banks are closed.', 'national', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is buying gifts for her family.', 'She is buying _____ for her family.', 'gifts', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We watch fireworks on New Year''s Eve.', 'We watch _____ on New Year''s Eve.', 'fireworks', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'They are planning a big feast for Thanksgiving.', 'They are planning a big _____ for Thanksgiving.', 'feast', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The city is decorated with beautiful lights.', 'The city is _____ with beautiful lights.', 'decorated', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This festival has ancient origins and traditions.', 'This festival has _____ origins and traditions.', 'ancient', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is looking forward to the long weekend.', 'He is looking _____ to the long weekend.', 'forward', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She loves the festive atmosphere during the holidays.', 'She loves the _____ atmosphere during the holidays.', 'festive', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The carnival is a vibrant celebration of local culture.', 'The _____ is a vibrant celebration of local culture.', 'carnival', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Many holidays are rooted in historical or religious significance.', 'Many holidays are _____ in historical or religious significance.', 'rooted', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The procession moves through the streets with music and dancing.', 'The _____ moves through the streets with music and dancing.', 'procession', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This ritual has been passed down through countless generations.', 'This _____ has been passed down through countless generations.', 'ritual', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The commercialization of holidays is a common criticism.', 'The _____ of holidays is a common criticism.', 'commercialization', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I like holidays.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'It is a special day.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'We have a party.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is on vacation.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'Happy New Year!', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'We always spend the holidays with our relatives.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'There will be a large parade downtown tomorrow.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She baked traditional cookies for the celebration.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The children are excited to open their presents.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He booked his flights months in advance.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The solstice is celebrated by various cultures around the world.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'This commemoration honors the nation''s founders.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The festivities include elaborate costumes and symbolic performances.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Cultural heritage is preserved through these annual observances.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The timing of the festival is determined by the lunar calendar.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Animals (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'My dog is small and brown.', 'My dog is small and _____.', 'brown', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'A cat likes to sleep.', 'A _____ likes to sleep.', 'cat', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Birds can fly very high.', 'Birds can _____ very high.', 'fly', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Elephants are very big animals.', '_____ are very big animals.', 'Elephants', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Fish live in the water.', 'Fish live in the _____.', 'water', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'Many species are threatened by habitat loss.', 'Many _____ are threatened by habitat loss.', 'species', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He volunteers at a local animal shelter.', 'He volunteers at a local animal _____.', 'shelter', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The documentary was about predators in the savanna.', 'The documentary was about _____ in the savanna.', 'predators', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is studying marine biology at university.', 'She is studying _____ biology at university.', 'marine', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Some birds migrate thousands of miles every year.', 'Some birds _____ thousands of miles every year.', 'migrate', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'Conservation programs are vital for protecting endangered species.', '_____ programs are vital for protecting endangered species.', 'Conservation', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The illegal wildlife trade has decimated many populations.', 'The illegal wildlife trade has _____ many populations.', 'decimated', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This species exhibits complex social behaviors.', 'This species _____ complex social behaviors.', 'exhibits', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The reintroduction of wolves transformed the ecosystem.', 'The _____ of wolves transformed the ecosystem.', 'reintroduction', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Amphibians are extremely sensitive to environmental changes.', '_____ are extremely sensitive to environmental changes.', 'Amphibians', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I have a pet cat.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The dog is barking.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I like animals.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The monkey eats bananas.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'We went to the zoo.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He adopted a rescue dog from the shelter.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Tigers are powerful hunters that live in Asia.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'It is illegal to hunt endangered animals.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is a veterinarian who specializes in exotic pets.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Dolphins are known to be highly intelligent mammals.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The symbiotic relationship between these two species is fascinating.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Habitat fragmentation is a primary driver of biodiversity loss.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'His research focuses on the nocturnal habits of desert rodents.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The chameleon''s ability to camouflage itself is remarkable.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Taxonomy is the science of classifying organisms.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: News and Media (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'News and Media' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I read the news every day.', 'I read the _____ every day.', 'news', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is watching the news on TV.', 'She is watching the news on _____.', 'TV', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He works as a journalist.', 'He works as a _____.', 'journalist', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'That article was very interesting.', 'That _____ was very interesting.', 'article', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I listen to the radio in my car.', 'I listen to the _____ in my car.', 'radio', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The newspaper headline was very dramatic.', 'The newspaper _____ was very dramatic.', 'headline', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is a reporter who covers international politics.', 'She is a _____ who covers international politics.', 'reporter', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'It is important to get news from reliable sources.', 'It is important to get news from _____ sources.', 'reliable', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He was interviewed for a television documentary.', 'He was _____ for a television documentary.', 'interviewed', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Social media has changed how people consume news.', 'Social media has changed how people _____ news.', 'consume', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The spread of misinformation is a significant societal problem.', 'The spread of _____ is a significant societal problem.', 'misinformation', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Investigative journalism plays a crucial role in democracy.', '_____ journalism plays a crucial role in democracy.', 'Investigative', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The media outlet was sued for libel.', 'The media outlet was sued for _____.', 'libel', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Ethical considerations are paramount in reporting sensitive stories.', 'Ethical _____ are paramount in reporting sensitive stories.', 'considerations', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The article was criticized for its inherent bias.', 'The article was criticized for its _____ bias.', 'inherent', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'What is in the news?', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He wrote a story.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She took a photo.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'It was on the front page.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The news is important.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I follow several journalists on social media.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The government held a press conference this morning.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'This podcast discusses current events in detail.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'It is difficult to distinguish fake news from real news.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The editor decided not to publish the story.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The 24-hour news cycle has altered public discourse.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Freedom of the press is a fundamental democratic principle.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The objectivity of the report has been called into question.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Algorithmic curation creates filter bubbles and echo chambers.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'That publication is known for its partisan editorial stance.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Culture (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'Every country has its own customs.', 'Every country has its own _____.', 'customs', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She likes to learn about different cultures.', 'She likes to learn about different _____.', 'cultures', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Music and art are part of culture.', '_____ and art are part of culture.', 'Music', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They wear traditional clothes on holidays.', 'They wear _____ clothes on holidays.', 'traditional', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Food is an important part of culture.', '_____ is an important part of culture.', 'Food', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He is studying the history and traditions of Japan.', 'He is studying the history and _____ of Japan.', 'traditions', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Cultural diversity makes our world more interesting.', 'Cultural _____ makes our world more interesting.', 'diversity', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We visited a museum to see ancient artifacts.', 'We visited a museum to see _____ artifacts.', 'ancient', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Language is a key component of cultural identity.', '_____ is a key component of cultural identity.', 'Language', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This festival celebrates the beginning of spring.', 'This _____ celebrates the beginning of spring.', 'festival', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'Globalization has led to significant cultural homogenization.', 'Globalization has led to significant cultural _____.', 'homogenization', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is an anthropologist who studies indigenous tribes.', 'She is an _____ who studies indigenous tribes.', 'anthropologist', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'It is important to preserve our cultural heritage.', 'It is important to _____ our cultural heritage.', 'preserve', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The novel explores themes of cultural assimilation and identity.', 'The novel explores themes of cultural _____ and identity.', 'assimilation', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'That region has a rich and diverse tapestry of traditions.', 'That region has a rich and diverse _____ of traditions.', 'tapestry', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I like art.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is from Spain.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'This food is new to me.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The music is loud.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'They have many traditions.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'Experiencing culture shock is common when moving abroad.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is interested in folklore and mythology.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'They are trying to revive an ancient craft.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'This monument is a famous historical landmark.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Cultural misunderstandings can happen easily.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'Intangible cultural heritage includes oral traditions and performing arts.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Ethnocentrism is the evaluation of other cultures according to one''s own norms.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The diaspora community maintains strong ties to its homeland.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Intercultural dialogue is essential for mutual understanding.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Sociolinguistics explores the relationship between language and society.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Future Plans (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I am going to visit my friend tomorrow.', 'I am going to _____ my friend tomorrow.', 'visit', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She will buy a new car next year.', 'She will _____ a new car next year.', 'buy', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He plans to find a new job.', 'He _____ to find a new job.', 'plans', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We hope to travel to Japan.', 'We _____ to travel to Japan.', 'hope', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'What are your plans for the weekend?', 'What are your _____ for the weekend?', 'plans', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She intends to study engineering at university.', 'She _____ to study engineering at university.', 'intends', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are saving money to buy a house.', 'They are _____ money to buy a house.', 'saving', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is considering moving to a different city.', 'He is _____ moving to a different city.', 'considering', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I am looking forward to my vacation next month.', 'I am looking _____ to my vacation next month.', 'forward', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'My goal is to become fluent in Spanish.', 'My _____ is to become fluent in Spanish.', 'goal', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'She aspires to launch her own technology startup.', 'She _____ to launch her own technology startup.', 'aspires', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is formulating a long-term strategy for his career.', 'He is _____ a long-term strategy for his career.', 'formulating', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They envision a future powered by renewable energy.', 'They _____ a future powered by renewable energy.', 'envision', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'My objective is to complete my Ph.D. within five years.', 'My _____ is to complete my Ph.D. within five years.', 'objective', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We are projecting a significant increase in market share.', 'We are _____ a significant increase in market share.', 'projecting', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I will call you later.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She wants to be a doctor.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He will be here soon.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'We will go home.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'They plan to eat out.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I am planning to redecorate my apartment next month.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He hopes to get a promotion in the next few years.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is applying for a scholarship to study abroad.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'They are determined to achieve their financial goals.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'We are going to launch a new product in the spring.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'He is mapping out a comprehensive plan for his sabbatical.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The organization''s five-year plan prioritizes sustainability.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'She has ambitious goals for her professional trajectory.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'They are contemplating a significant investment in automation.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'His ultimate aim is to make a lasting contribution to science.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;
-- =========================
-- Topic: Daily Routines (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'He checks his phone first thing.', 'He _____ his phone first thing.', 'checks', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I cook dinner for my family.', 'I _____ dinner for my family.', 'cook', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She irons her clothes for work.', 'She _____ her clothes for work.', 'irons', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We take the trash out at night.', 'We take the _____ out at night.', 'trash', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He reads a story to his children.', 'He _____ a story to his children.', 'reads', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She tries to tidy up the living room before bed.', 'She tries to _____ up the living room before bed.', 'tidy', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He spends about an hour commuting each way.', 'He spends about an hour _____ each way.', 'commuting', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They usually order takeout on Friday nights.', 'They usually order _____ on Friday nights.', 'takeout', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I try to meditate for ten minutes each morning.', 'I try to _____ for ten minutes each morning.', 'meditate', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She coordinates the family schedule in a shared calendar.', 'She _____ the family schedule in a shared calendar.', 'coordinates', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'He finds it essential to decompress after a strenuous day at work.', 'He finds it _____ to decompress after a strenuous day at work.', 'essential', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Her routine is meticulously structured to optimize personal efficiency.', 'Her routine is _____ structured to optimize personal efficiency.', 'meticulously', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They find the relentless pace of their schedule to be overwhelming.', 'They find the _____ pace of their schedule to be overwhelming.', 'relentless', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She allocates specific blocks of time for uninterrupted, deep work.', 'She _____ specific blocks of time for uninterrupted, deep work.', 'allocates', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The quotidian nature of his tasks often leads to a sense of ennui.', 'The _____ nature of his tasks often leads to a sense of ennui.', 'quotidian', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I set my alarm.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She wakes up very early.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He eats a small lunch.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'We clean the kitchen.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'They go to bed late.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I usually feel a bit groggy when I first wake up.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She has a long list of errands to run today.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He tries to balance his work commitments and personal life.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'They often feel rushed in the mornings.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'I need to get my morning coffee before I can function.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The cognitive load of managing a household is often underestimated.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He finds that a consistent morning ritual is conducive to productivity.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'She is perpetually trying to reclaim a few moments for herself.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Their overlapping obligations require intricate logistical planning.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He is finding it difficult to extricate himself from his work commitments at night.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Weather (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'It looks like it will rain soon.', 'It looks like it will _____ soon.', 'rain', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The sky is very dark and cloudy.', 'The sky is very _____ and cloudy.', 'dark', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I hope it is sunny tomorrow.', 'I _____ it is sunny tomorrow.', 'hope', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The air is cool and fresh.', 'The air is _____ and fresh.', 'cool', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'It is a nice day for a walk.', 'It is a _____ day for a walk.', 'nice', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The temperature is expected to plummet tonight.', 'The temperature is expected to _____ tonight.', 'plummet', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'There''s a high chance of precipitation this afternoon.', 'There''s a high chance of _____ this afternoon.', 'precipitation', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The humidity is quite oppressive today.', 'The humidity is quite _____ today.', 'oppressive', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'A gentle breeze is blowing from the east.', 'A gentle _____ is blowing from the east.', 'breeze', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The weather is very unpredictable in the mountains.', 'The weather is very _____ in the mountains.', 'unpredictable', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The region is experiencing an unprecedented meteorological event.', 'The region is experiencing an _____ meteorological event.', 'unprecedented', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The atmospheric river is causing widespread flooding.', 'The atmospheric _____ is causing widespread flooding.', 'river', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Barometric pressure readings are fluctuating wildly.', 'Barometric _____ readings are fluctuating wildly.', 'pressure', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This persistent drought is exacerbating the water shortage.', 'This persistent _____ is exacerbating the water shortage.', 'drought', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The climatologist warned of long-term desertification in the area.', 'The climatologist warned of long-term _____ in the area.', 'desertification', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I feel cold.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The sun is out.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'What a bad day!', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'It is snowing again.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I can hear thunder.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'They say a hurricane might be forming in the Atlantic.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The visibility on the highway is poor due to the mist.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The forecast calls for intermittent showers throughout the day.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'I''m getting tired of this gloomy weather.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The drought has severely affected all the local farms.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'This weather anomaly is inconsistent with seasonal norms.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The orographic lift is causing precipitation on one side of the mountain range.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Meteorological models are struggling to predict the storm''s exact trajectory.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The socioeconomic consequences of this prolonged drought are severe.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Thermal inversions are trapping pollutants over the metropolitan area.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Food and Drinks (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'This cake is too sweet for me.', 'This cake is too _____ for me.', 'sweet', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I would like a cup of tea, please.', 'I would like a _____ of tea, please.', 'cup', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is eating a chicken sandwich.', 'He is eating a _____ sandwich.', 'chicken', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The red apple is very juicy.', 'The red _____ is very juicy.', 'apple', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I do not like to eat onions.', 'I do not like to eat _____.', 'onions', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She is on a strict low-carb diet for health reasons.', 'She is on a _____ low-carb diet for health reasons.', 'strict', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This recipe requires several fresh ingredients.', 'This recipe requires several _____ ingredients.', 'fresh', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is grilling some steaks in the backyard.', 'He is _____ some steaks in the backyard.', 'grilling', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I prefer my coffee black, with no sugar or cream.', 'I prefer my coffee _____, with no sugar or cream.', 'black', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are having a potluck dinner tonight.', 'They are having a _____ dinner tonight.', 'potluck', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The chef''s culinary creations are a feast for the senses.', 'The chef''s _____ creations are a feast for the senses.', 'culinary', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is a proponent of the farm-to-table movement.', 'He is a _____ of the farm-to-table movement.', 'proponent', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The dish''s flavor is enhanced by a subtle infusion of herbs.', 'The dish''s flavor is _____ by a subtle infusion of herbs.', 'enhanced', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This restaurant''s ambiance is as impressive as its menu.', 'This restaurant''s _____ is as impressive as its menu.', 'ambiance', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The sommelier suggested a wine with a robust finish.', 'The _____ suggested a wine with a robust finish.', 'sommelier', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I am making soup for lunch.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She drinks a glass of orange juice.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The bread is very fresh today.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He likes his food to be very salty.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'Let''s eat pizza for dinner.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I''m trying to reduce my intake of processed foods.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She has a food intolerance to lactose.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'What are the main ingredients in this sauce?', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is marinating the chicken overnight for more flavor.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The service at that restaurant was exceptionally slow.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The gastronomic landscape of the city has changed dramatically.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'This cheese has a pungent aroma and a sharp, nutty flavor.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He is studying the intricate art of charcuterie.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Her culinary repertoire includes many complex Southeast Asian dishes.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The Maillard reaction is responsible for the delicious browning of the meat.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Travel (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The flight is on time.', 'The _____ is on time.', 'flight', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is taking a picture of the mountain.', 'She is taking a _____ of the mountain.', 'picture', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We are staying in a nice hotel.', 'We are _____ in a nice hotel.', 'staying', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is at the train station.', 'He is at the _____ station.', 'train', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I lost my map.', 'I lost my _____.', 'map', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'We had to go through customs and immigration.', 'We had to go through _____ and immigration.', 'customs', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He forgot to renew his passport before the trip.', 'He forgot to _____ his passport before the trip.', 'renew', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She prefers to stay in hostels to meet other travelers.', 'She prefers to stay in _____ to meet other travelers.', 'hostels', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We are looking for a place to rent a scooter.', 'We are looking for a place to _____ a scooter.', 'rent', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The all-inclusive resort was very relaxing.', 'The _____ resort was very relaxing.', 'all-inclusive', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'He is an intrepid traveler who avoids tourist traps.', 'He is an _____ traveler who avoids tourist traps.', 'intrepid', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The embassy advised against all non-essential travel.', 'The _____ advised against all non-essential travel.', 'embassy', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is planning a multi-stop itinerary across Europe.', 'She is planning a multi-stop _____ across Europe.', 'itinerary', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Overtourism is putting a significant strain on local infrastructure.', '_____ is putting a significant strain on local infrastructure.', 'Overtourism', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He felt a profound sense of disorientation in the megacity.', 'He felt a profound sense of _____ in the megacity.', 'disorientation', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The sea is blue.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I am on a bus.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She packed her bag.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is a tourist.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'We are lost.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I need to find the baggage claim area.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The hotel check-in time is three P.M.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is trying to learn some local phrases.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The travel insurance covers medical emergencies.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'We booked a round-trip ticket.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The repatriation flight was arranged by the government.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'She is a seasoned globetrotter who has visited over fifty countries.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The travel agency specializes in bespoke adventure holidays.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Geopolitical instability in the region has deterred many tourists.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He is fascinated by the anthropology of the remote tribes he visits.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Shopping (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'That is too expensive.', 'That is too _____.', 'expensive', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I am just looking, thanks.', 'I am just _____, thanks.', 'looking', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The grocery store is busy.', 'The _____ store is busy.', 'grocery', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is at the shopping mall.', 'She is at the shopping _____.', 'mall', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He needs to buy a new coat.', 'He needs to buy a new _____.', 'coat', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I am trying to find a gift for my mother.', 'I am trying to find a _____ for my mother.', 'gift', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The shop assistant was very helpful.', 'The shop _____ was very helpful.', 'assistant', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Do you have this item in stock?', 'Do you have this item in _____?', 'stock', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is comparing prices in different stores.', 'She is _____ prices in different stores.', 'comparing', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I have a loyalty card for this supermarket.', 'I have a _____ card for this supermarket.', 'loyalty', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'He is a discerning customer with very high standards.', 'He is a _____ customer with very high standards.', 'discerning', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The store''s return policy is overly complicated.', 'The store''s return _____ is overly complicated.', 'policy', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This brand has a reputation for poor after-sales service.', 'This brand has a _____ for poor after-sales service.', 'reputation', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The company was accused of deceptive marketing practices.', 'The company was accused of _____ marketing practices.', 'deceptive', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The proliferation of counterfeit goods is a major problem.', 'The proliferation of _____ goods is a major problem.', 'counterfeit', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I have a shopping list.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'It is on sale.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I will pay by card.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'Where is the exit?', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'This bag is heavy.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'Could you please tell me where the fitting rooms are?', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'I am looking for something a little less expensive.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is an expert at finding bargains in the sales.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He returned the faulty item and got a full refund.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'I prefer shopping at local markets for fresh produce.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The retail landscape is being transformed by e-commerce.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Consumer confidence has dipped in recent months.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'This product comes with a comprehensive one-year warranty.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The brand is trying to appeal to a more affluent demographic.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Impulse buying can negatively affect your financial planning.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: School Life (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The teacher is writing on the board.', 'The _____ is writing on the board.', 'teacher', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I forgot my homework.', 'I _____ my homework.', 'forgot', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is the smartest kid in the class.', 'He is the _____ kid in the class.', 'smartest', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Our school has a big library.', 'Our school has a big _____.', 'library', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The students are playing in the yard.', 'The _____ are playing in the yard.', 'students', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She is preparing for her final exams.', 'She is _____ for her final exams.', 'preparing', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He got good grades on his report card.', 'He got good _____ on his report card.', 'grades', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The professor gave a very interesting lecture.', 'The professor gave a very _____ lecture.', 'interesting', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I have to write a five-page essay for history.', 'I have to write a five-page _____ for history.', 'essay', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is a member of the school debate team.', 'He is a member of the school _____ team.', 'debate', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The university''s curriculum is notoriously rigorous.', 'The university''s _____ is notoriously rigorous.', 'curriculum', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is pursuing a postgraduate degree in biochemistry.', 'She is _____ a postgraduate degree in biochemistry.', 'pursuing', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Academic integrity is a fundamental principle of this institution.', 'Academic _____ is a fundamental principle of this institution.', 'integrity', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He was expelled for plagiarizing his final thesis.', 'He was expelled for _____ his final thesis.', 'plagiarizing', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The sabbatical leave allows professors to focus on their research.', 'The _____ leave allows professors to focus on their research.', 'sabbatical', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I am in class.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She is my teacher.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is reading a book.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'My favorite subject is art.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The test is on Friday.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I need to hand in my assignment by noon.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is struggling with his physics homework.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is the valedictorian of her graduating class.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The school is holding a parent-teacher conference.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'We have to memorize a lot of new vocabulary.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The university''s pedagogical approach focuses on Socratic dialogue.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He received a tenure-track position in the philosophy department.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Her dissertation presents a novel interpretation of the text.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The stringent entry requirements deter many applicants.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Extracurricular involvement is often considered in college admissions.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Hobbies (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I play the violin.', 'I _____ the violin.', 'play', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She loves to bake cakes.', 'She loves to _____ cakes.', 'bake', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He goes camping on weekends.', 'He goes _____ on weekends.', 'camping', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'My hobby is collecting coins.', 'My hobby is _____ coins.', 'collecting', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They enjoy making models.', 'They enjoy _____ models.', 'making', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I find calligraphy to be very relaxing.', 'I find _____ to be very relaxing.', 'calligraphy', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is an avid member of a local theater group.', 'She is an _____ member of a local theater group.', 'avid', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is passionate about landscape photography.', 'He is _____ about landscape photography.', 'passionate', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They spend their free time volunteering at an animal shelter.', 'They spend their free time _____ at an animal shelter.', 'volunteering', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'My new pastime is learning origami.', 'My new _____ is learning origami.', 'pastime', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'He is restoring a vintage automobile, which is a meticulous task.', 'He is _____ a vintage automobile, which is a meticulous task.', 'restoring', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Her avocation is astrophotography, which requires specialized equipment.', 'Her _____ is astrophotography, which requires specialized equipment.', 'avocation', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are enthusiasts of historical reenactment.', 'They are _____ of historical reenactment.', 'enthusiasts', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is a connoisseur of rare books.', 'She is a _____ of rare books.', 'connoisseur', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'His dedication to competitive programming is all-consuming.', 'His _____ to competitive programming is all-consuming.', 'dedication', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I like to paint.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He has a nice garden.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She can knit a sweater.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'We play cards.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He goes fishing.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I joined a choir because I love to sing.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He finds building ship models to be very intricate work.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is taking a class on pottery.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'They are learning how to scuba dive.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Birdwatching requires a lot of patience and quiet.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'His engagement in amateur dramatics is a core part of his identity.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'She is a skilled artisan who practices traditional weaving.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'His pursuit of mountaineering has taken him to remote peaks.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Philately, the collection of stamps, is his primary hobby.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He is a polyglot who learns languages as a pastime.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Health (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I have a sore throat.', 'I have a sore _____.', 'throat', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He broke his leg.', 'He broke his _____.', 'leg', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She has a bad cough.', 'She has a bad _____.', 'cough', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'You must wash your hands.', 'You must _____ your hands.', 'wash', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I need to go to the pharmacy.', 'I need to go to the _____.', 'pharmacy', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He made an appointment with his doctor.', 'He made an _____ with his doctor.', 'appointment', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is trying to improve her diet.', 'She is trying to _____ her diet.', 'improve', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I think I am allergic to dust.', 'I think I am _____ to dust.', 'allergic', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is suffering from a minor injury.', 'He is _____ from a minor injury.', 'suffering', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Stress can have a serious impact on your health.', '_____ can have a serious impact on your health.', 'Stress', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'He is seeing a specialist for his chronic condition.', 'He is seeing a _____ for his chronic condition.', 'specialist', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The vaccination is crucial for public health.', 'The _____ is crucial for public health.', 'vaccination', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is recovering from a complex surgical procedure.', 'She is _____ from a complex surgical procedure.', 'recovering', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The diagnosis was confirmed by laboratory tests.', 'The _____ was confirmed by laboratory tests.', 'diagnosis', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is studying the link between genetics and disease.', 'He is studying the link between _____ and disease.', 'genetics', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I am not well.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'My arm hurts.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is at the dentist.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She needs to rest.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'Take this medicine.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'You should get a check-up every year.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is trying to lower his blood pressure.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She needs to fill her prescription.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Mental health is extremely important.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'I am trying to boost my immune system.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The clinical trial for the new drug is in its final phase.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He is genetically predisposed to this type of illness.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Her prognosis is positive, but the recovery will be long.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Preventative care is essential for long-term wellness.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The epidemiologist is tracking the outbreak of the virus.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Jobs and Careers (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'He is a bus driver.', 'He is a bus _____.', 'driver', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She works in a factory.', 'She works in a _____.', 'factory', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I need to find a part-time job.', 'I need to find a _____-time job.', 'part', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'My boss is very strict.', 'My _____ is very strict.', 'boss', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He has a meeting with a client.', 'He has a meeting with a _____.', 'client', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She is hoping to get a promotion this year.', 'She is hoping to get a _____ this year.', 'promotion', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is responsible for the marketing department.', 'He is _____ for the marketing department.', 'responsible', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I am working on my resume.', 'I am working on my _____.', 'resume', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are discussing the company''s financial performance.', 'They are discussing the company''s _____ performance.', 'financial', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is attending a conference on artificial intelligence.', 'She is _____ a conference on artificial intelligence.', 'attending', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'He is a key executive in a multinational corporation.', 'He is a key _____ in a multinational corporation.', 'executive', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The company is undergoing a major reorganization.', 'The company is _____ a major reorganization.', 'undergoing', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She successfully negotiated a higher salary.', 'She successfully _____ a higher salary.', 'negotiated', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'His career trajectory has been meteoric.', 'His career _____ has been meteoric.', 'trajectory', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The start-up is trying to secure venture capital funding.', 'The start-up is trying to secure _____ capital funding.', 'venture', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'She is a nurse.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is a farmer.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I am an engineer.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'My job is boring.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is retired.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I am looking for new career opportunities.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She has a very demanding schedule.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is a very skilled negotiator.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Good communication skills are essential in this job.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He was laid off from his job last month.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The corporation''s human resources policy is under review.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'She is an entrepreneur who has built her company from scratch.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The economic forecast is impacting the job market.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He is analyzing the quarterly performance metrics.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Workplace ergonomics are important for employee well-being.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Family (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'He is my youngest son.', 'He is my _____ son.', 'youngest', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is my older sister.', 'She is my _____ sister.', 'older', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'My grandparents live with us.', 'My _____ live with us.', 'grandparents', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I have a small family.', 'I have a _____ family.', 'small', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We are having a family dinner.', 'We are having a family _____.', 'dinner', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She is very close to her relatives.', 'She is very close to her _____.', 'relatives', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is the only child in his family.', 'He is the _____ child in his family.', 'only', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are celebrating their golden anniversary.', 'They are celebrating their golden _____.', 'anniversary', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'My nephew is starting school this year.', 'My _____ is starting school this year.', 'nephew', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We are planning a big family reunion.', 'We are planning a big family _____.', 'reunion', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The family heirloom has been passed down for generations.', 'The family _____ has been passed down for generations.', 'heirloom', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is researching his family''s genealogy.', 'He is researching his family''s _____.', 'genealogy', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The family dynamics are quite complex.', 'The family _____ are quite complex.', 'dynamics', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is the primary caregiver for her elderly mother.', 'She is the primary _____ for her elderly mother.', 'caregiver', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are in a dispute over the family inheritance.', 'They are in a _____ over the family inheritance.', 'dispute', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'He is my brother.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She is my cousin.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I love my mom.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'My dad is tall.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I have one sister.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He looks a lot like his grandfather.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is taking care of her niece this afternoon.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'My in-laws are visiting from out of town.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'We are having a barbecue with the whole family.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He has a very strong bond with his siblings.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The family patriarch is a respected community elder.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'They are navigating the challenges of a blended family.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The concept of the nuclear family is less common now.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'She has been estranged from her parents for several years.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Intergenerational wealth transfer is a complex legal issue.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Technology (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Technology' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'My new computer is very fast.', 'My new _____ is very fast.', 'computer', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I need to buy a new charger.', 'I need to buy a new _____.', 'charger', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is browsing the internet.', 'She is _____ the internet.', 'browsing', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He sent me a long email.', 'He sent me a long _____.', 'email', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The battery on my phone is low.', 'The _____ on my phone is low.', 'battery', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'You should update your software regularly.', 'You should _____ your software regularly.', 'update', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This app helps me organize my tasks.', 'This _____ helps me organize my tasks.', 'app', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He works as a data scientist.', 'He works as a _____ scientist.', 'data', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Our company is investing in new technology.', 'Our company is _____ in new technology.', 'investing', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is developing a new website.', 'She is _____ a new website.', 'developing', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The new algorithm can process data exponentially faster.', 'The new _____ can process data exponentially faster.', 'algorithm', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We need to strengthen our cybersecurity protocols.', 'We need to strengthen our _____ protocols.', 'cybersecurity', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Artificial intelligence is no longer science fiction.', 'Artificial _____ is no longer science fiction.', 'intelligence', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Blockchain technology provides a decentralized ledger.', '_____ technology provides a decentralized ledger.', 'Blockchain', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The user interface is not intuitive, which harms usability.', 'The user _____ is not intuitive, which harms usability.', 'interface', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'My tablet is old.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I like my new phone.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The screen is bright.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is on a video call.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The robot is cleaning.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I can''t connect to the Wi-Fi.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is a very talented programmer.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is downloading a large file.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'We store all our documents in the cloud.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'This gadget is not very practical.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'He is an expert in quantum computing.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The company suffered a major data breach.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Augmented reality is changing the retail experience.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The firmware update fixes several security vulnerabilities.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Machine learning models require extensive training data.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Sports (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Sports' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'He is a famous soccer player.', 'He is a famous _____ player.', 'soccer', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She loves to play tennis.', 'She loves to play _____.', 'tennis', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The game is very exciting.', 'The _____ is very exciting.', 'game', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is running in a race.', 'He is _____ in a race.', 'running', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Our team lost the match.', 'Our team _____ the match.', 'lost', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She broke the national record for the high jump.', 'She broke the national _____ for the high jump.', 'record', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The stadium was filled with thousands of spectators.', 'The stadium was filled with thousands of _____.', 'spectators', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is training for the Olympics.', 'He is _____ for the Olympics.', 'training', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The referee''s decision was very controversial.', 'The _____ decision was very controversial.', 'referee', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He suffered a leg injury during the game.', 'He suffered a leg _____ during the game.', 'injury', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The team''s new strategy was flawlessly executed.', 'The team''s new _____ was flawlessly executed.', 'strategy', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is an elite athlete at the peak of her career.', 'She is an _____ athlete at the peak of her career.', 'elite', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He was banned from the sport for doping.', 'He was banned from the sport for _____.', 'doping', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The biomechanics of his swing are perfect.', 'The _____ of his swing are perfect.', 'biomechanics', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The championship was decided in a dramatic penalty shootout.', 'The _____ was decided in a dramatic penalty shootout.', 'championship', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I play golf.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She can swim.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He has a new bat.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'We won the game.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The ball is white.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He is a big fan of professional basketball.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The team is celebrating their victory.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is seeing a physiotherapist for her injury.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The Olympic Games are held every four years.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He needs to improve his endurance.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The athlete''s endorsement deals are worth millions.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The team''s morale was low after the devastating loss.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He is a versatile player who excels in any position.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The sports tribunal overturned the referee''s decision.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Psychological resilience is just as important as physical strength.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Environment (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Environment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'We must protect the animals.', 'We must _____ the animals.', 'protect', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is planting a small tree.', 'She is _____ a small tree.', 'planting', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The river is very polluted.', 'The river is very _____.', 'polluted', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We need to save energy.', 'We need to _____ energy.', 'save', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I use a reusable shopping bag.', 'I use a _____ shopping bag.', 'reusable', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'We are concerned about the effects of global warming.', 'We are _____ about the effects of global warming.', 'concerned', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are organizing a beach cleanup day.', 'They are _____ a beach cleanup day.', 'organizing', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Many species are facing extinction.', 'Many species are facing _____.', 'extinction', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Using public transport reduces your carbon footprint.', 'Using public transport _____ your carbon footprint.', 'reduces', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Solar and wind are types of renewable energy.', 'Solar and wind are types of _____ energy.', 'renewable', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The government must implement sustainable policies.', 'The government must _____ sustainable policies.', 'implement', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The consequences of deforestation are catastrophic.', 'The _____ of deforestation are catastrophic.', 'consequences', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The ice caps are melting at an alarming rate.', 'The ice caps are _____ at an alarming rate.', 'melting', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Biodiversity is crucial for a healthy ecosystem.', '_____ is crucial for a healthy ecosystem.', 'Biodiversity', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The company is investing in carbon offset projects.', 'The company is investing in carbon _____ projects.', 'offset', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The ocean is blue.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I see a bird.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The air is clean.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'Please recycle this bottle.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The park is green.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He is an activist for environmental protection.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'We need to reduce our reliance on fossil fuels.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Plastic pollution is a major threat to marine life.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is studying the impact of climate change.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The conference is about sustainable development.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The ecological balance of the region is extremely fragile.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Habitat fragmentation is a primary threat to wildlife.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The Kyoto Protocol was an international treaty on climate change.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Ocean acidification is the other carbon dioxide problem.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The irreversible loss of biodiversity is a global crisis.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Transportation (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Transportation' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I am waiting at the bus stop.', 'I am _____ at the bus stop.', 'waiting', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is riding his bicycle.', 'He is riding his _____.', 'bicycle', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The train is very slow.', 'The train is very _____.', 'slow', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She called a taxi.', 'She called a _____.', 'taxi', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The airplane is in the sky.', 'The _____ is in the sky.', 'airplane', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The flight was delayed due to a technical issue.', 'The flight was _____ due to a technical issue.', 'delayed', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He takes the subway to work every day.', 'He takes the _____ to work every day.', 'subway', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The traffic during rush hour is terrible.', 'The _____ during rush hour is terrible.', 'traffic', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is checking the train schedule.', 'She is checking the train _____.', 'schedule', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We need to find a parking space.', 'We need to find a _____ space.', 'parking', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The city''s transportation infrastructure is aging.', 'The city''s transportation _____ is aging.', 'infrastructure', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are promoting the use of electric vehicles.', 'They are _____ the use of electric vehicles.', 'promoting', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The new system will alleviate traffic congestion.', 'The new system will _____ traffic congestion.', 'alleviate', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Autonomous vehicles will revolutionize how we travel.', '_____ vehicles will revolutionize how we travel.', 'Autonomous', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The logistics of the shipping operation are complex.', 'The _____ of the shipping operation are complex.', 'logistics', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The car is fast.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I am on a boat.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He can fly a plane.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She missed the bus.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The road is busy.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He renews his bus pass every month.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The train is arriving at platform four.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is learning how to drive a manual car.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The port is full of large container ships.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'My daily commute is exhausting.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'Urban planners are trying to create more pedestrian-friendly streets.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The high-speed rail network connects all the major cities.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The airline industry is facing pressure to reduce emissions.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The adoption of ride-sharing apps has disrupted the taxi industry.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Intermodal transportation systems are more efficient.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Entertainment (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I love this song.', 'I love this _____.', 'song', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is a great singer.', 'He is a great _____.', 'singer', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is a famous actress.', 'She is a famous _____.', 'actress', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The movie was very funny.', 'The movie was very _____.', 'funny', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We are going to the theater.', 'We are going to the _____.', 'theater', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The concert was sold out.', 'The _____ was sold out.', 'concert', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is a very talented musician.', 'He is a very _____ musician.', 'talented', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The film''s plot was very original.', 'The film''s _____ was very original.', 'plot', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is binge-watching a new TV series.', 'She is _____-watching a new TV series.', 'binge', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The special effects in the movie were amazing.', 'The _____ effects in the movie were amazing.', 'special', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The director is known for his avant-garde films.', 'The director is known for his _____-garde films.', 'avant', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The screenplay was adapted from a classic novel.', 'The _____ was adapted from a classic novel.', 'screenplay', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Her performance in the play received rave reviews.', 'Her _____ in the play received rave reviews.', 'performance', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The film''s narrative structure was non-linear.', 'The film''s _____ structure was non-linear.', 'narrative', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The novel explores complex philosophical themes.', 'The novel explores complex _____ themes.', 'philosophical', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I like to dance.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is at the cinema.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She reads a lot of books.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The music is too loud.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The show is starting.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The museum has a new art exhibition.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'I subscribe to a music streaming service.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The band''s first album was their best.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is a very famous stand-up comedian.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The critics gave the movie a bad review.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The cinematography in that film was breathtaking.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The protagonist''s journey was deeply moving.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The film''s score was composed by a renowned artist.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The play''s ending was ambiguous and thought-provoking.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'This documentary offers a critical look at the industry.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Holidays (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Holidays' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'We are on vacation.', 'We are on _____.', 'vacation', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is buying a gift.', 'She is _____ a gift.', 'buying', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is decorating the house.', 'He is _____ the house.', 'decorating', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'It is a public holiday.', 'It is a _____ holiday.', 'public', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are watching fireworks.', 'They are watching _____.', 'fireworks', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'We are having a big celebration.', 'We are having a big _____.', 'celebration', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is wrapping presents for her children.', 'She is _____ presents for her children.', 'wrapping', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is cooking a traditional holiday meal.', 'He is cooking a _____ holiday meal.', 'traditional', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The streets are crowded with people.', 'The _____ are crowded with people.', 'streets', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This festival has ancient roots.', 'This festival has _____ roots.', 'ancient', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The holiday has become overly commercialized.', 'The holiday has become overly _____.', 'commercialized', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This ritual is passed down through generations.', 'This _____ is passed down through generations.', 'ritual', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The city is known for its elaborate festivities.', 'The city is known for its _____ festivities.', 'elaborate', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The event commemorates a significant historical moment.', 'The event _____ a significant historical moment.', 'commemorates', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The origins of the holiday are shrouded in folklore.', 'The origins of the holiday are _____ in folklore.', 'shrouded', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'Happy birthday!', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I love Christmas.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'We will have a picnic.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'It is a long weekend.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is going on a trip.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He is sending greeting cards to his friends.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The parade will start at ten in the morning.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is looking forward to the holidays.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The whole family gets together for Thanksgiving.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'This holiday is a time for reflection.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The jubilee will be celebrated with a series of public events.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The spring equinox is a significant cultural event in many countries.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'This observance is a syncretic blend of two different traditions.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The cultural significance of this festival has evolved over time.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Many people make a pilgrimage during this religious holiday.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Animals (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The dog is barking loudly.', 'The dog is _____ loudly.', 'barking', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She has a white cat.', 'She has a _____ cat.', 'white', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'A horse can run very fast.', 'A _____ can run very fast.', 'horse', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The spider is very small.', 'The _____ is very small.', 'spider', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I am feeding the ducks.', 'I am _____ the ducks.', 'feeding', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He is a veterinarian who treats farm animals.', 'He is a _____ who treats farm animals.', 'veterinarian', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The national park is a sanctuary for wildlife.', 'The national park is a _____ for wildlife.', 'sanctuary', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This species is on the brink of extinction.', 'This _____ is on the brink of extinction.', 'species', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is studying the migration patterns of birds.', 'She is studying the _____ patterns of birds.', 'migration', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He adopted a dog from the animal shelter.', 'He _____ a dog from the animal shelter.', 'adopted', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The illegal poaching of rhinos is a persistent problem.', 'The illegal _____ of rhinos is a persistent problem.', 'poaching', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This animal has a very sophisticated camouflage.', 'This animal has a very _____ camouflage.', 'sophisticated', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The scientist is studying reptilian ecosystems.', 'The scientist is studying _____ ecosystems.', 'reptilian', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Habitat loss is the greatest threat to biodiversity.', '_____ loss is the greatest threat to biodiversity.', 'Habitat', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The reintroduction of predators has balanced the ecosystem.', 'The _____ of predators has balanced the ecosystem.', 'reintroduction', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The pig is pink.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'A frog is green.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The lion is big.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I have a pet rabbit.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The bird can fly.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'Dolphins are known for their high intelligence.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The zoo has a new program for breeding endangered animals.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is allergic to cat fur.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is documenting the behavior of chimpanzees.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Many animals are losing their natural habitats.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The zoologist is an expert on primate evolution.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Conservation efforts are crucial for the species'' survival.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'This creature is nocturnal, hunting only in darkness.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The intricate social structure of the wolf pack is fascinating.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The amphibian population is declining rapidly worldwide.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: News and Media (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'News and Media' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The news is on at six.', 'The _____ is on at six.', 'news', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I read the sports page first.', 'I read the _____ page first.', 'sports', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is a very good writer.', 'She is a very good _____.', 'writer', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is a television reporter.', 'He is a television _____.', 'reporter', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'That story is not true.', 'That _____ is not true.', 'story', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The newspaper issued a correction for yesterday''s article.', 'The newspaper issued a _____ for yesterday''s article.', 'correction', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She works as a freelance journalist.', 'She works as a _____ journalist.', 'freelance', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The press secretary is giving a statement now.', 'The press _____ is giving a statement now.', 'secretary', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'That blog is known for its biased reporting.', 'That blog is known for its _____ reporting.', 'biased', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is a well-respected political commentator.', 'He is a well-respected political _____.', 'commentator', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The media outlet is facing allegations of defamation.', 'The media outlet is facing _____ of defamation.', 'allegations', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This story lacks credible, verifiable sources.', 'This story _____ credible, verifiable sources.', 'lacks', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The relentless 24/7 news cycle can be exhausting.', 'The _____ 24/7 news cycle can be exhausting.', 'relentless', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Journalistic integrity is paramount in a free society.', 'Journalistic _____ is paramount in a free society.', 'integrity', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The op-ed piece presented a provocative argument.', 'The _____ piece presented a provocative argument.', 'op-ed', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I read the news online.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is listening to the radio.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She is a famous movie star.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'It is a very big story.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I saw it on television.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The source of the information wishes to remain anonymous.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The media is covering the election extensively.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is filming a documentary about wildlife.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The scandal dominated the headlines for weeks.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is skeptical of the claims made in the report.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The proliferation of digital media has led to information overload.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He is a war correspondent stationed in a volatile region.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The media''s fundamental role is to hold power to account.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Confirmation bias leads people to seek out news that they already agree with.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The editorial board''s endorsement of the candidate was a surprise.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Culture (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'We are having a special party.', 'We are having a special _____.', 'party', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I like listening to traditional music.', 'I like listening to _____ music.', 'traditional', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is wearing a colorful costume.', 'He is wearing a colorful _____.', 'costume', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is a very famous artist.', 'She is a very famous _____.', 'artist', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This is our local food.', 'This is our _____ food.', 'local', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The museum is exhibiting artifacts from an ancient civilization.', 'The museum is _____ artifacts from an ancient civilization.', 'exhibiting', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This festival is a celebration of the harvest.', 'This festival is a _____ of the harvest.', 'celebration', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is studying the local dialect and customs.', 'She is studying the local _____ and customs.', 'dialect', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'His paintings reflect the country''s political history.', 'His paintings _____ the country''s political history.', 'reflect', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are trying to preserve their oral traditions.', 'They are trying to _____ their oral traditions.', 'preserve', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The country''s cultural identity is a tapestry of various influences.', 'The country''s cultural identity is a _____ of various influences.', 'tapestry', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This ritual is a symbolic representation of rebirth.', 'This _____ is a symbolic representation of rebirth.', 'ritual', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is studying the sociolinguistic aspects of the language.', 'He is studying the _____ aspects of the language.', 'sociolinguistic', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The novel explores the theme of cultural displacement.', 'The novel explores the theme of cultural _____.', 'displacement', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are working to protect their intangible cultural heritage.', 'They are working to protect their _____ cultural heritage.', 'intangible', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'This is a local craft.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I like this old building.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'They have a beautiful flag.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'It is a very fun tradition.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The song is very old.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The wedding ceremony was full of cultural traditions.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is fascinated by comparative mythology.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The architecture in this city is very unique.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is an expert on medieval literature.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Respecting cultural differences is very important.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The diaspora community has established a vibrant cultural enclave.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'His research focuses on the intersection of art and politics.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'This art form is an integral part of their cultural patrimony.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The film is a poignant critique of cultural assimilation.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Ethnomusicology is the study of music in its cultural context.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Future Plans (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I will go to the park later.', 'I will go to the _____ later.', 'park', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She will call me tonight.', 'She will _____ me tonight.', 'call', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He will be here very soon.', 'He will be here very _____.', 'soon', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We are going to eat pizza.', 'We are going to _____ pizza.', 'eat', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They will be very happy.', 'They will be very _____.', 'happy', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I am aiming to finish this project by Friday.', 'I am _____ to finish this project by Friday.', 'aiming', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is determined to get a better job.', 'She is _____ to get a better job.', 'determined', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is looking forward to the long holiday.', 'He is looking _____ to the long holiday.', 'forward', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We are considering all of our options carefully.', 'We are _____ all of our options carefully.', 'considering', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are planning a trip to the coast.', 'They are _____ a trip to the coast.', 'planning', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'He is devising a strategy to enter a new market.', 'He is _____ a strategy to enter a new market.', 'devising', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Our long-term objective is to achieve financial independence.', 'Our long-term _____ is to achieve financial independence.', 'objective', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is on the verge of making a major breakthrough.', 'She is on the _____ of making a major breakthrough.', 'verge', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are projecting a conservative growth rate for next year.', 'They are _____ a conservative growth rate for next year.', 'projecting', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We are committed to realizing this ambitious vision.', 'We are _____ to realizing this ambitious vision.', 'committed', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I have an idea.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She will travel very soon.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He has a big plan.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'We will see what happens.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'It will be fun.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I''m setting aside some money for a rainy day.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She has applied for a grant to fund her research.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is thinking about going back to school.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'They are scheduled to present their findings next week.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'I intend to learn a new skill this year.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'We are finalizing the logistics for the new product launch.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'His five-year plan is incredibly ambitious and multifaceted.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The committee is slated to make its final decision tomorrow.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'She is laying the groundwork for a future political campaign.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'They are bracing themselves for the challenges that lie ahead.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;
-- =========================
-- Topic: Daily Routines (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I go to sleep at ten.', 'I go to _____ at ten.', 'sleep', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He takes a shower in the evening.', 'He takes a _____ in the evening.', 'shower', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She eats breakfast quickly.', 'She eats _____ quickly.', 'breakfast', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We check our email in the morning.', 'We _____ our email in the morning.', 'check', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I commute to work by train.', 'I _____ to work by train.', 'commute', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He often skips breakfast when he is in a hurry.', 'He often _____ breakfast when he is in a hurry.', 'skips', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She prepares a to-do list for the next day.', 'She prepares a _____ list for the next day.', 'to-do', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They try to share the household chores equally.', 'They try to _____ the household chores equally.', 'share', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I try to go for a short run before work.', 'I try to go for a short _____ before work.', 'run', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She usually gets home from the office around 7 PM.', 'She usually gets _____ from the office around 7 PM.', 'home', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'His morning ritual is non-negotiable for his mental clarity.', 'His morning _____ is non-negotiable for his mental clarity.', 'ritual', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She juggles domestic responsibilities with a demanding career.', 'She _____ domestic responsibilities with a demanding career.', 'juggles', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They find their daily grind to be increasingly monotonous.', 'They find their daily _____ to be increasingly monotonous.', 'grind', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He adheres to a strict sleep schedule, even on weekends.', 'He _____ to a strict sleep schedule, even on weekends.', 'adheres', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She meticulously organizes her workspace before leaving the office.', 'She _____ organizes her workspace before leaving the office.', 'meticulously', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I wash my face.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He reads the newspaper.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She gets on the subway.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'We go to the gym.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I make my bed.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He always feels tired in the middle of the afternoon.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She has a lot of meetings scheduled for today.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'I need to pick up the children from school.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'They walk the dog together in the evening.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She enjoys a quiet moment with a cup of tea.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'He finds it challenging to deviate from his established routine.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Her productivity hinges on the first two hours of her workday.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'They implemented a system to optimize their daily workflow.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'She deliberately sets aside time for unstructured relaxation.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The monotony of the daily commute can be draining.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Weather (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'It is hot and humid today.', 'It is hot and _____ today.', 'humid', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The sun is shining brightly.', 'The sun is _____ brightly.', 'shining', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'It is a beautiful day outside.', 'It is a _____ day outside.', 'beautiful', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I can see a rainbow.', 'I can see a _____.', 'rainbow', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The wind is very strong.', 'The _____ is very strong.', 'wind', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The weather is supposed to be mild for the rest of the week.', 'The weather is supposed to be _____ for the rest of the week.', 'mild', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are expecting a severe thunderstorm late tonight.', 'They are expecting a _____ thunderstorm late tonight.', 'severe', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The air quality is very poor due to the wildfires.', 'The _____ quality is very poor due to the wildfires.', 'air', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We experienced some light drizzle on our way home.', 'We experienced some light _____ on our way home.', 'drizzle', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The temperature dropped suddenly when the sun went down.', 'The temperature _____ suddenly when the sun went down.', 'dropped', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The barometer indicates a significant drop in atmospheric pressure.', 'The barometer _____ a significant drop in atmospheric pressure.', 'indicates', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This unseasonable weather pattern is highly anomalous.', 'This _____ weather pattern is highly anomalous.', 'unseasonable', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The coastal region is bracing for a torrential downpour.', 'The coastal region is _____ for a torrential downpour.', 'bracing', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Permafrost is thawing at an unprecedented rate due to warming.', '_____ is thawing at an unprecedented rate due to warming.', 'Permafrost', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The prolonged heatwave has put a significant strain on the power grid.', 'The prolonged _____ has put a significant strain on the power grid.', 'heatwave', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'It is cloudy today.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'You should take your jacket.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'It is freezing outside.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I love the sound of the rain.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The weather is very nice.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The fog is so thick I can barely see the road.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'There is a possibility we might get a hailstorm later.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The weather forecast was completely wrong again.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'It''s supposed to clear up by the afternoon.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The changing of the seasons is beautiful here.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'Climatologists are analyzing long-term meteorological data patterns.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The anticyclone is responsible for the current stretch of clear skies.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Fluctuations in the jet stream are causing this period of instability.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The arid conditions in the region are conducive to wildfires.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'El Niño events have a profound impact on global weather systems.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Food and Drinks (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I am very thirsty.', 'I am very _____.', 'thirsty', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She likes spicy food.', 'She likes _____ food.', 'spicy', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He ordered a hamburger and fries.', 'He ordered a _____ and fries.', 'hamburger', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We are having pasta for dinner tonight.', 'We are having _____ for dinner tonight.', 'pasta', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This fruit is very sweet.', 'This fruit is very _____.', 'sweet', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He is trying to cut down on caffeine.', 'He is trying to cut _____ on caffeine.', 'down', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This dish is considered a local specialty.', 'This dish is considered a local _____.', 'specialty', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I''m not very keen on seafood.', 'I''m not very _____ on seafood.', 'keen', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She asked the waiter for the vegetarian menu.', 'She asked the waiter for the _____ menu.', 'vegetarian', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We had a delicious three-course meal at that restaurant.', 'We had a delicious _____ meal at that restaurant.', 'three-course', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The umami flavor in this broth is exceptionally well-developed.', 'The _____ flavor in this broth is exceptionally well-developed.', 'umami', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is very particular about the provenance of his ingredients.', 'He is very particular about the _____ of his ingredients.', 'provenance', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This dish is a modern deconstruction of a classic recipe.', 'This dish is a modern _____ of a classic recipe.', 'deconstruction', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The restaurant earned a Michelin star for its innovative cuisine.', 'The restaurant earned a _____ star for its innovative cuisine.', 'Michelin', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Her palate is sophisticated enough to detect the most subtle spices.', 'Her _____ is sophisticated enough to detect the most subtle spices.', 'palate', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I like cheese and crackers.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He eats an apple every day.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She wants a glass of juice.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The tea is too hot to drink.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I need a fork and a knife.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'Let''s make a reservation for eight o''clock tonight.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He prefers savory snacks over sweet ones.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'I am trying out a new diet this month.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The ingredients for this recipe are all locally sourced.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is a wonderful host and an amazing cook.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The culinary institute emphasizes rigorous training in classical French techniques.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'This particular vintage pairs perfectly with roasted red meats.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Molecular gastronomy explores the physical and chemical transformations of ingredients.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The degustation menu offers a comprehensive sampling of the chef''s signature dishes.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Food security and sustainable agriculture remain pressing global issues.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Travel (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I need to find my passport.', 'I need to find my _____.', 'passport', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We are going to the airport.', 'We are going to the _____.', 'airport', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is packing her bags.', 'She is _____ her bags.', 'packing', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The hotel has a swimming pool.', 'The hotel has a swimming _____.', 'pool', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They will visit Paris next month.', 'They will visit _____ next month.', 'Paris', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'You need to go through security before boarding.', 'You need to go through _____ before boarding.', 'security', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He exchanged his money for the local currency.', 'He exchanged his money for the local _____.', 'currency', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She bought some souvenirs for her friends.', 'She bought some _____ for her friends.', 'souvenirs', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We are staying at a bed and breakfast.', 'We are staying at a _____ and breakfast.', 'bed', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'It is always wise to learn a few local customs.', 'It is always wise to learn a few local _____.', 'customs', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The travel agency offers bespoke itineraries for discerning clients.', 'The travel agency offers _____ itineraries for discerning clients.', 'bespoke', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is an intrepid explorer who thrives in remote locations.', 'He is an _____ explorer who thrives in remote locations.', 'intrepid', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Many travelers are now seeking authentic, immersive experiences.', 'Many travelers are now seeking authentic, _____ experiences.', 'immersive', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The geopolitical situation necessitated a change in their travel plans.', 'The _____ situation necessitated a change in their travel plans.', 'geopolitical', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She had to deal with a lot of bureaucratic red tape to get her visa.', 'She had to deal with a lot of _____ red tape to get her visa.', 'bureaucratic', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The flight is long.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'Where is my bag?', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is on a boat.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She loves the beach.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I need a map.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The train journey through the mountains was spectacular.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'We had to confirm our hotel reservation.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He got lost trying to find the museum.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She prefers traveling light with only a backpack.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'They went on a guided tour of the ancient ruins.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'Ecotourism is promoted as a sustainable alternative to mass travel.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The consulate issued a travel advisory for the entire region.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'His nomadic lifestyle means he rarely stays in one place for long.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'She experienced profound culture shock upon her arrival.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Navigating foreign transportation systems can be daunting.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Shopping (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The market is crowded.', 'The _____ is crowded.', 'market', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I need a new pair of jeans.', 'I need a new _____ of jeans.', 'pair', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This shirt is on sale.', 'This shirt is on _____.', 'sale', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Where is the fitting room?', 'Where is the _____ room?', 'fitting', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He paid with cash.', 'He paid with _____.', 'cash', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She is waiting in the checkout line.', 'She is waiting in the _____ line.', 'checkout', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I am looking for the electronics department.', 'I am looking for the _____ department.', 'electronics', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This product comes with a two-year warranty.', 'This product comes with a two-year _____.', 'warranty', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They offer free shipping on orders over fifty dollars.', 'They offer free _____ on orders over fifty dollars.', 'shipping', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is browsing for shoes online.', 'He is _____ for shoes online.', 'browsing', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The retailer had to recall the product due to a manufacturing defect.', 'The retailer had to _____ the product due to a manufacturing defect.', 'recall', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Consumer behavior is often influenced by subtle advertising.', 'Consumer _____ is often influenced by subtle advertising.', 'behavior', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This boutique offers an exclusive range of designer apparel.', 'This boutique offers an _____ range of designer apparel.', 'exclusive', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The store''s loyalty program provides numerous perks.', 'The store''s _____ program provides numerous perks.', 'loyalty', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The rise of e-commerce has disrupted traditional brick-and-mortar stores.', 'The rise of _____ has disrupted traditional brick-and-mortar stores.', 'e-commerce', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I need some help.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'It is too small.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'Do you have this in blue?', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I will take it.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The shop is open.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I''d like to return this item, please.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is trying to find a bargain at the flea market.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He forgot to bring his reusable shopping bags.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The shopping cart has a broken wheel.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'This coupon expires at the end of the week.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The company''s merchandise is ethically sourced and sustainable.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Visual merchandising plays a key role in attracting customers.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He is a very frugal shopper who always looks for discounts.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The store''s inventory management system is highly inefficient.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The economic downturn has affected consumer spending habits.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: School Life (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I am in the classroom.', 'I am in the _____.', 'classroom', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is my best friend at school.', 'She is my best _____ at school.', 'friend', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He likes his English class.', 'He likes his _____ class.', 'English', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We have a lot of homework.', 'We have a lot of _____.', 'homework', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The school bus is yellow.', 'The school _____ is yellow.', 'bus', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She is running for class president.', 'She is _____ for class president.', 'running', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is studying hard for his final exams.', 'He is _____ hard for his final exams.', 'studying', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The school cafeteria serves lunch at noon.', 'The school _____ serves lunch at noon.', 'cafeteria', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I have to give a presentation in history class.', 'I have to give a _____ in history class.', 'presentation', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He participates in many extracurricular activities.', 'He participates in many _____ activities.', 'extracurricular', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The university''s admission criteria are extremely competitive.', 'The university''s _____ criteria are extremely competitive.', 'admission', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He was suspended for academic dishonesty.', 'He was suspended for academic _____.', 'dishonesty', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Her thesis advisor provided invaluable guidance.', 'Her thesis _____ provided invaluable guidance.', 'advisor', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The syllabus outlines all the required reading for the semester.', 'The _____ outlines all the required reading for the semester.', 'syllabus', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She graduated with high honors in political science.', 'She graduated with high _____ in political science.', 'honors', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The test was hard.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I have a new pencil.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She is a smart student.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is late for class.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I like my new teacher.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I need to borrow your notes from yesterday''s lecture.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The school principal gave a speech at the assembly.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is trying to improve her grades this semester.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'We have a group project due next week.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He forgot his locker combination.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The pedagogical methods used in this school are quite innovative.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He struggled with the prerequisite courses for his major.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The accreditation process for the new program is rigorous.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'She is contemplating a semester abroad to broaden her horizons.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'His extracurricular achievements bolstered his university application.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Hobbies (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'He likes to play chess.', 'He likes to play _____.', 'chess', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She enjoys dancing.', 'She enjoys _____.', 'dancing', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'My dad loves fishing.', 'My dad loves _____.', 'fishing', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I collect stamps.', 'I collect _____.', 'stamps', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We like playing board games.', 'We like playing _____ games.', 'board', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She took up photography as a hobby.', 'She took _____ photography as a hobby.', 'up', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He finds woodworking to be very therapeutic.', 'He finds _____ to be very therapeutic.', 'woodworking', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is learning how to knit a scarf.', 'She is learning how to _____ a scarf.', 'knit', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I spend my weekends practicing the piano.', 'I spend my weekends _____ the piano.', 'practicing', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are avid birdwatchers.', 'They are avid _____.', 'birdwatchers', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'He is passionate about amateur radio operation.', 'He is passionate about _____ radio operation.', 'amateur', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Her hobby is calligraphy, which requires immense patience.', 'Her hobby is _____, which requires immense patience.', 'calligraphy', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They participate in complex historical reenactments.', 'They participate in complex historical _____.', 'reenactments', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She finds the intricate art of model shipbuilding fascinating.', 'She finds the _____ art of model shipbuilding fascinating.', 'intricate', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'His dedication to rock climbing is truly admirable.', 'His _____ to rock climbing is truly admirable.', 'dedication', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I like to draw.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He plays games.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She sings well.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'We bake cakes.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'What is your hobby?', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She joined a book club to discuss novels.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is restoring an old motorcycle in his garage.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'I find gardening to be a very relaxing activity.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'They go camping in the mountains every summer.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is attending a pottery class.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'His avocation is philately, the study of stamps.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'She finds solace in the meticulous process of origami.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'His engagement in competitive programming is more than just a hobby.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'They are enthusiasts of urban exploration.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Her pursuit of astrophotography requires specialized equipment.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Health (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I have a headache.', 'I have a _____.', 'headache', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He hurt his arm.', 'He hurt his _____.', 'arm', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She feels very tired.', 'She feels very _____.', 'tired', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'You should get more rest.', 'You should get more _____.', 'rest', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He has a high fever.', 'He has a high _____.', 'fever', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She is trying to improve her overall well-being.', 'She is trying to improve her overall _____.', 'well-being', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The doctor gave him a prescription for the pain.', 'The doctor gave him a _____ for the pain.', 'prescription', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is trying to maintain a healthy weight.', 'He is trying to _____ a healthy weight.', 'maintain', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I am allergic to pollen.', 'I am _____ to pollen.', 'allergic', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Good hygiene is important to prevent illness.', 'Good _____ is important to prevent illness.', 'hygiene', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The new treatment has shown promising results in clinical trials.', 'The new _____ has shown promising results in clinical trials.', 'treatment', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is consulting a specialist about his condition.', 'He is consulting a _____ about his condition.', 'specialist', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The lymphatic system is crucial for immune function.', 'The _____ system is crucial for immune function.', 'lymphatic', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is studying the epidemiology of infectious diseases.', 'She is studying the _____ of infectious diseases.', 'epidemiology', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The prognosis is favorable, but recovery will take time.', 'The _____ is favorable, but recovery will take time.', 'prognosis', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'My stomach hurts.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is at the hospital.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She needs medicine.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I feel dizzy.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'Get well soon.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He scheduled his annual check-up with the doctor.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'I am trying to boost my immune system.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is recovering from a minor operation.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He suffers from chronic back pain.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Proper nutrition is vital for good health.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The patient''s symptoms are indicative of a neurological disorder.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He is genetically predisposed to cardiovascular ailments.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The efficacy of this new drug is still being evaluated.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Psychosomatic illnesses are physical conditions exacerbated by mental factors.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Cardiovascular exercise strengthens the heart and improves circulation.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Jobs and Careers (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'She is a very good lawyer.', 'She is a very good _____.', 'lawyer', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He wants to be a pilot.', 'He wants to be a _____.', 'pilot', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I have a job interview today.', 'I have a job _____ today.', 'interview', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The meeting starts at 10 AM.', 'The _____ starts at 10 AM.', 'meeting', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'My new colleague is very helpful.', 'My new _____ is very helpful.', 'colleague', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She is working on an important project for her client.', 'She is working on an important _____ for her client.', 'project', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He received a promotion and a significant raise.', 'He received a promotion and a significant _____.', 'raise', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The company is hiring new employees this month.', 'The company is _____ new employees this month.', 'hiring', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I need to finish this report by the deadline.', 'I need to finish this _____ by the deadline.', 'report', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He decided to quit his job and start his own business.', 'He decided to _____ his job and start his own business.', 'quit', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'She has a very demanding and high-pressure occupation.', 'She has a very demanding and high-pressure _____.', 'occupation', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The corporation is implementing a new hierarchical structure.', 'The corporation is _____ a new hierarchical structure.', 'implementing', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is a seasoned professional with a wealth of experience.', 'He is a _____ professional with a wealth of experience.', 'seasoned', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The board of directors approved the new remuneration policy.', 'The board of directors approved the new _____ policy.', 'remuneration', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Her expertise in this niche field is unparalleled.', 'Her _____ in this niche field is unparalleled.', 'expertise', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'He is a police officer.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She is an artist.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I am a student.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'My work is hard.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I need a new job.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She is preparing her resume and a cover letter.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The company offers great benefits, including health insurance.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is unhappy with his current work-life balance.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'I am attending a professional development workshop.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She works remotely from her home office.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'He is contemplating a significant career transition.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The industry is facing a shortage of qualified personnel.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'She successfully negotiated the terms of her employment contract.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'His entrepreneurial spirit led him to found two successful companies.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The probationary period for this position is six months.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Family (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'My aunt and uncle are visiting us.', 'My _____ and uncle are visiting us.', 'aunt', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She has a very big family.', 'She has a very _____ family.', 'big', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'My cousins are very funny.', 'My _____ are very funny.', 'cousins', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He lives with his parents.', 'He lives with his _____.', 'parents', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We are a very happy family.', 'We are a very _____ family.', 'happy', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She is the middle child in her family.', 'She is the _____ child in her family.', 'middle', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He has a very close relationship with his siblings.', 'He has a very close _____ with his siblings.', 'relationship', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We have a family gathering every month.', 'We have a family _____ every month.', 'gathering', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'My in-laws are coming to stay for the weekend.', 'My _____ are coming to stay for the weekend.', 'in-laws', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are planning to start a family soon.', 'They are planning to _____ a family soon.', 'start', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The matriarch of the family is highly respected by everyone.', 'The _____ of the family is highly respected by everyone.', 'matriarch', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are researching their ancestral lineage.', 'They are researching their _____ lineage.', 'ancestral', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Sibling rivalry was a significant factor in their childhood.', 'Sibling _____ was a significant factor in their childhood.', 'rivalry', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He has been estranged from his brother for many years.', 'He has been _____ from his brother for many years.', 'estranged', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The concept of the nuclear family has evolved significantly over time.', 'The concept of the _____ family has evolved significantly over time.', 'nuclear', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I miss my family.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'My sister is very tall.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is a good father.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She is my wife.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'They are my parents.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He takes after his father in many ways.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'We are trying to resolve a family dispute.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is responsible for looking after her younger siblings.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Family traditions are very important to us.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is very proud of his family''s heritage.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The inheritance was divided equitably among the beneficiaries.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Generational trauma can be passed down in families.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The genealogical records were incomplete and difficult to decipher.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'They are navigating the complexities of co-parenting after their divorce.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The family''s coat of arms dates back to the sixteenth century.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Technology (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Technology' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I need to charge my phone.', 'I need to _____ my phone.', 'charge', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The computer is not working.', 'The _____ is not working.', 'computer', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is sending a text message.', 'She is sending a _____ message.', 'text', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is playing a game on his tablet.', 'He is playing a game on his _____.', 'tablet', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I forgot my password.', 'I forgot my _____.', 'password', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I need to install an antivirus program.', 'I need to _____ an antivirus program.', 'install', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The Wi-Fi signal is very weak here.', 'The Wi-Fi _____ is very weak here.', 'signal', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is uploading photos to the cloud.', 'She is _____ photos to the cloud.', 'uploading', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This new app has a lot of useful features.', 'This new app has a lot of useful _____.', 'features', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is a specialist in data analysis.', 'He is a specialist in _____ analysis.', 'data', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The database architecture needs to be optimized for scalability.', 'The database _____ needs to be optimized for scalability.', 'architecture', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is working on a sophisticated machine learning algorithm.', 'He is working on a sophisticated machine learning _____.', 'algorithm', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are concerned about the ethical implications of artificial intelligence.', 'They are concerned about the ethical _____ of artificial intelligence.', 'implications', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This system uses biometric authentication for security.', 'This system uses _____ authentication for security.', 'biometric', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The main bottleneck is the latency of the network.', 'The main _____ is the latency of the network.', 'bottleneck', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The screen is broken.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I love my new camera.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He has a new laptop.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I need to check my email.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The printer needs paper.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'This software is not compatible with my operating system.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She accidentally deleted an important file.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is learning to code in Python.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'We are experiencing some technical difficulties.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is subscribed to too many streaming services.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The server migration is scheduled for midnight to minimize downtime.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Quantum computing represents a paradigm shift in processing power.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The proliferation of IoT devices raises significant privacy concerns.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'They are implementing a robust cybersecurity framework.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The user interface is clunky and counterintuitive.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Sports (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Sports' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'He is a great athlete.', 'He is a great _____.', 'athlete', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Our team needs a new coach.', 'Our team needs a new _____.', 'coach', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She won a gold medal.', 'She won a gold _____.', 'medal', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I am going to the stadium.', 'I am going to the _____.', 'stadium', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He hit the ball very hard.', 'He hit the _____ very hard.', 'ball', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The referee made a controversial decision.', 'The _____ made a controversial decision.', 'referee', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is competing in the tournament tomorrow.', 'She is _____ in the tournament tomorrow.', 'competing', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He injured his ankle during practice.', 'He _____ his ankle during practice.', 'injured', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The crowd cheered loudly for the home team.', 'The crowd _____ loudly for the home team.', 'cheered', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are practicing for the championship game.', 'They are practicing for the _____ game.', 'championship', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The athlete''s performance was truly exceptional.', 'The athlete''s _____ was truly exceptional.', 'performance', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He was disqualified for a technical foul.', 'He was _____ for a technical foul.', 'disqualified', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The team''s defensive strategy was impenetrable.', 'The team''s defensive _____ was impenetrable.', 'strategy', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She shattered the previous world record by three seconds.', 'She _____ the previous world record by three seconds.', 'shattered', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'His rigorous training regimen focuses on endurance.', 'His rigorous training _____ focuses on endurance.', 'regimen', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'She can run fast.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He plays golf.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I like to ski.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'They are a good team.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'What is the score?', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The stadium was packed with excited fans.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is recovering from a serious sports injury.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is considered a rising star in the world of tennis.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'They lost the match in the final few seconds.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Physical fitness is important for everyone.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The team''s unprecedented winning streak captivated the nation.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Advanced analytics are revolutionizing how teams scout for talent.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The contract negotiations between the player and the club have stalled.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Her agility and precision are unmatched in the sport.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The investigation revealed widespread doping allegations.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Environment (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Environment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'We should not waste water.', 'We should not _____ water.', 'waste', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is planting a new tree.', 'He is _____ a new tree.', 'planting', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Air pollution is bad for our health.', 'Air _____ is bad for our health.', 'pollution', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The forest is quiet and beautiful.', 'The _____ is quiet and beautiful.', 'forest', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She uses a reusable water bottle.', 'She uses a _____ water bottle.', 'reusable', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'We need to reduce our consumption of single-use plastics.', 'We need to _____ our consumption of single-use plastics.', 'reduce', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Solar power is a clean source of energy.', 'Solar _____ is a clean source of energy.', 'power', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are working to protect endangered species.', 'They are working to protect _____ species.', 'endangered', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Climate change is a serious global challenge.', 'Climate _____ is a serious global challenge.', 'change', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The government announced a new recycling program.', 'The government announced a new _____ program.', 'recycling', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The company is investing in sustainable business practices.', 'The company is investing in _____ business practices.', 'sustainable', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Deforestation is a major contributor to global warming.', '_____ is a major contributor to global warming.', 'Deforestation', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The initiative aims to curb greenhouse gas emissions.', 'The initiative aims to _____ greenhouse gas emissions.', 'curb', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Ocean acidification poses a severe threat to coral reefs.', 'Ocean _____ poses a severe threat to coral reefs.', 'acidification', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Biodiversity is essential for ecosystem resilience.', '_____ is essential for ecosystem resilience.', 'Biodiversity', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'Turn off the lights.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I love nature.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The flower is red.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'Do not litter.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The Earth is our home.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'We are running out of natural resources.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is concerned about the future of the planet.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She joined an environmental protection group.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The melting ice caps are a visible sign of global warming.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'They are protesting against the new factory.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The ecological impact of this project has been severely underestimated.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'International summits are convened to address climate change.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Habitat destruction is the primary cause of extinction.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Carbon offsetting schemes are becoming more popular.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The transition to renewable energy is imperative.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Transportation (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Transportation' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The next train arrives at platform two.', 'The next _____ arrives at platform two.', 'train', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I need to buy a bus ticket.', 'I need to buy a bus _____.', 'ticket', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is waiting for the traffic light.', 'He is waiting for the _____ light.', 'traffic', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is learning to ride a motorcycle.', 'She is learning to _____ a motorcycle.', 'ride', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The ship is sailing to the island.', 'The _____ is sailing to the island.', 'ship', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The morning commute is always very crowded.', 'The morning _____ is always very crowded.', 'commute', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He got a speeding ticket on the highway.', 'He got a _____ ticket on the highway.', 'speeding', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The city is expanding its subway network.', 'The city is _____ its subway network.', 'expanding', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Public transportation is a good alternative to driving.', 'Public transportation is a good _____ to driving.', 'alternative', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'All passengers must board the plane now.', 'All _____ must board the plane now.', 'passengers', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The new high-speed rail will drastically reduce travel time.', 'The new high-speed _____ will drastically reduce travel time.', 'rail', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Urban mobility solutions are focusing on sustainability.', 'Urban _____ solutions are focusing on sustainability.', 'mobility', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The logistics industry relies on efficient transportation networks.', 'The _____ industry relies on efficient transportation networks.', 'logistics', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This vehicle is equipped with an autonomous driving system.', 'This vehicle is _____ with an autonomous driving system.', 'equipped', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The existing infrastructure cannot support the increase in traffic.', 'The existing _____ cannot support the increase in traffic.', 'infrastructure', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I am in a taxi.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The bus is late again.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He missed the train.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She is on a big boat.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The road is very long.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'We were stuck in a traffic jam for two hours.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The flight has been cancelled due to the storm.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is renewing his driver''s license.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The city needs to improve its public transport.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She prefers to cycle to work for exercise.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'Intermodal freight transport uses multiple modes of transportation.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The government is subsidizing electric vehicles to promote adoption.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Pedestrian-friendly zones are being created in the city center.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The deregulation of the airline industry led to lower fares.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The maglev train is a marvel of modern engineering.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Entertainment (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The film was very exciting.', 'The _____ was very exciting.', 'film', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is a famous actor.', 'He is a famous _____.', 'actor', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I bought tickets for the show.', 'I bought _____ for the show.', 'tickets', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She loves to go to the circus.', 'She loves to go to the _____.', 'circus', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We are listening to a new song.', 'We are listening to a new _____.', 'song', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The movie''s plot had an unexpected twist.', 'The movie''s _____ had an unexpected twist.', 'plot', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is a stand-up comedian.', 'He is a stand-up _____.', 'comedian', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The band is on a world tour.', 'The band is on a world _____.', 'tour', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This TV series has become very popular.', 'This TV _____ has become very popular.', 'series', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She reads the entertainment section of the news.', 'She reads the _____ section of the news.', 'entertainment', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The film''s cinematography was absolutely stunning.', 'The film''s _____ was absolutely stunning.', 'cinematography', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The protagonist''s internal conflict drives the story.', 'The _____ internal conflict drives the story.', 'protagonist', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'His directorial debut received critical acclaim.', 'His _____ debut received critical acclaim.', 'directorial', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The satirical elements of the play were very sharp.', 'The _____ elements of the play were very sharp.', 'satirical', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The soundtrack perfectly complements the film''s atmosphere.', 'The soundtrack perfectly _____ the film''s atmosphere.', 'complements', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I like this band.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The show was great.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is a magician.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'Let''s watch a comedy.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She is a star.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I prefer independent films to big-budget blockbusters.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The new art exhibition opens this Friday.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He writes reviews for a popular entertainment blog.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The audience gave the performers a standing ovation.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'This video game has incredibly realistic graphics.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The film explores existential themes with profound depth.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The actor''s nuanced performance was widely praised.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The streaming wars have fragmented the media landscape.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The screenplay''s nonlinear narrative was confusing for some.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The improvisation in the jazz performance was masterful.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Holidays (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Holidays' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'We are going on a summer holiday.', 'We are going on a _____ holiday.', 'summer', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are decorating the tree.', 'They are _____ the tree.', 'decorating', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is cooking a special meal.', 'She is _____ a special meal.', 'cooking', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He received many presents.', 'He received many _____.', 'presents', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'There is a big parade in the street.', 'There is a big _____ in the street.', 'parade', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'This holiday celebrates the country''s independence.', 'This holiday _____ the country''s independence.', 'celebrates', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Family traditions are very important to them.', 'Family _____ are very important to them.', 'traditions', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The atmosphere in the city is very festive.', 'The _____ in the city is very festive.', 'atmosphere', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are planning a large feast for all their relatives.', 'They are planning a large _____ for all their relatives.', 'feast', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We are looking forward to the long weekend.', 'We are looking _____ to the long weekend.', 'forward', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The festival is a vibrant showcase of cultural heritage.', 'The festival is a _____ showcase of cultural heritage.', 'vibrant', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The origins of this celebration are shrouded in mystery.', 'The _____ of this celebration are shrouded in mystery.', 'origins', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The holiday has become increasingly commercialized over the years.', 'The holiday has become increasingly _____ over the years.', 'commercialized', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The solstice is observed with ancient rituals.', 'The _____ is observed with ancient rituals.', 'solstice', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The ceremony is a solemn commemoration of a historical event.', 'The ceremony is a _____ commemoration of a historical event.', 'solemn', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'It is a fun day.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I love this holiday.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'We eat special food.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The school is closed.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He is going on a trip.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She is wrapping presents for her family.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The children are hunting for Easter eggs.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The entire town participates in the festival.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is booking a flight for his vacation.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'We always watch the fireworks display.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The jubilee marks the 50th anniversary of the queen''s reign.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'This observance is a blend of secular and religious traditions.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The festivities are a testament to the community''s resilience.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Many people make a pilgrimage to this sacred site.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The government has declared a public holiday.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Animals (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'A lion is a wild animal.', 'A lion is a _____ animal.', 'wild', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'My pet is a small hamster.', 'My _____ is a small hamster.', 'pet', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'A snake has no legs.', 'A snake has no _____.', 'legs', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Monkeys like to climb trees.', 'Monkeys like to _____ trees.', 'climb', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'A giraffe has a very long neck.', 'A giraffe has a very long _____.', 'neck', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The veterinarian is checking the dog''s health.', 'The _____ is checking the dog''s health.', 'veterinarian', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Penguins are birds that cannot fly.', 'Penguins are _____ that cannot fly.', 'birds', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This is a protected habitat for endangered species.', 'This is a protected _____ for endangered species.', 'habitat', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is studying the behavior of wolves.', 'He is studying the _____ of wolves.', 'behavior', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Many butterflies migrate long distances.', 'Many butterflies _____ long distances.', 'migrate', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The illegal poaching of elephants is a serious crime.', 'The illegal _____ of elephants is a serious crime.', 'poaching', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This species has a very complex social structure.', 'This species has a very complex social _____.', 'structure', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The reintroduction of predators has restored the ecosystem.', 'The _____ of predators has restored the ecosystem.', 'reintroduction', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Chameleons are masters of camouflage.', 'Chameleons are masters of _____.', 'camouflage', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This is a nocturnal animal, active only at night.', 'This is a _____ animal, active only at night.', 'nocturnal', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'The bird is singing.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The cat is soft.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'I am afraid of spiders.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He has a pet fish.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The bear is sleeping.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The zoo has a new exhibit for the pandas.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is training his dog to obey commands.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is volunteering at an animal rescue center.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'This area is known for its diverse wildlife.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The whale is the largest mammal on Earth.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The biodiversity of the rainforest is astounding.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'This particular amphibian is critically endangered.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He is a biologist specializing in invertebrate zoology.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The symbiotic relationship benefits both organisms.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Habitat fragmentation isolates populations and reduces genetic diversity.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: News and Media (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'News and Media' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'He is a famous news anchor.', 'He is a famous news _____.', 'anchor', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She took a great photograph.', 'She took a great _____.', 'photograph', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The story is on the front page.', 'The story is on the _____ page.', 'front', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I get my news from the internet.', 'I get my news from the _____.', 'internet', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The magazine is published weekly.', 'The _____ is published weekly.', 'magazine', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The journalist won an award for her article.', 'The _____ won an award for her article.', 'journalist', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'It is important to verify the sources of your information.', 'It is important to _____ the sources of your information.', 'verify', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The politician gave a press conference.', 'The politician gave a _____ conference.', 'press', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This documentary is about climate change.', 'This _____ is about climate change.', 'documentary', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The editor has the final say on what gets published.', 'The _____ has the final say on what gets published.', 'editor', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The exposé revealed widespread corporate corruption.', 'The _____ revealed widespread corporate corruption.', 'exposé', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The article was retracted after inaccuracies were found.', 'The article was _____ after inaccuracies were found.', 'retracted', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is an independent correspondent reporting from the war zone.', 'He is an independent _____ reporting from the war zone.', 'correspondent', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The media''s portrayal of the event was highly subjective.', 'The media''s _____ of the event was highly subjective.', 'portrayal', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The rapid dissemination of information has its downsides.', 'The rapid _____ of information has its downsides.', 'dissemination', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'He is reading a paper.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'This is sad news.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'It is on the radio.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She writes for a blog.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'That is fake news.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The news spread quickly on social media.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He subscribes to several online newspapers.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The broadcast was interrupted for a special report.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She works as an investigative reporter.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The headline was very misleading.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The journalist was criticized for not protecting her sources.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Objectivity and impartiality are tenets of good journalism.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The conglomerate owns multiple media outlets.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The rise of citizen journalism has changed the media landscape.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The op-ed piece sparked a heated public debate.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Culture (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I love visiting art museums.', 'I love visiting art _____.', 'museums', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This building is a historical landmark.', 'This building is a _____ landmark.', 'historical', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is interested in ancient history.', 'He is interested in _____ history.', 'ancient', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is learning a traditional dance.', 'She is learning a _____ dance.', 'traditional', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They have many interesting customs.', 'They have many interesting _____.', 'customs', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'This ceremony is an important part of their heritage.', 'This ceremony is an important part of their _____.', 'heritage', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The city is known for its diverse population.', 'The city is known for its _____ population.', 'diverse', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is studying the local folklore and legends.', 'He is studying the local _____ and legends.', 'folklore', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This type of music originated in the 19th century.', 'This type of music _____ in the 19th century.', 'originated', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Cultural exchange helps to build understanding.', 'Cultural _____ helps to build understanding.', 'exchange', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'The museum is repatriating the stolen artifacts.', 'The museum is _____ the stolen artifacts.', 'repatriating', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'This tradition has been passed down orally through generations.', 'This tradition has been passed down _____ through generations.', 'orally', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The sociologist is studying cultural assimilation.', 'The sociologist is studying cultural _____.', 'assimilation', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'The ancient script is almost impossible to decipher.', 'The ancient script is almost impossible to _____.', 'decipher', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'His work explores the juxtaposition of modern and traditional values.', 'His work explores the _____ of modern and traditional values.', 'juxtaposition', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I like this painting.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'This is an old song.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The festival was fun.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He wears a traditional hat.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'The food is very different.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'We are trying to preserve our cultural identity.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The castle was built in the Middle Ages.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is fascinated by ancient mythology.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'The gallery features work by indigenous artists.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'Globalization can be a threat to local cultures.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The intangible cultural heritage of this community is remarkable.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Anthropologists study the complex fabric of human society.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The government has initiatives to protect endangered languages.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Intercultural communication requires empathy and open-mindedness.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The diaspora community strives to maintain its cultural traditions.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;

-- =========================
-- Topic: Future Plans (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO listening_exercises (audio_url, transcript, question, answer, level, topic_id, question_type) VALUES
       -- Type 1: FILL_IN_THE_BLANK (15)
       -- EASY (A1-A2) (5)
       (NULL, 'He will start his new job next week.', 'He will _____ his new job next week.', 'start', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'I am going to the store later.', 'I am _____ to the store later.', 'going', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They will have a party on Saturday.', 'They will have a _____ on Saturday.', 'party', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She wants to be a writer when she grows up.', 'She wants to be a _____ when she grows up.', 'writer', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We are moving to a new city soon.', 'We are _____ to a new city soon.', 'moving', 'EASY', topic_id, 'FILL_IN_THE_BLANK'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I am determined to pass this exam.', 'I am _____ to pass this exam.', 'determined', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is focused on her long-term career goals.', 'She is focused on her long-term career _____.', 'goals', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He has no intention of quitting his team.', 'He has no _____ of quitting his team.', 'intention', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'We are discussing our plans for the summer vacation.', 'We are _____ our plans for the summer vacation.', 'discussing', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are hoping to get married next year.', 'They are _____ to get married next year.', 'hoping', 'MEDIUM', topic_id, 'FILL_IN_THE_BLANK'),
       -- HARD (C1-C2) (5)
       (NULL, 'He is finalizing the blueprint for his new business venture.', 'He is _____ the blueprint for his new business venture.', 'finalizing', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'She is poised to take over the company as CEO.', 'She is _____ to take over the company as CEO.', 'poised', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'They are developing a contingency plan in case of failure.', 'They are developing a _____ plan in case of failure.', 'contingency', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'Our foremost priority is to secure additional funding.', 'Our _____ priority is to secure additional funding.', 'foremost', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),
       (NULL, 'He is outlining a roadmap for the project''s next phase.', 'He is _____ a roadmap for the project''s next phase.', 'outlining', 'HARD', topic_id, 'FILL_IN_THE_BLANK'),

       -- Type 2: LISTENING_DICTATION (15)
       -- EASY (A1-A2) (5)
       (NULL, 'I have a plan.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'She will be here tomorrow.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'He will study medicine.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'We will see what happens.', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       (NULL, 'What will you do next?', NULL, NULL, 'EASY', topic_id, 'DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I''ve set some ambitious goals for myself this year.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'She is looking forward to graduating from university.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'He is not sure what he wants to do in the future.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'They are optimistic about their chances of success.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       (NULL, 'We need to make a final decision soon.', NULL, NULL, 'MEDIUM', topic_id, 'DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'We must anticipate potential obstacles and prepare accordingly.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Her career trajectory suggests she is destined for a leadership role.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'The team is brainstorming innovative strategies for the coming year.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'He is laying the groundwork for a major international expansion.', NULL, NULL, 'HARD', topic_id, 'DICTATION'),
       (NULL, 'Our strategic vision is to completely disrupt the entire industry.', NULL, NULL, 'HARD', topic_id, 'DICTATION');
END $$;