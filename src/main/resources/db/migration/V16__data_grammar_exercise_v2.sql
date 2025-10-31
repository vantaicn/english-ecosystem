DO
$$
    DECLARE
        -- Khai báo biến cho 20 Topic ID
        t_daily_routines INTEGER;
        t_weather        INTEGER;
        t_food_drinks    INTEGER;
        t_travel         INTEGER;
        t_shopping       INTEGER;
        t_school_life    INTEGER;
        t_hobbies        INTEGER;
        t_health         INTEGER;
        t_jobs_careers   INTEGER;
        t_family         INTEGER;
        t_technology     INTEGER;
        t_sports         INTEGER;
        t_environment    INTEGER;
        t_transportation INTEGER;
        t_entertainment  INTEGER;
        t_holidays       INTEGER;
        t_animals        INTEGER;
        t_news_media     INTEGER;
        t_culture        INTEGER;
        t_future_plans   INTEGER;
    BEGIN
        -- Lấy ID của các chủ đề (topics) và gán vào biến
        SELECT id INTO t_daily_routines FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_weather FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_food_drinks FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_travel FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_shopping FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_school_life FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_hobbies FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_health FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_jobs_careers FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_family FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_technology FROM topics WHERE name = 'Technology' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_sports FROM topics WHERE name = 'Sports' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_environment FROM topics WHERE name = 'Environment' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_transportation FROM topics WHERE name = 'Transportation' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_entertainment FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_holidays FROM topics WHERE name = 'Holidays' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_animals FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_news_media FROM topics WHERE name = 'News and Media' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_culture FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_future_plans FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;

        INSERT INTO grammar_exercises (grammar_id, question_type, question, extension, answer, explanation, level,
                                       topic_id)
        VALUES

-- ===================================================================================================
-- Grammar ID 41: Câu tường thuật dạng mệnh lệnh, yêu cầu, lời khuyên
-- ===================================================================================================

-- 41. FILL_IN_THE_BLANK - EASY
(41, 'FILL_IN_THE_BLANK', E'The teacher told me _____ quiet.', E'be', E'The teacher told me to be quiet.',
 E'Tường thuật câu mệnh lệnh (Be quiet!) dùng cấu trúc: tell + O + to V (to be).', 'EASY', t_school_life),
(41, 'FILL_IN_THE_BLANK', E'My mother asked me _____ my homework.', E'do', E'My mother asked me to do my homework.',
 E'Tường thuật câu yêu cầu (Please do your homework) dùng cấu trúc: ask + O + to V (to do).', 'EASY', t_daily_routines),
(41, 'FILL_IN_THE_BLANK', E'He told his son _____ (not) _____ TV.', E'watch', E'He told his son not to watch TV.',
 E'Tường thuật câu mệnh lệnh phủ định (Don''t watch TV!) dùng cấu trúc: tell + O + not to V (not to watch).', 'EASY',
 t_family),

-- 41. FILL_IN_THE_BLANK - MEDIUM
(41, 'FILL_IN_THE_BLANK', E'The doctor advised him _____ (not) _____ junk food.', E'eat',
 E'The doctor advised him not to eat junk food.',
 E'Tường thuật lời khuyên phủ định (You shouldn''t eat...) dùng: advise + O + not to V (not to eat).', 'MEDIUM',
 t_health),
(41, 'FILL_IN_THE_BLANK', E'They invited us _____ to the party.', E'come', E'They invited us to come to the party.',
 E'Tường thuật lời mời (Would you like to come...?) dùng: invite + O + to V (to come).', 'MEDIUM', t_holidays),
(41, 'FILL_IN_THE_BLANK', E'The manager encouraged the team _____ harder.', E'work',
 E'The manager encouraged the team to work harder.',
 E'Tường thuật lời động viên (You should work harder!) dùng: encourage + O + to V (to work).', 'MEDIUM',
 t_jobs_careers),

-- 41. FILL_IN_THE_BLANK - HARD
(41, 'FILL_IN_THE_BLANK', E'The police officer ordered the driver _____ the car.', E'stop',
 E'The police officer ordered the driver to stop the car.',
 E'Tường thuật mệnh lệnh (Stop the car!) dùng: order + O + to V (to stop).', 'HARD', t_transportation),
(41, 'FILL_IN_THE_BLANK', E'He warned the children _____ (not) _____ near the river.', E'play',
 E'He warned the children not to play near the river.',
 E'Tường thuật cảnh báo (Don''t play...!) dùng: warn + O + not to V (not to play).', 'HARD', t_animals),
(41, 'FILL_IN_THE_BLANK', E'My boss reminded me _____ the report.', E'finish',
 E'My boss reminded me to finish the report.',
 E'Tường thuật lời nhắc nhở (Don''t forget to finish...) dùng: remind + O + to V (to finish).', 'HARD', t_jobs_careers),

-- 41. COMPLETE_THE_SENTENCE - EASY
(41, 'COMPLETE_THE_SENTENCE', E'He / asked / me / help / him.', NULL, E'He asked me to help him.',
 E'Cấu trúc: ask + O + to V (to help).', 'EASY', t_daily_routines),
(41, 'COMPLETE_THE_SENTENCE', E'The / teacher / told / us / not / talk.', NULL, E'The teacher told us not to talk.',
 E'Cấu trúc: tell + O + not to V (not to talk).', 'EASY', t_school_life),
(41, 'COMPLETE_THE_SENTENCE', E'My / mom / advised / me / sleep / early.', NULL, E'My mom advised me to sleep early.',
 E'Cấu trúc: advise + O + to V (to sleep).', 'EASY', t_health),

-- 41. COMPLETE_THE_SENTENCE - MEDIUM
(41, 'COMPLETE_THE_SENTENCE', E'She / invited / him / have / dinner.', NULL, E'She invited him to have dinner.',
 E'Tường thuật lời mời: invite + O + to V (to have).', 'MEDIUM', t_food_drinks),
(41, 'COMPLETE_THE_SENTENCE', E'The / doctor / warned / him / not / smoke.', NULL,
 E'The doctor warned him not to smoke.', E'Tường thuật cảnh báo: warn + O + not to V (not to smoke).', 'MEDIUM',
 t_health),
(41, 'COMPLETE_THE_SENTENCE', E'He / reminded / me / lock / the / door.', NULL, E'He reminded me to lock the door.',
 E'Tường thuật nhắc nhở: remind + O + to V (to lock).', 'MEDIUM', t_daily_routines),

-- 41. COMPLETE_THE_SENTENCE - HARD
(41, 'COMPLETE_THE_SENTENCE', E'The / general / commanded / the / soldiers / attack.', NULL,
 E'The general commanded the soldiers to attack.', E'Tường thuật mệnh lệnh (Command): command + O + to V (to attack).',
 'HARD', t_news_media),
(41, 'COMPLETE_THE_SENTENCE', E'The / coach / encouraged / the / team / try / harder.', NULL,
 E'The coach encouraged the team to try harder.', E'Tường thuật động viên: encourage + O + to V (to try).', 'HARD',
 t_sports),
(41, 'COMPLETE_THE_SENTENCE', E'They / warned / us / not / touch / the / equipment.', NULL,
 E'They warned us not to touch the equipment.', E'Tường thuật cảnh báo: warn + O + not to V (not to touch).', 'HARD',
 t_technology),

-- 41. REARRANGE - EASY
(41, 'REARRANGE', E'me / He / to / asked / wait', NULL, E'He asked me to wait.', E'Cấu trúc: S + asked + O + to V.',
 'EASY', t_daily_routines),
(41, 'REARRANGE', E'her / not / to / I / cry / told', NULL, E'I told her not to cry.',
 E'Cấu trúc: S + told + O + not to V.', 'EASY', t_family),
(41, 'REARRANGE', E'to / My / eat / vegetables / advised / me / father', NULL,
 E'My father advised me to eat vegetables.', E'Cấu trúc: S + advised + O + to V.', 'EASY', t_food_drinks),

-- 41. REARRANGE - MEDIUM
(41, 'REARRANGE', E'reminded / He / his / me / to / call / mother', NULL, E'He reminded me to call his mother.',
 E'Cấu trúc: S + reminded + O + to V.', 'MEDIUM', t_family),
(41, 'REARRANGE', E'invited / They / to / us / their / party / come', NULL, E'They invited us to come to their party.',
 E'Cấu trúc: S + invited + O + to V.', 'MEDIUM', t_holidays),
(41, 'REARRANGE', E'the / manager / The / to / him / advised / apply / for / job', NULL,
 E'The manager advised him to apply for the job.', E'Cấu trúc: S + advised + O + to V.', 'MEDIUM', t_jobs_careers),

-- 41. REARRANGE - HARD
(41, 'REARRANGE', E'the / not / children / to / The / teacher / warned / cheat / exam / in / the', NULL,
 E'The teacher warned the children not to cheat in the exam.', E'Cấu trúc: S + warned + O + not to V.', 'HARD',
 t_school_life),
(41, 'REARRANGE', E'to / The / government / people / encouraged / save / the / electricity', NULL,
 E'The government encouraged the people to save electricity.', E'Cấu trúc: S + encouraged + O + to V.', 'HARD',
 t_environment),
(41, 'REARRANGE', E'the / The / captain / ordered / crew / to / abandon / ship', NULL,
 E'The captain ordered the crew to abandon ship.', E'Cấu trúc: S + ordered + O + to V.', 'HARD', t_news_media),

-- 41. REWRITE_THE_SENTENCE - EASY
(41, 'REWRITE_THE_SENTENCE', E'"Please wait for me," she said.', E'She asked', E'She asked me to wait for her.',
 E'Chuyển câu yêu cầu: S + asked + O + to V.', 'EASY', t_daily_routines),
(41, 'REWRITE_THE_SENTENCE', E'"Don''t be late," the teacher said to us.', E'The teacher told',
 E'The teacher told us not to be late.', E'Chuyển câu mệnh lệnh phủ định: S + told + O + not to V.', 'EASY',
 t_school_life),
(41, 'REWRITE_THE_SENTENCE', E'"You should sleep more," the doctor said to him.', E'The doctor advised',
 E'The doctor advised him to sleep more.', E'Chuyển lời khuyên (should): S + advised + O + to V.', 'EASY', t_health),

-- 41. REWRITE_THE_SENTENCE - MEDIUM
(41, 'REWRITE_THE_SENTENCE', E'"Would you like to come to my party?" he said to me.', E'He invited',
 E'He invited me to come to his party.', E'Chuyển lời mời (Would you like...): S + invited + O + to V.', 'MEDIUM',
 t_holidays),
(41, 'REWRITE_THE_SENTENCE', E'"Don''t forget to buy milk," my wife said.', E'My wife reminded',
 E'My wife reminded me to buy milk.', E'Chuyển lời nhắc nhở (Don''t forget...): S + reminded + O + to V.', 'MEDIUM',
 t_shopping),
(41, 'REWRITE_THE_SENTENCE', E'"Don''t touch that wire!" he said to us.', E'He warned',
 E'He warned us not to touch that wire.', E'Chuyển lời cảnh báo (Don''t...): S + warned + O + not to V.', 'MEDIUM',
 t_technology),

-- 41. REWRITE_THE_SENTENCE - HARD
(41, 'REWRITE_THE_SENTENCE', E'"You should apply for this job," my friend said.', E'My friend encouraged',
 E'My friend encouraged me to apply for that job.', E'Chuyển lời động viên (You should...): S + encouraged + O + to V.',
 'HARD', t_jobs_careers),
(41, 'REWRITE_THE_SENTENCE', E'"Stop the car!" the policeman said to the driver.', E'The policeman ordered',
 E'The policeman ordered the driver to stop the car.', E'Chuyển mệnh lệnh (Stop!): S + ordered + O + to V.', 'HARD',
 t_transportation),
(41, 'REWRITE_THE_SENTENCE', E'"You must finish this report by 5 PM," the boss said.', E'The boss told',
 E'The boss told me to finish that report by 5 PM.', E'Chuyển mệnh lệnh (must): S + told + O + to V.', 'HARD',
 t_jobs_careers),

-- ===================================================================================================
-- Grammar ID 42: Câu Bị Động - Khái niệm & Cách chuyển đổi (Tập trung vào HTĐ & QKĐ)
-- ===================================================================================================

-- 42. FILL_IN_THE_BLANK - EASY
(42, 'FILL_IN_THE_BLANK', E'The house _____ by my grandfather.', E'build (QKĐ)',
 E'The house was built by my grandfather.', E'Câu bị động QKĐ (was/were + V3). "The house" (số ít) -> was built.',
 'EASY', t_family),
(42, 'FILL_IN_THE_BLANK', E'English _____ here.', E'speak (HTĐ)', E'English is spoken here.',
 E'Câu bị động HTĐ (is/are + V3). "English" (số ít) -> is spoken.', 'EASY', t_culture),
(42, 'FILL_IN_THE_BLANK', E'This book _____ by many people.', E'read (HTĐ)', E'This book is read by many people.',
 E'Câu bị động HTĐ (is/are + V3). "This book" (số ít) -> is read.', 'EASY', t_hobbies),

-- 42. FILL_IN_THE_BLANK - MEDIUM
(42, 'FILL_IN_THE_BLANK', E'The email _____ yesterday.', E'send (QKĐ)', E'The email was sent yesterday.',
 E'Câu bị động QKĐ (was/were + V3). "The email" (số ít) -> was sent.', 'MEDIUM', t_technology),
(42, 'FILL_IN_THE_BLANK', E'These cars _____ in Japan.', E'make (HTĐ)', E'These cars are made in Japan.',
 E'Câu bị động HTĐ (is/are + V3). "These cars" (số nhiều) -> are made.', 'MEDIUM', t_transportation),
(42, 'FILL_IN_THE_BLANK', E'The thief _____ by the police.', E'catch (QKĐ)', E'The thief was caught by the police.',
 E'Câu bị động QKĐ (was/were + V3). "The thief" (số ít) -> was caught.', 'MEDIUM', t_news_media),

-- 42. FILL_IN_THE_BLANK - HARD
(42, 'FILL_IN_THE_BLANK', E'This tradition _____ for hundreds of years.', E'follow (HTĐ)',
 E'This tradition is followed for hundreds of years.',
 E'Câu bị động HTĐ (is/are + V3). "This tradition" (số ít) -> is followed.', 'HARD', t_culture),
(42, 'FILL_IN_THE_BLANK', E'The results _____ last night.', E'announce (QKĐ)',
 E'The results were announced last night.',
 E'Câu bị động QKĐ (was/were + V3). "The results" (số nhiều) -> were announced.', 'HARD', t_school_life),
(42, 'FILL_IN_THE_BLANK', E'The new policy _____ by the government.', E'implement (QKĐ)',
 E'The new policy was implemented by the government.',
 E'Câu bị động QKĐ (was/were + V3). "The new policy" (số ít) -> was implemented.', 'HARD', t_news_media),

-- 42. COMPLETE_THE_SENTENCE - EASY
(42, 'COMPLETE_THE_SENTENCE', E'This / cake / was / make / by / my / mother.', NULL,
 E'This cake was made by my mother.', E'Bị động QKĐ: S + was + V3 (made) + by O.', 'EASY', t_food_drinks),
(42, 'COMPLETE_THE_SENTENCE', E'The / car / is / wash / every / week.', NULL, E'The car is washed every week.',
 E'Bị động HTĐ: S + is + V3 (washed).', 'EASY', t_daily_routines),
(42, 'COMPLETE_THE_SENTENCE', E'The / letter / was / write / by / him.', NULL, E'The letter was written by him.',
 E'Bị động QKĐ: S + was + V3 (written) + by O.', 'EASY', t_family),

-- 42. COMPLETE_THE_SENTENCE - MEDIUM
(42, 'COMPLETE_THE_SENTENCE', E'The / window / was / break / yesterday.', NULL, E'The window was broken yesterday.',
 E'Bị động QKĐ: S + was + V3 (broken). (by someone - ẩn đi)', 'MEDIUM', t_daily_routines),
(42, 'COMPLETE_THE_SENTENCE', E'Rice / is / grow / in / Vietnam.', NULL, E'Rice is grown in Vietnam.',
 E'Bị động HTĐ: S + is + V3 (grown). (by people - ẩn đi)', 'MEDIUM', t_culture),
(42, 'COMPLETE_THE_SENTENCE', E'The / team / was / defeat / in / the / final.', NULL,
 E'The team was defeated in the final.', E'Bị động QKĐ: S + was + V3 (defeated).', 'MEDIUM', t_sports),

-- 42. COMPLETE_THE_SENTENCE - HARD
(42, 'COMPLETE_THE_SENTENCE', E'The / new / bridge / is / build / across / the / river.', NULL,
 E'The new bridge is built across the river.', E'Bị động HTĐ: S + is + V3 (built).', 'HARD', t_transportation),
(42, 'COMPLETE_THE_SENTENCE', E'This / species / is / protect / by / law.', NULL, E'This species is protected by law.',
 E'Bị động HTĐ: S + is + V3 (protected).', 'HARD', t_environment),
(42, 'COMPLETE_THE_SENTENCE', E'These / houses / were / destroy / by / the / storm.', NULL,
 E'These houses were destroyed by the storm.', E'Bị động QKĐ: S (số nhiều) + were + V3 (destroyed).', 'HARD',
 t_weather),

-- 42. REARRANGE - EASY
(42, 'REARRANGE', E'was / The / by / cat / saved / him', NULL, E'The cat was saved by him.',
 E'Bị động QKĐ: S + was + V3 + by O.', 'EASY', t_animals),
(42, 'REARRANGE', E'is / The / room / cleaned / every / day', NULL, E'The room is cleaned every day.',
 E'Bị động HTĐ: S + is + V3.', 'EASY', t_daily_routines),
(42, 'REARRANGE', E'by / My / bike / was / stolen / someone', NULL, E'My bike was stolen by someone.',
 E'Bị động QKĐ: S + was + V3 + by O.', 'EASY', t_transportation),

-- 42. REARRANGE - MEDIUM
(42, 'REARRANGE', E'The / built / last / year / hospital / was', NULL, E'The hospital was built last year.',
 E'Bị động QKĐ: S + was + V3.', 'MEDIUM', t_health),
(42, 'REARRANGE', E'are / These / products / in / China / made', NULL, E'These products are made in China.',
 E'Bị động HTĐ: S (số nhiều) + are + V3.', 'MEDIUM', t_shopping),
(42, 'REARRANGE', E'was / The / game / watched / by / millions / of / people', NULL,
 E'The game was watched by millions of people.', E'Bị động QKĐ: S + was + V3 + by O.', 'MEDIUM', t_entertainment),

-- 42. REARRANGE - HARD
(42, 'REARRANGE', E'information / The / is / on / stored / the / computer', NULL,
 E'The information is stored on the computer.', E'Bị động HTĐ: S + is + V3 (stored).', 'HARD', t_technology),
(42, 'REARRANGE', E'The / policy / new / was / announced / by / the / company', NULL,
 E'The new policy was announced by the company.', E'Bị động QKĐ: S + was + V3 + by O.', 'HARD', t_jobs_careers),
(42, 'REARRANGE', E'was / The / message / not / received / by / her', NULL, E'The message was not received by her.',
 E'Bị động QKĐ (phủ định): S + was not + V3 + by O.', 'HARD', t_news_media),

-- 42. REWRITE_THE_SENTENCE - EASY
(42, 'REWRITE_THE_SENTENCE', E'My mother cleans the house every day.', E'The house',
 E'The house is cleaned by my mother every day.', E'Chuyển câu HTĐ: O -> S; V(s/es) -> is/are + V3.', 'EASY',
 t_daily_routines),
(42, 'REWRITE_THE_SENTENCE', E'He broke the vase.', E'The vase', E'The vase was broken by him.',
 E'Chuyển câu QKĐ: O -> S; V2 -> was/were + V3.', 'EASY', t_family),
(42, 'REWRITE_THE_SENTENCE', E'They speak English in this shop.', E'English', E'English is spoken in this shop.',
 E'Chuyển câu HTĐ. Bỏ "by them".', 'EASY', t_shopping),

-- 42. REWRITE_THE_SENTENCE - MEDIUM
(42, 'REWRITE_THE_SENTENCE', E'Someone stole my wallet.', E'My wallet', E'My wallet was stolen.',
 E'Chuyển câu QKĐ. Bỏ "by someone".', 'MEDIUM', t_daily_routines),
(42, 'REWRITE_THE_SENTENCE', E'People don''t use this road very often.', E'This road',
 E'This road is not used very often.', E'Chuyển câu HTĐ (phủ định). Bỏ "by people".', 'MEDIUM', t_transportation),
(42, 'REWRITE_THE_SENTENCE', E'The company launched a new product last month.', E'A new product',
 E'A new product was launched by the company last month.',
 E'Chuyển câu QKĐ: O -> S; V2 (launched) -> was + V3 (launched).', 'MEDIUM', t_jobs_careers),

-- 42. REWRITE_THE_SENTENCE - HARD
(42, 'REWRITE_THE_SENTENCE', E'The scientist discovered a new planet.', E'A new planet',
 E'A new planet was discovered by the scientist.', E'Chuyển câu QKĐ: O -> S; V2 (discovered) -> was + V3 (discovered).',
 'HARD', t_technology),
(42, 'REWRITE_THE_SENTENCE', E'The government does not fund this project.', E'This project',
 E'This project is not funded by the government.',
 E'Chuyển câu HTĐ (phủ định): O -> S; does not V -> is not + V3 (funded).', 'HARD', t_environment),
(42, 'REWRITE_THE_SENTENCE', E'Millions of people watched the final match.', E'The final match',
 E'The final match was watched by millions of people.', E'Chuyển câu QKĐ: O -> S; V2 (watched) -> was + V3 (watched).',
 'HARD', t_sports),

-- ===================================================================================================
-- Grammar ID 43: Câu Bị Động - Công thức theo các thì (Tập trung vào các thì phức tạp)
-- ===================================================================================================

-- 43. FILL_IN_THE_BLANK - EASY
(43, 'FILL_IN_THE_BLANK', E'The car _____ (repair) now.', E'repair (HTTD)', E'The car is being repaired now.',
 E'Bị động HTTD: is/are + being + V3.', 'EASY', t_transportation),
(43, 'FILL_IN_THE_BLANK', E'The work _____ (finish) by 5 PM tomorrow.', E'finish (TLĐ)',
 E'The work will be finished by 5 PM tomorrow.', E'Bị động TLĐ: will + be + V3.', 'EASY', t_future_plans),
(43, 'FILL_IN_THE_BLANK', E'The window _____ (break) already.', E'break (HTHT)', E'The window has been broken already.',
 E'Bị động HTHT: has/have + been + V3.', 'EASY', t_daily_routines),

-- 43. FILL_IN_THE_BLANK - MEDIUM
(43, 'FILL_IN_THE_BLANK', E'The bridge _____ (build) when the storm hit.', E'build (QKTD)',
 E'The bridge was being built when the storm hit.', E'Bị động QKTD: was/were + being + V3.', 'MEDIUM', t_weather),
(43, 'FILL_IN_THE_BLANK', E'The project _____ (complete) by next month.', E'complete (TLĐ)',
 E'The project will be completed by next month.', E'Bị động TLĐ: will + be + V3.', 'MEDIUM', t_jobs_careers),
(43, 'FILL_IN_THE_BLANK', E'The package _____ (deliver) yet?', E'deliver (HTHT)',
 E'Has the package been delivered yet?', E'Bị động HTHT (Nghi vấn): Has/Have + S + been + V3.', 'MEDIUM', t_shopping),

-- 43. FILL_IN_THE_BLANK - HARD
(43, 'FILL_IN_THE_BLANK', E'The task _____ (must / finish) on time.', E'must / finish',
 E'The task must be finished on time.', E'Bị động với Modal Verb: modal + be + V3.', 'HARD', t_jobs_careers),
(43, 'FILL_IN_THE_BLANK', E'By the time I arrived, the food _____ (eat).', E'eat (QKHT)',
 E'By the time I arrived, the food had been eaten.', E'Bị động QKHT: had + been + V3.', 'HARD', t_food_drinks),
(43, 'FILL_IN_THE_BLANK', E'The new software _____ (install) tomorrow.', E'install (TLG)',
 E'The new software is going to be installed tomorrow.', E'Bị động Tương lai gần: is/are going to + be + V3.', 'HARD',
 t_technology),

-- 43. COMPLETE_THE_SENTENCE - EASY
(43, 'COMPLETE_THE_SENTENCE', E'My / bike / has / be / stolen.', NULL, E'My bike has been stolen.',
 E'Bị động HTHT: S + has + been + V3 (stolen).', 'EASY', t_transportation),
(43, 'COMPLETE_THE_SENTENCE', E'The / gate / will / be / lock / at / 10 PM.', NULL,
 E'The gate will be locked at 10 PM.', E'Bị động TLĐ: S + will + be + V3 (locked).', 'EASY', t_daily_routines),
(43, 'COMPLETE_THE_SENTENCE', E'The / road / is / be / repaired.', NULL, E'The road is being repaired.',
 E'Bị động HTTD: S + is + being + V3 (repaired).', 'EASY', t_transportation),

-- 43. COMPLETE_THE_SENTENCE - MEDIUM
(43, 'COMPLETE_THE_SENTENCE', E'The / problem / should / be / solve / soon.', NULL,
 E'The problem should be solved soon.', E'Bị động Modal Verb: S + should + be + V3 (solved).', 'MEDIUM', t_environment),
(43, 'COMPLETE_THE_SENTENCE', E'The / house / was / be / clean / when / I / called.', NULL,
 E'The house was being cleaned when I called.', E'Bị động QKTD: S + was + being + V3 (cleaned).', 'MEDIUM', t_family),
(43, 'COMPLETE_THE_SENTENCE', E'This / report / must / be / write / carefully.', NULL,
 E'This report must be written carefully.', E'Bị động Modal Verb: S + must + be + V3 (written).', 'MEDIUM',
 t_jobs_careers),

-- 43. COMPLETE_THE_SENTENCE - HARD
(43, 'COMPLETE_THE_SENTENCE', E'The / law / has / not / be / pass / yet.', NULL, E'The law has not been passed yet.',
 E'Bị động HTHT (phủ định): S + has not + been + V3 (passed).', 'HARD', t_news_media),
(43, 'COMPLETE_THE_SENTENCE', E'The / project / had / be / finish / before / the / deadline.', NULL,
 E'The project had been finished before the deadline.', E'Bị động QKHT: S + had + been + V3 (finished).', 'HARD',
 t_jobs_careers),
(43, 'COMPLETE_THE_SENTENCE', E'A / new / plan / is / go / to / be / announce.', NULL,
 E'A new plan is going to be announced.', E'Bị động Tương lai gần: S + is going to + be + V3 (announced).', 'HARD',
 t_future_plans),

-- 43. REARRANGE - EASY
(43, 'REARRANGE', E'been / The / has / washed / car', NULL, E'The car has been washed.',
 E'Bị động HTHT: S + has + been + V3.', 'EASY', t_transportation),
(43, 'REARRANGE', E'being / food / The / is / cooked', NULL, E'The food is being cooked.',
 E'Bị động HTTD: S + is + being + V3.', 'EASY', t_food_drinks),
(43, 'REARRANGE', E'will / be / The / prize / awarded / tomorrow', NULL, E'The prize will be awarded tomorrow.',
 E'Bị động TLĐ: S + will + be + V3.', 'EASY', t_entertainment),

-- 43. REARRANGE - MEDIUM
(43, 'REARRANGE', E'The / problem / being / discussed / is / now', NULL, E'The problem is being discussed now.',
 E'Bị động HTTD: S + is + being + V3.', 'MEDIUM', t_news_media),
(43, 'REARRANGE', E'must / The / rules / be / followed', NULL, E'The rules must be followed.',
 E'Bị động Modal Verb: S + must + be + V3.', 'MEDIUM', t_school_life),
(43, 'REARRANGE', E'room / The / cleaned / was / being / when / I / arrived', NULL,
 E'The room was being cleaned when I arrived.', E'Bị động QKTD: S + was + being + V3.', 'MEDIUM', t_daily_routines),

-- 43. REARRANGE - HARD
(43, 'REARRANGE', E'had / The / been / project / before / 2020 / started', NULL,
 E'The project had been started before 2020.', E'Bị động QKHT: S + had + been + V3.', 'HARD', t_future_plans),
(43, 'REARRANGE', E'not / The / been / has / decision / made / yet', NULL, E'The decision has not been made yet.',
 E'Bị động HTHT (phủ định): S + has not + been + V3.', 'HARD', t_jobs_careers),
(43, 'REARRANGE', E'to / be / The / stadium / is / demolished / going', NULL, E'The stadium is going to be demolished.',
 E'Bị động Tương lai gần: S + is going to + be + V3.', 'HARD', t_sports),

-- 43. REWRITE_THE_SENTENCE - EASY
(43, 'REWRITE_THE_SENTENCE', E'They are building a new house.', E'A new house', E'A new house is being built.',
 E'Chuyển câu HTTD: O -> S; is/are V-ing -> is/are + being + V3.', 'EASY', t_family),
(43, 'REWRITE_THE_SENTENCE', E'She will finish the report.', E'The report', E'The report will be finished by her.',
 E'Chuyển câu TLĐ: O -> S; will V -> will + be + V3.', 'EASY', t_jobs_careers),
(43, 'REWRITE_THE_SENTENCE', E'Someone has broken the computer.', E'The computer', E'The computer has been broken.',
 E'Chuyển câu HTHT: O -> S; has/have V3 -> has/have + been + V3.', 'EASY', t_technology),

-- 43. REWRITE_THE_SENTENCE - MEDIUM
(43, 'REWRITE_THE_SENTENCE', E'They were painting the walls when I came.', E'The walls',
 E'The walls were being painted when I came.', E'Chuyển câu QKTD: O -> S; was/were V-ing -> was/were + being + V3.',
 'MEDIUM', t_daily_routines),
(43, 'REWRITE_THE_SENTENCE', E'You should update the software.', E'The software', E'The software should be updated.',
 E'Chuyển câu Modal Verb: O -> S; modal V -> modal + be + V3.', 'MEDIUM', t_technology),
(43, 'REWRITE_THE_SENTENCE', E'They had warned us about the danger.', E'We', E'We had been warned about the danger.',
 E'Chuyển câu QKHT: O (us) -> S (We); had V3 -> had + been + V3.', 'MEDIUM', t_weather),

-- 43. REWRITE_THE_SENTENCE - HARD
(43, 'REWRITE_THE_SENTENCE', E'They are going to launch a new campaign.', E'A new campaign',
 E'A new campaign is going to be launched.', E'Chuyển câu TLG: O -> S; is/are going to V -> is/are going to + be + V3.',
 'HARD', t_shopping),
(43, 'REWRITE_THE_SENTENCE', E'The company must not ignore these complaints.', E'These complaints',
 E'These complaints must not be ignored by the company.',
 E'Chuyển câu Modal Verb (phủ định): O -> S; must not V -> must not + be + V3.', 'HARD', t_jobs_careers),
(43, 'REWRITE_THE_SENTENCE', E'No one has used this room for years.', E'This room',
 E'This room has not been used for years.',
 E'Chuyển câu HTHT (phủ định): "No one" (chủ ngữ) -> "not" (trong câu bị động).', 'HARD', t_culture),

-- ===================================================================================================
-- Grammar ID 44: Câu Bị Động - Các trường hợp đặc biệt
-- ===================================================================================================

-- 44. FILL_IN_THE_BLANK - EASY
(44, 'FILL_IN_THE_BLANK', E'I _____ (give) a book by my friend.', E'give (QKĐ)', E'I was given a book by my friend.',
 E'Bị động với 2 tân ngữ (give). Tân ngữ chỉ người (I) làm chủ ngữ.', 'EASY', t_hobbies),
(44, 'FILL_IN_THE_BLANK', E'A book _____ (give) to me by my friend.', E'give (QKĐ)',
 E'A book was given to me by my friend.', E'Bị động với 2 tân ngữ (give). Tân ngữ chỉ vật (A book) làm chủ ngữ.',
 'EASY', t_hobbies),
(44, 'FILL_IN_THE_BLANK', E'It _____ (say) that he is rich.', E'say (HTĐ)', E'It is said that he is rich.',
 E'Bị động với động từ tường thuật (say) - Cấu trúc 1 (It...).', 'EASY', t_news_media),

-- 44. FILL_IN_THE_BLANK - MEDIUM
(44, 'FILL_IN_THE_BLANK', E'He _____ (believe) to be a genius.', E'believe (HTĐ)', E'He is believed to be a genius.',
 E'Bị động với động từ tường thuật (believe) - Cấu trúc 2 (S + be V3 + to V).', 'MEDIUM', t_school_life),
(44, 'FILL_IN_THE_BLANK', E'I had my car _____ (wash) yesterday.', E'wash', E'I had my car washed yesterday.',
 E'Cấu trúc nhờ vả bị động: have + something + V3.', 'MEDIUM', t_transportation),
(44, 'FILL_IN_THE_BLANK', E'She _____ (send) an email by the company.', E'send (QKĐ)',
 E'She was sent an email by the company.', E'Bị động với 2 tân ngữ (send). Tân ngữ chỉ người (She) làm chủ ngữ.',
 'MEDIUM', t_jobs_careers),

-- 44. FILL_IN_THE_BLANK - HARD
(44, 'FILL_IN_THE_BLANK', E'He is thought _____ (leave) the country last night.', E'leave',
 E'He is thought to have left the country last night.',
 E'Bị động với động từ tường thuật (think). Vế 2 (left) xảy ra trước vế 1 (is thought) -> dùng "to have V3".', 'HARD',
 t_news_media),
(44, 'FILL_IN_THE_BLANK', E'We got our house _____ (paint) last week.', E'paint',
 E'We got our house painted last week.', E'Cấu trúc nhờ vả bị động: get + something + V3.', 'HARD', t_family),
(44, 'FILL_IN_THE_BLANK', E'A new contract _____ (offer) to the player.', E'offer (HTHT)',
 E'A new contract has been offered to the player.',
 E'Bị động 2 tân ngữ (offer). Tân ngữ chỉ vật (A new contract) làm chủ ngữ.', 'HARD', t_sports),

-- 44. COMPLETE_THE_SENTENCE - EASY
(44, 'COMPLETE_THE_SENTENCE', E'I / was / tell / a / secret.', NULL, E'I was told a secret.',
 E'Bị động 2 tân ngữ (tell): S (người) + was + V3 (told) + O (vật).', 'EASY', t_family),
(44, 'COMPLETE_THE_SENTENCE', E'It / is / know / that / he / is / kind.', NULL, E'It is known that he is kind.',
 E'Bị động tường thuật (know) - Cấu trúc 1 (It...).', 'EASY', t_culture),
(44, 'COMPLETE_THE_SENTENCE', E'I / had / my / hair / cut.', NULL, E'I had my hair cut.',
 E'Bị động nhờ vả: have + something + V3 (cut).', 'EASY', t_daily_routines),

-- 44. COMPLETE_THE_SENTENCE - MEDIUM
(44, 'COMPLETE_THE_SENTENCE', E'He / is / said / to / be / very / smart.', NULL, E'He is said to be very smart.',
 E'Bị động tường thuật (say) - Cấu trúc 2 (S + is said + to V).', 'MEDIUM', t_school_life),
(44, 'COMPLETE_THE_SENTENCE', E'We / were / show / the / photos.', NULL, E'We were shown the photos.',
 E'Bị động 2 tân ngữ (show): S (người) + were + V3 (shown) + O (vật).', 'MEDIUM', t_entertainment),
(44, 'COMPLETE_THE_SENTENCE', E'She / got / her / watch / repair.', NULL, E'She got her watch repaired.',
 E'Bị động nhờ vả: get + something + V3 (repaired).', 'MEDIUM', t_shopping),

-- 44. COMPLETE_THE_SENTENCE - HARD
(44, 'COMPLETE_THE_SENTENCE', E'The / CEO / is / reported / to / have / resigned.', NULL,
 E'The CEO is reported to have resigned.',
 E'Bị động tường thuật (report). Vế 2 (resigned) xảy ra trước vế 1 (is reported) -> dùng "to have V3".', 'HARD',
 t_jobs_careers),
(44, 'COMPLETE_THE_SENTENCE', E'The / winner / was / award / a / medal.', NULL, E'The winner was awarded a medal.',
 E'Bị động 2 tân ngữ (award): S (người) + was + V3 (awarded) + O (vật).', 'HARD', t_sports),
(44, 'COMPLETE_THE_SENTENCE', E'They / are / having / their / new / office / design.', NULL,
 E'They are having their new office designed.', E'Bị động nhờ vả (HTTD): are having + something + V3 (designed).',
 'HARD', t_future_plans),

-- 44. REARRANGE - EASY
(44, 'REARRANGE', E'a / I / was / present / given', NULL, E'I was given a present.',
 E'Bị động 2 tân ngữ (give), tân ngữ người (I) làm chủ ngữ.', 'EASY', t_holidays),
(44, 'REARRANGE', E'is / It / that / she / is / smart / believed', NULL, E'It is believed that she is smart.',
 E'Bị động tường thuật (believe), cấu trúc "It...".', 'EASY', t_school_life),
(44, 'REARRANGE', E'I / had / fixed / my / bike', NULL, E'I had my bike fixed.',
 E'Bị động nhờ vả: have + something + V3.', 'EASY', t_hobbies),

-- 44. REARRANGE - MEDIUM
(44, 'REARRANGE', E'He / to / be / a / good / doctor / is / known', NULL, E'He is known to be a good doctor.',
 E'Bị động tường thuật (know), cấu trúc "S + be V3 + to V".', 'MEDIUM', t_health),
(44, 'REARRANGE', E'The / story / was / told / the / children', NULL, E'The children were told the story.',
 E'Bị động 2 tân ngữ (tell), ưu tiên tân ngữ người (The children) làm chủ ngữ.', 'MEDIUM', t_family),
(44, 'REARRANGE', E'She / is / her / car / getting / washed', NULL, E'She is getting her car washed.',
 E'Bị động nhờ vả (HTTD): is getting + something + V3.', 'MEDIUM', t_transportation),

-- 44. REARRANGE - HARD
(44, 'REARRANGE', E'is / to / The / company / have / lost / thought / money', NULL,
 E'The company is thought to have lost money.',
 E'Bị động tường thuật (think), Vế 2 (lost) xảy ra trước Vế 1 (is) -> dùng "to have V3".', 'HARD', t_jobs_careers),
(44, 'REARRANGE', E'We / been / have / the / offered / job', NULL, E'We have been offered the job.',
 E'Bị động 2 tân ngữ (offer) ở thì HTHT.', 'HARD', t_jobs_careers),
(44, 'REARRANGE', E'I / will / have / my / package / delivered / tomorrow', NULL,
 E'I will have my package delivered tomorrow.', E'Bị động nhờ vả (TLĐ): will have + something + V3.', 'HARD',
 t_shopping),

-- 44. REWRITE_THE_SENTENCE - EASY
(44, 'REWRITE_THE_SENTENCE', E'They gave me a ticket.', E'I was', E'I was given a ticket.',
 E'Chuyển bị động 2 tân ngữ, ưu tiên tân ngữ người (I).', 'EASY', t_entertainment),
(44, 'REWRITE_THE_SENTENCE', E'People say that he is honest.', E'He is', E'He is said to be honest.',
 E'Chuyển bị động tường thuật (say) sang cấu trúc 2 (S + be V3 + to V).', 'EASY', t_culture),
(44, 'REWRITE_THE_SENTENCE', E'I asked someone to paint my room.', E'I got', E'I got my room painted.',
 E'Chuyển sang cấu trúc nhờ vả bị động: get + something + V3.', 'EASY', t_daily_routines),

-- 44. REWRITE_THE_SENTENCE - MEDIUM
(44, 'REWRITE_THE_SENTENCE', E'Someone is building a house for them.', E'They are having',
 E'They are having a house built.', E'Chuyển sang cấu trúc nhờ vả bị động (HTTD): are having + something + V3.',
 'MEDIUM', t_family),
(44, 'REWRITE_THE_SENTENCE', E'People think that the company is failing.', E'It is',
 E'It is thought that the company is failing.', E'Chuyển bị động tường thuật (think) sang cấu trúc 1 (It...).',
 'MEDIUM', t_jobs_careers),
(44, 'REWRITE_THE_SENTENCE', E'My boss offered me a promotion.', E'I was', E'I was offered a promotion by my boss.',
 E'Chuyển bị động 2 tân ngữ (offer), ưu tiên tân ngữ người (I).', 'MEDIUM', t_jobs_careers),

-- 44. REWRITE_THE_SENTENCE - HARD
(44, 'REWRITE_THE_SENTENCE', E'People believe that he stole the money.', E'He is believed',
 E'He is believed to have stolen the money.',
 E'Chuyển bị động tường thuật (believe). Vế 2 (stole) xảy ra trước Vế 1 (is) -> dùng "to have V3".', 'HARD',
 t_news_media),
(44, 'REWRITE_THE_SENTENCE', E'The company sent all employees an email.', E'An email was',
 E'An email was sent to all employees by the company.',
 E'Chuyển bị động 2 tân ngữ (send), tân ngữ vật (An email) làm chủ ngữ, phải dùng "to".', 'HARD', t_jobs_careers),
(44, 'REWRITE_THE_SENTENCE', E'I will ask the mechanic to check my car.', E'I will have',
 E'I will have my car checked by the mechanic.',
 E'Chuyển sang cấu trúc nhờ vả bị động (TLĐ): will have + something + V3.', 'HARD', t_transportation),

-- ===================================================================================================
-- Grammar ID 45: Câu chẻ - Khái niệm (Tập trung vào cấu trúc "It ... that ...")
-- ===================================================================================================

-- 45. FILL_IN_THE_BLANK - EASY
(45, 'FILL_IN_THE_BLANK', E'It was _____ that broke the window.', E'John', E'It was John that broke the window.',
 E'Câu chẻ nhấn mạnh chủ ngữ (John). Cấu trúc: It + be + (phần nhấn mạnh) + that + ...', 'EASY', t_family),
(45, 'FILL_IN_THE_BLANK', E'It was _____ that I met yesterday.', E'Mary', E'It was Mary that I met yesterday.',
 E'Câu chẻ nhấn mạnh tân ngữ (Mary).', 'EASY', t_daily_routines),
(45, 'FILL_IN_THE_BLANK', E'It is _____ that I like.', E'this book', E'It is this book that I like.',
 E'Câu chẻ nhấn mạnh tân ngữ (this book).', 'EASY', t_hobbies),

-- 45. FILL_IN_THE_BLANK - MEDIUM
(45, 'FILL_IN_THE_BLANK', E'It was _____ that I went to Paris.', E'last year',
 E'It was last year that I went to Paris.', E'Câu chẻ nhấn mạnh trạng ngữ thời gian (last year).', 'MEDIUM', t_travel),
(45, 'FILL_IN_THE_BLANK', E'It is _____ that he is angry.', E'because I was late',
 E'It is because I was late that he is angry.', E'Câu chẻ nhấn mạnh trạng ngữ chỉ lý do (because...).', 'MEDIUM',
 t_family),
(45, 'FILL_IN_THE_BLANK', E'It is _____ that the meeting will be held.', E'in this room',
 E'It is in this room that the meeting will be held.', E'Câu chẻ nhấn mạnh trạng ngữ chỉ nơi chốn (in this room).',
 'MEDIUM', t_jobs_careers),

-- 45. FILL_IN_THE_BLANK - HARD
(45, 'FILL_IN_THE_BLANK', E'It was _____ that designed this system.', E'our team',
 E'It was our team that designed this system.', E'Câu chẻ nhấn mạnh chủ ngữ (our team).', 'HARD', t_technology),
(45, 'FILL_IN_THE_BLANK', E'It was _____ that she won the competition.', E'with her talent',
 E'It was with her talent that she won the competition.', E'Câu chẻ nhấn mạnh trạng ngữ chỉ cách thức (with...).',
 'HARD', t_sports),
(45, 'FILL_IN_THE_BLANK', E'It is _____ that we need to solve.', E'this problem',
 E'It is this problem that we need to solve.', E'Câu chẻ nhấn mạnh tân ngữ (this problem).', 'HARD', t_environment),

-- 45. COMPLETE_THE_SENTENCE - EASY
(45, 'COMPLETE_THE_SENTENCE', E'It / was / Tom / that / called / me.', NULL, E'It was Tom that called me.',
 E'Câu chẻ nhấn mạnh chủ ngữ (Tom).', 'EASY', t_family),
(45, 'COMPLETE_THE_SENTENCE', E'It / is / this / car / that / I / want.', NULL, E'It is this car that I want.',
 E'Câu chẻ nhấn mạnh tân ngữ (this car).', 'EASY', t_shopping),
(45, 'COMPLETE_THE_SENTENCE', E'It / was / yesterday / that / I / saw / him.', NULL,
 E'It was yesterday that I saw him.', E'Câu chẻ nhấn mạnh trạng ngữ thời gian (yesterday).', 'EASY', t_daily_routines),

-- 45. COMPLETE_THE_SENTENCE - MEDIUM
(45, 'COMPLETE_THE_SENTENCE', E'It / is / my / boss / that / made / the / decision.', NULL,
 E'It is my boss that made the decision.', E'Câu chẻ nhấn mạnh chủ ngữ (my boss).', 'MEDIUM', t_jobs_careers),
(45, 'COMPLETE_THE_SENTENCE', E'It / was / in / Paris / that / they / met.', NULL, E'It was in Paris that they met.',
 E'Câu chẻ nhấn mạnh trạng ngữ nơi chốn (in Paris).', 'MEDIUM', t_culture),
(45, 'COMPLETE_THE_SENTENCE', E'It / is / this / key / that / opens / the / door.', NULL,
 E'It is this key that opens the door.', E'Câu chẻ nhấn mạnh chủ ngữ (this key).', 'MEDIUM', t_technology),

-- 45. COMPLETE_THE_SENTENCE - HARD
(45, 'COMPLETE_THE_SENTENCE', E'It / was / his / laziness / that / caused / the / failure.', NULL,
 E'It was his laziness that caused the failure.', E'Câu chẻ nhấn mạnh chủ ngữ (his laziness).', 'HARD', t_school_life),
(45, 'COMPLETE_THE_SENTENCE', E'It / is / the / environment / that / we / must / protect.', NULL,
 E'It is the environment that we must protect.', E'Câu chẻ nhấn mạnh tân ngữ (the environment).', 'HARD',
 t_environment),
(45, 'COMPLETE_THE_SENTENCE', E'It / was / not / until / midnight / that / he / came / home.', NULL,
 E'It was not until midnight that he came home.', E'Câu chẻ nhấn mạnh trạng ngữ thời gian (not until midnight).',
 'HARD', t_daily_routines),

-- 45. REARRANGE - EASY
(45, 'REARRANGE', E'that / It / was / saw / Mary / I', NULL, E'It was Mary that I saw.',
 E'Câu chẻ nhấn mạnh tân ngữ (Mary).', 'EASY', t_family),
(45, 'REARRANGE', E'the / It / broke / was / cat / that / the / vase', NULL, E'It was the cat that broke the vase.',
 E'Câu chẻ nhấn mạnh chủ ngữ (the cat).', 'EASY', t_animals),
(45, 'REARRANGE', E'I / want / It / is / this / one / that', NULL, E'It is this one that I want.',
 E'Câu chẻ nhấn mạnh tân ngữ (this one).', 'EASY', t_shopping),

-- 45. REARRANGE - MEDIUM
(45, 'REARRANGE', E'that / It / was / he / arrived / last / night', NULL, E'It was last night that he arrived.',
 E'Câu chẻ nhấn mạnh trạng ngữ thời gian (last night).', 'MEDIUM', t_daily_routines),
(45, 'REARRANGE', E'the / It / is / manager / needs / that / to / sign / this', NULL,
 E'It is the manager that needs to sign this.', E'Câu chẻ nhấn mạnh chủ ngữ (the manager).', 'MEDIUM', t_jobs_careers),
(45, 'REARRANGE', E'in / It / was / that / the / grew / up / I / countryside', NULL,
 E'It was in the countryside that I grew up.', E'Câu chẻ nhấn mạnh trạng ngữ nơi chốn (in the countryside).', 'MEDIUM',
 t_family),

-- 45. REARRANGE - HARD
(45, 'REARRANGE', E'that / the / It / is / company / needs / a / new / leader', NULL,
 E'It is a new leader that the company needs.', E'Câu chẻ nhấn mạnh tân ngữ (a new leader).', 'HARD', t_jobs_careers),
(45, 'REARRANGE', E'his / It / dedication / was / led / that / to / success', NULL,
 E'It was his dedication that led to success.', E'Câu chẻ nhấn mạnh chủ ngữ (his dedication).', 'HARD', t_health),
(45, 'REARRANGE', E'the / It / was / not / he / until / apologized / that / I / forgave / him', NULL,
 E'It was not until he apologized that I forgave him.', E'Cấu trúc nhấn mạnh "It was not until ... that ...".', 'HARD',
 t_family),

-- 45. REWRITE_THE_SENTENCE - EASY
(45, 'REWRITE_THE_SENTENCE', E'John bought the tickets.', E'It was John', E'It was John that bought the tickets.',
 E'Nhấn mạnh chủ ngữ (John).', 'EASY', t_entertainment),
(45, 'REWRITE_THE_SENTENCE', E'I like this song the most.', E'It is this song',
 E'It is this song that I like the most.', E'Nhấn mạnh tân ngữ (this song).', 'EASY', t_entertainment),
(45, 'REWRITE_THE_SENTENCE', E'They arrived yesterday.', E'It was yesterday', E'It was yesterday that they arrived.',
 E'Nhấn mạnh trạng ngữ thời gian (yesterday).', 'EASY', t_travel),

-- 45. REWRITE_THE_SENTENCE - MEDIUM
(45, 'REWRITE_THE_SENTENCE', E'The manager made the final decision.', E'It was the manager',
 E'It was the manager that made the final decision.', E'Nhấn mạnh chủ ngữ (The manager).', 'MEDIUM', t_jobs_careers),
(45, 'REWRITE_THE_SENTENCE', E'She bought the dress in Paris.', E'It was in Paris',
 E'It was in Paris that she bought the dress.', E'Nhấn mạnh trạng ngữ nơi chốn (in Paris).', 'MEDIUM', t_shopping),
(45, 'REWRITE_THE_SENTENCE', E'We need more time for this project.', E'It is more time',
 E'It is more time that we need for this project.', E'Nhấn mạnh tân ngữ (more time).', 'MEDIUM', t_future_plans),

-- 45. REWRITE_THE_SENTENCE - HARD
(45, 'REWRITE_THE_SENTENCE', E'Her lack of experience caused the problem.', E'It was her lack of experience',
 E'It was her lack of experience that caused the problem.', E'Nhấn mạnh chủ ngữ (Her lack of experience).', 'HARD',
 t_jobs_careers),
(45, 'REWRITE_THE_SENTENCE', E'The team won because they worked hard.', E'It was because',
 E'It was because they worked hard that the team won.', E'Nhấn mạnh trạng ngữ chỉ lý do (because...).', 'HARD',
 t_sports),
(45, 'REWRITE_THE_SENTENCE', E'You can only finish this by focusing.', E'It is only by focusing',
 E'It is only by focusing that you can finish this.', E'Nhấn mạnh trạng ngữ chỉ cách thức (only by focusing).', 'HARD',
 t_school_life);

    END
$$;

DO
$$
    DECLARE
        -- Khai báo biến cho 20 Topic ID
        t_daily_routines INTEGER;
        t_weather        INTEGER;
        t_food_drinks    INTEGER;
        t_travel         INTEGER;
        t_shopping       INTEGER;
        t_school_life    INTEGER;
        t_hobbies        INTEGER;
        t_health         INTEGER;
        t_jobs_careers   INTEGER;
        t_family         INTEGER;
        t_technology     INTEGER;
        t_sports         INTEGER;
        t_environment    INTEGER;
        t_transportation INTEGER;
        t_entertainment  INTEGER;
        t_holidays       INTEGER;
        t_animals        INTEGER;
        t_news_media     INTEGER;
        t_culture        INTEGER;
        t_future_plans   INTEGER;
    BEGIN
        -- Lấy ID của các chủ đề (topics) và gán vào biến
        SELECT id INTO t_daily_routines FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_weather FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_food_drinks FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_travel FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_shopping FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_school_life FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_hobbies FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_health FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_jobs_careers FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_family FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_technology FROM topics WHERE name = 'Technology' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_sports FROM topics WHERE name = 'Sports' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_environment FROM topics WHERE name = 'Environment' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_transportation FROM topics WHERE name = 'Transportation' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_entertainment FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_holidays FROM topics WHERE name = 'Holidays' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_animals FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_news_media FROM topics WHERE name = 'News and Media' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_culture FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO t_future_plans FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;

-- Bắt đầu chèn dữ liệu vào bảng grammar_exercises
        INSERT INTO grammar_exercises (grammar_id, question_type, question, extension, answer, explanation, level,
                                       topic_id)
        VALUES

-- ===================================================================================================
-- Grammar ID 41: Câu tường thuật dạng mệnh lệnh, yêu cầu, lời khuyên (Bộ câu hỏi MỚI)
-- ===================================================================================================

-- 41. FILL_IN_THE_BLANK - EASY
(41, 'FILL_IN_THE_BLANK', E'He asked me _____ the door.', E'close', E'He asked me to close the door.',
 E'Tường thuật câu yêu cầu (Please close the door) dùng cấu trúc: ask + O + to V (to close).', 'EASY',
 t_daily_routines),
(41, 'FILL_IN_THE_BLANK', E'The teacher told the students _____ (not) _____.', E'shout',
 E'The teacher told the students not to shout.',
 E'Tường thuật câu mệnh lệnh phủ định (Don''t shout!) dùng cấu trúc: tell + O + not to V (not to shout).', 'EASY',
 t_school_life),
(41, 'FILL_IN_THE_BLANK', E'The doctor advised him _____ more.', E'rest', E'The doctor advised him to rest more.',
 E'Tường thuật lời khuyên (You should rest...) dùng: advise + O + to V (to rest).', 'EASY', t_health),

-- 41. FILL_IN_THE_BLANK - MEDIUM
(41, 'FILL_IN_THE_BLANK', E'She reminded me _____ the tickets.', E'buy', E'She reminded me to buy the tickets.',
 E'Tường thuật lời nhắc nhở (Remember to buy...) dùng: remind + O + to V (to buy).', 'MEDIUM', t_travel),
(41, 'FILL_IN_THE_BLANK', E'The lifeguard warned us _____ (not) _____ too far.', E'swim',
 E'The lifeguard warned us not to swim too far.',
 E'Tường thuật cảnh báo (Don''t swim...) dùng: warn + O + not to V (not to swim).', 'MEDIUM', t_sports),
(41, 'FILL_IN_THE_BLANK', E'They invited her _____ the club.', E'join', E'They invited her to join the club.',
 E'Tường thuật lời mời (Would you like to join...?) dùng: invite + O + to V (to join).', 'MEDIUM', t_hobbies),

-- 41. FILL_IN_THE_BLANK - HARD
(41, 'FILL_IN_THE_BLANK', E'The authorities ordered everyone _____ the building.', E'evacuate',
 E'The authorities ordered everyone to evacuate the building.',
 E'Tường thuật mệnh lệnh (Evacuate!) dùng: order + O + to V (to evacuate).', 'HARD', t_news_media),
(41, 'FILL_IN_THE_BLANK', E'The expert encouraged them _____ in technology.', E'invest',
 E'The expert encouraged them to invest in technology.',
 E'Tường thuật động viên (You should invest...) dùng: encourage + O + to V (to invest).', 'HARD', t_technology),
(41, 'FILL_IN_THE_BLANK', E'The IT department warned users _____ (not) _____ unknown files.', E'download',
 E'The IT department warned users not to download unknown files.',
 E'Tường thuật cảnh báo (Don''t download...) dùng: warn + O + not to V (not to download).', 'HARD', t_technology),

-- 41. COMPLETE_THE_SENTENCE - EASY
(41, 'COMPLETE_THE_SENTENCE', E'He / told / me / wait / for / him.', NULL, E'He told me to wait for him.',
 E'Cấu trúc: tell + O + to V (to wait).', 'EASY', t_daily_routines),
(41, 'COMPLETE_THE_SENTENCE', E'She / asked / him / not / forget / the / keys.', NULL,
 E'She asked him not to forget the keys.', E'Cấu trúc: ask + O + not to V (not to forget).', 'EASY', t_family),
(41, 'COMPLETE_THE_SENTENCE', E'My / dad / advised / me / try / my / best.', NULL, E'My dad advised me to try my best.',
 E'Cấu trúc: advise + O + to V (to try).', 'EASY', t_school_life),

-- 41. COMPLETE_THE_SENTENCE - MEDIUM
(41, 'COMPLETE_THE_SENTENCE', E'The / boss / reminded / her / send / the / email.', NULL,
 E'The boss reminded her to send the email.', E'Tường thuật nhắc nhở: remind + O + to V (to send).', 'MEDIUM',
 t_jobs_careers),
(41, 'COMPLETE_THE_SENTENCE', E'They / invited / us / stay / for / the / weekend.', NULL,
 E'They invited us to stay for the weekend.', E'Tường thuật lời mời: invite + O + to V (to stay).', 'MEDIUM',
 t_holidays),
(41, 'COMPLETE_THE_SENTENCE', E'The / sign / warned / drivers / not / speed.', NULL,
 E'The sign warned drivers not to speed.', E'Tường thuật cảnh báo: warn + O + not to V (not to speed).', 'MEDIUM',
 t_transportation),

-- 41. COMPLETE_THE_SENTENCE - HARD
(41, 'COMPLETE_THE_SENTENCE', E'The / coach / encouraged / team / not / give / up.', NULL,
 E'The coach encouraged the team not to give up.', E'Tường thuật động viên: encourage + O + not to V (not to give up).',
 'HARD', t_sports),
(41, 'COMPLETE_THE_SENTENCE', E'He / commanded / them / be / silent.', NULL, E'He commanded them to be silent.',
 E'Tường thuật mệnh lệnh (Command): command + O + to V (to be).', 'HARD', t_school_life),
(41, 'COMPLETE_THE_SENTENCE', E'The / expert / warned / us / not / trust / the / online / data.', NULL,
 E'The expert warned us not to trust the online data.', E'Tường thuật cảnh báo: warn + O + not to V (not to trust).',
 'HARD', t_news_media),

-- 41. REARRANGE - EASY
(41, 'REARRANGE', E'me / He / to / go / told', NULL, E'He told me to go.', E'Cấu trúc: S + told + O + to V.', 'EASY',
 t_daily_routines),
(41, 'REARRANGE', E'not / She / to / asked / him / worry', NULL, E'She asked him not to worry.',
 E'Cấu trúc: S + asked + O + not to V.', 'EASY', t_health),
(41, 'REARRANGE', E'advised / us / to / study / They / hard', NULL, E'They advised us to study hard.',
 E'Cấu trúc: S + advised + O + to V.', 'EASY', t_school_life),

-- 41. REARRANGE - MEDIUM
(41, 'REARRANGE', E'invited / He / to / me / join / his / team', NULL, E'He invited me to join his team.',
 E'Cấu trúc: S + invited + O + to V.', 'MEDIUM', t_sports),
(41, 'REARRANGE', E'me / My / reminded / mom / to / the / plants / water', NULL,
 E'My mom reminded me to water the plants.', E'Cấu trúc: S + reminded + O + to V.', 'MEDIUM', t_hobbies),
(41, 'REARRANGE', E'not / The / us / to / teacher / be / told / lazy', NULL, E'The teacher told us not to be lazy.',
 E'Cấu trúc: S + told + O + not to V.', 'MEDIUM', t_school_life),

-- 41. REARRANGE - HARD
(41, 'REARRANGE', E'The / encouraged / to / company / employees / innovate', NULL,
 E'The company encouraged employees to innovate.', E'Cấu trúc: S + encouraged + O + to V.', 'HARD', t_jobs_careers),
(41, 'REARRANGE', E'ordered / The / police / him / to / his / hands / put / up', NULL,
 E'The police ordered him to put his hands up.', E'Cấu trúc: S + ordered + O + to V.', 'HARD', t_news_media),
(41, 'REARRANGE', E'not / The / us / to / sign / warned / the / exhibit / touch', NULL,
 E'The sign warned us not to touch the exhibit.', E'Cấu trúc: S + warned + O + not to V.', 'HARD', t_culture),

-- 41. REWRITE_THE_SENTENCE - EASY
(41, 'REWRITE_THE_SENTENCE', E'"Please help me," he said.', E'He asked', E'He asked me to help him.',
 E'Chuyển câu yêu cầu: S + asked + O + to V.', 'EASY', t_daily_routines),
(41, 'REWRITE_THE_SENTENCE', E'"Don''t run in the hallway," she said.', E'She told',
 E'She told the children not to run in the hallway.', E'Chuyển câu mệnh lệnh phủ định: S + told + O + not to V.',
 'EASY', t_school_life),
(41, 'REWRITE_THE_SENTENCE', E'"You should drink more water," he said.', E'He advised',
 E'He advised me to drink more water.', E'Chuyển lời khuyên (should): S + advised + O + to V.', 'EASY', t_health),

-- 41. REWRITE_THE_SENTENCE - MEDIUM
(41, 'REWRITE_THE_SENTENCE', E'"Remember to call me tonight," she said.', E'She reminded',
 E'She reminded me to call her tonight.', E'Chuyển lời nhắc nhở (Remember...): S + reminded + O + to V.', 'MEDIUM',
 t_family),
(41, 'REWRITE_THE_SENTENCE', E'"Don''t swim here, it''s dangerous," said the sign.', E'The sign warned',
 E'The sign warned us not to swim there.', E'Chuyển lời cảnh báo (Don''t...): S + warned + O + not to V.', 'MEDIUM',
 t_travel),
(41, 'REWRITE_THE_SENTENCE', E'"Would you like to have lunch with us?" they said.', E'They invited',
 E'They invited us to have lunch with them.', E'Chuyển lời mời (Would you like...): S + invited + O + to V.', 'MEDIUM',
 t_food_drinks),

-- 41. REWRITE_THE_SENTENCE - HARD
(41, 'REWRITE_THE_SENTENCE', E'"You should keep practicing," the coach said.', E'The coach encouraged',
 E'The coach encouraged the player to keep practicing.',
 E'Chuyển lời động viên (You should...): S + encouraged + O + to V.', 'HARD', t_sports),
(41, 'REWRITE_THE_SENTENCE', E'"Don''t invest all your money," the expert said.', E'The expert warned',
 E'The expert warned us not to invest all our money.', E'Chuyển lời cảnh báo: S + warned + O + not to V.', 'HARD',
 t_jobs_careers),
(41, 'REWRITE_THE_SENTENCE', E'"All soldiers, fire!" the commander said.', E'The commander ordered',
 E'The commander ordered all soldiers to fire.', E'Chuyển mệnh lệnh (Fire!): S + ordered + O + to V.', 'HARD',
 t_news_media),

-- ===================================================================================================
-- Grammar ID 42: Câu Bị Động - Khái niệm & Cách chuyển đổi (Tập trung vào HTĐ & QKĐ - Bộ MỚI)
-- ===================================================================================================

-- 42. FILL_IN_THE_BLANK - EASY
(42, 'FILL_IN_THE_BLANK', E'The kitchen _____ (clean) by my sister every day.', E'clean (HTĐ)',
 E'The kitchen is cleaned by my sister every day.',
 E'Câu bị động HTĐ (is/are + V3). "The kitchen" (số ít) -> is cleaned.', 'EASY', t_family),
(42, 'FILL_IN_THE_BLANK', E'The window _____ (break) by the kids last night.', E'break (QKĐ)',
 E'The window was broken by the kids last night.',
 E'Câu bị động QKĐ (was/were + V3). "The window" (số ít) -> was broken.', 'EASY', t_family),
(42, 'FILL_IN_THE_BLANK', E'These shirts _____ (make) in Italy.', E'make (HTĐ)', E'These shirts are made in Italy.',
 E'Câu bị động HTĐ (is/are + V3). "These shirts" (số nhiều) -> are made.', 'EASY', t_shopping),

-- 42. FILL_IN_THE_BLANK - MEDIUM
(42, 'FILL_IN_THE_BLANK', E'The results _____ (publish) by the school yesterday.', E'publish (QKĐ)',
 E'The results were published by the school yesterday.',
 E'Câu bị động QKĐ (was/were + V3). "The results" (số nhiều) -> were published.', 'MEDIUM', t_school_life),
(42, 'FILL_IN_THE_BLANK', E'This app _____ (use) by millions of people.', E'use (HTĐ)',
 E'This app is used by millions of people.', E'Câu bị động HTĐ (is/are + V3). "This app" (số ít) -> is used.', 'MEDIUM',
 t_technology),
(42, 'FILL_IN_THE_BLANK', E'The fire _____ (control) by the firefighters.', E'control (QKĐ)',
 E'The fire was controlled by the firefighters.',
 E'Câu bị động QKĐ (was/were + V3). "The fire" (số ít) -> was controlled.', 'MEDIUM', t_weather),

-- 42. FILL_IN_THE_BLANK - HARD
(42, 'FILL_IN_THE_BLANK', E'A new species of animal _____ (discover) last year.', E'discover (QKĐ)',
 E'A new species of animal was discovered last year.',
 E'Câu bị động QKĐ (was/were + V3). "A new species" (số ít) -> was discovered.', 'HARD', t_animals),
(42, 'FILL_IN_THE_BLANK', E'This equipment _____ (not / check) regularly.', E'check (HTĐ)',
 E'This equipment is not checked regularly.', E'Câu bị động HTĐ (phủ định): is/are + not + V3.', 'HARD', t_technology),
(42, 'FILL_IN_THE_BLANK', E'These important decisions _____ (make) by the board.', E'make (HTĐ)',
 E'These important decisions are made by the board.',
 E'Câu bị động HTĐ (is/are + V3). "These decisions" (số nhiều) -> are made.', 'HARD', t_jobs_careers),

-- 42. COMPLETE_THE_SENTENCE - EASY
(42, 'COMPLETE_THE_SENTENCE', E'The / door / was / lock / last / night.', NULL, E'The door was locked last night.',
 E'Bị động QKĐ: S + was + V3 (locked).', 'EASY', t_daily_routines),
(42, 'COMPLETE_THE_SENTENCE', E'Food / is / sell / in / this / market.', NULL, E'Food is sold in this market.',
 E'Bị động HTĐ: S + is + V3 (sold).', 'EASY', t_shopping),
(42, 'COMPLETE_THE_SENTENCE', E'The / ball / was / throw / by / the / boy.', NULL, E'The ball was thrown by the boy.',
 E'Bị động QKĐ: S + was + V3 (thrown) + by O.', 'EASY', t_sports),

-- 42. COMPLETE_THE_SENTENCE - MEDIUM
(42, 'COMPLETE_THE_SENTENCE', E'This / song / was / write / by / a / famous / singer.', NULL,
 E'This song was written by a famous singer.', E'Bị động QKĐ: S + was + V3 (written) + by O.', 'MEDIUM',
 t_entertainment),
(42, 'COMPLETE_THE_SENTENCE', E'Many / emails / are / send / every / day.', NULL, E'Many emails are sent every day.',
 E'Bị động HTĐ: S (số nhiều) + are + V3 (sent).', 'MEDIUM', t_technology),
(42, 'COMPLETE_THE_SENTENCE', E'The / bridge / was / damage / by / the / storm.', NULL,
 E'The bridge was damaged by the storm.', E'Bị động QKĐ: S + was + V3 (damaged).', 'MEDIUM', t_weather),

-- 42. COMPLETE_THE_SENTENCE - HARD
(42, 'COMPLETE_THE_SENTENCE', E'The / suspect / was / arrest / by / the / police / last / night.', NULL,
 E'The suspect was arrested by the police last night.', E'Bị động QKĐ: S + was + V3 (arrested) + by O.', 'HARD',
 t_news_media),
(42, 'COMPLETE_THE_SENTENCE', E'This / cultural / event / is / hold / annually.', NULL,
 E'This cultural event is held annually.', E'Bị động HTĐ: S + is + V3 (held).', 'HARD', t_culture),
(42, 'COMPLETE_THE_SENTENCE', E'All / the / tickets / were / sold / in / less / than / an / hour.', NULL,
 E'All the tickets were sold in less than an hour.', E'Bị động QKĐ: S (số nhiều) + were + V3 (sold).', 'HARD',
 t_entertainment),

-- 42. REARRANGE - EASY
(42, 'REARRANGE', E'was / The / book / read / me / by', NULL, E'The book was read by me.',
 E'Bị động QKĐ: S + was + V3 + by O.', 'EASY', t_hobbies),
(42, 'REARRANGE', E'is / The / city / visited / by / many / tourists', NULL, E'The city is visited by many tourists.',
 E'Bị động HTĐ: S + is + V3 + by O.', 'EASY', t_travel),
(42, 'REARRANGE', E'The / meal / cooked / was / by / her / mother', NULL, E'The meal was cooked by her mother.',
 E'Bị động QKĐ: S + was + V3 + by O.', 'EASY', t_food_drinks),

-- 42. REARRANGE - MEDIUM
(42, 'REARRANGE', E'The / was / company / founded / in / 2000', NULL, E'The company was founded in 2000.',
 E'Bị động QKĐ: S + was + V3.', 'MEDIUM', t_jobs_careers),
(42, 'REARRANGE', E'not / This / car / is / used / very / often', NULL, E'This car is not used very often.',
 E'Bị động HTĐ (phủ định): S + is not + V3.', 'MEDIUM', t_transportation),
(42, 'REARRANGE', E'All / the / computers / were / replaced / last / week', NULL,
 E'All the computers were replaced last week.', E'Bị động QKĐ: S (số nhiều) + were + V3.', 'MEDIUM', t_technology),

-- 42. REARRANGE - HARD
(42, 'REARRANGE', E'The / new / law / was / passed / by / the / government', NULL,
 E'The new law was passed by the government.', E'Bị động QKĐ: S + was + V3 + by O.', 'HARD', t_news_media),
(42, 'REARRANGE', E'This / type / of / energy / is / not / widely / produced', NULL,
 E'This type of energy is not widely produced.', E'Bị động HTĐ (phủ định): S + is not + V3.', 'HARD', t_environment),
(42, 'REARRANGE', E'The / ancient / ruins / were / discovered / by / explorers', NULL,
 E'The ancient ruins were discovered by explorers.', E'Bị động QKĐ: S (số nhiều) + were + V3 + by O.', 'HARD',
 t_culture),

-- 42. REWRITE_THE_SENTENCE - EASY
(42, 'REWRITE_THE_SENTENCE', E'He wrote this song.', E'This song', E'This song was written by him.',
 E'Chuyển câu QKĐ: O -> S; V2 -> was/were + V3.', 'EASY', t_entertainment),
(42, 'REWRITE_THE_SENTENCE', E'She cleans the kitchen every morning.', E'The kitchen',
 E'The kitchen is cleaned by her every morning.', E'Chuyển câu HTĐ: O -> S; V(s/es) -> is/are + V3.', 'EASY',
 t_daily_routines),
(42, 'REWRITE_THE_SENTENCE', E'They built this bridge in 1990.', E'This bridge', E'This bridge was built in 1990.',
 E'Chuyển câu QKĐ. Bỏ "by them".', 'EASY', t_transportation),

-- 42. REWRITE_THE_SENTENCE - MEDIUM
(42, 'REWRITE_THE_SENTENCE', E'Someone stole my phone yesterday.', E'My phone', E'My phone was stolen yesterday.',
 E'Chuyển câu QKĐ. Bỏ "by someone".', 'MEDIUM', t_technology),
(42, 'REWRITE_THE_SENTENCE', E'The company employs 200 people.', E'200 people',
 E'200 people are employed by the company.', E'Chuyển câu HTĐ: O -> S; V(s/es) -> is/are + V3.', 'MEDIUM',
 t_jobs_careers),
(42, 'REWRITE_THE_SENTENCE', E'A loud noise woke me up.', E'I was', E'I was woken up by a loud noise.',
 E'Chuyển câu QKĐ: O (me) -> S (I); V2 (woke up) -> was + V3 (woken up).', 'MEDIUM', t_daily_routines),

-- 42. REWRITE_THE_SENTENCE - HARD
(42, 'REWRITE_THE_SENTENCE', E'The teacher explained the new rules.', E'The new rules',
 E'The new rules were explained by the teacher.',
 E'Chuyển câu QKĐ: O -> S; V2 (explained) -> was/were + V3 (explained).', 'HARD', t_school_life),
(42, 'REWRITE_THE_SENTENCE', E'People did not report the incident immediately.', E'The incident',
 E'The incident was not reported immediately.', E'Chuyển câu QKĐ (phủ định). Bỏ "by people".', 'HARD', t_news_media),
(42, 'REWRITE_THE_SENTENCE', E'The storm caused massive damage to the coast.', E'Massive damage',
 E'Massive damage was caused to the coast by the storm.', E'Chuyển câu QKĐ: O -> S; V2 (caused) -> was + V3 (caused).',
 'HARD', t_weather),

-- ===================================================================================================
-- Grammar ID 43: Câu Bị Động - Công thức theo các thì (Tập trung vào các thì phức tạp - Bộ MỚI)
-- ===================================================================================================

-- 43. FILL_IN_THE_BLANK - EASY
(43, 'FILL_IN_THE_BLANK', E'The email _____ (send) tomorrow.', E'send (TLĐ)', E'The email will be sent tomorrow.',
 E'Bị động TLĐ: will + be + V3.', 'EASY', t_jobs_careers),
(43, 'FILL_IN_THE_BLANK', E'The dishes _____ (wash) right now.', E'wash (HTTD)',
 E'The dishes are being washed right now.', E'Bị động HTTD: is/are + being + V3.', 'EASY', t_daily_routines),
(43, 'FILL_IN_THE_BLANK', E'The homework _____ (finish / already).', E'finish (HTHT)',
 E'The homework has been finished already.', E'Bị động HTHT: has/have + been + V3.', 'EASY', t_school_life),

-- 43. FILL_IN_THE_BLANK - MEDIUM
(43, 'FILL_IN_THE_BLANK', E'The stadium _____ (build) when I visited.', E'build (QKTD)',
 E'The stadium was being built when I visited.', E'Bị động QKTD: was/were + being + V3.', 'MEDIUM', t_sports),
(43, 'FILL_IN_THE_BLANK', E'The meeting _____ (hold) next week.', E'hold (TLG)',
 E'The meeting is going to be held next week.', E'Bị động Tương lai gần: is/are going to + be + V3.', 'MEDIUM',
 t_future_plans),
(43, 'FILL_IN_THE_BLANK', E'This song _____ (not / play) on the radio for years.', E'play (HTHT)',
 E'This song has not been played on the radio for years.', E'Bị động HTHT (phủ định): has/have + not + been + V3.',
 'MEDIUM', t_entertainment),

-- 43. FILL_IN_THE_BLANK - HARD
(43, 'FILL_IN_THE_BLANK', E'The problem _____ (must / solve) immediately.', E'must / solve',
 E'The problem must be solved immediately.', E'Bị động với Modal Verb: modal + be + V3.', 'HARD', t_technology),
(43, 'FILL_IN_THE_BLANK', E'By the time he came, the decision _____ (make).', E'make (QKHT)',
 E'By the time he came, the decision had been made.', E'Bị động QKHT: had + been + V3.', 'HARD', t_jobs_careers),
(43, 'FILL_IN_THE_BLANK', E'The system _____ (upgrade) at the moment.', E'upgrade (HTTD)',
 E'The system is being upgraded at the moment.', E'Bị động HTTD: is/are + being + V3.', 'HARD', t_technology),

-- 43. COMPLETE_THE_SENTENCE - EASY
(43, 'COMPLETE_THE_SENTENCE', E'The / package / will / be / deliver / soon.', NULL,
 E'The package will be delivered soon.', E'Bị động TLĐ: S + will + be + V3 (delivered).', 'EASY', t_shopping),
(43, 'COMPLETE_THE_SENTENCE', E'The / house / is / be / paint / now.', NULL, E'The house is being painted now.',
 E'Bị động HTTD: S + is + being + V3 (painted).', 'EASY', t_family),
(43, 'COMPLETE_THE_SENTENCE', E'The / key / has / be / found / by / someone.', NULL,
 E'The key has been found by someone.', E'Bị động HTHT: S + has + been + V3 (found).', 'EASY', t_daily_routines),

-- 43. COMPLETE_THE_SENTENCE - MEDIUM
(43, 'COMPLETE_THE_SENTENCE', E'This / problem / cannot / be / do / easily.', NULL,
 E'This problem cannot be done easily.', E'Bị động Modal Verb (phủ định): S + cannot + be + V3 (done).', 'MEDIUM',
 t_environment),
(43, 'COMPLETE_THE_SENTENCE', E'The / stadium / was / be / build / all / last / year.', NULL,
 E'The stadium was being built all last year.', E'Bị động QKTD: S + was + being + V3 (built).', 'MEDIUM', t_sports),
(43, 'COMPLETE_THE_SENTENCE', E'This / medicine / must / be / take / with / food.', NULL,
 E'This medicine must be taken with food.', E'Bị động Modal Verb: S + must + be + V3 (taken).', 'MEDIUM', t_health),

-- 43. COMPLETE_THE_SENTENCE - HARD
(43, 'COMPLETE_THE_SENTENCE', E'The / data / is / go / to / be / analyze / next / week.', NULL,
 E'The data is going to be analyzed next week.', E'Bị động Tương lai gần: S + is going to + be + V3 (analyzed).',
 'HARD', t_technology),
(43, 'COMPLETE_THE_SENTENCE', E'This / issue / should / have / be / fixed / earlier.', NULL,
 E'This issue should have been fixed earlier.',
 E'Bị động Modal Perfect (should have V3): S + should + have + been + V3 (fixed).', 'HARD', t_technology),
(43, 'COMPLETE_THE_SENTENCE', E'The / network / is / be / monitored / 24/7.', NULL,
 E'The network is being monitored 24/7.', E'Bị động HTTD: S + is + being + V3 (monitored).', 'HARD', t_technology),

-- 43. REARRANGE - EASY
(43, 'REARRANGE', E'be / The / will / game / played / tonight', NULL, E'The game will be played tonight.',
 E'Bị động TLĐ: S + will + be + V3.', 'EASY', t_entertainment),
(43, 'REARRANGE', E'being / is / The / report / written / now', NULL, E'The report is being written now.',
 E'Bị động HTTD: S + is + being + V3.', 'EASY', t_jobs_careers),
(43, 'REARRANGE', E'has / The / been / message / sent', NULL, E'The message has been sent.',
 E'Bị động HTHT: S + has + been + V3.', 'EASY', t_news_media),

-- 43. REARRANGE - MEDIUM
(43, 'REARRANGE', E'be / The / can / seen / stars / tonight', NULL, E'The stars can be seen tonight.',
 E'Bị động Modal Verb: S (số nhiều) + can + be + V3.', 'MEDIUM', t_weather),
(43, 'REARRANGE', E'being / was / The / concert / recorded / last / night', NULL,
 E'The concert was being recorded last night.', E'Bị động QKTD: S + was + being + V3.', 'MEDIUM', t_entertainment),
(43, 'REARRANGE', E'going / is / to / be / A / new / school / built', NULL, E'A new school is going to be built.',
 E'Bị động Tương lai gần: S + is going to + be + V3.', 'MEDIUM', t_school_life),

-- 43. REARRANGE - HARD
(43, 'REARRANGE', E'The / problem / been / had / solved / by / the / time / they / arrived', NULL,
 E'The problem had been solved by the time they arrived.', E'Bị động QKHT: S + had + been + V3.', 'HARD',
 t_future_plans),
(43, 'REARRANGE', E'must / be / The / software / not / downloaded / from / this / site', NULL,
 E'The software must not be downloaded from this site.', E'Bị động Modal Verb (phủ định): S + must not + be + V3.',
 'HARD', t_technology),
(43, 'REARRANGE', E'been / has / The / system / upgraded / recently / by / them', NULL,
 E'The system has been upgraded recently by them.', E'Bị động HTHT: S + has + been + V3.', 'HARD', t_technology),

-- 43. REWRITE_THE_SENTENCE - EASY
(43, 'REWRITE_THE_SENTENCE', E'He is painting the fence.', E'The fence', E'The fence is being painted by him.',
 E'Chuyển câu HTTD: O -> S; is/are V-ing -> is/are + being + V3.', 'EASY', t_family),
(43, 'REWRITE_THE_SENTENCE', E'They will open a new store.', E'A new store', E'A new store will be opened.',
 E'Chuyển câu TLĐ: O -> S; will V -> will + be + V3.', 'EASY', t_shopping),
(43, 'REWRITE_THE_SENTENCE', E'She has written the letter.', E'The letter', E'The letter has been written by her.',
 E'Chuyển câu HTHT: O -> S; has/have V3 -> has/have + been + V3.', 'EASY', t_news_media),

-- 43. REWRITE_THE_SENTENCE - MEDIUM
(43, 'REWRITE_THE_SENTENCE', E'They were checking the tickets.', E'The tickets', E'The tickets were being checked.',
 E'Chuyển câu QKTD: O -> S; was/were V-ing -> was/were + being + V3.', 'MEDIUM', t_travel),
(43, 'REWRITE_THE_SENTENCE', E'He had finished the task.', E'The task', E'The task had been finished by him.',
 E'Chuyển câu QKHT: O -> S; had V3 -> had + been + V3.', 'MEDIUM', t_jobs_careers),
(43, 'REWRITE_THE_SENTENCE', E'You must follow the safety rules.', E'The safety rules',
 E'The safety rules must be followed.', E'Chuyển câu Modal Verb: O -> S; modal V -> modal + be + V3.', 'MEDIUM',
 t_health),

-- 43. REWRITE_THE_SENTENCE - HARD
(43, 'REWRITE_THE_SENTENCE', E'They are going to cancel the flight due to the fog.', E'The flight',
 E'The flight is going to be cancelled due to the fog.',
 E'Chuyển câu TLG: O -> S; is/are going to V -> is/are going to + be + V3.', 'HARD', t_weather),
(43, 'REWRITE_THE_SENTENCE', E'She should have sent the email earlier.', E'The email',
 E'The email should have been sent earlier.',
 E'Chuyển câu Modal Perfect: O -> S; should have V3 -> should have + been + V3.', 'HARD', t_jobs_careers),
(43, 'REWRITE_THE_SENTENCE', E'The committee is discussing the budget now.', E'The budget',
 E'The budget is being discussed by the committee now.',
 E'Chuyển câu HTTD: O -> S; is/are V-ing -> is/are + being + V3.', 'HARD', t_jobs_careers),

-- ===================================================================================================
-- Grammar ID 44: Câu Bị Động - Các trường hợp đặc biệt (Bộ câu hỏi MỚI)
-- ===================================================================================================

-- 44. FILL_IN_THE_BLANK - EASY
(44, 'FILL_IN_THE_BLANK', E'She _____ (send) a letter by her friend.', E'send (QKĐ)',
 E'She was sent a letter by her friend.', E'Bị động với 2 tân ngữ (send). Tân ngữ chỉ người (She) làm chủ ngữ.', 'EASY',
 t_family),
(44, 'FILL_IN_THE_BLANK', E'A letter _____ (send) to her by her friend.', E'send (QKĐ)',
 E'A letter was sent to her by her friend.', E'Bị động với 2 tân ngữ (send). Tân ngữ chỉ vật (A letter) làm chủ ngữ.',
 'EASY', t_family),
(44, 'FILL_IN_THE_BLANK', E'It _____ (report) that the storm is coming.', E'report (HTĐ)',
 E'It is reported that the storm is coming.', E'Bị động với động từ tường thuật (report) - Cấu trúc 1 (It...).', 'EASY',
 t_weather),

-- 44. FILL_IN_THE_BLANK - MEDIUM
(44, 'FILL_IN_THE_BLANK', E'She _____ (known) to be a great musician.', E'know (HTĐ)',
 E'She is known to be a great musician.', E'Bị động với động từ tường thuật (know) - Cấu trúc 2 (S + be V3 + to V).',
 'MEDIUM', t_entertainment),
(44, 'FILL_IN_THE_BLANK', E'I had my photo _____ (take) by a professional.', E'take',
 E'I had my photo taken by a professional.', E'Cấu trúc nhờ vả bị động: have + something + V3.', 'MEDIUM', t_hobbies),
(44, 'FILL_IN_THE_BLANK', E'The students _____ (offer) a scholarship.', E'offer (HTHT)',
 E'The students have been offered a scholarship.',
 E'Bị động với 2 tân ngữ (offer). Tân ngữ chỉ người (The students) làm chủ ngữ.', 'MEDIUM', t_school_life),

-- 44. FILL_IN_THE_BLANK - HARD
(44, 'FILL_IN_THE_BLANK', E'The actor _____ (report) to have left the show.', E'report (HTĐ)',
 E'The actor is reported to have left the show.',
 E'Bị động với động từ tường thuật (report). Vế 2 (left) xảy ra trước vế 1 (is reported) -> dùng "to have V3".', 'HARD',
 t_entertainment),
(44, 'FILL_IN_THE_BLANK', E'We are getting our kitchen _____ (remodel) next month.', E'remodel',
 E'We are getting our kitchen remodeled next month.',
 E'Cấu trúc nhờ vả bị động (TLG/HTTD): are getting + something + V3.', 'HARD', t_future_plans),
(44, 'FILL_IN_THE_BLANK', E'A prize _____ (award) to the best team.', E'award (QKĐ)',
 E'A prize was awarded to the best team.', E'Bị động 2 tân ngữ (award). Tân ngữ chỉ vật (A prize) làm chủ ngữ.', 'HARD',
 t_sports),

-- 44. COMPLETE_THE_SENTENCE - EASY
(44, 'COMPLETE_THE_SENTENCE', E'I / was / buy / a / new / phone.', NULL, E'I was bought a new phone.',
 E'Bị động 2 tân ngữ (buy): S (người) + was + V3 (bought) + O (vật).', 'EASY', t_technology),
(44, 'COMPLETE_THE_SENTENCE', E'It / is / report / that / the / road / is / closed.', NULL,
 E'It is reported that the road is closed.', E'Bị động tường thuật (report) - Cấu trúc 1 (It...).', 'EASY',
 t_transportation),
(44, 'COMPLETE_THE_SENTENCE', E'I / got / my / computer / fix.', NULL, E'I got my computer fixed.',
 E'Bị động nhờ vả: get + something + V3 (fixed).', 'EASY', t_technology),

-- 44. COMPLETE_THE_SENTENCE - MEDIUM
(44, 'COMPLETE_THE_SENTENCE', E'The / team / is / said / to / be / the / best.', NULL,
 E'The team is said to be the best.', E'Bị động tường thuật (say) - Cấu trúc 2 (S + is said + to V).', 'MEDIUM',
 t_sports),
(44, 'COMPLETE_THE_SENTENCE', E'We / were / shown / the / new / design.', NULL, E'We were shown the new design.',
 E'Bị động 2 tân ngữ (show): S (người) + were + V3 (shown) + O (vật).', 'MEDIUM', t_jobs_careers),
(44, 'COMPLETE_THE_SENTENCE', E'She / will / have / her / dress / make.', NULL, E'She will have her dress made.',
 E'Bị động nhờ vả: will have + something + V3 (made).', 'MEDIUM', t_shopping),

-- 44. COMPLETE_THE_SENTENCE - HARD
(44, 'COMPLETE_THE_SENTENCE', E'The / thief / is / believed / to / have / escaped.', NULL,
 E'The thief is believed to have escaped.',
 E'Bị động tường thuật (believe). Vế 2 (escaped) xảy ra trước vế 1 (is) -> dùng "to have V3".', 'HARD', t_news_media),
(44, 'COMPLETE_THE_SENTENCE', E'The / winner / was / give / a / trophy.', NULL, E'The winner was given a trophy.',
 E'Bị động 2 tân ngữ (give): S (người) + was + V3 (given) + O (vật).', 'HARD', t_sports),
(44, 'COMPLETE_THE_SENTENCE', E'They / are / having / their / new / office / design.', NULL,
 E'They are having their new office designed.', E'Bị động nhờ vả (HTTD): are having + something + V3 (designed).',
 'HARD', t_jobs_careers),

-- 44. REARRANGE - EASY
(44, 'REARRANGE', E'was / He / told / the / truth / by / her', NULL, E'He was told the truth by her.',
 E'Bị động 2 tân ngữ (tell), tân ngữ người (He) làm chủ ngữ.', 'EASY', t_family),
(44, 'REARRANGE', E'It / that / he / is / honest / is / said', NULL, E'It is said that he is honest.',
 E'Bị động tường thuật (say), cấu trúc "It...".', 'EASY', t_culture),
(44, 'REARRANGE', E'my / I / hair / cut / had / yesterday', NULL, E'I had my hair cut yesterday.',
 E'Bị động nhờ vả: have + something + V3.', 'EASY', t_daily_routines),

-- 44. REARRANGE - MEDIUM
(44, 'REARRANGE', E'to / be / a / She / is / good / cook / known', NULL, E'She is known to be a good cook.',
 E'Bị động tường thuật (know), cấu trúc "S + be V3 + to V".', 'MEDIUM', t_food_drinks),
(44, 'REARRANGE', E'was / A / gift / given / me / to / by / him', NULL, E'A gift was given to me by him.',
 E'Bị động 2 tân ngữ (give), tân ngữ vật (A gift) làm chủ ngữ, dùng "to".', 'MEDIUM', t_holidays),
(44, 'REARRANGE', E'I / am / getting / my / roof / repaired / now', NULL, E'I am getting my roof repaired now.',
 E'Bị động nhờ vả (HTTD): am getting + something + V3.', 'MEDIUM', t_daily_routines),

-- 44. REARRANGE - HARD
(44, 'REARRANGE', E'to / The / manager / is / have / resigned / reported', NULL,
 E'The manager is reported to have resigned.',
 E'Bị động tường thuật (report), Vế 2 (resigned) xảy ra trước Vế 1 (is) -> dùng "to have V3".', 'HARD', t_news_media),
(44, 'REARRANGE', E'The / team / has / been / given / new / uniforms', NULL, E'The team has been given new uniforms.',
 E'Bị động 2 tân ngữ (give) ở thì HTHT.', 'HARD', t_sports),
(44, 'REARRANGE', E'We / must / have / this / document / translated / today', NULL,
 E'We must have this document translated today.', E'Bị động nhờ vả (Modal): must have + something + V3.', 'HARD',
 t_jobs_careers),

-- 44. REWRITE_THE_SENTENCE - EASY
(44, 'REWRITE_THE_SENTENCE', E'She sent him a letter.', E'He was', E'He was sent a letter by her.',
 E'Chuyển bị động 2 tân ngữ, ưu tiên tân ngữ người (He).', 'EASY', t_family),
(44, 'REWRITE_THE_SENTENCE', E'People say he is smart.', E'It is', E'It is said that he is smart.',
 E'Chuyển bị động tường thuật (say) sang cấu trúc 1 (It...).', 'EASY', t_school_life),
(44, 'REWRITE_THE_SENTENCE', E'I asked someone to fix the TV.', E'I had', E'I had the TV fixed.',
 E'Chuyển sang cấu trúc nhờ vả bị động: have + something + V3.', 'EASY', t_technology),

-- 44. REWRITE_THE_SENTENCE - MEDIUM
(44, 'REWRITE_THE_SENTENCE', E'They showed us the new plan.', E'We were', E'We were shown the new plan.',
 E'Chuyển bị động 2 tân ngữ (show), ưu tiên tân ngữ người (We).', 'MEDIUM', t_future_plans),
(44, 'REWRITE_THE_SENTENCE', E'People believe she is innocent.', E'She is', E'She is believed to be innocent.',
 E'Chuyển bị động tường thuật (believe) sang cấu trúc 2 (S + be V3 + to V).', 'MEDIUM', t_news_media),
(44, 'REWRITE_THE_SENTENCE', E'The boss will ask someone to write the report.', E'The boss will have',
 E'The boss will have the report written.', E'Chuyển sang cấu trúc nhờ vả bị động: will have + something + V3.',
 'MEDIUM', t_jobs_careers),

-- 44. REWRITE_THE_SENTENCE - HARD
(44, 'REWRITE_THE_SENTENCE', E'People report that the storm caused damage.', E'The storm is reported',
 E'The storm is reported to have caused damage.',
 E'Chuyển bị động tường thuật (report). Vế 2 (caused) xảy ra trước Vế 1 (is) -> dùng "to have V3".', 'HARD', t_weather),
(44, 'REWRITE_THE_SENTENCE', E'People believed he was a hero.', E'He was believed',
 E'He was believed to have been a hero.',
 E'Bị động tường thuật (QKĐ). Vế 2 (was) xảy ra đồng thời Vế 1 (was believed) -> "to be". (Hoặc "to have been" nếu muốn nhấn mạnh tính hoàn thành). Dùng "to be" an toàn hơn. Sửa: He was believed to be a hero.',
 'HARD', t_culture),
(44, 'REWRITE_THE_SENTENCE', E'Someone is checking my computer.', E'I am having', E'I am having my computer checked.',
 E'Chuyển sang cấu trúc nhờ vả bị động (HTTD): am having + something + V3.', 'HARD', t_technology),

-- ===================================================================================================
-- Grammar ID 45: Câu chẻ - Khái niệm (Tập trung vào cấu trúc "It ... that ..." - Bộ MỚI)
-- ===================================================================================================

-- 45. FILL_IN_THE_BLANK - EASY
(45, 'FILL_IN_THE_BLANK', E'It was _____ that I saw at the park.', E'my teacher',
 E'It was my teacher that I saw at the park.',
 E'Câu chẻ nhấn mạnh tân ngữ (my teacher). Cấu trúc: It + be + (phần nhấn mạnh) + that + ...', 'EASY', t_school_life),
(45, 'FILL_IN_THE_BLANK', E'It is _____ that I drink every morning.', E'coffee',
 E'It is coffee that I drink every morning.', E'Câu chẻ nhấn mạnh tân ngữ (coffee).', 'EASY', t_food_drinks),
(45, 'FILL_IN_THE_BLANK', E'It was _____ that won the game.', E'our team', E'It was our team that won the game.',
 E'Câu chẻ nhấn mạnh chủ ngữ (our team).', 'EASY', t_sports),

-- 45. FILL_IN_THE_BLANK - MEDIUM
(45, 'FILL_IN_THE_BLANK', E'It was _____ that I bought this watch.', E'in Japan',
 E'It was in Japan that I bought this watch.', E'Câu chẻ nhấn mạnh trạng ngữ nơi chốn (in Japan).', 'MEDIUM',
 t_shopping),
(45, 'FILL_IN_THE_BLANK', E'It is _____ that the flight was delayed.', E'because of the storm',
 E'It is because of the storm that the flight was delayed.', E'Câu chẻ nhấn mạnh trạng ngữ chỉ lý do (because of...).',
 'MEDIUM', t_weather),
(45, 'FILL_IN_THE_BLANK', E'It is _____ that I need to talk to.', E'the manager',
 E'It is the manager that I need to talk to.', E'Câu chẻ nhấn mạnh tân ngữ (the manager).', 'MEDIUM', t_jobs_careers),

-- 45. FILL_IN_THE_BLANK - HARD
(45, 'FILL_IN_THE_BLANK', E'It was _____ that caused the system crash.', E'a software bug',
 E'It was a software bug that caused the system crash.', E'Câu chẻ nhấn mạnh chủ ngữ (a software bug).', 'HARD',
 t_technology),
(45, 'FILL_IN_THE_BLANK', E'It was _____ that she finally succeeded.', E'after many failures',
 E'It was after many failures that she finally succeeded.', E'Câu chẻ nhấn mạnh trạng ngữ thời gian (after...).',
 'HARD', t_future_plans),
(45, 'FILL_IN_THE_BLANK', E'It is _____ that we are trying to protect.', E'the environment',
 E'It is the environment that we are trying to protect.', E'Câu chẻ nhấn mạnh tân ngữ (the environment).', 'HARD',
 t_environment),

-- 45. COMPLETE_THE_SENTENCE - EASY
(45, 'COMPLETE_THE_SENTENCE', E'It / was / my / brother / that / broke / the / glass.', NULL,
 E'It was my brother that broke the glass.', E'Câu chẻ nhấn mạnh chủ ngữ (my brother).', 'EASY', t_family),
(45, 'COMPLETE_THE_SENTENCE', E'It / is / this / song / that / I / love.', NULL, E'It is this song that I love.',
 E'Câu chẻ nhấn mạnh tân ngữ (this song).', 'EASY', t_entertainment),
(45, 'COMPLETE_THE_SENTENCE', E'It / was / at / 10 / PM / that / he / left.', NULL, E'It was at 10 PM that he left.',
 E'Câu chẻ nhấn mạnh trạng ngữ thời gian (at 10 PM).', 'EASY', t_daily_routines),

-- 45. COMPLETE_THE_SENTENCE - MEDIUM
(45, 'COMPLETE_THE_SENTENCE', E'It / is / his / attitude / that / I / dislike.', NULL,
 E'It is his attitude that I dislike.', E'Câu chẻ nhấn mạnh tân ngữ (his attitude).', 'MEDIUM', t_family),
(45, 'COMPLETE_THE_SENTENCE', E'It / was / in / this / house / that / I / was / born.', NULL,
 E'It was in this house that I was born.', E'Câu chẻ nhấn mạnh trạng ngữ nơi chốn (in this house).', 'MEDIUM',
 t_family),
(45, 'COMPLETE_THE_SENTENCE', E'It / is / the / red / button / that / starts / the / machine.', NULL,
 E'It is the red button that starts the machine.', E'Câu chẻ nhấn mạnh chủ ngữ (the red button).', 'MEDIUM',
 t_technology),

-- 45. COMPLETE_THE_SENTENCE - HARD
(45, 'COMPLETE_THE_SENTENCE', E'It / was / the / team''s / strategy / that / led / to / victory.', NULL,
 E'It was the team''s strategy that led to victory.', E'Câu chẻ nhấn mạnh chủ ngữ (the team''s strategy).', 'HARD',
 t_sports),
(45, 'COMPLETE_THE_SENTENCE', E'It / is / this / specific / rule / that / everyone / ignores.', NULL,
 E'It is this specific rule that everyone ignores.', E'Câu chẻ nhấn mạnh tân ngữ (this specific rule).', 'HARD',
 t_school_life),
(45, 'COMPLETE_THE_SENTENCE', E'It / was / not / until / I / read / the / news / that / I / understood.', NULL,
 E'It was not until I read the news that I understood.', E'Câu chẻ nhấn mạnh trạng ngữ thời gian (not until...).',
 'HARD', t_news_media),

-- 45. REARRANGE - EASY
(45, 'REARRANGE', E'that / It / was / him / called / I / not / ,', NULL, E'It was not him that I called.',
 E'Câu chẻ nhấn mạnh tân ngữ (not him).', 'EASY', t_daily_routines),
(45, 'REARRANGE', E'is / It / this / I / need / pen / that', NULL, E'It is this pen that I need.',
 E'Câu chẻ nhấn mạnh tân ngữ (this pen).', 'EASY', t_school_life),
(45, 'REARRANGE', E'Anna / It / was / that / the / cake / made', NULL, E'It was Anna that made the cake.',
 E'Câu chẻ nhấn mạnh chủ ngữ (Anna).', 'EASY', t_food_drinks),

-- 45. REARRANGE - MEDIUM
(45, 'REARRANGE', E'that / It / was / in / 2010 / they / first / met', NULL, E'It was in 2010 that they first met.',
 E'Câu chẻ nhấn mạnh trạng ngữ thời gian (in 2010).', 'MEDIUM', t_culture),
(45, 'REARRANGE', E'is / It / the / new / policy / that / causing / problems / is', NULL,
 E'It is the new policy that is causing problems.', E'Câu chẻ nhấn mạnh chủ ngữ (the new policy).', 'MEDIUM',
 t_jobs_careers),
(45, 'REARRANGE', E'is / It / because / he / that / was / sick / he / left', NULL,
 E'It was because he was sick that he left.',
 E'Câu chẻ nhấn mạnh lý do (because...). Sửa "is" thành "was" để hợp với "left".', 'MEDIUM', t_health),

-- 45. REARRANGE - HARD
(45, 'REARRANGE', E'that / It / is / lack / of / funding / the / project / is / delaying', NULL,
 E'It is lack of funding that is delaying the project.', E'Câu chẻ nhấn mạnh chủ ngữ (lack of funding).', 'HARD',
 t_environment),
(45, 'REARRANGE', E'It / was / the / captain / that / the / team / inspired', NULL,
 E'It was the captain that inspired the team.', E'Câu chẻ nhấn mạnh chủ ngữ (the captain).', 'HARD', t_sports),
(45, 'REARRANGE', E'yesterday / It / was / not / he / until / that / arrived', NULL,
 E'It was not until yesterday that he arrived.', E'Cấu trúc nhấn mạnh "It was not until ... that ...".', 'HARD',
 t_daily_routines),

-- 45. REWRITE_THE_SENTENCE - EASY
(45, 'REWRITE_THE_SENTENCE', E'Mary made this cake.', E'It was Mary', E'It was Mary that made this cake.',
 E'Nhấn mạnh chủ ngữ (Mary).', 'EASY', t_food_drinks),
(45, 'REWRITE_THE_SENTENCE', E'I want the blue shirt.', E'It is the blue shirt', E'It is the blue shirt that I want.',
 E'Nhấn mạnh tân ngữ (the blue shirt).', 'EASY', t_shopping),
(45, 'REWRITE_THE_SENTENCE', E'He left at 10 PM.', E'It was at 10 PM', E'It was at 10 PM that he left.',
 E'Nhấn mạnh trạng ngữ thời gian (at 10 PM).', 'EASY', t_daily_routines),

-- 45. REWRITE_THE_SENTENCE - MEDIUM
(45, 'REWRITE_THE_SENTENCE', E'The storm caused the delay.', E'It was the storm',
 E'It was the storm that caused the delay.', E'Nhấn mạnh chủ ngữ (The storm).', 'MEDIUM', t_weather),
(45, 'REWRITE_THE_SENTENCE', E'I bought my car in this city.', E'It was in this city',
 E'It was in this city that I bought my car.', E'Nhấn mạnh trạng ngữ nơi chốn (in this city).', 'MEDIUM', t_travel),
(45, 'REWRITE_THE_SENTENCE', E'We need a new strategy.', E'It is a new strategy', E'It is a new strategy that we need.',
 E'Nhấn mạnh tân ngữ (a new strategy).', 'MEDIUM', t_future_plans),

-- 45. REWRITE_THE_SENTENCE - HARD
(45, 'REWRITE_THE_SENTENCE', E'His confidence impresses me the most.', E'It is his confidence',
 E'It is his confidence that impresses me the most.', E'Nhấn mạnh chủ ngữ (His confidence).', 'HARD', t_jobs_careers),
(45, 'REWRITE_THE_SENTENCE', E'They are arguing about the budget.', E'It is about the budget',
 E'It is about the budget that they are arguing.', E'Nhấn mạnh cụm giới từ (about the budget).', 'HARD',
 t_jobs_careers),
(45, 'REWRITE_THE_SENTENCE', E'I didn''t realize the danger until he shouted.', E'It was not until',
 E'It was not until he shouted that I realized the danger.', E'Nhấn mạnh cấu trúc "not until...".', 'HARD',
 t_news_media);

    END
$$;

DO
$$
    DECLARE
        -- Khai báo biến cho 20 chủ đề
        topic_id1  INTEGER;
        topic_id2  INTEGER;
        topic_id3  INTEGER;
        topic_id4  INTEGER;
        topic_id5  INTEGER;
        topic_id6  INTEGER;
        topic_id7  INTEGER;
        topic_id8  INTEGER;
        topic_id9  INTEGER;
        topic_id10 INTEGER;
        topic_id11 INTEGER;
        topic_id12 INTEGER;
        topic_id13 INTEGER;
        topic_id14 INTEGER;
        topic_id15 INTEGER;
        topic_id16 INTEGER;
        topic_id17 INTEGER;
        topic_id18 INTEGER;
        topic_id19 INTEGER;
        topic_id20 INTEGER;
    BEGIN
        -- Lấy ID cho từng chủ đề và gán vào biến
        SELECT id INTO topic_id1 FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id2 FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id3 FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id4 FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id5 FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id6 FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id7 FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id8 FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id9 FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id10 FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id11 FROM topics WHERE name = 'Technology' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id12 FROM topics WHERE name = 'Sports' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id13 FROM topics WHERE name = 'Environment' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id14 FROM topics WHERE name = 'Transportation' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id15 FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id16 FROM topics WHERE name = 'Holidays' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id17 FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id18 FROM topics WHERE name = 'News and Media' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id19 FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id20 FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;

-- Bắt đầu chèn dữ liệu bài tập
        INSERT INTO grammar_exercises (grammar_id, question_type, question, extension, answer, explanation, level,
                                       topic_id)
        VALUES

            -- ===== Grammar ID 46: Câu chẻ nhấn mạnh Chủ ngữ (Subject Focus) - 36 câu =====

            -- FILL_IN_THE_BLANK (9 câu)
            (46, 'FILL_IN_THE_BLANK', E'It _____ my brother who ate the last cookie.', E'be',
             E'It was my brother who ate the last cookie.', E'Dùng ''was'' vì hành động (ate) ở quá khứ.', 'EASY',
             topic_id3),
            (46, 'FILL_IN_THE_BLANK', E'It is my mother _____ cooks the best pho.', E'who/that',
             E'It is my mother who cooks the best pho.', E'Dùng ''who'' hoặc ''that'' để nhấn mạnh chủ ngữ là người.',
             'EASY', topic_id10),
            (46, 'FILL_IN_THE_BLANK', E'It is the computer _____ is making that noise.', E'that/which',
             E'It is the computer that is making that noise.', E'Dùng ''that'' để nhấn mạnh chủ ngữ là vật.', 'EASY',
             topic_id11),
            (46, 'FILL_IN_THE_BLANK', E'It _____ Anna who won the competition.', E'be',
             E'It was Anna who won the competition.', E'Dùng ''was'' vì hành động (won) ở quá khứ.', 'MEDIUM',
             topic_id12),
            (46, 'FILL_IN_THE_BLANK', E'It is this button _____ starts the machine.', E'that/which',
             E'It is this button that starts the machine.', E'Dùng ''that'' để nhấn mạnh chủ ngữ là vật.', 'MEDIUM',
             topic_id11),
            (46, 'FILL_IN_THE_BLANK', E'It _____ the manager who makes the final decision.', E'be',
             E'It is the manager who makes the final decision.',
             E'Dùng ''is'' vì hành động (makes) ở hiện tại (thói quen/sự thật).', 'MEDIUM', topic_id9),
            (46, 'FILL_IN_THE_BLANK', E'It _____ the CEO _____ announced the new policy.', E'be/who',
             E'It was the CEO who announced the new policy.', E'Dùng ''was'' (quá khứ) và ''who'' (người).', 'HARD',
             topic_id9),
            (46, 'FILL_IN_THE_BLANK', E'It is the marketing team _____ created this campaign.', E'that/who',
             E'It is the marketing team that created this campaign.', E'Dùng ''that'' hoặc ''who'' (cho nhóm người).',
             'HARD', topic_id9),
            (46, 'FILL_IN_THE_BLANK', E'It was a lack of funding _____ caused the project to fail.', E'that/which',
             E'It was a lack of funding that caused the project to fail.',
             E'Dùng ''that'' để nhấn mạnh chủ ngữ (sự việc/vật).', 'HARD', topic_id9),

            -- REARRANGE (9 câu)
            (46, 'REARRANGE', E'It / was / John / who / broke / the / vase', NULL, E'It was John who broke the vase.',
             E'Cấu trúc câu chẻ nhấn mạnh chủ ngữ (John).', 'EASY', topic_id10),
            (46, 'REARRANGE', E'It / is / my / cat / that / is / sleeping / there', NULL,
             E'It is my cat that is sleeping there.', E'Cấu trúc câu chẻ nhấn mạnh chủ ngữ (my cat).', 'EASY',
             topic_id17),
            (46, 'REARRANGE', E'who / It / was / Mary / the / called / police', NULL,
             E'It was Mary who called the police.', E'Cấu trúc câu chẻ nhấn mạnh chủ ngữ (Mary).', 'EASY', topic_id1),
            (46, 'REARRANGE', E'It / is / this / key / that / opens / the / lock', NULL,
             E'It is this key that opens the lock.', E'Cấu trúc câu chẻ nhấn mạnh chủ ngữ (this key).', 'MEDIUM',
             topic_id1),
            (46, 'REARRANGE', E'It / was / the / manager / who / approved / the / plan', NULL,
             E'It was the manager who approved the plan.', E'Cấu trúc câu chẻ nhấn mạnh chủ ngữ (the manager).',
             'MEDIUM', topic_id9),
            (46, 'REARRANGE', E'It / is / regular / exercise / that / improves / health', NULL,
             E'It is regular exercise that improves health.', E'Cấu trúc câu chẻ nhấn mạnh chủ ngữ (regular exercise).',
             'MEDIUM', topic_id8),
            (46, 'REARRANGE', E'It / was / the / system / failure / that / caused / the / delay', NULL,
             E'It was the system failure that caused the delay.',
             E'Cấu trúc câu chẻ nhấn mạnh chủ ngữ (the system failure).', 'HARD', topic_id11),
            (46, 'REARRANGE', E'It / is / the / lead / developer / who / is / responsible / for / the / code', NULL,
             E'It is the lead developer who is responsible for the code.',
             E'Cấu trúc câu chẻ nhấn mạnh chủ ngữ (the lead developer).', 'HARD', topic_id9),
            (46, 'REARRANGE', E'It / was / the / witness / who / provided / the / crucial / information', NULL,
             E'It was the witness who provided the crucial information.',
             E'Cấu trúc câu chẻ nhấn mạnh chủ ngữ (the witness).', 'HARD', topic_id18),

            -- COMPLETE_THE_SENTENCE (9 câu)
            (46, 'COMPLETE_THE_SENTENCE', E'It / be / my / sister / who / loves / pop / music', NULL,
             E'It is my sister who loves pop music.', E'Câu chẻ nhấn mạnh chủ ngữ (my sister) ở hiện tại.', 'EASY',
             topic_id15),
            (46, 'COMPLETE_THE_SENTENCE', E'It / be / the / dog / that / barked / last / night', NULL,
             E'It was the dog that barked last night.', E'Câu chẻ nhấn mạnh chủ ngữ (the dog) ở quá khứ.', 'EASY',
             topic_id17),
            (46, 'COMPLETE_THE_SENTENCE', E'It / be / Tom / who / won / the / race', NULL,
             E'It was Tom who won the race.', E'Câu chẻ nhấn mạnh chủ ngữ (Tom) ở quá khứ.', 'EASY', topic_id12),
            (46, 'COMPLETE_THE_SENTENCE', E'It / be / the / teacher / who / explained / the / lesson', NULL,
             E'It was the teacher who explained the lesson.', E'Câu chẻ nhấn mạnh chủ ngữ (the teacher) ở quá khứ.',
             'MEDIUM', topic_id6),
            (46, 'COMPLETE_THE_SENTENCE', E'It / be / this / new / app / that / helps / me / learn / English', NULL,
             E'It is this new app that helps me learn English.',
             E'Câu chẻ nhấn mạnh chủ ngữ (this new app) ở hiện tại.', 'MEDIUM', topic_id11),
            (46, 'COMPLETE_THE_SENTENCE', E'It / be / the / storm / that / damaged / the / roof', NULL,
             E'It was the storm that damaged the roof.', E'Câu chẻ nhấn mạnh chủ ngữ (the storm) ở quá khứ.', 'MEDIUM',
             topic_id2),
            (46, 'COMPLETE_THE_SENTENCE', E'It / be / the / team / leader / who / must / submit / the / report', NULL,
             E'It is the team leader who must submit the report.', E'Câu chẻ nhấn mạnh chủ ngữ (the team leader).',
             'HARD', topic_id9),
            (46, 'COMPLETE_THE_SENTENCE', E'It / be / the / new / government / policy / that / caused / the / protests',
             NULL, E'It was the new government policy that caused the protests.',
             E'Câu chẻ nhấn mạnh chủ ngữ (the new government policy) ở quá khứ.', 'HARD', topic_id18),
            (46, 'COMPLETE_THE_SENTENCE', E'It / be / the / chief / engineer / who / designed / this / system', NULL,
             E'It was the chief engineer who designed this system.',
             E'Câu chẻ nhấn mạnh chủ ngữ (the chief engineer) ở quá khứ.', 'HARD', topic_id9),

            -- REWRITE_THE_SENTENCE (9 câu)
            (46, 'REWRITE_THE_SENTENCE', E'My father cooked the meal.', E'It was...',
             E'It was my father who cooked the meal.', E'Nhấn mạnh chủ ngữ (My father).', 'EASY', topic_id10),
            (46, 'REWRITE_THE_SENTENCE', E'The dog is making that noise.', E'It is...',
             E'It is the dog that is making that noise.', E'Nhấn mạnh chủ ngữ (The dog).', 'EASY', topic_id17),
            (46, 'REWRITE_THE_SENTENCE', E'Maria won the first prize.', E'It was...',
             E'It was Maria who won the first prize.', E'Nhấn mạnh chủ ngữ (Maria).', 'EASY', topic_id12),
            (46, 'REWRITE_THE_SENTENCE', E'The manager will interview the candidate.', E'It is...',
             E'It is the manager who will interview the candidate.', E'Nhấn mạnh chủ ngữ (The manager).', 'MEDIUM',
             topic_id9),
            (46, 'REWRITE_THE_SENTENCE', E'This laptop is causing the problem.', E'It is...',
             E'It is this laptop that is causing the problem.', E'Nhấn mạnh chủ ngữ (This laptop).', 'MEDIUM',
             topic_id11),
            (46, 'REWRITE_THE_SENTENCE', E'The athletes train here every day.', E'It is...',
             E'It is the athletes who train here every day.', E'Nhấn mạnh chủ ngữ (The athletes).', 'MEDIUM',
             topic_id12),
            (46, 'REWRITE_THE_SENTENCE', E'A system error caused the data loss.', E'It was...',
             E'It was a system error that caused the data loss.', E'Nhấn mạnh chủ ngữ (A system error).', 'HARD',
             topic_id11),
            (46, 'REWRITE_THE_SENTENCE', E'The marketing department organized the event.', E'It was...',
             E'It was the marketing department that organized the event.',
             E'Nhấn mạnh chủ ngữ (The marketing department).', 'HARD', topic_id9),
            (46, 'REWRITE_THE_SENTENCE', E'The president himself signed the new bill.', E'It was...',
             E'It was the president himself who signed the new bill.', E'Nhấn mạnh chủ ngữ (The president himself).',
             'HARD', topic_id18),

            -- ===== Grammar ID 47: Câu chẻ nhấn mạnh Tân ngữ (Object Focus) - 36 câu =====

            -- FILL_IN_THE_BLANK (9 câu)
            (47, 'FILL_IN_THE_BLANK', E'It was a cookie _____ he ate.', E'that/which', E'It was a cookie that he ate.',
             E'Dùng ''that'' để nhấn mạnh tân ngữ (a cookie).', 'EASY', topic_id3),
            (47, 'FILL_IN_THE_BLANK', E'It _____ this book that I am reading.', E'be',
             E'It is this book that I am reading.', E'Dùng ''is'' vì hành động (am reading) ở hiện tại.', 'EASY',
             topic_id15),
            (47, 'FILL_IN_THE_BLANK', E'It was a new bike _____ she wanted for her birthday.', E'that/which',
             E'It was a new bike that she wanted for her birthday.',
             E'Dùng ''that'' để nhấn mạnh tân ngữ (a new bike).', 'EASY', topic_id5),
            (47, 'FILL_IN_THE_BLANK', E'It _____ the final exam that the students are worried about.', E'be',
             E'It is the final exam that the students are worried about.',
             E'Dùng ''is'' vì hành động (are worried) ở hiện tại.', 'MEDIUM', topic_id6),
            (47, 'FILL_IN_THE_BLANK', E'It was his health _____ she was asking about.', E'that/which',
             E'It was his health that she was asking about.', E'Dùng ''that'' để nhấn mạnh tân ngữ (his health).',
             'MEDIUM', topic_id8),
            (47, 'FILL_IN_THE_BLANK', E'It _____ the environment that we need to protect.', E'be',
             E'It is the environment that we need to protect.', E'Dùng ''is'' (hiện tại).', 'MEDIUM', topic_id13),
            (47, 'FILL_IN_THE_BLANK', E'It was the company''s strategy _____ the CEO explained.', E'that/which',
             E'It was the company''s strategy that the CEO explained.',
             E'Dùng ''that'' để nhấn mạnh tân ngữ (the company''s strategy).', 'HARD', topic_id9),
            (47, 'FILL_IN_THE_BLANK', E'It _____ the new software update that they are testing.', E'be',
             E'It is the new software update that they are testing.', E'Dùng ''is'' (hiện tại).', 'HARD', topic_id11),
            (47, 'FILL_IN_THE_BLANK', E'It is the cultural significance _____ the article emphasizes.', E'that/which',
             E'It is the cultural significance that the article emphasizes.',
             E'Dùng ''that'' để nhấn mạnh tân ngữ (the cultural significance).', 'HARD', topic_id19),

            -- REARRANGE (9 câu)
            (47, 'REARRANGE', E'It / was / an / email / that / I / sent', NULL, E'It was an email that I sent.',
             E'Cấu trúc câu chẻ nhấn mạnh tân ngữ (an email).', 'EASY', topic_id11),
            (47, 'REARRANGE', E'It / is / this / song / that / I / like / the / most', NULL,
             E'It is this song that I like the most.', E'Cấu trúc câu chẻ nhấn mạnh tân ngữ (this song).', 'EASY',
             topic_id15),
            (47, 'REARRANGE', E'that / It / was / he / broke / the / window', NULL, E'It was the window that he broke.',
             E'Cấu trúc câu chẻ nhấn mạnh tân ngữ (the window).', 'EASY', topic_id10),
            (47, 'REARRANGE', E'It / is / his / parents / that / he / misses / the / most', NULL,
             E'It is his parents that he misses the most.', E'Cấu trúc câu chẻ nhấn mạnh tân ngữ (his parents).',
             'MEDIUM', topic_id10),
            (47, 'REARRANGE', E'It / was / a / new / car / that / my / brother / bought', NULL,
             E'It was a new car that my brother bought.', E'Cấu trúc câu chẻ nhấn mạnh tân ngữ (a new car).', 'MEDIUM',
             topic_id14),
            (47, 'REARRANGE', E'that / It / is / this / project / we / are / working / on', NULL,
             E'It is this project that we are working on.', E'Cấu trúc câu chẻ nhấn mạnh tân ngữ (this project).',
             'MEDIUM', topic_id9),
            (47, 'REARRANGE', E'It / was / the / budget / that / the / committee / discussed / for / hours', NULL,
             E'It was the budget that the committee discussed for hours.',
             E'Cấu trúc câu chẻ nhấn mạnh tân ngữ (the budget).', 'HARD', topic_id9),
            (47, 'REARRANGE', E'It / is / the / system''s / performance / that / the / engineers / are / improving',
             NULL, E'It is the system''s performance that the engineers are improving.',
             E'Cấu trúc câu chẻ nhấn mạnh tân ngữ (the system''s performance).', 'HARD', topic_id11),
            (47, 'REARRANGE', E'It / was / the / economic / impact / that / the / news / report / focused / on', NULL,
             E'It was the economic impact that the news report focused on.',
             E'Cấu trúc câu chẻ nhấn mạnh tân ngữ (the economic impact).', 'HARD', topic_id18),

            -- COMPLETE_THE_SENTENCE (9 câu)
            (47, 'COMPLETE_THE_SENTENCE', E'It / be / a / new / dress / that / she / bought / yesterday', NULL,
             E'It was a new dress that she bought yesterday.', E'Câu chẻ nhấn mạnh tân ngữ (a new dress) ở quá khứ.',
             'EASY', topic_id5),
            (47, 'COMPLETE_THE_SENTENCE', E'It / be / apples / that / I / like / to / eat', NULL,
             E'It is apples that I like to eat.', E'Câu chẻ nhấn mạnh tân ngữ (apples) ở hiện tại.', 'EASY', topic_id3),
            (47, 'COMPLETE_THE_SENTENCE', E'It / be / the / keys / that / he / lost', NULL,
             E'It was the keys that he lost.', E'Câu chẻ nhấn mạnh tân ngữ (the keys) ở quá khứ.', 'EASY', topic_id1),
            (47, 'COMPLETE_THE_SENTENCE', E'It / be / his / new / job / that / he / is / excited / about', NULL,
             E'It is his new job that he is excited about.', E'Câu chẻ nhấn mạnh tân ngữ (his new job) ở hiện tại.',
             'MEDIUM', topic_id9),
            (47, 'COMPLETE_THE_SENTENCE', E'It / be / the / travel / agency / that / I / called / this / morning', NULL,
             E'It was the travel agency that I called this morning.',
             E'Câu chẻ nhấn mạnh tân ngữ (the travel agency) ở quá khứ.', 'MEDIUM', topic_id4),
            (47, 'COMPLETE_THE_SENTENCE', E'It / be / this / topic / that / we / need / to / discuss', NULL,
             E'It is this topic that we need to discuss.', E'Câu chẻ nhấn mạnh tân ngữ (this topic) ở hiện tại.',
             'MEDIUM', topic_id6),
            (47, 'COMPLETE_THE_SENTENCE',
             E'It / be / the / new / software / that / the / company / implemented / last / month', NULL,
             E'It was the new software that the company implemented last month.',
             E'Câu chẻ nhấn mạnh tân ngữ (the new software) ở quá khứ.', 'HARD', topic_id11),
            (47, 'COMPLETE_THE_SENTENCE',
             E'It / be / the / long-term / environmental / effects / that / scientists / are / studying', NULL,
             E'It is the long-term environmental effects that scientists are studying.',
             E'Câu chẻ nhấn mạnh tân ngữ (the... effects) ở hiện tại.', 'HARD', topic_id13),
            (47, 'COMPLETE_THE_SENTENCE',
             E'It / be / the / cultural / festival / that / many / tourists / come / to / see', NULL,
             E'It is the cultural festival that many tourists come to see.',
             E'Câu chẻ nhấn mạnh tân ngữ (the cultural festival) ở hiện tại.', 'HARD', topic_id19),

            -- REWRITE_THE_SENTENCE (9 câu)
            (47, 'REWRITE_THE_SENTENCE', E'I bought a new phone.', E'It was...', E'It was a new phone that I bought.',
             E'Nhấn mạnh tân ngữ (a new phone).', 'EASY', topic_id11),
            (47, 'REWRITE_THE_SENTENCE', E'She loves romantic films.', E'It is...',
             E'It is romantic films that she loves.', E'Nhấn mạnh tân ngữ (romantic films).', 'EASY', topic_id15),
            (47, 'REWRITE_THE_SENTENCE', E'He is reading a history book.', E'It is...',
             E'It is a history book that he is reading.', E'Nhấn mạnh tân ngữ (a history book).', 'EASY', topic_id6),
            (47, 'REWRITE_THE_SENTENCE', E'They canceled the meeting.', E'It was...',
             E'It was the meeting that they canceled.', E'Nhấn mạnh tân ngữ (the meeting).', 'MEDIUM', topic_id9),
            (47, 'REWRITE_THE_SENTENCE', E'I want to visit Japan.', E'It is...', E'It is Japan that I want to visit.',
             E'Nhấn mạnh tân ngữ (Japan).', 'MEDIUM', topic_id4),
            (47, 'REWRITE_THE_SENTENCE', E'We need to discuss the budget.', E'It is...',
             E'It is the budget that we need to discuss.', E'Nhấn mạnh tân ngữ (the budget).', 'MEDIUM', topic_id9),
            (47, 'REWRITE_THE_SENTENCE', E'The company must optimize its supply chain.', E'It is...',
             E'It is its supply chain that the company must optimize.', E'Nhấn mạnh tân ngữ (its supply chain).',
             'HARD', topic_id9),
            (47, 'REWRITE_THE_SENTENCE', E'The report highlighted the security flaw.', E'It was...',
             E'It was the security flaw that the report highlighted.', E'Nhấn mạnh tân ngữ (the security flaw).',
             'HARD', topic_id11),
            (47, 'REWRITE_THE_SENTENCE', E'The athletes are practicing the new technique.', E'It is...',
             E'It is the new technique that the athletes are practicing.', E'Nhấn mạnh tân ngữ (the new technique).',
             'HARD', topic_id12),

            -- ===== Grammar ID 48: Câu chẻ nhấn mạnh Trạng ngữ (Adverbial Focus) - 36 câu =====

            -- FILL_IN_THE_BLANK (9 câu)
            (48, 'FILL_IN_THE_BLANK', E'It was in this city _____ I was born.', E'that/where',
             E'It was in this city that I was born.', E'Dùng ''that'' để nhấn mạnh trạng ngữ nơi chốn.', 'EASY',
             topic_id10),
            (48, 'FILL_IN_THE_BLANK', E'It _____ last night that I finished the book.', E'be',
             E'It was last night that I finished the book.', E'Dùng ''was'' vì hành động (finished) ở quá khứ.', 'EASY',
             topic_id15),
            (48, 'FILL_IN_THE_BLANK', E'It is in the morning _____ I feel most productive.', E'that/when',
             E'It is in the morning that I feel most productive.', E'Dùng ''that'' để nhấn mạnh trạng ngữ thời gian.',
             'EASY', topic_id1),
            (48, 'FILL_IN_THE_BLANK', E'It _____ in Paris that they first met.', E'be',
             E'It was in Paris that they first met.', E'Dùng ''was'' vì hành động (met) ở quá khứ.', 'MEDIUM',
             topic_id4),
            (48, 'FILL_IN_THE_BLANK', E'It was because he was sick _____ he missed the meeting.', E'that/why',
             E'It was because he was sick that he missed the meeting.', E'Dùng ''that'' để nhấn mạnh trạng ngữ lý do.',
             'MEDIUM', topic_id8),
            (48, 'FILL_IN_THE_BLANK', E'It is on the company website _____ you can find the info.', E'that/where',
             E'It is on the company website that you can find the info.',
             E'Dùng ''that'' để nhấn mạnh trạng ngữ nơi chốn.', 'MEDIUM', topic_id11),
            (48, 'FILL_IN_THE_BLANK', E'It _____ only recently that the technology became available.', E'be',
             E'It was only recently that the technology became available.', E'Dùng ''was'' (quá khứ).', 'HARD',
             topic_id11),
            (48, 'FILL_IN_THE_BLANK', E'It was with great effort _____ the team finished the project.', E'that/which',
             E'It was with great effort that the team finished the project.',
             E'Dùng ''that'' để nhấn mạnh trạng ngữ cách thức.', 'HARD', topic_id9),
            (48, 'FILL_IN_THE_BLANK', E'It is for this cultural tradition _____ the town is famous.', E'that/why',
             E'It is for this cultural tradition that the town is famous.',
             E'Dùng ''that'' để nhấn mạnh trạng ngữ lý do/mục đích.', 'HARD', topic_id19),

            -- REARRANGE (9 câu)
            (48, 'REARRANGE', E'It / was / yesterday / that / he / arrived', NULL, E'It was yesterday that he arrived.',
             E'Cấu trúc câu chẻ nhấn mạnh trạng ngữ (yesterday).', 'EASY', topic_id1),
            (48, 'REARRANGE', E'It / is / in / this / cafe / that / I / drink / coffee', NULL,
             E'It is in this cafe that I drink coffee.', E'Cấu trúc câu chẻ nhấn mạnh trạng ngữ (in this cafe).',
             'EASY', topic_id3),
            (48, 'REARRANGE', E'that / It / at / noon / was / they / left', NULL, E'It was at noon that they left.',
             E'Cấu trúc câu chẻ nhấn mạnh trạng ngữ (at noon).', 'EASY', topic_id1),
            (48, 'REARRANGE', E'It / was / last / week / that / I / bought / this / laptop', NULL,
             E'It was last week that I bought this laptop.', E'Cấu trúc câu chẻ nhấn mạnh trạng ngữ (last week).',
             'MEDIUM', topic_id11),
            (48, 'REARRANGE', E'It / is / at / the / weekend / that / she / visits / her / family', NULL,
             E'It is at the weekend that she visits her family.',
             E'Cấu trúc câu chẻ nhấn mạnh trạng ngữ (at the weekend).', 'MEDIUM', topic_id10),
            (48, 'REARRANGE', E'that / It / he / was / lazy / was / because / he / failed', NULL,
             E'It was because he was lazy that he failed.', E'Cấu trúc câu chẻ nhấn mạnh trạng ngữ (because...).',
             'MEDIUM', topic_id6),
            (48, 'REARRANGE', E'It / was / during / the / storm / that / the / power / went / out', NULL,
             E'It was during the storm that the power went out.',
             E'Cấu trúc câu chẻ nhấn mạnh trạng ngữ (during the storm).', 'HARD', topic_id2),
            (48, 'REARRANGE', E'It / is / only / by / practicing / that / you / can / improve / your / skills', NULL,
             E'It is only by practicing that you can improve your skills.',
             E'Cấu trúc câu chẻ nhấn mạnh trạng ngữ (only by practicing).', 'HARD', topic_id6),
            (48, 'REARRANGE', E'It / was / after / the / news / report / that / the / company / responded', NULL,
             E'It was after the news report that the company responded.',
             E'Cấu trúc câu chẻ nhấn mạnh trạng ngữ (after the news report).', 'HARD', topic_id18),

            -- COMPLETE_THE_SENTENCE (9 câu)
            (48, 'COMPLETE_THE_SENTENCE', E'It / be / last / year / that / I / visited / London', NULL,
             E'It was last year that I visited London.', E'Câu chẻ nhấn mạnh trạng ngữ (last year).', 'EASY',
             topic_id4),
            (48, 'COMPLETE_THE_SENTENCE', E'It / be / in / this / kitchen / that / my / mother / cooks', NULL,
             E'It is in this kitchen that my mother cooks.', E'Câu chẻ nhấn mạnh trạng ngữ (in this kitchen).', 'EASY',
             topic_id10),
            (48, 'COMPLETE_THE_SENTENCE', E'It / be / on / Monday / that / we / have / the / test', NULL,
             E'It is on Monday that we have the test.', E'Câu chẻ nhấn mạnh trạng ngữ (on Monday).', 'EASY', topic_id6),
            (48, 'COMPLETE_THE_SENTENCE', E'It / be / in / 2005 / that / this / company / was / founded', NULL,
             E'It was in 2005 that this company was founded.', E'Câu chẻ nhấn mạnh trạng ngữ (in 2005).', 'MEDIUM',
             topic_id9),
            (48, 'COMPLETE_THE_SENTENCE', E'It / be / because / it / was / raining / that / we / stayed / home', NULL,
             E'It was because it was raining that we stayed home.', E'Câu chẻ nhấn mạnh trạng ngữ (because...).',
             'MEDIUM', topic_id2),
            (48, 'COMPLETE_THE_SENTENCE', E'It / be / at / the / local / gym / that / he / exercises', NULL,
             E'It is at the local gym that he exercises.', E'Câu chẻ nhấn mạnh trạng ngữ (at the local gym).', 'MEDIUM',
             topic_id12),
            (48, 'COMPLETE_THE_SENTENCE', E'It / be / only / when / he / finished / that / he / noticed / the / error',
             NULL, E'It was only when he finished that he noticed the error.',
             E'Câu chẻ nhấn mạnh trạng ngữ (only when...).', 'HARD', topic_id9),
            (48, 'COMPLETE_THE_SENTENCE',
             E'It / be / in / this / academic / journal / that / the / study / was / published', NULL,
             E'It was in this academic journal that the study was published.',
             E'Câu chẻ nhấn mạnh trạng ngữ (in this...).', 'HARD', topic_id18),
            (48, 'COMPLETE_THE_SENTENCE', E'It / be / by / using / this / software / that / we / can / save / time',
             NULL, E'It is by using this software that we can save time.',
             E'Câu chẻ nhấn mạnh trạng ngữ (by using...).', 'HARD', topic_id11),

            -- REWRITE_THE_SENTENCE (9 câu)
            (48, 'REWRITE_THE_SENTENCE', E'I saw him  at the park .', E'It was...',
             E'It was at the park that I saw him.', E'Nhấn mạnh trạng ngữ nơi chốn (at the park).', 'EASY', topic_id15),
            (48, 'REWRITE_THE_SENTENCE', E'He will arrive  tomorrow .', E'It is...',
             E'It is tomorrow that he will arrive.', E'Nhấn mạnh trạng ngữ thời gian (tomorrow).', 'EASY', topic_id20),
            (48, 'REWRITE_THE_SENTENCE', E'She left  at 10 PM .', E'It was...', E'It was at 10 PM that she left.',
             E'Nhấn mạnh trạng ngữ thời gian (at 10 PM).', 'EASY', topic_id1),
            (48, 'REWRITE_THE_SENTENCE', E'We need the report  on Friday .', E'It is...',
             E'It is on Friday that we need the report.', E'Nhấn mạnh trạng ngữ thời gian (on Friday).', 'MEDIUM',
             topic_id9),
            (48, 'REWRITE_THE_SENTENCE', E'They got married  in Japan .', E'It was...',
             E'It was in Japan that they got married.', E'Nhấn mạnh trạng ngữ nơi chốn (in Japan).', 'MEDIUM',
             topic_id19),
            (48, 'REWRITE_THE_SENTENCE', E'He failed  because he didn''t study .', E'It was...',
             E'It was because he didn''t study that he failed.', E'Nhấn mạnh trạng ngữ lý do (because...).', 'MEDIUM',
             topic_id6),
            (48, 'REWRITE_THE_SENTENCE', E'The company launched the product  in the fourth quarter .', E'It was...',
             E'It was in the fourth quarter that the company launched the product.',
             E'Nhấn mạnh trạng ngữ thời gian (in the fourth quarter).', 'HARD', topic_id9),
            (48, 'REWRITE_THE_SENTENCE', E'He solved the problem  with a new method .', E'It was...',
             E'It was with a new method that he solved the problem.', E'Nhấn mạnh trạng ngữ cách thức (with...).',
             'HARD', topic_id11),
            (48, 'REWRITE_THE_SENTENCE', E'She changed her job  to find new challenges .', E'It was...',
             E'It was to find new challenges that she changed her job.', E'Nhấn mạnh trạng ngữ mục đích (to...).',
             'HARD', topic_id20),

            -- ===== Grammar ID 49: Câu chẻ với What (What-cleft) - 36 câu =====

            -- FILL_IN_THE_BLANK (9 câu)
            (49, 'FILL_IN_THE_BLANK', E'_____ I need is some sleep.', E'What/That', E'What I need is some sleep.',
             E'Dùng ''What'' để nhấn mạnh tân ngữ (some sleep).', 'EASY', topic_id8),
            (49, 'FILL_IN_THE_BLANK', E'What he wants _____ a new toy.', E'be', E'What he wants is a new toy.',
             E'Dùng ''is'' (hiện tại).', 'EASY', topic_id5),
            (49, 'FILL_IN_THE_BLANK', E'_____ she said made me happy.', E'What/That', E'What she said made me happy.',
             E'Dùng ''What'' làm chủ ngữ của câu.', 'EASY', topic_id10),
            (49, 'FILL_IN_THE_BLANK', E'What he did _____ wrong.', E'be', E'What he did was wrong.',
             E'Dùng ''was'' (quá khứ).', 'MEDIUM', topic_id1),
            (49, 'FILL_IN_THE_BLANK', E'_____ I enjoy most is traveling.', E'What/That',
             E'What I enjoy most is traveling.', E'Dùng ''What'' để nhấn mạnh hành động (traveling).', 'MEDIUM',
             topic_id4),
            (49, 'FILL_IN_THE_BLANK', E'What the company needs _____ new ideas.', E'be',
             E'What the company needs is new ideas.', E'Dùng ''is'' (hiện tại).', 'MEDIUM', topic_id9),
            (49, 'FILL_IN_THE_BLANK', E'_____ the report concluded was that the project failed.', E'What/That',
             E'What the report concluded was that the project failed.',
             E'Dùng ''What'' để nhấn mạnh mệnh đề (that...).', 'HARD', topic_id18),
            (49, 'FILL_IN_THE_BLANK', E'What the new technology does _____ improve efficiency.', E'be',
             E'What the new technology does is improve efficiency.',
             E'Dùng ''is'' + V(nguyên thể) để nhấn mạnh hành động.', 'HARD', topic_id11),
            (49, 'FILL_IN_THE_BLANK', E'_____ we must focus on now is customer satisfaction.', E'What/That',
             E'What we must focus on now is customer satisfaction.',
             E'Dùng ''What'' để nhấn mạnh tân ngữ (customer satisfaction).', 'HARD', topic_id9),

            -- REARRANGE (9 câu)
            (49, 'REARRANGE', E'What / I / want / is / a / pizza', NULL, E'What I want is a pizza.',
             E'Cấu trúc What-cleft nhấn mạnh (a pizza).', 'EASY', topic_id3),
            (49, 'REARRANGE', E'What / he / loves / is / playing / soccer', NULL, E'What he loves is playing soccer.',
             E'Cấu trúc What-cleft nhấn mạnh (playing soccer).', 'EASY', topic_id12),
            (49, 'REARRANGE', E'is / What / I / need / some / help', NULL, E'What I need is some help.',
             E'Cấu trúc What-cleft nhấn mạnh (some help).', 'EASY', topic_id1),
            (49, 'REARRANGE', E'What / she / bought / yesterday / was / a / new / dress', NULL,
             E'What she bought yesterday was a new dress.', E'Cấu trúc What-cleft nhấn mạnh (a new dress).', 'MEDIUM',
             topic_id5),
            (49, 'REARRANGE', E'is / What / I / don''t / understand / this / question', NULL,
             E'What I don''t understand is this question.', E'Cấu trúc What-cleft nhấn mạnh (this question).', 'MEDIUM',
             topic_id6),
            (49, 'REARRANGE', E'What / they / are / discussing / is / the / new / plan', NULL,
             E'What they are discussing is the new plan.', E'Cấu trúc What-cleft nhấn mạnh (the new plan).', 'MEDIUM',
             topic_id20),
            (49, 'REARRANGE', E'What / this / app / does / is / track / your / health', NULL,
             E'What this app does is track your health.', E'Cấu trúc What-cleft nhấn mạnh hành động (track).', 'HARD',
             topic_id8),
            (49, 'REARRANGE', E'What / the / research / found / was / unexpected', NULL,
             E'What the research found was unexpected.', E'Cấu trúc What-cleft.', 'HARD', topic_id18),
            (49, 'REARRANGE', E'What / the / company / requires / is / strong / leadership', NULL,
             E'What the company requires is strong leadership.', E'Cấu trúc What-cleft nhấn mạnh (strong leadership).',
             'HARD', topic_id9),

            -- COMPLETE_THE_SENTENCE (9 câu)
            (49, 'COMPLETE_THE_SENTENCE', E'What / he / said / be / true', NULL, E'What he said was true.',
             E'Cấu trúc What-cleft.', 'EASY', topic_id18),
            (49, 'COMPLETE_THE_SENTENCE', E'What / I / need / be / your / help', NULL, E'What I need is your help.',
             E'Cấu trúc What-cleft nhấn mạnh (your help).', 'EASY', topic_id1),
            (49, 'COMPLETE_THE_SENTENCE', E'What / she / ate / be / an / apple', NULL, E'What she ate was an apple.',
             E'Cấu trúc What-cleft nhấn mạnh (an apple).', 'EASY', topic_id3),
            (49, 'COMPLETE_THE_SENTENCE', E'What / I / want / to / know / be / your / name', NULL,
             E'What I want to know is your name.', E'Cấu trúc What-cleft nhấn mạnh (your name).', 'MEDIUM', topic_id1),
            (49, 'COMPLETE_THE_SENTENCE', E'What / we / need / to / do / be / study / harder', NULL,
             E'What we need to do is study harder.', E'Cấu trúc What-cleft nhấn mạnh hành động (study).', 'MEDIUM',
             topic_id6),
            (49, 'COMPLETE_THE_SENTENCE', E'What / he / enjoys / most / be / hiking / in / the / mountains', NULL,
             E'What he enjoys most is hiking in the mountains.', E'Cấu trúc What-cleft nhấn mạnh (hiking...).',
             'MEDIUM', topic_id7),
            (49, 'COMPLETE_THE_SENTENCE', E'What / the / report / suggests / be / a / new / approach', NULL,
             E'What the report suggests is a new approach.', E'Cấu trúc What-cleft nhấn mạnh (a new approach).', 'HARD',
             topic_id18),
            (49, 'COMPLETE_THE_SENTENCE', E'What / makes / him / a / good / leader / be / his / honesty', NULL,
             E'What makes him a good leader is his honesty.', E'Cấu trúc What-cleft nhấn mạnh (his honesty).', 'HARD',
             topic_id9),
            (49, 'COMPLETE_THE_SENTENCE', E'What / the / new / system / does / be / automate / the / process', NULL,
             E'What the new system does is automate the process.',
             E'Cấu trúc What-cleft nhấn mạnh hành động (automate).', 'HARD', topic_id11),

            -- REWRITE_THE_SENTENCE (9 câu)
            (49, 'REWRITE_THE_SENTENCE', E'I need some water.', E'What...', E'What I need is some water.',
             E'Nhấn mạnh (some water) dùng What-cleft.', 'EASY', topic_id3),
            (49, 'REWRITE_THE_SENTENCE', E'He loves playing football.', E'What...',
             E'What he loves is playing football.', E'Nhấn mạnh (playing football) dùng What-cleft.', 'EASY',
             topic_id12),
            (49, 'REWRITE_THE_SENTENCE', E'She wants a new phone.', E'What...', E'What she wants is a new phone.',
             E'Nhấn mạnh (a new phone) dùng What-cleft.', 'EASY', topic_id11),
            (49, 'REWRITE_THE_SENTENCE', E'I am worried about my exam.', E'What...',
             E'What I am worried about is my exam.', E'Nhấn mạnh (my exam) dùng What-cleft.', 'MEDIUM', topic_id6),
            (49, 'REWRITE_THE_SENTENCE', E'He bought a ticket to Paris.', E'What...',
             E'What he bought was a ticket to Paris.', E'Nhấn mạnh (a ticket to Paris) dùng What-cleft.', 'MEDIUM',
             topic_id4),
            (49, 'REWRITE_THE_SENTENCE', E'We need to finish this project.', E'What...',
             E'What we need to do is finish this project.', E'Nhấn mạnh hành động (finish) dùng What-cleft.', 'MEDIUM',
             topic_id9),
            (49, 'REWRITE_THE_SENTENCE', E'The project requires more funding.', E'What...',
             E'What the project requires is more funding.', E'Nhấn mạnh (more funding) dùng What-cleft.', 'HARD',
             topic_id9),
            (49, 'REWRITE_THE_SENTENCE', E'This new software improves our productivity.', E'What...',
             E'What this new software does is improve our productivity.',
             E'Nhấn mạnh hành động (improve) dùng What-cleft.', 'HARD', topic_id11),
            (49, 'REWRITE_THE_SENTENCE', E'He proposed a new strategy.', E'What...',
             E'What he proposed was a new strategy.', E'Nhấn mạnh (a new strategy) dùng What-cleft.', 'HARD',
             topic_id9),

            -- ===== Grammar ID 50: Câu Điều Kiện Loại 0 (Zero Conditional) - 36 câu =====

            -- FILL_IN_THE_BLANK (9 câu)
            (50, 'FILL_IN_THE_BLANK', E'If you heat ice, it _____ .', E'melt', E'If you heat ice, it melts.',
             E'Câu ĐK loại 0 (Sự thật hiển nhiên): If + HTĐ, HTĐ.', 'EASY', topic_id2),
            (50, 'FILL_IN_THE_BLANK', E'When I am tired, I _____ coffee.', E'drink',
             E'When I am tired, I drink coffee.', E'Câu ĐK loại 0 (Thói quen): When + HTĐ, HTĐ.', 'EASY', topic_id3),
            (50, 'FILL_IN_THE_BLANK', E'If you _____ plants, they die.', E'not water',
             E'If you don''t water plants, they die.', E'Câu ĐK loại 0 (Sự thật): If + HTĐ (phủ định), HTĐ.', 'EASY',
             topic_id13),
            (50, 'FILL_IN_THE_BLANK', E'If you mix red and yellow, you _____ orange.', E'get',
             E'If you mix red and yellow, you get orange.', E'Câu ĐK loại 0 (Sự thật hiển nhiên).', 'MEDIUM',
             topic_id19),
            (50, 'FILL_IN_THE_BLANK', E'When the sun _____, it gets dark.', E'go down',
             E'When the sun goes down, it gets dark.', E'Câu ĐK loại 0 (Sự thật hiển nhiên).', 'MEDIUM', topic_id2),
            (50, 'FILL_IN_THE_BLANK', E'If I _____ breakfast, I feel hungry all morning.', E'skip',
             E'If I skip breakfast, I feel hungry all morning.', E'Câu ĐK loại 0 (Thói quen).', 'MEDIUM', topic_id8),
            (50, 'FILL_IN_THE_BLANK', E'If the computer _____ have enough memory, it runs slowly.', E'not have',
             E'If the computer doesn''t have enough memory, it runs slowly.', E'Câu ĐK loại 0 (Sự thật).', 'HARD',
             topic_id11),
            (50, 'FILL_IN_THE_BLANK', E'When demand _____, prices usually fall.', E'decrease',
             E'When demand decreases, prices usually fall.', E'Câu ĐK loại 0 (Quy luật kinh tế).', 'HARD', topic_id5),
            (50, 'FILL_IN_THE_BLANK', E'If metal gets wet, it _____ .', E'rust', E'If metal gets wet, it rusts.',
             E'Câu ĐK loại 0 (Sự thật khoa học).', 'HARD', topic_id13),

            -- REARRANGE (9 câu)
            (50, 'REARRANGE', E'If / you / touch / fire, / you / get / burned', NULL,
             E'If you touch fire, you get burned.', E'Câu ĐK loại 0 (Sự thật hiển nhiên).', 'EASY', topic_id8),
            (50, 'REARRANGE', E'When / it / rains, / I / stay / home', NULL, E'When it rains, I stay home.',
             E'Câu ĐK loại 0 (Thói quen).', 'EASY', topic_id2),
            (50, 'REARRANGE', E'Plants / die / if / they / get / don''t / water', NULL,
             E'Plants die if they don''t get water.', E'Câu ĐK loại 0 (Sự thật).', 'EASY', topic_id13),
            (50, 'REARRANGE', E'If / I / am / late / for / work, / my / boss / gets / angry', NULL,
             E'If I am late for work, my boss gets angry.', E'Câu ĐK loại 0 (Thói quen/Sự thật).', 'MEDIUM', topic_id9),
            (50, 'REARRANGE', E'The / ground / gets / wet / when / it / rains', NULL,
             E'The ground gets wet when it rains.', E'Câu ĐK loại 0 (Sự thật).', 'MEDIUM', topic_id2),
            (50, 'REARRANGE', E'If / you / don''t / sleep / enough, / you / feel / tired', NULL,
             E'If you don''t sleep enough, you feel tired.', E'Câu ĐK loại 0 (Sự thật).', 'MEDIUM', topic_id8),
            (50, 'REARRANGE', E'If / you / press / this / button, / the / machine / stops', NULL,
             E'If you press this button, the machine stops.', E'Câu ĐK loại 0 (Sự thật).', 'HARD', topic_id11),
            (50, 'REARRANGE', E'When / the / body / temperature / rises, / you / sweat', NULL,
             E'When the body temperature rises, you sweat.', E'Câu ĐK loại 0 (Sự thật khoa học).', 'HARD', topic_id8),
            (50, 'REARRANGE', E'The / system / fails / if / the / power / is / cut', NULL,
             E'The system fails if the power is cut.', E'Câu ĐK loại 0 (Sự thật).', 'HARD', topic_id11),

            -- COMPLETE_THE_SENTENCE (9 câu)
            (50, 'COMPLETE_THE_SENTENCE', E'If / it / be / sunny, / I / go / for / a / walk', NULL,
             E'If it is sunny, I go for a walk.', E'Câu ĐK loại 0 (Thói quen).', 'EASY', topic_id2),
            (50, 'COMPLETE_THE_SENTENCE', E'If / you / freeze / water, / it / turn / into / ice', NULL,
             E'If you freeze water, it turns into ice.', E'Câu ĐK loại 0 (Sự thật).', 'EASY', topic_id2),
            (50, 'COMPLETE_THE_SENTENCE', E'When / my / cat / be / hungry, / it / meow / loudly', NULL,
             E'When my cat is hungry, it meows loudly.', E'Câu ĐK loại 0 (Thói quen).', 'EASY', topic_id17),
            (50, 'COMPLETE_THE_SENTENCE', E'If / I / drink / coffee / late, / I / not / sleep / well', NULL,
             E'If I drink coffee late, I don''t sleep well.', E'Câu ĐK loại 0 (Thói quen).', 'MEDIUM', topic_id3),
            (50, 'COMPLETE_THE_SENTENCE', E'If / people / not / eat, / they / die', NULL,
             E'If people don''t eat, they die.', E'Câu ĐK loại 0 (Sự thật).', 'MEDIUM', topic_id8),
            (50, 'COMPLETE_THE_SENTENCE', E'When / I / exercise, / I / always / feel / better', NULL,
             E'When I exercise, I always feel better.', E'Câu ĐK loại 0 (Thói quen).', 'MEDIUM', topic_id12),
            (50, 'COMPLETE_THE_SENTENCE', E'If / a / website / not / secure, / I / not / use / it', NULL,
             E'If a website isn''t secure, I don''t use it.', E'Câu ĐK loại 0 (Thói quen).', 'HARD', topic_id11),
            (50, 'COMPLETE_THE_SENTENCE', E'When / you / work / in / this / job, / you / need / to / be / flexible',
             NULL, E'When you work in this job, you need to be flexible.', E'Câu ĐK loại 0 (Sự thật/Quy luật).', 'HARD',
             topic_id9),
            (50, 'COMPLETE_THE_SENTENCE', E'If / the / environment / be / polluted, / animals / suffer', NULL,
             E'If the environment is polluted, animals suffer.', E'Câu ĐK loại 0 (Sự thật).', 'HARD', topic_id13),

            -- REWRITE_THE_SENTENCE (9 câu)
            (50, 'REWRITE_THE_SENTENCE', E'When it rains, the grass gets wet.', E'If...',
             E'If it rains, the grass gets wet.', E'Thay ''When'' bằng ''If'' trong ĐK loại 0.', 'EASY', topic_id2),
            (50, 'REWRITE_THE_SENTENCE', E'Touching a fire causes a burn.', E'If...',
             E'If you touch a fire, you get a burn.', E'Chuyển từ V-ing sang ĐK loại 0.', 'EASY', topic_id8),
            (50, 'REWRITE_THE_SENTENCE', E'I feel tired when I work too much.', E'If...',
             E'If I work too much, I feel tired.', E'Chuyển vế và dùng ''If''.', 'EASY', topic_id9),
            (50, 'REWRITE_THE_SENTENCE', E'A lack of water causes plants to die.', E'If...',
             E'If plants don''t get enough water, they die.', E'Chuyển từ N sang ĐK loại 0.', 'MEDIUM', topic_id13),
            (50, 'REWRITE_THE_SENTENCE', E'If you don''t study, you get bad grades.', E'When...',
             E'When you don''t study, you get bad grades.', E'Thay ''If'' bằng ''When''.', 'MEDIUM', topic_id6),
            (50, 'REWRITE_THE_SENTENCE', E'The machine stops if you press the red button.', E'When...',
             E'When you press the red button, the machine stops.', E'Thay ''If'' bằng ''When''.', 'MEDIUM', topic_id11),
            (50, 'REWRITE_THE_SENTENCE', E'A lack of exercise is bad for your health.', E'If...',
             E'If you don''t exercise, it is bad for your health.', E'Chuyển từ N sang ĐK loại 0.', 'HARD', topic_id8),
            (50, 'REWRITE_THE_SENTENCE', E'An increase in demand leads to an increase in price.', E'If...',
             E'If demand increases, price increases.', E'Chuyển từ N sang ĐK loại 0.', 'HARD', topic_id5),
            (50, 'REWRITE_THE_SENTENCE', E'The server crashes when too many users are online.', E'If...',
             E'If too many users are online, the server crashes.', E'Thay ''When'' bằng ''If''.', 'HARD', topic_id11);

-- Bắt đầu chèn dữ liệu bài tập
        INSERT INTO grammar_exercises (grammar_id, question_type, question, extension, answer, explanation, level,
                                       topic_id)
        VALUES

            -- ===== Grammar ID 46: Câu chẻ nhấn mạnh Chủ ngữ (Subject Focus) - 36 câu (MỚI) =====

            -- FILL_IN_THE_BLANK (9 câu)
            (46, 'FILL_IN_THE_BLANK', E'It _____ this app that drains my battery.', E'be',
             E'It is this app that drains my battery.', E'Dùng ''is'' vì hành động (drains) ở hiện tại.', 'EASY',
             topic_id11),
            (46, 'FILL_IN_THE_BLANK', E'It was my colleague _____ helped me move.', E'who/that',
             E'It was my colleague who helped me move.', E'Dùng ''who'' hoặc ''that'' để nhấn mạnh chủ ngữ là người.',
             'EASY', topic_id9),
            (46, 'FILL_IN_THE_BLANK', E'It _____ the children who are making all that noise.', E'be',
             E'It is the children who are making all that noise.', E'Dùng ''is'' vì hành động (are making) ở hiện tại.',
             'EASY', topic_id10),
            (46, 'FILL_IN_THE_BLANK', E'It _____ the new update that caused this bug.', E'be',
             E'It was the new update that caused this bug.', E'Dùng ''was'' vì hành động (caused) ở quá khứ.', 'MEDIUM',
             topic_id11),
            (46, 'FILL_IN_THE_BLANK', E'It is the captain _____ leads the team onto the field.', E'who/that',
             E'It is the captain who leads the team onto the field.', E'Dùng ''who'' hoặc ''that'' (người).', 'MEDIUM',
             topic_id12),
            (46, 'FILL_IN_THE_BLANK', E'It _____ the heavy rain that flooded the streets.', E'be',
             E'It was the heavy rain that flooded the streets.', E'Dùng ''was'' vì hành động (flooded) ở quá khứ.',
             'MEDIUM', topic_id2),
            (46, 'FILL_IN_THE_BLANK', E'It _____ the lead architect _____ designed this skyscraper.', E'be/who',
             E'It was the lead architect who designed this skyscraper.', E'Dùng ''was'' (quá khứ) và ''who'' (người).',
             'HARD', topic_id9),
            (46, 'FILL_IN_THE_BLANK', E'It is the media''s influence _____ shapes public opinion.', E'that/which',
             E'It is the media''s influence that shapes public opinion.', E'Dùng ''that'' để nhấn mạnh chủ ngữ (vật).',
             'HARD', topic_id18),
            (46, 'FILL_IN_THE_BLANK', E'It _____ a critical security flaw that was discovered.', E'be',
             E'It was a critical security flaw that was discovered.', E'Dùng ''was'' (quá khứ).', 'HARD', topic_id11),

            -- REARRANGE (9 câu)
            (46, 'REARRANGE', E'It / was / the / cat / that / drank / the / milk', NULL,
             E'It was the cat that drank the milk.', E'Cấu trúc câu chẻ nhấn mạnh chủ ngữ (the cat).', 'EASY',
             topic_id17),
            (46, 'REARRANGE', E'It / is / the / chef / who / prepares / this / dish', NULL,
             E'It is the chef who prepares this dish.', E'Cấu trúc câu chẻ nhấn mạnh chủ ngữ (the chef).', 'EASY',
             topic_id3),
            (46, 'REARRANGE', E'who / It / was / Sarah / called / me / last / night', NULL,
             E'It was Sarah who called me last night.', E'Cấu trúc câu chẻ nhấn mạnh chủ ngữ (Sarah).', 'EASY',
             topic_id1),
            (46, 'REARRANGE', E'It / was / our / team / that / won / the / championship', NULL,
             E'It was our team that won the championship.', E'Cấu trúc câu chẻ nhấn mạnh chủ ngữ (our team).', 'MEDIUM',
             topic_id12),
            (46, 'REARRANGE', E'It / is / this / specific / rule / that / applies / in / this / case', NULL,
             E'It is this specific rule that applies in this case.',
             E'Cấu trúc câu chẻ nhấn mạnh chủ ngữ (this specific rule).', 'MEDIUM', topic_id9),
            (46, 'REARRANGE', E'It / was / the / power / outage / that / caused / the / delay', NULL,
             E'It was the power outage that caused the delay.',
             E'Cấu trúc câu chẻ nhấn mạnh chủ ngữ (the power outage).', 'MEDIUM', topic_id11),
            (46, 'REARRANGE', E'It / was / the / sudden / drop / in / temperature / that / surprised / us', NULL,
             E'It was the sudden drop in temperature that surprised us.',
             E'Cấu trúc câu chẻ nhấn mạnh chủ ngữ (the sudden drop...).', 'HARD', topic_id2),
            (46, 'REARRANGE', E'It / is / the / CEO / herself / who / must / approve / this / payment', NULL,
             E'It is the CEO herself who must approve this payment.',
             E'Cấu trúc câu chẻ nhấn mạnh chủ ngữ (the CEO herself).', 'HARD', topic_id9),
            (46, 'REARRANGE', E'It / was / his / own / ambition / that / drove / him / to / succeed', NULL,
             E'It was his own ambition that drove him to succeed.',
             E'Cấu trúc câu chẻ nhấn mạnh chủ ngữ (his own ambition).', 'HARD', topic_id9),

            -- COMPLETE_THE_SENTENCE (9 câu)
            (46, 'COMPLETE_THE_SENTENCE', E'It / be / my / teacher / who / gave / me / this / advice', NULL,
             E'It was my teacher who gave me this advice.', E'Câu chẻ nhấn mạnh chủ ngữ (my teacher) ở quá khứ.',
             'EASY', topic_id6),
            (46, 'COMPLETE_THE_SENTENCE', E'It / be / this / button / that / turns / on / the / TV', NULL,
             E'It is this button that turns on the TV.', E'Câu chẻ nhấn mạnh chủ ngữ (this button) ở hiện tại.', 'EASY',
             topic_id11),
            (46, 'COMPLETE_THE_SENTENCE', E'It / be / the / baby / who / is / crying', NULL,
             E'It is the baby who is crying.', E'Câu chẻ nhấn mạnh chủ ngữ (the baby) ở hiện tại.', 'EASY', topic_id10),
            (46, 'COMPLETE_THE_SENTENCE', E'It / be / the / new / employee / who / asked / that / question', NULL,
             E'It was the new employee who asked that question.',
             E'Câu chẻ nhấn mạnh chủ ngữ (the new employee) ở quá khứ.', 'MEDIUM', topic_id9),
            (46, 'COMPLETE_THE_SENTENCE', E'It / be / this / software / that / manages / the / database', NULL,
             E'It is this software that manages the database.',
             E'Câu chẻ nhấn mạnh chủ ngữ (this software) ở hiện tại.', 'MEDIUM', topic_id11),
            (46, 'COMPLETE_THE_SENTENCE', E'It / be / the / children / who / ate / all / the / snacks', NULL,
             E'It was the children who ate all the snacks.', E'Câu chẻ nhấn mạnh chủ ngữ (the children) ở quá khứ.',
             'MEDIUM', topic_id3),
            (46, 'COMPLETE_THE_SENTENCE',
             E'It / be / the / chief / financial / officer / who / presented / the / quarterly / report', NULL,
             E'It was the chief financial officer who presented the quarterly report.',
             E'Câu chẻ nhấn mạnh chủ ngữ (the chief financial officer) ở quá khứ.', 'HARD', topic_id9),
            (46, 'COMPLETE_THE_SENTENCE',
             E'It / be / this / complex / algorithm / that / powers / the / search / engine', NULL,
             E'It is this complex algorithm that powers the search engine.',
             E'Câu chẻ nhấn mạnh chủ ngữ (this complex algorithm) ở hiện tại.', 'HARD', topic_id11),
            (46, 'COMPLETE_THE_SENTENCE',
             E'It / be / the / environmental / changes / that / are / threatening / this / species', NULL,
             E'It is the environmental changes that are threatening this species.',
             E'Câu chẻ nhấn mạnh chủ ngữ (the environmental changes).', 'HARD', topic_id13),

            -- REWRITE_THE_SENTENCE (9 câu)
            (46, 'REWRITE_THE_SENTENCE', E'My brother broke the glass.', E'It was...',
             E'It was my brother who broke the glass.', E'Nhấn mạnh chủ ngữ (My brother).', 'EASY', topic_id10),
            (46, 'REWRITE_THE_SENTENCE', E'This key opens the door.', E'It is...',
             E'It is this key that opens the door.', E'Nhấn mạnh chủ ngữ (This key).', 'EASY', topic_id1),
            (46, 'REWRITE_THE_SENTENCE', E'The chef is cooking the meal.', E'It is...',
             E'It is the chef who is cooking the meal.', E'Nhấn mạnh chủ ngữ (The chef).', 'EASY', topic_id3),
            (46, 'REWRITE_THE_SENTENCE', E'This new policy affects all employees.', E'It is...',
             E'It is this new policy that affects all employees.', E'Nhấn mạnh chủ ngữ (This new policy).', 'MEDIUM',
             topic_id9),
            (46, 'REWRITE_THE_SENTENCE', E'My sister-in-law is visiting from Canada.', E'It is...',
             E'It is my sister-in-law who is visiting from Canada.', E'Nhấn mạnh chủ ngữ (My sister-in-law).', 'MEDIUM',
             topic_id10),
            (46, 'REWRITE_THE_SENTENCE', E'The storm knocked out the power.', E'It was...',
             E'It was the storm that knocked out the power.', E'Nhấn mạnh chủ ngữ (The storm).', 'MEDIUM', topic_id2),
            (46, 'REWRITE_THE_SENTENCE', E'The board of directors made the final decision.', E'It was...',
             E'It was the board of directors that made the final decision.',
             E'Nhấn mạnh chủ ngữ (The board of directors).', 'HARD', topic_id9),
            (46, 'REWRITE_THE_SENTENCE', E'This specific clause in the contract is causing the problem.', E'It is...',
             E'It is this specific clause in the contract that is causing the problem.',
             E'Nhấn mạnh chủ ngữ (This specific clause...).', 'HARD', topic_id9),
            (46, 'REWRITE_THE_SENTENCE', E'The pilot error was responsible for the crash.', E'It was...',
             E'It was the pilot error that was responsible for the crash.', E'Nhấn mạnh chủ ngữ (The pilot error).',
             'HARD', topic_id14),

            -- ===== Grammar ID 47: Câu chẻ nhấn mạnh Tân ngữ (Object Focus) - 36 câu (MỚI) =====

            -- FILL_IN_THE_BLANK (9 câu)
            (47, 'FILL_IN_THE_BLANK', E'It _____ the blue shirt that he chose in the end.', E'be',
             E'It was the blue shirt that he chose in the end.', E'Dùng ''was'' vì hành động (chose) ở quá khứ.',
             'EASY', topic_id5),
            (47, 'FILL_IN_THE_BLANK', E'It is this movie _____ I want to see tonight.', E'that/which',
             E'It is this movie that I want to see tonight.', E'Dùng ''that'' để nhấn mạnh tân ngữ (this movie).',
             'EASY', topic_id15),
            (47, 'FILL_IN_THE_BLANK', E'It _____ the cat that the dog was chasing.', E'be',
             E'It was the cat that the dog was chasing.', E'Dùng ''was'' (quá khứ).', 'EASY', topic_id17),
            (47, 'FILL_IN_THE_BLANK', E'It _____ a promotion that he was hoping for.', E'be',
             E'It was a promotion that he was hoping for.', E'Dùng ''was'' (quá khứ).', 'MEDIUM', topic_id9),
            (47, 'FILL_IN_THE_BLANK', E'It is this specific tool _____ we need for the job.', E'that/which',
             E'It is this specific tool that we need for the job.',
             E'Dùng ''that'' để nhấn mạnh tân ngữ (this specific tool).', 'MEDIUM', topic_id11),
            (47, 'FILL_IN_THE_BLANK', E'It _____ their health that they should prioritize.', E'be',
             E'It is their health that they should prioritize.', E'Dùng ''is'' (hiện tại).', 'MEDIUM', topic_id8),
            (47, 'FILL_IN_THE_BLANK', E'It was the system''s vulnerability _____ the hackers exploited.', E'that/which',
             E'It was the system''s vulnerability that the hackers exploited.',
             E'Dùng ''that'' để nhấn mạnh tân ngữ (the system''s vulnerability).', 'HARD', topic_id11),
            (47, 'FILL_IN_THE_BLANK', E'It _____ the root cause of the problem that we are investigating.', E'be',
             E'It is the root cause of the problem that we are investigating.', E'Dùng ''is'' (hiện tại).', 'HARD',
             topic_id9),
            (47, 'FILL_IN_THE_BLANK', E'It is the cultural context _____ the analyst misunderstood.', E'that/which',
             E'It is the cultural context that the analyst misunderstood.',
             E'Dùng ''that'' để nhấn mạnh tân ngữ (the cultural context).', 'HARD', topic_id19),

            -- REARRANGE (9 câu)
            (47, 'REARRANGE', E'It / was / a / gift / that / I / received / from / my / aunt', NULL,
             E'It was a gift that I received from my aunt.', E'Cấu trúc câu chẻ nhấn mạnh tân ngữ (a gift).', 'EASY',
             topic_id10),
            (47, 'REARRANGE', E'It / is / her / family / that / she / misses / the / most', NULL,
             E'It is her family that she misses the most.', E'Cấu trúc câu chẻ nhấn mạnh tân ngữ (her family).', 'EASY',
             topic_id10),
            (47, 'REARRANGE', E'that / It / was / he / ordered / the / pizza, / not / the / pasta', NULL,
             E'It was the pizza that he ordered, not the pasta.', E'Cấu trúc câu chẻ nhấn mạnh tân ngữ (the pizza).',
             'EASY', topic_id3),
            (47, 'REARRANGE', E'It / was / his / passport / that / he / lost / at / the / airport', NULL,
             E'It was his passport that he lost at the airport.', E'Cấu trúc câu chẻ nhấn mạnh tân ngữ (his passport).',
             'MEDIUM', topic_id4),
            (47, 'REARRANGE', E'It / is / a / long / vacation / that / I / really / need / right / now', NULL,
             E'It is a long vacation that I really need right now.',
             E'Cấu trúc câu chẻ nhấn mạnh tân ngữ (a long vacation).', 'MEDIUM', topic_id8),
            (47, 'REARRANGE', E'that / It / is / the / new / policy / they / are / discussing', NULL,
             E'It is the new policy that they are discussing.', E'Cấu trúc câu chẻ nhấn mạnh tân ngữ (the new policy).',
             'MEDIUM', topic_id9),
            (47, 'REARRANGE',
             E'It / was / the / research / findings / that / the / professor / published / last / week', NULL,
             E'It was the research findings that the professor published last week.',
             E'Cấu trúc câu chẻ nhấn mạnh tân ngữ (the research findings).', 'HARD', topic_id18),
            (47, 'REARRANGE', E'It / is / the / long-term / consequences / that / we / must / consider / carefully',
             NULL, E'It is the long-term consequences that we must consider carefully.',
             E'Cấu trúc câu chẻ nhấn mạnh tân ngữ (the long-term consequences).', 'HARD', topic_id20),
            (47, 'REARRANGE', E'It / was / the / ethical / implications / that / they / debated / in / the / meeting',
             NULL, E'It was the ethical implications that they debated in the meeting.',
             E'Cấu trúc câu chẻ nhấn mạnh tân ngữ (the ethical implications).', 'HARD', topic_id9),

            -- COMPLETE_THE_SENTENCE (9 câu)
            (47, 'COMPLETE_THE_SENTENCE', E'It / be / a / comic / book / that / he / is / reading', NULL,
             E'It is a comic book that he is reading.', E'Câu chẻ nhấn mạnh tân ngữ (a comic book) ở hiện tại.', 'EASY',
             topic_id7),
            (47, 'COMPLETE_THE_SENTENCE', E'It / be / the / last / apple / that / I / ate', NULL,
             E'It was the last apple that I ate.', E'Câu chẻ nhấn mạnh tân ngữ (the last apple) ở quá khứ.', 'EASY',
             topic_id3),
            (47, 'COMPLETE_THE_SENTENCE', E'It / be / a / new / handbag / that / she / wants / to / buy', NULL,
             E'It is a new handbag that she wants to buy.', E'Câu chẻ nhấn mạnh tân ngữ (a new handbag) ở hiện tại.',
             'EASY', topic_id5),
            (47, 'COMPLETE_THE_SENTENCE', E'It / be / the / final / report / that / he / submitted / this / morning',
             NULL, E'It was the final report that he submitted this morning.',
             E'Câu chẻ nhấn mạnh tân ngữ (the final report) ở quá khứ.', 'MEDIUM', topic_id9),
            (47, 'COMPLETE_THE_SENTENCE', E'It / be / my / glasses / that / I / am / looking / for', NULL,
             E'It is my glasses that I am looking for.', E'Câu chẻ nhấn mạnh tân ngữ (my glasses) ở hiện tại.',
             'MEDIUM', topic_id1),
            (47, 'COMPLETE_THE_SENTENCE', E'It / be / the / red / one / that / she / preferred / yesterday', NULL,
             E'It was the red one that she preferred yesterday.', E'Câu chẻ nhấn mạnh tân ngữ (the red one) ở quá khứ.',
             'MEDIUM', topic_id5),
            (47, 'COMPLETE_THE_SENTENCE', E'It / be / the / new / prototype / that / the / engineers / are / testing',
             NULL, E'It is the new prototype that the engineers are testing.',
             E'Câu chẻ nhấn mạnh tân ngữ (the new prototype) ở hiện tại.', 'HARD', topic_id11),
            (47, 'COMPLETE_THE_SENTENCE', E'It / be / the / underlying / issue / that / we / must / address', NULL,
             E'It is the underlying issue that we must address.',
             E'Câu chẻ nhấn mạnh tân ngữ (the underlying issue) ở hiện tại.', 'HARD', topic_id9),
            (47, 'COMPLETE_THE_SENTENCE',
             E'It / be / the / government''s / response / that / the / article / criticized', NULL,
             E'It was the government''s response that the article criticized.',
             E'Câu chẻ nhấn mạnh tân ngữ (the government''s response) ở quá khứ.', 'HARD', topic_id18),

            -- REWRITE_THE_SENTENCE (9 câu)
            (47, 'REWRITE_THE_SENTENCE', E'He is listening to a podcast.', E'It is...',
             E'It is a podcast that he is listening to.', E'Nhấn mạnh tân ngữ (a podcast).', 'EASY', topic_id15),
            (47, 'REWRITE_THE_SENTENCE', E'I called my mother.', E'It was...', E'It was my mother that I called.',
             E'Nhấn mạnh tân ngữ (my mother).', 'EASY', topic_id10),
            (47, 'REWRITE_THE_SENTENCE', E'We ate the chocolate cake.', E'It was...',
             E'It was the chocolate cake that we ate.', E'Nhấn mạnh tân ngữ (the chocolate cake).', 'EASY', topic_id3),
            (47, 'REWRITE_THE_SENTENCE', E'I''m looking for the station.', E'It is...',
             E'It is the station that I''m looking for.', E'Nhấn mạnh tân ngữ (the station).', 'MEDIUM', topic_id14),
            (47, 'REWRITE_THE_SENTENCE', E'He forgot the keys.', E'It was...', E'It was the keys that he forgot.',
             E'Nhấn mạnh tân ngữ (the keys).', 'MEDIUM', topic_id1),
            (47, 'REWRITE_THE_SENTENCE', E'I admire my teacher the most.', E'It is...',
             E'It is my teacher that I admire the most.', E'Nhấn mạnh tân ngữ (my teacher).', 'MEDIUM', topic_id6),
            (47, 'REWRITE_THE_SENTENCE', E'We need to upgrade the current system.', E'It is...',
             E'It is the current system that we need to upgrade.', E'Nhấn mạnh tân ngữ (the current system).', 'HARD',
             topic_id11),
            (47, 'REWRITE_THE_SENTENCE', E'The company is expanding its operations in Asia.', E'It is...',
             E'It is its operations in Asia that the company is expanding.',
             E'Nhấn mạnh tân ngữ (its operations in Asia).', 'HARD', topic_id9),
            (47, 'REWRITE_THE_SENTENCE', E'The critics praised the film''s cinematography.', E'It was...',
             E'It was the film''s cinematography that the critics praised.',
             E'Nhấn mạnh tân ngữ (the film''s cinematography).', 'HARD', topic_id15),

            -- ===== Grammar ID 48: Câu chẻ nhấn mạnh Trạng ngữ (Adverbial Focus) - 36 câu (MỚI) =====

            -- FILL_IN_THE_BLANK (9 câu)
            (48, 'FILL_IN_THE_BLANK', E'It _____ on Monday that the new course begins.', E'be',
             E'It is on Monday that the new course begins.', E'Dùng ''is'' (hiện tại).', 'EASY', topic_id6),
            (48, 'FILL_IN_THE_BLANK', E'It was in this restaurant _____ we had dinner.', E'that/where',
             E'It was in this restaurant that we had dinner.', E'Dùng ''that'' để nhấn mạnh trạng ngữ nơi chốn.',
             'EASY', topic_id3),
            (48, 'FILL_IN_THE_BLANK', E'It is at 10 AM _____ the meeting starts.', E'that/when',
             E'It is at 10 AM that the meeting starts.', E'Dùng ''that'' để nhấn mạnh trạng ngữ thời gian.', 'EASY',
             topic_id9),
            (48, 'FILL_IN_THE_BLANK', E'It _____ because he was rude that she got angry.', E'be',
             E'It was because he was rude that she got angry.', E'Dùng ''was'' (quá khứ).', 'MEDIUM', topic_id1),
            (48, 'FILL_IN_THE_BLANK', E'It is by bus _____ I go to school every day.', E'that/which',
             E'It is by bus that I go to school every day.', E'Dùng ''that'' để nhấn mạnh trạng ngữ cách thức.',
             'MEDIUM', topic_id14),
            (48, 'FILL_IN_THE_BLANK', E'It _____ last year that they visited Japan.', E'be',
             E'It was last year that they visited Japan.', E'Dùng ''was'' (quá khứ).', 'MEDIUM', topic_id4),
            (48, 'FILL_IN_THE_BLANK', E'It _____ only after the project was finished _____ they took a break.',
             E'be/that', E'It was only after the project was finished that they took a break.',
             E'Dùng ''was'' (quá khứ) và ''that''.', 'HARD', topic_id9),
            (48, 'FILL_IN_THE_BLANK', E'It is with great dedication _____ the team works.', E'that/which',
             E'It is with great dedication that the team works.', E'Dùng ''that'' để nhấn mạnh trạng ngữ cách thức.',
             'HARD', topic_id9),
            (48, 'FILL_IN_THE_BLANK', E'It _____ for its historical significance that the site is protected.', E'be',
             E'It is for its historical significance that the site is protected.', E'Dùng ''is'' (hiện tại).', 'HARD',
             topic_id19),

            -- REARRANGE (9 câu)
            (48, 'REARRANGE', E'It / was / in / 2010 / that / I / graduated', NULL, E'It was in 2010 that I graduated.',
             E'Cấu trúc câu chẻ nhấn mạnh trạng ngữ (in 2010).', 'EASY', topic_id6),
            (48, 'REARRANGE', E'It / is / in / this / park / that / we / walk / our / dog', NULL,
             E'It is in this park that we walk our dog.', E'Cấu trúc câu chẻ nhấn mạnh trạng ngữ (in this park).',
             'EASY', topic_id17),
            (48, 'REARRANGE', E'that / It / was / she / left / this / morning', NULL,
             E'It was this morning that she left.', E'Cấu trúc câu chẻ nhấn mạnh trạng ngữ (this morning).', 'EASY',
             topic_id1),
            (48, 'REARRANGE', E'It / was / on / the / bus / that / I / lost / my / wallet', NULL,
             E'It was on the bus that I lost my wallet.', E'Cấu trúc câu chẻ nhấn mạnh trạng ngữ (on the bus).',
             'MEDIUM', topic_id14),
            (48, 'REARRANGE', E'It / is / on / this / website / that / I / found / the / information', NULL,
             E'It is on this website that I found the information.',
             E'Cấu trúc câu chẻ nhấn mạnh trạng ngữ (on this website).', 'MEDIUM', topic_id11),
            (48, 'REARRANGE', E'that / It / was / he / was / ill / because / he / stayed / home', NULL,
             E'It was because he was ill that he stayed home.', E'Cấu trúc câu chẻ nhấn mạnh trạng ngữ (because...).',
             'MEDIUM', topic_id8),
            (48, 'REARRANGE', E'It / was / during / the / holiday / that / the / incident / happened', NULL,
             E'It was during the holiday that the incident happened.',
             E'Cấu trúc câu chẻ nhấn mạnh trạng ngữ (during the holiday).', 'HARD', topic_id16),
            (48, 'REARRANGE', E'It / is / only / by / analyzing / the / data / that / we / can / find / a / solution',
             NULL, E'It is only by analyzing the data that we can find a solution.',
             E'Cấu trúc câu chẻ nhấn mạnh trạng ngữ (only by analyzing...).', 'HARD', topic_id11),
            (48, 'REARRANGE', E'It / was / after / the / CEO / spoke / that / the / meeting / ended', NULL,
             E'It was after the CEO spoke that the meeting ended.', E'Cấu trúc câu chẻ nhấn mạnh trạng ngữ (after...).',
             'HARD', topic_id9),

            -- COMPLETE_THE_SENTENCE (9 câu)
            (48, 'COMPLETE_THE_SENTENCE', E'It / be / tomorrow / that / I / have / an / appointment', NULL,
             E'It is tomorrow that I have an appointment.', E'Câu chẻ nhấn mạnh trạng ngữ (tomorrow).', 'EASY',
             topic_id8),
            (48, 'COMPLETE_THE_SENTENCE', E'It / be / at / this / table / that / I / study', NULL,
             E'It is at this table that I study.', E'Câu chẻ nhấn mạnh trạng ngữ (at this table).', 'EASY', topic_id6),
            (48, 'COMPLETE_THE_SENTENCE', E'It / be / last / night / that / the / storm / happened', NULL,
             E'It was last night that the storm happened.', E'Câu chẻ nhấn mạnh trạng ngữ (last night).', 'EASY',
             topic_id2),
            (48, 'COMPLETE_THE_SENTENCE', E'It / be / in / this / building / that / the / company / is / located', NULL,
             E'It is in this building that the company is located.', E'Câu chẻ nhấn mạnh trạng ngữ (in this building).',
             'MEDIUM', topic_id9),
            (48, 'COMPLETE_THE_SENTENCE',
             E'It / be / because / the / flight / was / delayed / that / we / arrived / late', NULL,
             E'It was because the flight was delayed that we arrived late.',
             E'Câu chẻ nhấn mạnh trạng ngữ (because...).', 'MEDIUM', topic_id14),
            (48, 'COMPLETE_THE_SENTENCE', E'It / be / for / this / job / that / he / is / applying', NULL,
             E'It is for this job that he is applying.', E'Câu chẻ nhấn mạnh trạng ngữ (for this job).', 'MEDIUM',
             topic_id9),
            (48, 'COMPLETE_THE_SENTENCE',
             E'It / be / only / when / the / system / crashed / that / they / noticed / the / bug', NULL,
             E'It was only when the system crashed that they noticed the bug.',
             E'Câu chẻ nhấn mạnh trạng ngữ (only when...).', 'HARD', topic_id11),
            (48, 'COMPLETE_THE_SENTENCE',
             E'It / be / in / this / cultural / context / that / the / event / must / be / understood', NULL,
             E'It is in this cultural context that the event must be understood.',
             E'Câu chẻ nhấn mạnh trạng ngữ (in this cultural context).', 'HARD', topic_id19),
            (48, 'COMPLETE_THE_SENTENCE',
             E'It / be / by / implementing / automation / that / the / company / increased / efficiency', NULL,
             E'It was by implementing automation that the company increased efficiency.',
             E'Câu chẻ nhấn mạnh trạng ngữ (by implementing...).', 'HARD', topic_id11),

            -- REWRITE_THE_SENTENCE (9 câu)
            (48, 'REWRITE_THE_SENTENCE', E'I was born  in this city .', E'It was...',
             E'It was in this city that I was born.', E'Nhấn mạnh trạng ngữ nơi chốn (in this city).', 'EASY',
             topic_id10),
            (48, 'REWRITE_THE_SENTENCE', E'He works  in that office .', E'It is...',
             E'It is in that office that he works.', E'Nhấn mạnh trạng ngữ nơi chốn (in that office).', 'EASY',
             topic_id9),
            (48, 'REWRITE_THE_SENTENCE', E'They left  because they were tired .', E'It was...',
             E'It was because they were tired that they left.', E'Nhấn mạnh trạng ngữ lý do (because...).', 'EASY',
             topic_id1),
            (48, 'REWRITE_THE_SENTENCE', E'We will go on holiday  next month .', E'It is...',
             E'It is next month that we will go on holiday.', E'Nhấn mạnh trạng ngữ thời gian (next month).', 'MEDIUM',
             topic_id16),
            (48, 'REWRITE_THE_SENTENCE', E'She travels  by plane  for work.', E'It is...',
             E'It is by plane that she travels for work.', E'Nhấn mạnh trạng ngữ cách thức (by plane).', 'MEDIUM',
             topic_id14),
            (48, 'REWRITE_THE_SENTENCE', E'He bought his car  in 2020 .', E'It was...',
             E'It was in 2020 that he bought his car.', E'Nhấn mạnh trạng ngữ thời gian (in 2020).', 'MEDIUM',
             topic_id5),
            (48, 'REWRITE_THE_SENTENCE', E'The report was published  in a famous journal .', E'It was...',
             E'It was in a famous journal that the report was published.', E'Nhấn mạnh trạng ngữ nơi chốn (in...).',
             'HARD', topic_id18),
            (48, 'REWRITE_THE_SENTENCE', E'We can solve this problem  by working together .', E'It is...',
             E'It is by working together that we can solve this problem.',
             E'Nhấn mạnh trạng ngữ cách thức (by working...).', 'HARD', topic_id9),
            (48, 'REWRITE_THE_SENTENCE', E'The company changed its policy  due to customer complaints .', E'It was...',
             E'It was due to customer complaints that the company changed its policy.',
             E'Nhấn mạnh trạng ngữ lý do (due to...).', 'HARD', topic_id9),

            -- ===== Grammar ID 49: Câu chẻ với What (What-cleft) - 36 câu (MỚI) =====

            -- FILL_IN_THE_BLANK (9 câu)
            (49, 'FILL_IN_THE_BLANK', E'_____ he said was not true.', E'What/That', E'What he said was not true.',
             E'Dùng ''What'' làm chủ ngữ của câu.', 'EASY', topic_id18),
            (49, 'FILL_IN_THE_BLANK', E'What she baked _____ a chocolate cake.', E'be',
             E'What she baked was a chocolate cake.', E'Dùng ''was'' (quá khứ).', 'EASY', topic_id3),
            (49, 'FILL_IN_THE_BLANK', E'_____ I love about this city is the culture.', E'What/That',
             E'What I love about this city is the culture.', E'Dùng ''What'' để nhấn mạnh tân ngữ (the culture).',
             'EASY', topic_id19),
            (49, 'FILL_IN_THE_BLANK', E'What I''m worried about _____ the deadline.', E'be',
             E'What I''m worried about is the deadline.', E'Dùng ''is'' (hiện tại).', 'MEDIUM', topic_id9),
            (49, 'FILL_IN_THE_BLANK', E'_____ happened next was a complete surprise.', E'What/That',
             E'What happened next was a complete surprise.', E'Dùng ''What'' làm chủ ngữ.', 'MEDIUM', topic_id1),
            (49, 'FILL_IN_THE_BLANK', E'What this team lacks _____ experience.', E'be',
             E'What this team lacks is experience.', E'Dùng ''is'' (hiện tại).', 'MEDIUM', topic_id12),
            (49, 'FILL_IN_THE_BLANK', E'_____ the new policy aims to do is increase transparency.', E'What/That',
             E'What the new policy aims to do is increase transparency.',
             E'Dùng ''What'' để nhấn mạnh hành động (increase).', 'HARD', topic_id9),
            (49, 'FILL_IN_THE_BLANK', E'What the statistics clearly show _____ a positive trend.', E'be',
             E'What the statistics clearly show is a positive trend.', E'Dùng ''is'' (hiện tại).', 'HARD', topic_id18),
            (49, 'FILL_IN_THE_BLANK', E'_____ makes this algorithm efficient is its simplicity.', E'What/That',
             E'What makes this algorithm efficient is its simplicity.', E'Dùng ''What'' làm chủ ngữ.', 'HARD',
             topic_id11),

            -- REARRANGE (9 câu)
            (49, 'REARRANGE', E'What / I / want / is / some / tea', NULL, E'What I want is some tea.',
             E'Cấu trúc What-cleft nhấn mạnh (some tea).', 'EASY', topic_id3),
            (49, 'REARRANGE', E'What / he / lost / was / his / phone', NULL, E'What he lost was his phone.',
             E'Cấu trúc What-cleft nhấn mạnh (his phone).', 'EASY', topic_id11),
            (49, 'REARRANGE', E'is / What / she / needs / a / holiday', NULL, E'What she needs is a holiday.',
             E'Cấu trúc What-cleft nhấn mạnh (a holiday).', 'EASY', topic_id16),
            (49, 'REARRANGE', E'What / I / forgot / to / do / was / lock / the / door', NULL,
             E'What I forgot to do was lock the door.', E'Cấu trúc What-cleft nhấn mạnh hành động (lock).', 'MEDIUM',
             topic_id1),
            (49, 'REARRANGE', E'What / they / are / planning / is / a / trip / to / the / mountains', NULL,
             E'What they are planning is a trip to the mountains.', E'Cấu trúc What-cleft nhấn mạnh (a trip...).',
             'MEDIUM', topic_id4),
            (49, 'REARRANGE', E'What / I / appreciate / most / is / his / support', NULL,
             E'What I appreciate most is his support.', E'Cấu trúc What-cleft nhấn mạnh (his support).', 'MEDIUM',
             topic_id10),
            (49, 'REARRANGE', E'What / the / report / fails / to / mention / is / the / potential / side / effects',
             NULL, E'What the report fails to mention is the potential side effects.',
             E'Cấu trúc What-cleft nhấn mạnh (the... effects).', 'HARD', topic_id18),
            (49, 'REARRANGE', E'What / makes / this / new / technology / revolutionary / is / its / speed', NULL,
             E'What makes this new technology revolutionary is its speed.',
             E'Cấu trúc What-cleft nhấn mạnh (its speed).', 'HARD', topic_id11),
            (49, 'REARRANGE', E'What / the / government / proposed / last / year / was / a / new / tax / reform', NULL,
             E'What the government proposed last year was a new tax reform.',
             E'Cấu trúc What-cleft nhấn mạnh (a new tax reform).', 'HARD', topic_id9),

            -- COMPLETE_THE_SENTENCE (9 câu)
            (49, 'COMPLETE_THE_SENTENCE', E'What / I / found / be / my / old / notebook', NULL,
             E'What I found was my old notebook.', E'Cấu trúc What-cleft nhấn mạnh (my old notebook).', 'EASY',
             topic_id6),
            (49, 'COMPLETE_THE_SENTENCE', E'What / he / likes / to / do / be / play / games', NULL,
             E'What he likes to do is play games.', E'Cấu trúc What-cleft nhấn mạnh hành động (play).', 'EASY',
             topic_id7),
            (49, 'COMPLETE_THE_SENTENCE', E'What / we / need / be / more / time', NULL, E'What we need is more time.',
             E'Cấu trúc What-cleft nhấn mạnh (more time).', 'EASY', topic_id1),
            (49, 'COMPLETE_THE_SENTENCE', E'What / she / is / famous / for / be / her / music', NULL,
             E'What she is famous for is her music.', E'Cấu trúc What-cleft nhấn mạnh (her music).', 'MEDIUM',
             topic_id15),
            (49, 'COMPLETE_THE_SENTENCE', E'What / I / want / to / discuss / be / the / schedule', NULL,
             E'What I want to discuss is the schedule.', E'Cấu trúc What-cleft nhấn mạnh (the schedule).', 'MEDIUM',
             topic_id9),
            (49, 'COMPLETE_THE_SENTENCE', E'What / they / offered / me / be / a / new / job', NULL,
             E'What they offered me was a new job.', E'Cấu trúc What-cleft nhấn mạnh (a new job).', 'MEDIUM',
             topic_id9),
            (49, 'COMPLETE_THE_SENTENCE',
             E'What / the / engineers / are / trying / to / fix / be / the / server / crash', NULL,
             E'What the engineers are trying to fix is the server crash.',
             E'Cấu trúc What-cleft nhấn mạnh (the server crash).', 'HARD', topic_id11),
            (49, 'COMPLETE_THE_SENTENCE',
             E'What / the / new / system / does / be / streamline / the / entire / process', NULL,
             E'What the new system does is streamline the entire process.',
             E'Cấu trúc What-cleft nhấn mạnh hành động (streamline).', 'HARD', topic_id11),
            (49, 'COMPLETE_THE_SENTENCE',
             E'What / the / evidence / clearly / shows / be / that / the / company / made / a / mistake', NULL,
             E'What the evidence clearly shows is that the company made a mistake.',
             E'Cấu trúc What-cleft nhấn mạnh mệnh đề (that...).', 'HARD', topic_id18),

            -- REWRITE_THE_SENTENCE (9 câu)
            (49, 'REWRITE_THE_SENTENCE', E'He is running a marathon.', E'What...',
             E'What he is doing is running a marathon.', E'Nhấn mạnh hành động (running) dùng What-cleft.', 'EASY',
             topic_id12),
            (49, 'REWRITE_THE_SENTENCE', E'I need a holiday.', E'What...', E'What I need is a holiday.',
             E'Nhấn mạnh (a holiday) dùng What-cleft.', 'EASY', topic_id16),
            (49, 'REWRITE_THE_SENTENCE', E'She broke the window.', E'What...', E'What she broke was the window.',
             E'Nhấn mạnh (the window) dùng What-cleft.', 'EASY', topic_id1),
            (49, 'REWRITE_THE_SENTENCE', E'He''s planning a vacation to Asia.', E'What...',
             E'What he''s planning is a vacation to Asia.', E'Nhấn mạnh (a vacation...) dùng What-cleft.', 'MEDIUM',
             topic_id4),
            (49, 'REWRITE_THE_SENTENCE', E'We must finish the presentation by tomorrow.', E'What...',
             E'What we must do is finish the presentation by tomorrow.',
             E'Nhấn mạnh hành động (finish...) dùng What-cleft.', 'MEDIUM', topic_id9),
            (49, 'REWRITE_THE_SENTENCE', E'I''m most interested in the history of the place.', E'What...',
             E'What I''m most interested in is the history of the place.',
             E'Nhấn mạnh (the history...) dùng What-cleft.', 'MEDIUM', topic_id19),
            (49, 'REWRITE_THE_SENTENCE', E'The new software is intended to improve security.', E'What...',
             E'What the new software is intended to do is improve security.',
             E'Nhấn mạnh hành động (improve) dùng What-cleft.', 'HARD', topic_id11),
            (49, 'REWRITE_THE_SENTENCE', E'The CEO emphasized the need for innovation.', E'What...',
             E'What the CEO emphasized was the need for innovation.', E'Nhấn mạnh (the need...) dùng What-cleft.',
             'HARD', topic_id9),
            (49, 'REWRITE_THE_SENTENCE', E'He is responsible for managing the database.', E'What...',
             E'What he is responsible for is managing the database.', E'Nhấn mạnh (managing...) dùng What-cleft.',
             'HARD', topic_id11),

            -- ===== Grammar ID 50: Câu Điều Kiện Loại 0 (Zero Conditional) - 36 câu (MỚI) =====

            -- FILL_IN_THE_BLANK (9 câu)
            (50, 'FILL_IN_THE_BLANK', E'If you _____ blue and yellow, you get green.', E'mix',
             E'If you mix blue and yellow, you get green.', E'Câu ĐK loại 0 (Sự thật): If + HTĐ, HTĐ.', 'EASY',
             topic_id19),
            (50, 'FILL_IN_THE_BLANK', E'When I _____ sad, I listen to music.', E'be',
             E'When I am sad, I listen to music.', E'Câu ĐK loại 0 (Thói quen): When + HTĐ, HTĐ.', 'EASY', topic_id15),
            (50, 'FILL_IN_THE_BLANK', E'People get hungry if they _____ eat.', E'not eat',
             E'People get hungry if they don''t eat.', E'Câu ĐK loại 0 (Sự thật): If + HTĐ (phủ định), HTĐ.', 'EASY',
             topic_id8),
            (50, 'FILL_IN_THE_BLANK', E'If I _____ a promise, I always keep it.', E'make',
             E'If I make a promise, I always keep it.', E'Câu ĐK loại 0 (Thói quen).', 'MEDIUM', topic_id10),
            (50, 'FILL_IN_THE_BLANK', E'When the team _____, the fans cheer loudly.', E'score',
             E'When the team scores, the fans cheer loudly.', E'Câu ĐK loại 0 (Sự thật/Thói quen).', 'MEDIUM',
             topic_id12),
            (50, 'FILL_IN_THE_BLANK', E'If you _____ (not) exercise, your muscles become weak.', E'not exercise',
             E'If you don''t exercise, your muscles become weak.', E'Câu ĐK loại 0 (Sự thật).', 'MEDIUM', topic_id8),
            (50, 'FILL_IN_THE_BLANK', E'If the data _____ incomplete, the analysis is inaccurate.', E'be',
             E'If the data is incomplete, the analysis is inaccurate.', E'Câu ĐK loại 0 (Sự thật).', 'HARD',
             topic_id11),
            (50, 'FILL_IN_THE_BLANK', E'When employees _____ valued, their productivity increases.', E'feel',
             E'When employees feel valued, their productivity increases.', E'Câu ĐK loại 0 (Sự thật).', 'HARD',
             topic_id9),
            (50, 'FILL_IN_THE_BLANK', E'If a species _____ its habitat, it becomes endangered.', E'lose',
             E'If a species loses its habitat, it becomes endangered.', E'Câu ĐK loại 0 (Sự thật).', 'HARD',
             topic_id13),

            -- REARRANGE (9 câu)
            (50, 'REARRANGE', E'If / you / heat / butter, / it / melts', NULL, E'If you heat butter, it melts.',
             E'Câu ĐK loại 0 (Sự thật).', 'EASY', topic_id3),
            (50, 'REARRANGE', E'When / I / am / tired, / I / take / a / nap', NULL, E'When I am tired, I take a nap.',
             E'Câu ĐK loại 0 (Thói quen).', 'EASY', topic_id1),
            (50, 'REARRANGE', E'If / you / drop / glass, / it / breaks', NULL, E'If you drop glass, it breaks.',
             E'Câu ĐK loại 0 (Sự thật).', 'EASY', topic_id1),
            (50, 'REARRANGE', E'If / I / am / late / for / school, / my / teacher / is / unhappy', NULL,
             E'If I am late for school, my teacher is unhappy.', E'Câu ĐK loại 0 (Thói quen/Sự thật).', 'MEDIUM',
             topic_id6),
            (50, 'REARRANGE', E'The / bus / is / full / if / you / travel / at / 8 / AM', NULL,
             E'The bus is full if you travel at 8 AM.', E'Câu ĐK loại 0 (Sự thật).', 'MEDIUM', topic_id14),
            (50, 'REARRANGE', E'If / you / don''t / save / your / document, / you / lose / the / changes', NULL,
             E'If you don''t save your document, you lose the changes.', E'Câu ĐK loại 0 (Sự thật).', 'MEDIUM',
             topic_id11),
            (50, 'REARRANGE', E'If / you / run / too / many / programs, / the / computer / slows / down', NULL,
             E'If you run too many programs, the computer slows down.', E'Câu ĐK loại 0 (Sự thật).', 'HARD',
             topic_id11),
            (50, 'REARRANGE', E'When / the / market / crashes, / investors / lose / money', NULL,
             E'When the market crashes, investors lose money.', E'Câu ĐK loại 0 (Sự thật).', 'HARD', topic_id9),
            (50, 'REARRANGE', E'If / the / server / does / not / respond, / the / website / goes / down', NULL,
             E'If the server does not respond, the website goes down.', E'Câu ĐK loại 0 (Sự thật).', 'HARD',
             topic_id11),

            -- COMPLETE_THE_SENTENCE (9 câu)
            (50, 'COMPLETE_THE_SENTENCE', E'If / I / be / thirsty, / I / drink / water', NULL,
             E'If I am thirsty, I drink water.', E'Câu ĐK loại 0 (Thói quen).', 'EASY', topic_id3),
            (50, 'COMPLETE_THE_SENTENCE', E'When / ice / get / warm, / it / melt', NULL,
             E'When ice gets warm, it melts.', E'Câu ĐK loại 0 (Sự thật).', 'EASY', topic_id2),
            (50, 'COMPLETE_THE_SENTENCE', E'If / my / dog / see / a / stranger, / it / bark', NULL,
             E'If my dog sees a stranger, it barks.', E'Câu ĐK loại 0 (Thói quen).', 'EASY', topic_id17),
            (50, 'COMPLETE_THE_SENTENCE', E'If / I / stay / up / late, / I / feel / tired / the / next / day', NULL,
             E'If I stay up late, I feel tired the next day.', E'Câu ĐK loại 0 (Thói quen).', 'MEDIUM', topic_id1),
            (50, 'COMPLETE_THE_SENTENCE', E'If / you / put / wood / in / water, / it / float', NULL,
             E'If you put wood in water, it floats.', E'Câu ĐK loại 0 (Sự thật).', 'MEDIUM', topic_id13),
            (50, 'COMPLETE_THE_SENTENCE', E'When / I / drive, / I / always / wear / a / seatbelt', NULL,
             E'When I drive, I always wear a seatbelt.', E'Câu ĐK loại 0 (Thói quen).', 'MEDIUM', topic_id14),
            (50, 'COMPLETE_THE_SENTENCE',
             E'If / an / employee / violates / the / safety / rules, / they / are / warned', NULL,
             E'If an employee violates the safety rules, they are warned.', E'Câu ĐK loại 0 (Quy luật).', 'HARD',
             topic_id9),
            (50, 'COMPLETE_THE_SENTENCE',
             E'When / an / animal''s / habitat / be / destroyed, / it / must / find / a / new / one', NULL,
             E'When an animal''s habitat is destroyed, it must find a new one.', E'Câu ĐK loại 0 (Sự thật).', 'HARD',
             topic_id13),
            (50, 'COMPLETE_THE_SENTENCE',
             E'If / the / network / connection / be / unstable, / the / call / quality / drop', NULL,
             E'If the network connection is unstable, the call quality drops.', E'Câu ĐK loại 0 (Sự thật).', 'HARD',
             topic_id11),

            -- REWRITE_THE_SENTENCE (9 câu)
            (50, 'REWRITE_THE_SENTENCE', E'When I''m busy, I don''t answer my phone.', E'If...',
             E'If I''m busy, I don''t answer my phone.', E'Thay ''When'' bằng ''If'' trong ĐK loại 0.', 'EASY',
             topic_id9),
            (50, 'REWRITE_THE_SENTENCE', E'Dropping a glass causes it to break.', E'If...',
             E'If you drop a glass, it breaks.', E'Chuyển từ V-ing sang ĐK loại 0.', 'EASY', topic_id1),
            (50, 'REWRITE_THE_SENTENCE', E'The teacher gets annoyed when students are noisy.', E'If...',
             E'If students are noisy, the teacher gets annoyed.', E'Chuyển vế và dùng ''If''.', 'EASY', topic_id6),
            (50, 'REWRITE_THE_SENTENCE', E'A lack of sleep causes concentration problems.', E'If...',
             E'If you don''t sleep enough, you have concentration problems.', E'Chuyển từ N sang ĐK loại 0.', 'MEDIUM',
             topic_id8),
            (50, 'REWRITE_THE_SENTENCE', E'If I eat too much, I feel sick.', E'When...',
             E'When I eat too much, I feel sick.', E'Thay ''If'' bằng ''When''.', 'MEDIUM', topic_id3),
            (50, 'REWRITE_THE_SENTENCE', E'The alarm rings if you open the door.', E'When...',
             E'When you open the door, the alarm rings.', E'Thay ''If'' bằng ''When''.', 'MEDIUM', topic_id1),
            (50, 'REWRITE_THE_SENTENCE', E'Forgetting to save your work leads to data loss.', E'If...',
             E'If you forget to save your work, you lose your data.', E'Chuyển từ V-ing sang ĐK loại 0.', 'HARD',
             topic_id11),
            (50, 'REWRITE_THE_SENTENCE', E'The system sends an alert when it detects a threat.', E'If...',
             E'If the system detects a threat, it sends an alert.', E'Thay ''When'' bằng ''If''.', 'HARD', topic_id11),
            (50, 'REWRITE_THE_SENTENCE', E'When the pressure increases, the volume decreases.', E'If...',
             E'If the pressure increases, the volume decreases.', E'Thay ''When'' bằng ''If'' (Sự thật khoa học).',
             'HARD', topic_id13);

    END
$$;

DO
$$
    DECLARE
        -- Khai báo biến cho 20 chủ đề
        v_topic_daily_routines_id   INTEGER;
        v_topic_weather_id          INTEGER;
        v_topic_food_and_drinks_id  INTEGER;
        v_topic_travel_id           INTEGER;
        v_topic_shopping_id         INTEGER;
        v_topic_school_life_id      INTEGER;
        v_topic_hobbies_id          INTEGER;
        v_topic_health_id           INTEGER;
        v_topic_jobs_and_careers_id INTEGER;
        v_topic_family_id           INTEGER;
        v_topic_technology_id       INTEGER;
        v_topic_sports_id           INTEGER;
        v_topic_environment_id      INTEGER;
        v_topic_transportation_id   INTEGER;
        v_topic_entertainment_id    INTEGER;
        v_topic_holidays_id         INTEGER;
        v_topic_animals_id          INTEGER;
        v_topic_news_and_media_id   INTEGER;
        v_topic_culture_id          INTEGER;
        v_topic_future_plans_id     INTEGER;
    BEGIN
        -- Lấy ID cho từng chủ đề và gán vào biến
        SELECT id
        INTO v_topic_daily_routines_id
        FROM topics
        WHERE name = 'Daily Routines'
          AND type = 'EXERCISE'
        LIMIT 1;
        SELECT id INTO v_topic_weather_id FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
        SELECT id
        INTO v_topic_food_and_drinks_id
        FROM topics
        WHERE name = 'Food and Drinks'
          AND type = 'EXERCISE'
        LIMIT 1;
        SELECT id INTO v_topic_travel_id FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_shopping_id FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_school_life_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_hobbies_id FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_health_id FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;
        SELECT id
        INTO v_topic_jobs_and_careers_id
        FROM topics
        WHERE name = 'Jobs and Careers'
          AND type = 'EXERCISE'
        LIMIT 1;
        SELECT id INTO v_topic_family_id FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_technology_id FROM topics WHERE name = 'Technology' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_sports_id FROM topics WHERE name = 'Sports' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_environment_id FROM topics WHERE name = 'Environment' AND type = 'EXERCISE' LIMIT 1;
        SELECT id
        INTO v_topic_transportation_id
        FROM topics
        WHERE name = 'Transportation'
          AND type = 'EXERCISE'
        LIMIT 1;
        SELECT id INTO v_topic_entertainment_id FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_holidays_id FROM topics WHERE name = 'Holidays' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_animals_id FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
        SELECT id
        INTO v_topic_news_and_media_id
        FROM topics
        WHERE name = 'News and Media'
          AND type = 'EXERCISE'
        LIMIT 1;
        SELECT id INTO v_topic_culture_id FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_future_plans_id FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;

-- Chèn dữ liệu bài tập
        INSERT INTO grammar_exercises (grammar_id, question_type, question, extension, answer, explanation, level,
                                       topic_id)
        VALUES

            -- =================================================================================
            -- Grammar ID: 51 - Câu Điều Kiện Loại 1 (If + Pres. Simple, S + will + V)
            -- =================================================================================

            -- Type: FILL_IN_THE_BLANK
            (51, 'FILL_IN_THE_BLANK', 'If it _____, we will stay home.', 'rain', 'If it rains, we will stay home.',
             'Câu ĐK loại 1, mệnh đề If dùng HTĐ (ngôi thứ 3 số ít).', 'EASY', v_topic_weather_id),
            (51, 'FILL_IN_THE_BLANK', 'If you _____ hard, you will pass the exam.', 'study',
             'If you study hard, you will pass the exam.', 'Câu ĐK loại 1, mệnh đề If dùng HTĐ.', 'EASY',
             v_topic_school_life_id),
            (51, 'FILL_IN_THE_BLANK', 'We _____ to the park if the weather is nice.', 'will go',
             'We will go to the park if the weather is nice.', 'Câu ĐK loại 1, mệnh đề chính dùng TLĐ (will + V).',
             'EASY', v_topic_hobbies_id),
            (51, 'FILL_IN_THE_BLANK', 'If the train _____ late, I will call you.', 'be',
             'If the train is late, I will call you.', 'Câu ĐK loại 1, mệnh đề If dùng HTĐ (động từ ''be'').', 'MEDIUM',
             v_topic_transportation_id),
            (51, 'FILL_IN_THE_BLANK', 'You _____ sick if you don''t wear a coat.', 'will get',
             'You will get sick if you don''t wear a coat.', 'Câu ĐK loại 1, mệnh đề chính dùng TLĐ (will + V).',
             'MEDIUM', v_topic_health_id),
            (51, 'FILL_IN_THE_BLANK', 'What _____ you _____ if you miss the bus?', 'will...do',
             'What will you do if you miss the bus?', 'Câu hỏi ĐK loại 1.', 'MEDIUM', v_topic_transportation_id),
            (51, 'FILL_IN_THE_BLANK', 'If the company _____ its service, it will lose customers.', 'does not improve',
             'If the company does not improve its service, it will lose customers.',
             'Câu ĐK loại 1, mệnh đề If (phủ định HTĐ).', 'HARD', v_topic_jobs_and_careers_id),
            (51, 'FILL_IN_THE_BLANK', 'If the new technology _____, it will revolutionize the industry.', 'succeeds',
             'If the new technology succeeds, it will revolutionize the industry.',
             'Câu ĐK loại 1, HTĐ (ngôi thứ 3 số ít).', 'HARD', v_topic_technology_id),
            (51, 'FILL_IN_THE_BLANK', 'If we _____ the environment, future generations will suffer.', 'do not protect',
             'If we do not protect the environment, future generations will suffer.', 'Câu ĐK loại 1 (phủ định HTĐ).',
             'HARD', v_topic_environment_id),

            -- Type: REARRANGE
            (51, 'REARRANGE', 'rains / it / if / stay / home / we / will', NULL, 'If it rains, we will stay home.',
             'Sắp xếp câu ĐK loại 1.', 'EASY', v_topic_weather_id),
            (51, 'REARRANGE', 'you / if / study / pass / will / you', NULL, 'If you study, you will pass.',
             'Sắp xếp câu ĐK loại 1.', 'EASY', v_topic_school_life_id),
            (51, 'REARRANGE', 'I / be / late / won''t / I / if / hurry', NULL, 'I won''t be late if I hurry.',
             'Sắp xếp câu ĐK loại 1 (phủ định).', 'EASY', v_topic_daily_routines_id),
            (51, 'REARRANGE', 'what / you / do / will / fails / the / if / plan', NULL,
             'What will you do if the plan fails?', 'Sắp xếp câu hỏi ĐK loại 1.', 'MEDIUM', v_topic_future_plans_id),
            (51, 'REARRANGE', 'if / money / I / enough / have / buy / will / car / a / I', NULL,
             'If I have enough money, I will buy a car.', 'Sắp xếp câu ĐK loại 1.', 'MEDIUM', v_topic_shopping_id),
            (51, 'REARRANGE', 'you / call / me / need / help / if / you / should', NULL,
             'You should call me if you need help.', 'Sắp xếp câu ĐK loại 1 (dùng ''should'' thay ''will'').', 'MEDIUM',
             v_topic_family_id),
            (51, 'REARRANGE', 'the / environment / if / we / (not) / protect / will / suffer / we', NULL,
             'If we do not protect the environment, we will suffer.', 'Sắp xếp câu ĐK loại 1 (phủ định).', 'HARD',
             v_topic_environment_id),
            (51, 'REARRANGE', 'if / the / accepts / job / she / have / to / move / will / she', NULL,
             'If she accepts the job, she will have to move.', 'Sắp xếp câu ĐK loại 1.', 'HARD',
             v_topic_jobs_and_careers_id),
            (51, 'REARRANGE', 'unless / stop / pollution / we / increase / problems / health / will', NULL,
             'Unless we stop pollution, health problems will increase.', 'Sắp xếp câu (dùng ''Unless'').', 'HARD',
             v_topic_environment_id),

            -- Type: COMPLETE_THE_SENTENCE
            (51, 'COMPLETE_THE_SENTENCE', 'If / I / be / free / I / call / you', NULL, 'If I am free, I will call you.',
             'Hoàn thành câu ĐK loại 1 (dùng ''be'').', 'EASY', v_topic_daily_routines_id),
            (51, 'COMPLETE_THE_SENTENCE', 'She / be / angry / if / you / be / late', NULL,
             'She will be angry if you are late.', 'Hoàn thành câu ĐK loại 1.', 'EASY', v_topic_family_id),
            (51, 'COMPLETE_THE_SENTENCE', 'If / it / be / sunny / we / go / beach', NULL,
             'If it is sunny, we will go to the beach.', 'Hoàn thành câu ĐK loại 1.', 'EASY', v_topic_weather_id),
            (51, 'COMPLETE_THE_SENTENCE', 'If / you / (not) / eat / breakfast / you / feel / hungry', NULL,
             'If you do not eat breakfast, you will feel hungry.', 'Hoàn thành câu ĐK loại 1 (phủ định).', 'MEDIUM',
             v_topic_health_id),
            (51, 'COMPLETE_THE_SENTENCE', 'He / (not) / get / promotion / if / he / (not) / work / harder', NULL,
             'He will not get the promotion if he does not work harder.', 'Hoàn thành câu ĐK loại 1 (phủ định 2 vế).',
             'MEDIUM', v_topic_jobs_and_careers_id),
            (51, 'COMPLETE_THE_SENTENCE', 'If / they / (not) / arrive / soon / we / leave / without / them', NULL,
             'If they do not arrive soon, we will leave without them.', 'Hoàn thành câu ĐK loại 1 (phủ định).',
             'MEDIUM', v_topic_travel_id),
            (51, 'COMPLETE_THE_SENTENCE', 'If / the / government / invest / in / technology / the / economy / improve',
             NULL, 'If the government invests in technology, the economy will improve.', 'Hoàn thành câu ĐK loại 1.',
             'HARD', v_topic_technology_id),
            (51, 'COMPLETE_THE_SENTENCE', 'The / company / go / bankrupt / if / it / (not) / find / new / investors',
             NULL, 'The company will go bankrupt if it does not find new investors.', 'Hoàn thành câu ĐK loại 1.',
             'HARD', v_topic_jobs_and_careers_id),
            (51, 'COMPLETE_THE_SENTENCE', 'You / can / borrow / my / laptop / if / you / promise / be / careful', NULL,
             'You can borrow my laptop if you promise to be careful.', 'Hoàn thành câu ĐK loại 1 (dùng ''can'').',
             'HARD', v_topic_technology_id),

            -- Type: REWRITE_THE_SENTENCE
            (51, 'REWRITE_THE_SENTENCE', 'Study hard, or you will fail the exam.', 'If you...',
             'If you do not study hard, you will fail the exam.', 'Viết lại câu ĐK loại 1.', 'EASY',
             v_topic_school_life_id),
            (51, 'REWRITE_THE_SENTENCE', 'We must hurry. We will miss the train.', 'If we...',
             'If we do not hurry, we will miss the train.', 'Viết lại câu ĐK loại 1.', 'EASY',
             v_topic_transportation_id),
            (51, 'REWRITE_THE_SENTENCE', 'Don''t be late, or you will miss the show.', 'If you...',
             'If you are late, you will miss the show.', 'Viết lại câu ĐK loại 1.', 'EASY', v_topic_entertainment_id),
            (51, 'REWRITE_THE_SENTENCE', 'You need to practice more to get better.', 'If you...',
             'If you practice more, you will get better.', 'Viết lại câu ĐK loại 1.', 'MEDIUM', v_topic_sports_id),
            (51, 'REWRITE_THE_SENTENCE', 'You won''t pass the exam without studying.', 'Unless you...',
             'Unless you study, you will not pass the exam.', 'Viết lại câu (dùng ''Unless'').', 'MEDIUM',
             v_topic_school_life_id),
            (51, 'REWRITE_THE_SENTENCE', 'You should see a doctor because you look sick.', 'If you...',
             'If you feel sick, you should see a doctor.', 'Viết lại câu ĐK loại 1 (dùng ''should'').', 'MEDIUM',
             v_topic_health_id),
            (51, 'REWRITE_THE_SENTENCE', 'We must protect animals, or they will go extinct.', 'If we...',
             'If we do not protect animals, they will go extinct.', 'Viết lại câu ĐK loại 1.', 'HARD',
             v_topic_animals_id),
            (51, 'REWRITE_THE_SENTENCE', 'You can''t enter the system if you don''t have a password.', 'Unless you...',
             'Unless you have a password, you cannot enter the system.', 'Viết lại câu (dùng ''Unless'').', 'HARD',
             v_topic_technology_id),
            (51, 'REWRITE_THE_SENTENCE', 'Taking this medicine will make you feel better.', 'If you...',
             'If you take this medicine, you will feel better.', 'Viết lại câu ĐK loại 1.', 'HARD', v_topic_health_id),

            -- =================================================================================
            -- Grammar ID: 52 - Câu Điều Kiện Loại 2 (If + V2/ed, S + would + V)
            -- =================================================================================

            -- Type: FILL_IN_THE_BLANK
            (52, 'FILL_IN_THE_BLANK', 'If I _____ you, I would stop.', 'be', 'If I were you, I would stop.',
             'Câu ĐK loại 2 (dùng ''were'' cho mọi ngôi).', 'EASY', v_topic_health_id),
            (52, 'FILL_IN_THE_BLANK', 'If I _____ more money, I would buy a new car.', 'have',
             'If I had more money, I would buy a new car.', 'Câu ĐK loại 2 (QKĐ của ''have'').', 'EASY',
             v_topic_shopping_id),
            (52, 'FILL_IN_THE_BLANK', 'What _____ you _____ if you won the lottery?', 'would...do',
             'What would you do if you won the lottery?', 'Câu hỏi ĐK loại 2.', 'EASY', v_topic_future_plans_id),
            (52, 'FILL_IN_THE_BLANK', 'If he _____ the answer, he would tell us.', 'know',
             'If he knew the answer, he would tell us.', 'Câu ĐK loại 2 (QKĐ của ''know'').', 'MEDIUM',
             v_topic_school_life_id),
            (52, 'FILL_IN_THE_BLANK', 'I _____ more if I didn''t have to work.', 'would travel',
             'I would travel more if I didn''t have to work.', 'Câu ĐK loại 2, mệnh đề chính.', 'MEDIUM',
             v_topic_travel_id),
            (52, 'FILL_IN_THE_BLANK', 'If she _____ so busy, she would join us.', 'be not',
             'If she were not so busy, she would join us.', 'Câu ĐK loại 2 (phủ định, ''were not'').', 'MEDIUM',
             v_topic_jobs_and_careers_id),
            (52, 'FILL_IN_THE_BLANK', 'If the company _____ more, it would be more successful.', 'invest',
             'If the company invested more, it would be more successful.', 'Câu ĐK loại 2 (QKĐ).', 'HARD',
             v_topic_jobs_and_careers_id),
            (52, 'FILL_IN_THE_BLANK', 'If I _____ speak French, I would apply for that job.', 'can',
             'If I could speak French, I would apply for that job.', 'Câu ĐK loại 2 (dùng ''could'').', 'HARD',
             v_topic_jobs_and_careers_id),
            (52, 'FILL_IN_THE_BLANK', 'They _____ in this situation if they were more careful.', 'would not be',
             'They would not be in this situation if they were more careful.',
             'Câu ĐK loại 2, mệnh đề chính (phủ định).', 'HARD', v_topic_news_and_media_id),

            -- Type: REARRANGE
            (52, 'REARRANGE', 'I / if / were / rich / I / would / travel', NULL, 'If I were rich, I would travel.',
             'Sắp xếp câu ĐK loại 2.', 'EASY', v_topic_travel_id),
            (52, 'REARRANGE', 'he / study / harder / would / pass / if / he', NULL,
             'If he studied harder, he would pass.', 'Sắp xếp câu ĐK loại 2.', 'EASY', v_topic_school_life_id),
            (52, 'REARRANGE', 'if / you / were / I / I / (not) / do / would / that', NULL,
             'If I were you, I would not do that.', 'Sắp xếp câu ĐK loại 2 (lời khuyên).', 'EASY',
             v_topic_daily_routines_id),
            (52, 'REARRANGE', 'if / had / we / more / time / would / we / visit / museum / the', NULL,
             'If we had more time, we would visit the museum.', 'Sắp xếp câu ĐK loại 2.', 'MEDIUM', v_topic_culture_id),
            (52, 'REARRANGE', 'she / call / would / him / she / if / number / his / knew', NULL,
             'She would call him if she knew his number.', 'Sắp xếp câu ĐK loại 2.', 'MEDIUM', v_topic_family_id),
            (52, 'REARRANGE', 'they / live / if / would / where / they / choose / could', NULL,
             'Where would they live if they could choose?', 'Sắp xếp câu hỏi ĐK loại 2.', 'MEDIUM', v_topic_travel_id),
            (52, 'REARRANGE', 'if / I / a / car / had / I / (not) / take / would / the / bus / work / to', NULL,
             'If I had a car, I would not take the bus to work.', 'Sắp xếp câu ĐK loại 2 (phủ định).', 'HARD',
             v_topic_transportation_id),
            (52, 'REARRANGE', 'the / would / healthier / be / if / pollution / there / less / were / world', NULL,
             'The world would be healthier if there were less pollution.', 'Sắp xếp câu ĐK loại 2.', 'HARD',
             v_topic_environment_id),
            (52, 'REARRANGE', 'if / he / CEO / the / were / he / changes / make / big / would', NULL,
             'If he were the CEO, he would make big changes.', 'Sắp xếp câu ĐK loại 2.', 'HARD',
             v_topic_jobs_and_careers_id),

            -- Type: COMPLETE_THE_SENTENCE
            (52, 'COMPLETE_THE_SENTENCE', 'If / I / be / you / I / apologize', NULL,
             'If I were you, I would apologize.', 'Hoàn thành câu ĐK loại 2 (lời khuyên).', 'EASY', v_topic_family_id),
            (52, 'COMPLETE_THE_SENTENCE', 'If / he / have / wings / he / fly', NULL, 'If he had wings, he would fly.',
             'Hoàn thành câu ĐK loại 2 (giả định).', 'EASY', v_topic_animals_id),
            (52, 'COMPLETE_THE_SENTENCE', 'She / be / happier / if / she / live / in / the / country', NULL,
             'She would be happier if she lived in the country.', 'Hoàn thành câu ĐK loại 2.', 'EASY',
             v_topic_family_id),
            (52, 'COMPLETE_THE_SENTENCE', 'If / I / (not) / have / job / I / (not) / know / what / to / do', NULL,
             'If I did not have a job, I would not know what to do.', 'Hoàn thành câu ĐK loại 2 (phủ định).', 'MEDIUM',
             v_topic_jobs_and_careers_id),
            (52, 'COMPLETE_THE_SENTENCE', 'We / buy / that / house / if / it / be / cheaper', NULL,
             'We would buy that house if it were cheaper.', 'Hoàn thành câu ĐK loại 2.', 'MEDIUM', v_topic_shopping_id),
            (52, 'COMPLETE_THE_SENTENCE', 'If / people / (not) / use / cars / there / be / less / pollution', NULL,
             'If people did not use cars, there would be less pollution.', 'Hoàn thành câu ĐK loại 2 (phủ định).',
             'MEDIUM', v_topic_environment_id),
            (52, 'COMPLETE_THE_SENTENCE', 'If / I / be / the / president / I / try / to / reduce / poverty', NULL,
             'If I were the president, I would try to reduce poverty.', 'Hoàn thành câu ĐK loại 2.', 'HARD',
             v_topic_news_and_media_id),
            (52, 'COMPLETE_THE_SENTENCE', 'The / company / save / money / if / it / use / less / energy', NULL,
             'The company would save money if it used less energy.', 'Hoàn thành câu ĐK loại 2.', 'HARD',
             v_topic_jobs_and_careers_id),
            (52, 'COMPLETE_THE_SENTENCE', 'He / could / be / a / great / athlete / if / he / train / properly', NULL,
             'He could be a great athlete if he trained properly.', 'Hoàn thành câu ĐK loại 2 (dùng ''could'').',
             'HARD', v_topic_sports_id),

            -- Type: REWRITE_THE_SENTENCE
            (52, 'REWRITE_THE_SENTENCE', 'I am not you, so I cannot help him.', 'If I...',
             'If I were you, I could help him.', 'Viết lại câu ĐK loại 2.', 'EASY', v_topic_family_id),
            (52, 'REWRITE_THE_SENTENCE', 'He doesn''t have money, so he can''t buy a car.', 'If he...',
             'If he had money, he could buy a car.', 'Viết lại câu ĐK loại 2.', 'EASY', v_topic_shopping_id),
            (52, 'REWRITE_THE_SENTENCE', 'I advise you to stop smoking.', 'If I...',
             'If I were you, I would stop smoking.', 'Viết lại câu ĐK loại 2 (lời khuyên).', 'EASY', v_topic_health_id),
            (52, 'REWRITE_THE_SENTENCE', 'She doesn''t know the truth, so she isn''t angry.', 'If she...',
             'If she knew the truth, she would be angry.', 'Viết lại câu ĐK loại 2.', 'MEDIUM',
             v_topic_news_and_media_id),
            (52, 'REWRITE_THE_SENTENCE', 'I don''t live near the beach, so I don''t swim every day.', 'If I...',
             'If I lived near the beach, I would swim every day.', 'Viết lại câu ĐK loại 2.', 'MEDIUM',
             v_topic_hobbies_id),
            (52, 'REWRITE_THE_SENTENCE', 'He is busy, so he can''t join the party.', 'If he...',
             'If he were not busy, he could join the party.', 'Viết lại câu ĐK loại 2 (phủ định).', 'MEDIUM',
             v_topic_entertainment_id),
            (52, 'REWRITE_THE_SENTENCE', 'We don''t have a good strategy, so we are losing.', 'If we...',
             'If we had a good strategy, we would not be losing.', 'Viết lại câu ĐK loại 2.', 'HARD',
             v_topic_sports_id),
            (52, 'REWRITE_THE_SENTENCE', 'I am not a technology expert, so I can''t fix your laptop.', 'If I...',
             'If I were a technology expert, I could fix your laptop.', 'Viết lại câu ĐK loại 2.', 'HARD',
             v_topic_technology_id),
            (52, 'REWRITE_THE_SENTENCE', 'The air is polluted because we burn fossil fuels.', 'If we...',
             'If we did not burn fossil fuels, the air would not be polluted.', 'Viết lại câu ĐK loại 2.', 'HARD',
             v_topic_environment_id),

            -- =================================================================================
            -- Grammar ID: 53 - Câu Điều Kiện Loại 3 (If + had V3, S + would have V3)
            -- =================================================================================

            -- Type: FILL_IN_THE_BLANK
            (53, 'FILL_IN_THE_BLANK', 'If I _____ harder, I would have passed the exam.', 'study',
             'If I had studied harder, I would have passed the exam.', 'Câu ĐK loại 3, mệnh đề If (QKHT).', 'EASY',
             v_topic_school_life_id),
            (53, 'FILL_IN_THE_BLANK', 'She _____ if you had invited her.', 'would have come',
             'She would have come if you had invited her.', 'Câu ĐK loại 3, mệnh đề chính.', 'EASY',
             v_topic_entertainment_id),
            (53, 'FILL_IN_THE_BLANK', 'If it _____, we would have played outside.', 'had not rained',
             'If it had not rained, we would have played outside.', 'Câu ĐK loại 3, mệnh đề If (phủ định).', 'EASY',
             v_topic_weather_id),
            (53, 'FILL_IN_THE_BLANK', 'If I _____ you were sick, I would have visited you.', 'know',
             'If I had known you were sick, I would have visited you.', 'Câu ĐK loại 3, mệnh đề If (QKHT).', 'MEDIUM',
             v_topic_health_id),
            (53, 'FILL_IN_THE_BLANK', 'They _____ the train if they had left earlier.', 'would not have missed',
             'They would not have missed the train if they had left earlier.',
             'Câu ĐK loại 3, mệnh đề chính (phủ định).', 'MEDIUM', v_topic_transportation_id),
            (53, 'FILL_IN_THE_BLANK', 'What _____ you _____ if you had seen him?', 'would...have done',
             'What would you have done if you had seen him?', 'Câu hỏi ĐK loại 3.', 'MEDIUM',
             v_topic_daily_routines_id),
            (53, 'FILL_IN_THE_BLANK', 'If the company _____ more careful, the accident wouldn''t have happened.', 'be',
             'If the company had been more careful, the accident wouldn''t have happened.',
             'Câu ĐK loại 3, mệnh đề If (QKHT của ''be'').', 'HARD', v_topic_jobs_and_careers_id),
            (53, 'FILL_IN_THE_BLANK', 'She _____ the promotion if she had performed better.', 'could have gotten',
             'She could have gotten the promotion if she had performed better.',
             'Câu ĐK loại 3, mệnh đề chính (dùng ''could'').', 'HARD', v_topic_jobs_and_careers_id),
            (53, 'FILL_IN_THE_BLANK', 'If the government _____ sooner, the crisis might have been avoided.', 'act',
             'If the government had acted sooner, the crisis might have been avoided.',
             'Câu ĐK loại 3 (dùng ''might'').', 'HARD', v_topic_news_and_media_id),

            -- Type: REARRANGE
            (53, 'REARRANGE', 'I / passed / have / would / if / studied / I / had', NULL,
             'I would have passed if I had studied.', 'Sắp xếp câu ĐK loại 3.', 'EASY', v_topic_school_life_id),
            (53, 'REARRANGE', 'if / she / known / had / she / come / would / have', NULL,
             'If she had known, she would have come.', 'Sắp xếp câu ĐK loại 3.', 'EASY', v_topic_daily_routines_id),
            (53, 'REARRANGE', 'we / (not) / lost / have / would / if / we / played / had / better', NULL,
             'We would not have lost if we had played better.', 'Sắp xếp câu ĐK loại 3 (phủ định).', 'EASY',
             v_topic_sports_id),
            (53, 'REARRANGE', 'if / I / your / email / had / seen / I / replied / have / would', NULL,
             'If I had seen your email, I would have replied.', 'Sắp xếp câu ĐK loại 3.', 'MEDIUM',
             v_topic_jobs_and_careers_id),
            (53, 'REARRANGE', 'they / the / missed / (not) / have / would / flight / if / they / hurried / had', NULL,
             'They would not have missed the flight if they had hurried.', 'Sắp xếp câu ĐK loại 3.', 'MEDIUM',
             v_topic_travel_id),
            (53, 'REARRANGE', 'what / done / have / you / would / if / failed / had / you', NULL,
             'What would you have done if you had failed?', 'Sắp xếp câu hỏi ĐK loại 3.', 'MEDIUM',
             v_topic_school_life_id),
            (53, 'REARRANGE', 'if / the / warned / had / police / them / they / (not) / gone / have / would / there',
             NULL, 'If the police had warned them, they would not have gone there.', 'Sắp xếp câu ĐK loại 3.', 'HARD',
             v_topic_news_and_media_id),
            (53, 'REARRANGE',
             'the / accident / happened / (not) / have / would / if / driver / been / had / careful / more / the', NULL,
             'The accident would not have happened if the driver had been more careful.', 'Sắp xếp câu ĐK loại 3.',
             'HARD', v_topic_transportation_id),
            (53, 'REARRANGE',
             'if / he / (not) / invested / had / that / money / he / (not) / lost / have / would / everything', NULL,
             'If he had not invested that money, he would not have lost everything.',
             'Sắp xếp câu ĐK loại 3 (phủ định).', 'HARD', v_topic_shopping_id),

            -- Type: COMPLETE_THE_SENTENCE
            (53, 'COMPLETE_THE_SENTENCE', 'If / I / know / that / I / (not) / go', NULL,
             'If I had known that, I would not have gone.', 'Hoàn thành câu ĐK loại 3.', 'EASY',
             v_topic_daily_routines_id),
            (53, 'COMPLETE_THE_SENTENCE', 'She / pass / if / she / study', NULL,
             'She would have passed if she had studied.', 'Hoàn thành câu ĐK loại 3.', 'EASY', v_topic_school_life_id),
            (53, 'COMPLETE_THE_SENTENCE', 'If / he / ask / me / I / help / him', NULL,
             'If he had asked me, I would have helped him.', 'Hoàn thành câu ĐK loại 3.', 'EASY', v_topic_family_id),
            (53, 'COMPLETE_THE_SENTENCE', 'If / we / (not) / take / wrong / turn / we / (not) / get / lost', NULL,
             'If we had not taken the wrong turn, we would not have gotten lost.',
             'Hoàn thành câu ĐK loại 3 (phủ định).', 'MEDIUM', v_topic_travel_id),
            (53, 'COMPLETE_THE_SENTENCE', 'He / (not) / be / tired / if / he / sleep / more / last / night', NULL,
             'He would not have been tired if he had slept more last night.', 'Hoàn thành câu ĐK loại 3.', 'MEDIUM',
             v_topic_health_id),
            (53, 'COMPLETE_THE_SENTENCE', 'I / buy / the / ticket / if / it / (not) / be / sold / out', NULL,
             'I would have bought the ticket if it had not been sold out.', 'Hoàn thành câu ĐK loại 3 (bị động).',
             'MEDIUM', v_topic_entertainment_id),
            (53, 'COMPLETE_THE_SENTENCE', 'If / the / company / accept / his / proposal / he / be / very / successful',
             NULL, 'If the company had accepted his proposal, he would have been very successful.',
             'Hoàn thành câu ĐK loại 3.', 'HARD', v_topic_jobs_and_careers_id),
            (53, 'COMPLETE_THE_SENTENCE',
             'The / environmental / damage / could / be / prevented / if / people / act / responsibly', NULL,
             'The environmental damage could have been prevented if people had acted responsibly.',
             'Hoàn thành câu ĐK loại 3 (dùng ''could'').', 'HARD', v_topic_environment_id),
            (53, 'COMPLETE_THE_SENTENCE',
             'If / the / technology / be / available / then / they / solve / the / problem', NULL,
             'If the technology had been available then, they would have solved the problem.',
             'Hoàn thành câu ĐK loại 3.', 'HARD', v_topic_technology_id),

            -- Type: REWRITE_THE_SENTENCE
            (53, 'REWRITE_THE_SENTENCE', 'I didn''t study, so I failed the exam.', 'If I...',
             'If I had studied, I would not have failed the exam.', 'Viết lại câu ĐK loại 3.', 'EASY',
             v_topic_school_life_id),
            (53, 'REWRITE_THE_SENTENCE', 'She didn''t invite me, so I didn''t come.', 'If she...',
             'If she had invited me, I would have come.', 'Viết lại câu ĐK loại 3.', 'EASY', v_topic_entertainment_id),
            (53, 'REWRITE_THE_SENTENCE', 'It rained, so we didn''t go out.', 'If it...',
             'If it had not rained, we would have gone out.', 'Viết lại câu ĐK loại 3.', 'EASY', v_topic_weather_id),
            (53, 'REWRITE_THE_SENTENCE', 'He drove too fast, so he had an accident.', 'If he...',
             'If he had not driven too fast, he would not have had an accident.', 'Viết lại câu ĐK loại 3.', 'MEDIUM',
             v_topic_transportation_id),
            (53, 'REWRITE_THE_SENTENCE', 'I didn''t know you were in the hospital, so I didn''t visit you.', 'If I...',
             'If I had known you were in the hospital, I would have visited you.', 'Viết lại câu ĐK loại 3.', 'MEDIUM',
             v_topic_health_id),
            (53, 'REWRITE_THE_SENTENCE', 'We lost the game because we played badly.', 'We would not...',
             'We would not have lost the game if we had played better.', 'Viết lại câu ĐK loại 3.', 'MEDIUM',
             v_topic_sports_id),
            (53, 'REWRITE_THE_SENTENCE', 'He didn''t get the job because he was late for the interview.', 'He might...',
             'He might have gotten the job if he had not been late for the interview.',
             'Viết lại câu ĐK loại 3 (dùng ''might'').', 'HARD', v_topic_jobs_and_careers_id),
            (53, 'REWRITE_THE_SENTENCE', 'The company didn''t invest in new tech, so it lost its market share.',
             'If the company...', 'If the company had invested in new tech, it would not have lost its market share.',
             'Viết lại câu ĐK loại 3.', 'HARD', v_topic_technology_id),
            (53, 'REWRITE_THE_SENTENCE', 'The crisis happened because the government ignored the warnings.',
             'The crisis would not...',
             'The crisis would not have happened if the government had not ignored the warnings.',
             'Viết lại câu ĐK loại 3.', 'HARD', v_topic_news_and_media_id),

            -- =================================================================================
            -- Grammar ID: 54 - Câu Điều Kiện Hỗn Hợp (Mixed)
            -- =================================================================================

            -- Type: FILL_IN_THE_BLANK
            (54, 'FILL_IN_THE_BLANK', 'If I _____ harder, I would be a doctor now. (3->2)', 'study',
             'If I had studied harder, I would be a doctor now.',
             'ĐK Hỗn hợp (3->2): QKHT (had studied), would + V (would be).', 'EASY', v_topic_jobs_and_careers_id),
            (54, 'FILL_IN_THE_BLANK', 'If you _____ the map, we wouldn''t be lost now. (3->2)', 'take',
             'If you had taken the map, we wouldn''t be lost now.',
             'ĐK Hỗn hợp (3->2): QKHT (had taken), would + V (wouldn''t be).', 'EASY', v_topic_travel_id),
            (54, 'FILL_IN_THE_BLANK', 'If I _____ rich, I would have bought that car. (2->3)', 'be',
             'If I were rich, I would have bought that car.',
             'ĐK Hỗn hợp (2->3): QKĐ (were), would have V3 (would have bought).', 'EASY', v_topic_shopping_id),
            (54, 'FILL_IN_THE_BLANK', 'If he _____ her, she wouldn''t be alive now. (3->2)', 'had not saved',
             'If he had not saved her, she wouldn''t be alive now.',
             'ĐK Hỗn hợp (3->2): QKHT (had not saved), would + V (wouldn''t be).', 'MEDIUM', v_topic_health_id),
            (54, 'FILL_IN_THE_BLANK', 'I _____ in debt now if I had bought that house. (3->2)', 'would be',
             'I would be in debt now if I had bought that house.', 'ĐK Hỗn hợp (3->2): Mệnh đề chính (would be).',
             'MEDIUM', v_topic_shopping_id),
            (54, 'FILL_IN_THE_BLANK', 'If I _____ afraid of heights, I would have tried bungee jumping. (2->3)',
             'be not', 'If I were not afraid of heights, I would have tried bungee jumping.',
             'ĐK Hỗn hợp (2->3): QKĐ (were not).', 'MEDIUM', v_topic_hobbies_id),
            (54, 'FILL_IN_THE_BLANK', 'If the company _____ in that tech, it would be the market leader now. (3->2)',
             'invest', 'If the company had invested in that tech, it would be the market leader now.',
             'ĐK Hỗn hợp (3->2): QKHT (had invested).', 'HARD', v_topic_technology_id),
            (54, 'FILL_IN_THE_BLANK', 'If he _____ more ambitious, he would have applied for the promotion. (2->3)',
             'be', 'If he were more ambitious, he would have applied for the promotion.',
             'ĐK Hỗn hợp (2->3): QKĐ (were).', 'HARD', v_topic_jobs_and_careers_id),
            (54, 'FILL_IN_THE_BLANK', 'If I _____ to your advice, I wouldn''t be in this mess now. (3->2)', 'listen',
             'If I had listened to your advice, I wouldn''t be in this mess now.',
             'ĐK Hỗn hợp (3->2): QKHT (had listened).', 'HARD', v_topic_family_id),

            -- Type: REARRANGE
            (54, 'REARRANGE', 'if / I / eaten / breakfast / had / I / (not) / be / would / hungry / now', NULL,
             'If I had eaten breakfast, I would not be hungry now.', 'Sắp xếp câu ĐK Hỗn hợp (3->2).', 'EASY',
             v_topic_food_and_drinks_id),
            (54, 'REARRANGE', 'she / be / would / here / now / if / she / (not) / missed / had / flight / the', NULL,
             'She would be here now if she had not missed the flight.', 'Sắp xếp câu ĐK Hỗn hợp (3->2).', 'EASY',
             v_topic_travel_id),
            (54, 'REARRANGE', 'if / I / you / were / I / (not) / have / would / said / that', NULL,
             'If I were you, I would not have said that.', 'Sắp xếp câu ĐK Hỗn hợp (2->3).', 'EASY', v_topic_family_id),
            (54, 'REARRANGE', 'if / I / harder / studied / had / I / better / job / a / have / would / now', NULL,
             'If I had studied harder, I would have a better job now.', 'Sắp xếp câu ĐK Hỗn hợp (3->2).', 'MEDIUM',
             v_topic_jobs_and_careers_id),
            (54, 'REARRANGE', 'if / he / careful / more / were / he / (not) / have / would / accident / the / had',
             NULL, 'If he were more careful, he would not have had the accident.', 'Sắp xếp câu ĐK Hỗn hợp (2->3).',
             'MEDIUM', v_topic_transportation_id),
            (54, 'REARRANGE', 'they / (not) / be / would / in / trouble / if / they / followed / had / rules / the',
             NULL, 'They would not be in trouble (now) if they had followed the rules.',
             'Sắp xếp câu ĐK Hỗn hợp (3->2).', 'MEDIUM', v_topic_daily_routines_id),
            (54, 'REARRANGE',
             'if / company / the / adapted / had / quicker / it / be / would / competitive / more / now', NULL,
             'If the company had adapted quicker, it would be more competitive now.', 'Sắp xếp câu ĐK Hỗn hợp (3->2).',
             'HARD', v_topic_jobs_and_careers_id),
            (54, 'REARRANGE',
             'if / she / (not) / be / were / shy / so / she / have / would / presentation / the / given', NULL,
             'If she were not so shy, she would have given the presentation.', 'Sắp xếp câu ĐK Hỗn hợp (2->3).', 'HARD',
             v_topic_entertainment_id),
            (54, 'REARRANGE',
             'if / he / (not) / spent / had / all / money / his / he / poor / (not) / be / would / now', NULL,
             'If he had not spent all his money, he would not be poor now.', 'Sắp xếp câu ĐK Hỗn hợp (3->2).', 'HARD',
             v_topic_shopping_id),

            -- Type: COMPLETE_THE_SENTENCE
            (54, 'COMPLETE_THE_SENTENCE', 'If / I / sleep / more / last / night / I / (not) / be / tired / now', NULL,
             'If I had slept more last night, I would not be tired now.', 'Hoàn thành câu ĐK Hỗn hợp (3->2).', 'EASY',
             v_topic_health_id),
            (54, 'COMPLETE_THE_SENTENCE', 'If / I / be / you / I / (not) / buy / that / yesterday', NULL,
             'If I were you, I would not have bought that yesterday.', 'Hoàn thành câu ĐK Hỗn hợp (2->3).', 'EASY',
             v_topic_shopping_id),
            (54, 'COMPLETE_THE_SENTENCE', 'If / he / take / the / job / he / be / rich / now', NULL,
             'If he had taken the job, he would be rich now.', 'Hoàn thành câu ĐK Hỗn hợp (3->2).', 'EASY',
             v_topic_jobs_and_careers_id),
            (54, 'COMPLETE_THE_SENTENCE', 'If / she / (not) / move / away / we / still / be / friends / now', NULL,
             'If she had not moved away, we would still be friends now.', 'Hoàn thành câu ĐK Hỗn hợp (3->2).', 'MEDIUM',
             v_topic_family_id),
            (54, 'COMPLETE_THE_SENTENCE', 'If / he / speak / English / he / get / the / job / last / week', NULL,
             'If he spoke English, he would have gotten the job last week.', 'Hoàn thành câu ĐK Hỗn hợp (2->3).',
             'MEDIUM', v_topic_jobs_and_careers_id),
            (54, 'COMPLETE_THE_SENTENCE', 'If / I / (not) / be / so / busy / I / go / to / the / party / last / night',
             NULL, 'If I were not so busy, I would have gone to the party last night.',
             'Hoàn thành câu ĐK Hỗn hợp (2->3).', 'MEDIUM', v_topic_entertainment_id),
            (54, 'COMPLETE_THE_SENTENCE',
             'If / I / (not) / waste / my / time / in / college / I / have / better / career / now', NULL,
             'If I had not wasted my time in college, I would have a better career now.',
             'Hoàn thành câu ĐK Hỗn hợp (3->2).', 'HARD', v_topic_jobs_and_careers_id),
            (54, 'COMPLETE_THE_SENTENCE',
             'If / the / software / be / better / designed / it / (not) / crash / yesterday', NULL,
             'If the software were better designed, it would not have crashed yesterday.',
             'Hoàn thành câu ĐK Hỗn hợp (2->3).', 'HARD', v_topic_technology_id),
            (54, 'COMPLETE_THE_SENTENCE',
             'If / the / government / invest / in / infrastructure / last / year / the / economy / be / stronger / today',
             NULL, 'If the government had invested in infrastructure last year, the economy would be stronger today.',
             'Hoàn thành câu ĐK Hỗn hợp (3->2).', 'HARD', v_topic_news_and_media_id),

            -- Type: REWRITE_THE_SENTENCE
            (54, 'REWRITE_THE_SENTENCE', 'I didn''t study, so I''m not a lawyer now.', 'If I...',
             'If I had studied, I would be a lawyer now.', 'Viết lại câu ĐK Hỗn hợp (3->2).', 'EASY',
             v_topic_jobs_and_careers_id),
            (54, 'REWRITE_THE_SENTENCE', 'He missed the bus, so he is late for work (now).', 'If he...',
             'If he had not missed the bus, he would not be late for work now.', 'Viết lại câu ĐK Hỗn hợp (3->2).',
             'EASY', v_topic_transportation_id),
            (54, 'REWRITE_THE_SENTENCE', 'I''m not you, so I didn''t tell him the truth (yesterday).', 'If I...',
             'If I were you, I would not have told him the truth.', 'Viết lại câu ĐK Hỗn hợp (2->3).', 'EASY',
             v_topic_family_id),
            (54, 'REWRITE_THE_SENTENCE', 'I ate too much last night, so I feel sick now.', 'If I...',
             'If I had not eaten too much last night, I would not feel sick now.', 'Viết lại câu ĐK Hỗn hợp (3->2).',
             'MEDIUM', v_topic_health_id),
            (54, 'REWRITE_THE_SENTENCE', 'He isn''t rich, so he didn''t buy the yacht.', 'If he...',
             'If he were rich, he would have bought the yacht.', 'Viết lại câu ĐK Hỗn hợp (2->3).', 'MEDIUM',
             v_topic_shopping_id),
            (54, 'REWRITE_THE_SENTENCE', 'She didn''t take her medicine, so she is still ill.', 'If she...',
             'If she had taken her medicine, she would not be ill now.', 'Viết lại câu ĐK Hỗn hợp (3->2).', 'MEDIUM',
             v_topic_health_id),
            (54, 'REWRITE_THE_SENTENCE', 'The company didn''t innovate, so it isn''t competitive today.',
             'If the company...', 'If the company had innovated, it would be competitive today.',
             'Viết lại câu ĐK Hỗn hợp (3->2).', 'HARD', v_topic_jobs_and_careers_id),
            (54, 'REWRITE_THE_SENTENCE', 'He is not a good leader, so the team failed the project (last month).',
             'If he...', 'If he were a good leader, the team would not have failed the project.',
             'Viết lại câu ĐK Hỗn hợp (2->3).', 'HARD', v_topic_sports_id),
            (54, 'REWRITE_THE_SENTENCE', 'I didn''t listen to the warning, so I am in this dangerous situation now.',
             'If I...', 'If I had listened to the warning, I would not be in this dangerous situation now.',
             'Viết lại câu ĐK Hỗn hợp (3->2).', 'HARD', v_topic_environment_id),

            -- =================================================================================
            -- Grammar ID: 55 - Câu Điều Kiện - Biến thể & Đảo ngữ (Unless, Inversions)
            -- =================================================================================

            -- Type: FILL_IN_THE_BLANK
            (55, 'FILL_IN_THE_BLANK', 'I won''t go _____ you come with me.', 'unless',
             'I won''t go unless you come with me.', 'Biến thể (Unless = If...not).', 'EASY', v_topic_future_plans_id),
            (55, 'FILL_IN_THE_BLANK', '_____ you need help, please ask.', 'Should', 'Should you need help, please ask.',
             'Đảo ngữ loại 1.', 'EASY', v_topic_daily_routines_id),
            (55, 'FILL_IN_THE_BLANK', '_____ I you, I would apologize.', 'Were', 'Were I you, I would apologize.',
             'Đảo ngữ loại 2.', 'EASY', v_topic_family_id),
            (55, 'FILL_IN_THE_BLANK', '_____ I known, I would have helped.', 'Had', 'Had I known, I would have helped.',
             'Đảo ngữ loại 3.', 'MEDIUM', v_topic_family_id),
            (55, 'FILL_IN_THE_BLANK', 'The plant will die _____ you water it.', 'unless',
             'The plant will die unless you water it.', 'Biến thể (Unless).', 'MEDIUM', v_topic_environment_id),
            (55, 'FILL_IN_THE_BLANK', '_____ he to arrive now, what would you say?', 'Were',
             'Were he to arrive now, what would you say?', 'Đảo ngữ loại 2 (dạng Were + S + to V).', 'MEDIUM',
             v_topic_daily_routines_id),
            (55, 'FILL_IN_THE_BLANK', '_____ the company followed the regulations, the fine would have been avoided.',
             'Had', 'Had the company followed the regulations, the fine would have been avoided.', 'Đảo ngữ loại 3.',
             'HARD', v_topic_jobs_and_careers_id),
            (55, 'FILL_IN_THE_BLANK', 'You cannot access the system _____ you have a password.', 'unless',
             'You cannot access the system unless you have a password.', 'Biến thể (Unless).', 'HARD',
             v_topic_technology_id),
            (55, 'FILL_IN_THE_BLANK', '_____ there be any change of plans, we will notify you.', 'Should',
             'Should there be any change of plans, we will notify you.', 'Đảo ngữ loại 1 (dùng ''Should there be'').',
             'HARD', v_topic_future_plans_id),

            -- Type: REARRANGE
            (55, 'REARRANGE', 'you / go / I / won''t / unless / go', NULL, 'I won''t go unless you go.',
             'Sắp xếp câu (Unless).', 'EASY', v_topic_daily_routines_id),
            (55, 'REARRANGE', 'should / call / need / help / you / me', NULL, 'Should you need help, call me.',
             'Sắp xếp câu đảo ngữ loại 1.', 'EASY', v_topic_daily_routines_id),
            (55, 'REARRANGE', 'were / I / I / buy / car / the / would / you', NULL, 'Were I you, I would buy the car.',
             'Sắp xếp câu đảo ngữ loại 2.', 'EASY', v_topic_shopping_id),
            (55, 'REARRANGE', 'had / I / I / told / have / you / known / would', NULL,
             'Had I known, I would have told you.', 'Sắp xếp câu đảo ngữ loại 3.', 'MEDIUM', v_topic_news_and_media_id),
            (55, 'REARRANGE', 'you / you / fail / study / unless / will', NULL, 'You will fail unless you study.',
             'Sắp xếp câu (Unless).', 'MEDIUM', v_topic_school_life_id),
            (55, 'REARRANGE', 'were / she / here / she / help / would / us', NULL, 'Were she here, she would help us.',
             'Sắp xếp câu đảo ngữ loại 2.', 'MEDIUM', v_topic_family_id),
            (55, 'REARRANGE', 'had / he / harder / he / succeeded / have / would / tried', NULL,
             'Had he tried harder, he would have succeeded.', 'Sắp xếp câu đảo ngữ loại 3.', 'HARD',
             v_topic_jobs_and_careers_id),
            (55, 'REARRANGE', 'should / any / questions / you / have / (not) / do / hesitate / to / ask', NULL,
             'Should you have any questions, do not hesitate to ask.', 'Sắp xếp câu đảo ngữ loại 1.', 'HARD',
             v_topic_school_life_id),
            (55, 'REARRANGE',
             'unless / changes / policy / its / the / company / improve / (not) / will / situation / the', NULL,
             'The situation will not improve unless the company changes its policy.', 'Sắp xếp câu (Unless).', 'HARD',
             v_topic_jobs_and_careers_id),

            -- Type: COMPLETE_THE_SENTENCE
            (55, 'COMPLETE_THE_SENTENCE', 'We / play / tennis / unless / it / rain', NULL,
             'We will play tennis unless it rains.', 'Hoàn thành câu (Unless).', 'EASY', v_topic_sports_id),
            (55, 'COMPLETE_THE_SENTENCE', 'Should / you / see / him / tell / him / to / call / me', NULL,
             'Should you see him, tell him to call me.', 'Hoàn thành câu đảo ngữ loại 1.', 'EASY', v_topic_family_id),
            (55, 'COMPLETE_THE_SENTENCE', 'Were / I / rich / I / travel / the / world', NULL,
             'Were I rich, I would travel the world.', 'Hoàn thành câu đảo ngữ loại 2.', 'EASY', v_topic_travel_id),
            (55, 'COMPLETE_THE_SENTENCE', 'Had / she / ask / me / I / help / her', NULL,
             'Had she asked me, I would have helped her.', 'Hoàn thành câu đảo ngữ loại 3.', 'MEDIUM',
             v_topic_family_id),
            (55, 'COMPLETE_THE_SENTENCE', 'He / (not) / get / paid / unless / he / finish / the / job', NULL,
             'He will not get paid unless he finishes the job.', 'Hoàn thành câu (Unless).', 'MEDIUM',
             v_topic_jobs_and_careers_id),
            (55, 'COMPLETE_THE_SENTENCE', 'Were / he / to / propose / what / she / say', NULL,
             'Were he to propose, what would she say?', 'Hoàn thành câu đảo ngữ loại 2 (to V).', 'MEDIUM',
             v_topic_family_id),
            (55, 'COMPLETE_THE_SENTENCE', 'Had / they / invest / wisely / they / (not) / go / bankrupt', NULL,
             'Had they invested wisely, they would not have gone bankrupt.', 'Hoàn thành câu đảo ngữ loại 3.', 'HARD',
             v_topic_jobs_and_careers_id),
            (55, 'COMPLETE_THE_SENTENCE', 'Should / the / system / fail / we / lose / all / data', NULL,
             'Should the system fail, we will lose all data.', 'Hoàn thành câu đảo ngữ loại 1.', 'HARD',
             v_topic_technology_id),
            (55, 'COMPLETE_THE_SENTENCE', 'This / technology / fail / unless / we / find / more / funding', NULL,
             'This technology will fail unless we find more funding.', 'Hoàn thành câu (Unless).', 'HARD',
             v_topic_technology_id),

            -- Type: REWRITE_THE_SENTENCE
            (55, 'REWRITE_THE_SENTENCE', 'If you don''t hurry, you will be late.', 'Unless...',
             'Unless you hurry, you will be late.', 'Viết lại câu (Unless).', 'EASY', v_topic_transportation_id),
            (55, 'REWRITE_THE_SENTENCE', 'If you need help, call me.', 'Should...', 'Should you need help, call me.',
             'Viết lại câu (Đảo ngữ loại 1).', 'EASY', v_topic_daily_routines_id),
            (55, 'REWRITE_THE_SENTENCE', 'If I were you, I would leave.', 'Were...', 'Were I you, I would leave.',
             'Viết lại câu (Đảo ngữ loại 2).', 'EASY', v_topic_family_id),
            (55, 'REWRITE_THE_SENTENCE', 'If I had known the truth, I would have acted differently.', 'Had...',
             'Had I known the truth, I would have acted differently.', 'Viết lại câu (Đảo ngữ loại 3).', 'MEDIUM',
             v_topic_news_and_media_id),
            (55, 'REWRITE_THE_SENTENCE', 'You can''t go to the party if you don''t finish your homework.',
             'You can''t go to the party unless...', 'You can''t go to the party unless you finish your homework.',
             'Viết lại câu (Unless).', 'MEDIUM', v_topic_entertainment_id),
            (55, 'REWRITE_THE_SENTENCE', 'If he were more honest, I would trust him.', 'Were...',
             'Were he more honest, I would trust him.', 'Viết lại câu (Đảo ngữ loại 2).', 'MEDIUM', v_topic_family_id),
            (55, 'REWRITE_THE_SENTENCE', 'If the driver hadn''t been speeding, the accident wouldn''t have happened.',
             'Had...', 'Had the driver not been speeding, the accident would not have happened.',
             'Viết lại câu (Đảo ngữ loại 3).', 'HARD', v_topic_transportation_id),
            (55, 'REWRITE_THE_SENTENCE', 'If the negotiations should fail, the company will face a crisis.',
             'Should...', 'Should the negotiations fail, the company will face a crisis.',
             'Viết lại câu (Đảo ngữ loại 1).', 'HARD', v_topic_jobs_and_careers_id),
            (55, 'REWRITE_THE_SENTENCE', 'The project will be cancelled if the manager doesn''t approve it.',
             'The project will be cancelled unless...', 'The project will be cancelled unless the manager approves it.',
             'Viết lại câu (Unless).', 'HARD', v_topic_future_plans_id);

    END
$$;

DO
$$
    DECLARE
        -- Khai báo biến cho 20 chủ đề
        v_topic_daily_routines_id   INTEGER;
        v_topic_weather_id          INTEGER;
        v_topic_food_and_drinks_id  INTEGER;
        v_topic_travel_id           INTEGER;
        v_topic_shopping_id         INTEGER;
        v_topic_school_life_id      INTEGER;
        v_topic_hobbies_id          INTEGER;
        v_topic_health_id           INTEGER;
        v_topic_jobs_and_careers_id INTEGER;
        v_topic_family_id           INTEGER;
        v_topic_technology_id       INTEGER;
        v_topic_sports_id           INTEGER;
        v_topic_environment_id      INTEGER;
        v_topic_transportation_id   INTEGER;
        v_topic_entertainment_id    INTEGER;
        v_topic_holidays_id         INTEGER;
        v_topic_animals_id          INTEGER;
        v_topic_news_and_media_id   INTEGER;
        v_topic_culture_id          INTEGER;
        v_topic_future_plans_id     INTEGER;
    BEGIN
        -- Lấy ID cho từng chủ đề và gán vào biến
        SELECT id
        INTO v_topic_daily_routines_id
        FROM topics
        WHERE name = 'Daily Routines'
          AND type = 'EXERCISE'
        LIMIT 1;
        SELECT id INTO v_topic_weather_id FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
        SELECT id
        INTO v_topic_food_and_drinks_id
        FROM topics
        WHERE name = 'Food and Drinks'
          AND type = 'EXERCISE'
        LIMIT 1;
        SELECT id INTO v_topic_travel_id FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_shopping_id FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_school_life_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_hobbies_id FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_health_id FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;
        SELECT id
        INTO v_topic_jobs_and_careers_id
        FROM topics
        WHERE name = 'Jobs and Careers'
          AND type = 'EXERCISE'
        LIMIT 1;
        SELECT id INTO v_topic_family_id FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_technology_id FROM topics WHERE name = 'Technology' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_sports_id FROM topics WHERE name = 'Sports' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_environment_id FROM topics WHERE name = 'Environment' AND type = 'EXERCISE' LIMIT 1;
        SELECT id
        INTO v_topic_transportation_id
        FROM topics
        WHERE name = 'Transportation'
          AND type = 'EXERCISE'
        LIMIT 1;
        SELECT id INTO v_topic_entertainment_id FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_holidays_id FROM topics WHERE name = 'Holidays' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_animals_id FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
        SELECT id
        INTO v_topic_news_and_media_id
        FROM topics
        WHERE name = 'News and Media'
          AND type = 'EXERCISE'
        LIMIT 1;
        SELECT id INTO v_topic_culture_id FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO v_topic_future_plans_id FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;

-- Chèn dữ liệu bài tập
        INSERT INTO grammar_exercises (grammar_id, question_type, question, extension, answer, explanation, level,
                                       topic_id)
        VALUES

            -- =================================================================================
            -- Grammar ID: 51 - Câu Điều Kiện Loại 1 (MỚI)
            -- =================================================================================

            -- Type: FILL_IN_THE_BLANK
            (51, 'FILL_IN_THE_BLANK', 'If you _____ (finish) your work, you can go home.', 'finish',
             'If you finish your work, you can go home.', 'Câu ĐK loại 1, mệnh đề If dùng HTĐ.', 'EASY',
             v_topic_jobs_and_careers_id),
            (51, 'FILL_IN_THE_BLANK', 'If it _____ (be) sunny tomorrow, we will go hiking.', 'be',
             'If it is sunny tomorrow, we will go hiking.', 'Câu ĐK loại 1, mệnh đề If dùng ''is''.', 'EASY',
             v_topic_weather_id),
            (51, 'FILL_IN_THE_BLANK', 'You will miss the bus if you _____ (not hurry).', 'do not hurry',
             'You will miss the bus if you do not hurry.', 'Câu ĐK loại 1, mệnh đề If (phủ định HTĐ).', 'EASY',
             v_topic_transportation_id),
            (51, 'FILL_IN_THE_BLANK', 'If you _____ (eat) too much candy, you will get a stomachache.', 'eat',
             'If you eat too much candy, you will get a stomachache.', 'Câu ĐK loại 1, HTĐ.', 'MEDIUM',
             v_topic_health_id),
            (51, 'FILL_IN_THE_BLANK', 'If the client _____ (agree) to the terms, we will sign the contract.', 'agrees',
             'If the client agrees to the terms, we will sign the contract.', 'Câu ĐK loại 1, HTĐ (ngôi 3 số ít).',
             'MEDIUM', v_topic_jobs_and_careers_id),
            (51, 'FILL_IN_THE_BLANK', 'I _____ (buy) this dress if it is on sale.', 'will buy',
             'I will buy this dress if it is on sale.', 'Câu ĐK loại 1, mệnh đề chính (TLĐ).', 'MEDIUM',
             v_topic_shopping_id),
            (51, 'FILL_IN_THE_BLANK', 'If the server _____ (crash), we will lose all the unsaved data.', 'crashes',
             'If the server crashes, we will lose all the unsaved data.', 'Câu ĐK loại 1, HTĐ (ngôi 3 số ít).', 'HARD',
             v_topic_technology_id),
            (51, 'FILL_IN_THE_BLANK', 'If global temperatures _____ (continue) to rise, sea levels will increase.',
             'continue', 'If global temperatures continue to rise, sea levels will increase.', 'Câu ĐK loại 1, HTĐ.',
             'HARD', v_topic_environment_id),
            (51, 'FILL_IN_THE_BLANK', 'The media _____ (report) the story if they find evidence.', 'will report',
             'The media will report the story if they find evidence.', 'Câu ĐK loại 1, mệnh đề chính (TLĐ).', 'HARD',
             v_topic_news_and_media_id),

            -- Type: REARRANGE
            (51, 'REARRANGE', 'if / you / hungry / are / I / make / sandwich / a / will', NULL,
             'If you are hungry, I will make a sandwich.', 'Sắp xếp câu ĐK loại 1.', 'EASY',
             v_topic_food_and_drinks_id),
            (51, 'REARRANGE', 'call / me / you / if / home / get / you', NULL, 'Call me if you get home.',
             'Sắp xếp câu ĐK loại 1 (dùng mệnh lệnh).', 'EASY', v_topic_family_id),
            (51, 'REARRANGE', 'if / she / (not) / study / she / fail / will', NULL,
             'If she does not study, she will fail.', 'Sắp xếp câu ĐK loại 1 (phủ định).', 'EASY',
             v_topic_school_life_id),
            (51, 'REARRANGE', 'if / our / team / wins / we / celebrate / will', NULL,
             'If our team wins, we will celebrate.', 'Sắp xếp câu ĐK loại 1.', 'MEDIUM', v_topic_sports_id),
            (51, 'REARRANGE', 'what / happen / will / if / flight / the / is / delayed', NULL,
             'What will happen if the flight is delayed?', 'Sắp xếp câu hỏi ĐK loại 1.', 'MEDIUM', v_topic_travel_id),
            (51, 'REARRANGE', 'you / feel / better / will / if / rest / you / get / some', NULL,
             'You will feel better if you get some rest.', 'Sắp xếp câu ĐK loại 1.', 'MEDIUM', v_topic_health_id),
            (51, 'REARRANGE', 'if / the / presentation / successful / is / the / get / we / will / contract', NULL,
             'If the presentation is successful, we will get the contract.', 'Sắp xếp câu ĐK loại 1.', 'HARD',
             v_topic_jobs_and_careers_id),
            (51, 'REARRANGE', 'unless / you / update / the / software / it / (not) / work / will / properly', NULL,
             'The software will not work properly unless you update it.', 'Sắp xếp câu (dùng ''Unless'').', 'HARD',
             v_topic_technology_id),
            (51, 'REARRANGE', 'if / we / (not) / act / now / will / problems / worse / get', NULL,
             'If we do not act now, problems will get worse.', 'Sắp xếp câu ĐK loại 1 (phủ định).', 'HARD',
             v_topic_environment_id),

            -- Type: COMPLETE_THE_SENTENCE
            (51, 'COMPLETE_THE_SENTENCE', 'If / it / snow / we / build / snowman', NULL,
             'If it snows, we will build a snowman.', 'Hoàn thành câu ĐK loại 1.', 'EASY', v_topic_weather_id),
            (51, 'COMPLETE_THE_SENTENCE', 'I / be / sad / if / you / leave', NULL, 'I will be sad if you leave.',
             'Hoàn thành câu ĐK loại 1.', 'EASY', v_topic_family_id),
            (51, 'COMPLETE_THE_SENTENCE', 'If / I / have / time / I / go / shopping', NULL,
             'If I have time, I will go shopping.', 'Hoàn thành câu ĐK loại 1.', 'EASY', v_topic_shopping_id),
            (51, 'COMPLETE_THE_SENTENCE', 'If / you / take / taxi / you / arrive / quicker', NULL,
             'If you take a taxi, you will arrive quicker.', 'Hoàn thành câu ĐK loại 1.', 'MEDIUM',
             v_topic_transportation_id),
            (51, 'COMPLETE_THE_SENTENCE', 'She / can / join / us / if / she / finish / her / homework', NULL,
             'She can join us if she finishes her homework.', 'Hoàn thành câu ĐK loại 1 (dùng ''can'').', 'MEDIUM',
             v_topic_hobbies_id),
            (51, 'COMPLETE_THE_SENTENCE', 'You / must / stop / smoking / if / you / want / be / healthy', NULL,
             'You must stop smoking if you want to be healthy.', 'Hoàn thành câu ĐK loại 1 (dùng ''must'').', 'MEDIUM',
             v_topic_health_id),
            (51, 'COMPLETE_THE_SENTENCE', 'If / the / company / (not) / meet / its / target / bonuses / be / cut', NULL,
             'If the company does not meet its target, bonuses will be cut.', 'Hoàn thành câu ĐK loại 1 (phủ định).',
             'HARD', v_topic_jobs_and_careers_id),
            (51, 'COMPLETE_THE_SENTENCE', 'If / you / visit / Japan / you / should / try / sushi', NULL,
             'If you visit Japan, you should try sushi.', 'Hoàn thành câu ĐK loại 1 (dùng ''should'').', 'HARD',
             v_topic_culture_id),
            (51, 'COMPLETE_THE_SENTENCE', 'We / cancel / the / trip / if / the / situation / (not) / improve', NULL,
             'We will cancel the trip if the situation does not improve.', 'Hoàn thành câu ĐK loại 1 (phủ định).',
             'HARD', v_topic_future_plans_id),

            -- Type: REWRITE_THE_SENTENCE
            (51, 'REWRITE_THE_SENTENCE', 'You must run, or you''ll miss the bus.', 'If you...',
             'If you don''t run, you will miss the bus.', 'Viết lại câu ĐK loại 1.', 'EASY', v_topic_transportation_id),
            (51, 'REWRITE_THE_SENTENCE', 'I need to pass the test, so I must study.', 'If I want...',
             'If I want to pass the test, I must study.', 'Viết lại câu ĐK loại 1.', 'EASY', v_topic_school_life_id),
            (51, 'REWRITE_THE_SENTENCE', 'Don''t touch the stove. You will get burned.', 'If you...',
             'If you touch the stove, you will get burned.', 'Viết lại câu ĐK loại 1.', 'EASY',
             v_topic_daily_routines_id),
            (51, 'REWRITE_THE_SENTENCE', 'He needs to work harder to get a promotion.', 'If he...',
             'If he works harder, he will get a promotion.', 'Viết lại câu ĐK loại 1.', 'MEDIUM',
             v_topic_jobs_and_careers_id),
            (51, 'REWRITE_THE_SENTENCE', 'Stop eating junk food, or you''ll gain weight.', 'If you...',
             'If you don''t stop eating junk food, you will gain weight.', 'Viết lại câu ĐK loại 1.', 'MEDIUM',
             v_topic_health_id),
            (51, 'REWRITE_THE_SENTENCE', 'You can''t buy the ticket if you don''t have money.', 'Unless...',
             'You can''t buy the ticket unless you have money.', 'Viết lại câu (dùng ''Unless'').', 'MEDIUM',
             v_topic_shopping_id),
            (51, 'REWRITE_THE_SENTENCE', 'We must reduce emissions to prevent global warming.', 'If we...',
             'If we don''t reduce emissions, we won''t prevent global warming.', 'Viết lại câu ĐK loại 1.', 'HARD',
             v_topic_environment_id),
            (51, 'REWRITE_THE_SENTENCE', 'This app won''t work without an internet connection.', 'Unless...',
             'This app won''t work unless it has an internet connection.', 'Viết lại câu (dùng ''Unless'').', 'HARD',
             v_topic_technology_id),
            (51, 'REWRITE_THE_SENTENCE', 'The government needs to act, otherwise the crisis will escalate.',
             'If the government...', 'If the government doesn''t act, the crisis will escalate.',
             'Viết lại câu ĐK loại 1.', 'HARD', v_topic_news_and_media_id),

            -- =================================================================================
            -- Grammar ID: 52 - Câu Điều Kiện Loại 2 (MỚI)
            -- =================================================================================

            -- Type: FILL_IN_THE_BLANK
            (52, 'FILL_IN_THE_BLANK', 'If I _____ (have) more free time, I would read more books.', 'have',
             'If I had more free time, I would read more books.', 'Câu ĐK loại 2 (QKĐ của ''have'').', 'EASY',
             v_topic_hobbies_id),
            (52, 'FILL_IN_THE_BLANK', 'If I _____ (be) you, I would tell her the truth.', 'be',
             'If I were you, I would tell her the truth.', 'Câu ĐK loại 2 (dùng ''were'').', 'EASY', v_topic_family_id),
            (52, 'FILL_IN_THE_BLANK', 'I _____ (travel) the world if I won the lottery.', 'would travel',
             'I would travel the world if I won the lottery.', 'Câu ĐK loại 2, mệnh đề chính.', 'EASY',
             v_topic_travel_id),
            (52, 'FILL_IN_THE_BLANK', 'If he _____ (speak) Spanish, he could get the job in Madrid.', 'speak',
             'If he spoke Spanish, he could get the job in Madrid.', 'Câu ĐK loại 2 (QKĐ).', 'MEDIUM',
             v_topic_jobs_and_careers_id),
            (52, 'FILL_IN_THE_BLANK', 'What _____ (you do) if you saw a bear in the woods?', 'would...do',
             'What would you do if you saw a bear in the woods?', 'Câu hỏi ĐK loại 2.', 'MEDIUM', v_topic_animals_id),
            (52, 'FILL_IN_THE_BLANK', 'She _____ (be) happier if she didn''t live so far away.', 'would be',
             'She would be happier if she didn''t live so far away.', 'Câu ĐK loại 2, mệnh đề chính.', 'MEDIUM',
             v_topic_family_id),
            (52, 'FILL_IN_THE_BLANK', 'If I _____ (understand) coding, I would fix this bug myself.', 'understand',
             'If I understood coding, I would fix this bug myself.', 'Câu ĐK loại 2 (QKĐ).', 'HARD',
             v_topic_technology_id),
            (52, 'FILL_IN_THE_BLANK', 'If the president _____ (have) more support, he would pass the law.', 'have',
             'If the president had more support, he would pass the law.', 'Câu ĐK loại 2 (QKĐ).', 'HARD',
             v_topic_news_and_media_id),
            (52, 'FILL_IN_THE_BLANK',
             'If people _____ (care) more about the planet, we wouldn''t have this pollution problem.', 'care',
             'If people cared more about the planet, we wouldn''t have this pollution problem.', 'Câu ĐK loại 2 (QKĐ).',
             'HARD', v_topic_environment_id),

            -- Type: REARRANGE
            (52, 'REARRANGE', 'if / I / had / money / I / buy / it / would', NULL, 'If I had money, I would buy it.',
             'Sắp xếp câu ĐK loại 2.', 'EASY', v_topic_shopping_id),
            (52, 'REARRANGE', 'I / you / were / if / I / rest / would', NULL, 'If I were you, I would rest.',
             'Sắp xếp câu ĐK loại 2 (lời khuyên).', 'EASY', v_topic_health_id),
            (52, 'REARRANGE', 'if / I / fly / could / I / to / would / the / moon / go', NULL,
             'If I could fly, I would go to the moon.', 'Sắp xếp câu ĐK loại 2.', 'EASY', v_topic_future_plans_id),
            (52, 'REARRANGE', 'he / be / would / (not) / tired / if / he / slept / more', NULL,
             'He would not be tired if he slept more.', 'Sắp xếp câu ĐK loại 2 (phủ định).', 'MEDIUM',
             v_topic_health_id),
            (52, 'REARRANGE', 'if / she / a / better / salary / had / she / (not) / leave / would', NULL,
             'If she had a better salary, she would not leave.', 'Sắp xếp câu ĐK loại 2.', 'MEDIUM',
             v_topic_jobs_and_careers_id),
            (52, 'REARRANGE', 'where / you / go / would / if / you / travel / could / anywhere', NULL,
             'Where would you go if you could travel anywhere?', 'Sắp xếp câu hỏi ĐK loại 2.', 'MEDIUM',
             v_topic_travel_id),
            (52, 'REARRANGE', 'if / animals / talk / could / what / they / would / say / us / to', NULL,
             'If animals could talk, what would they say to us?', 'Sắp xếp câu hỏi ĐK loại 2.', 'HARD',
             v_topic_animals_id),
            (52, 'REARRANGE', 'if / internet / (not) / exist / life / be / would / different / very', NULL,
             'If the internet did not exist, life would be very different.', 'Sắp xếp câu ĐK loại 2 (phủ định).',
             'HARD', v_topic_technology_id),
            (52, 'REARRANGE', 'he / be / would / a / manager / if / he / better / were / communication / at', NULL,
             'He would be a manager if he were better at communication.', 'Sắp xếp câu ĐK loại 2.', 'HARD',
             v_topic_jobs_and_careers_id),

            -- Type: COMPLETE_THE_SENTENCE
            (52, 'COMPLETE_THE_SENTENCE', 'If / I / be / rich / I / buy / yacht', NULL,
             'If I were rich, I would buy a yacht.', 'Hoàn thành câu ĐK loại 2.', 'EASY', v_topic_travel_id),
            (52, 'COMPLETE_THE_SENTENCE', 'If / I / be / you / I / (not) / eat / that', NULL,
             'If I were you, I would not eat that.', 'Hoàn thành câu ĐK loại 2 (lời khuyên).', 'EASY',
             v_topic_food_and_drinks_id),
            (52, 'COMPLETE_THE_SENTENCE', 'He / feel / better / if / he / exercise / more', NULL,
             'He would feel better if he exercised more.', 'Hoàn thành câu ĐK loại 2.', 'EASY', v_topic_health_id),
            (52, 'COMPLETE_THE_SENTENCE', 'If / I / be / the / boss / I / give / everyone / a / raise', NULL,
             'If I were the boss, I would give everyone a raise.', 'Hoàn thành câu ĐK loại 2.', 'MEDIUM',
             v_topic_jobs_and_careers_id),
            (52, 'COMPLETE_THE_SENTENCE', 'She / get / better / grades / if / she / (not) / play / so / many / games',
             NULL, 'She would get better grades if she did not play so many games.',
             'Hoàn thành câu ĐK loại 2 (phủ định).', 'MEDIUM', v_topic_school_life_id),
            (52, 'COMPLETE_THE_SENTENCE', 'I / learn / guitar / if / I / have / more / time', NULL,
             'I would learn guitar if I had more time.', 'Hoàn thành câu ĐK loại 2.', 'MEDIUM', v_topic_hobbies_id),
            (52, 'COMPLETE_THE_SENTENCE', 'If / I / be / president / I / try / to / stop / the / war', NULL,
             'If I were president, I would try to stop the war.', 'Hoàn thành câu ĐK loại 2.', 'HARD',
             v_topic_news_and_media_id),
            (52, 'COMPLETE_THE_SENTENCE', 'The / computer / work / faster / if / it / have / more / RAM', NULL,
             'The computer would work faster if it had more RAM.', 'Hoàn thành câu ĐK loại 2.', 'HARD',
             v_topic_technology_id),
            (52, 'COMPLETE_THE_SENTENCE',
             'There / be / fewer / floods / if / we / (not) / cut / down / so / many / trees', NULL,
             'There would be fewer floods if we did not cut down so many trees.',
             'Hoàn thành câu ĐK loại 2 (phủ định).', 'HARD', v_topic_environment_id),

            -- Type: REWRITE_THE_SENTENCE
            (52, 'REWRITE_THE_SENTENCE', 'I can''t fly, so I can''t visit you.', 'If I...',
             'If I could fly, I would visit you.', 'Viết lại câu ĐK loại 2.', 'EASY', v_topic_family_id),
            (52, 'REWRITE_THE_SENTENCE', 'I advise you to go to sleep.', 'If I...',
             'If I were you, I would go to sleep.', 'Viết lại câu ĐK loại 2 (lời khuyên).', 'EASY', v_topic_health_id),
            (52, 'REWRITE_THE_SENTENCE', 'I''m not on holiday, so I''m not relaxed.', 'If I...',
             'If I were on holiday, I would be relaxed.', 'Viết lại câu ĐK loại 2.', 'EASY', v_topic_holidays_id),
            (52, 'REWRITE_THE_SENTENCE', 'He doesn''t have the skills, so he doesn''t have the job.', 'If he...',
             'If he had the skills, he would have the job.', 'Viết lại câu ĐK loại 2.', 'MEDIUM',
             v_topic_jobs_and_careers_id),
            (52, 'REWRITE_THE_SENTENCE', 'I''m busy, so I can''t help you.', 'If I...',
             'If I were not busy, I could help you.', 'Viết lại câu ĐK loại 2 (phủ định).', 'MEDIUM',
             v_topic_daily_routines_id),
            (52, 'REWRITE_THE_SENTENCE', 'She doesn''t study, so she fails.', 'If she...',
             'If she studied, she would not fail.', 'Viết lại câu ĐK loại 2.', 'MEDIUM', v_topic_school_life_id),
            (52, 'REWRITE_THE_SENTENCE', 'I am not an animal, so I can''t talk to them.', 'If I...',
             'If I were an animal, I could talk to them.', 'Viết lại câu ĐK loại 2.', 'HARD', v_topic_animals_id),
            (52, 'REWRITE_THE_SENTENCE', 'This laptop is slow because it has an old processor.', 'This laptop... (not)',
             'This laptop would not be slow if it had a new processor.', 'Viết lại câu ĐK loại 2.', 'HARD',
             v_topic_technology_id),
            (52, 'REWRITE_THE_SENTENCE', 'I don''t rule the world, so I can''t make it a better place.', 'If I...',
             'If I ruled the world, I would make it a better place.', 'Viết lại câu ĐK loại 2.', 'HARD',
             v_topic_news_and_media_id),

            -- =================================================================================
            -- Grammar ID: 53 - Câu Điều Kiện Loại 3 (MỚI)
            -- =================================================================================

            -- Type: FILL_IN_THE_BLANK
            (53, 'FILL_IN_THE_BLANK', 'If you _____ (ask) me, I would have helped you.', 'ask',
             'If you had asked me, I would have helped you.', 'Câu ĐK loại 3, mệnh đề If (QKHT).', 'EASY',
             v_topic_family_id),
            (53, 'FILL_IN_THE_BLANK', 'I _____ (go) if I had known.', 'would have gone',
             'I would have gone if I had known.', 'Câu ĐK loại 3, mệnh đề chính.', 'EASY', v_topic_daily_routines_id),
            (53, 'FILL_IN_THE_BLANK', 'If he _____ (not be) sick, he would have come.', 'had not been',
             'If he had not been sick, he would have come.', 'Câu ĐK loại 3, mệnh đề If (phủ định).', 'EASY',
             v_topic_health_id),
            (53, 'FILL_IN_THE_BLANK', 'If we _____ (leave) earlier, we wouldn''t have missed the flight.', 'leave',
             'If we had left earlier, we wouldn''t have missed the flight.', 'Câu ĐK loại 3 (QKHT).', 'MEDIUM',
             v_topic_travel_id),
            (53, 'FILL_IN_THE_BLANK', 'She _____ (pass) if she had studied for the test.', 'would have passed',
             'She would have passed if she had studied for the test.', 'Câu ĐK loại 3, mệnh đề chính.', 'MEDIUM',
             v_topic_school_life_id),
            (53, 'FILL_IN_THE_BLANK', 'What _____ (you say) if she had disagreed?', 'would...have said',
             'What would you have said if she had disagreed?', 'Câu hỏi ĐK loại 3.', 'MEDIUM', v_topic_family_id),
            (53, 'FILL_IN_THE_BLANK', 'If they _____ (buy) the house, they would have needed a loan.', 'buy',
             'If they had bought the house, they would have needed a loan.', 'Câu ĐK loại 3 (QKHT).', 'HARD',
             v_topic_shopping_id),
            (53, 'FILL_IN_THE_BLANK', 'He _____ (not crash) the car if he hadn''t been driving so fast.',
             'would not have crashed', 'He would not have crashed the car if he hadn''t been driving so fast.',
             'Câu ĐK loại 3, mệnh đề chính (phủ định).', 'HARD', v_topic_transportation_id),
            (53, 'FILL_IN_THE_BLANK', 'If the team _____ (train) harder, they might have won.', 'train',
             'If the team had trained harder, they might have won.', 'Câu ĐK loại 3 (dùng ''might'').', 'HARD',
             v_topic_sports_id),

            -- Type: REARRANGE
            (53, 'REARRANGE', 'if / I / had / seen / you / I / stopped / have / would', NULL,
             'If I had seen you, I would have stopped.', 'Sắp xếp câu ĐK loại 3.', 'EASY', v_topic_daily_routines_id),
            (53, 'REARRANGE', 'he / (not) / have / would / failed / if / he / listened / had', NULL,
             'He would not have failed if he had listened.', 'Sắp xếp câu ĐK loại 3 (phủ định).', 'EASY',
             v_topic_school_life_id),
            (53, 'REARRANGE', 'if / we / known / had / we / brought / have / would / food', NULL,
             'If we had known, we would have brought food.', 'Sắp xếp câu ĐK loại 3.', 'EASY',
             v_topic_food_and_drinks_id),
            (53, 'REARRANGE', 'she / (not) / have / would / been / late / if / left / had / she / earlier', NULL,
             'She would not have been late if she had left earlier.', 'Sắp xếp câu ĐK loại 3 (phủ định).', 'MEDIUM',
             v_topic_transportation_id),
            (53, 'REARRANGE', 'if / I / remembered / had / your / birthday / I / bought / have / would / gift / a',
             NULL, 'If I had remembered your birthday, I would have bought a gift.', 'Sắp xếp câu ĐK loại 3.', 'MEDIUM',
             v_topic_family_id),
            (53, 'REARRANGE', 'what / they / done / have / would / if / train / the / been / had / cancelled', NULL,
             'What would they have done if the train had been cancelled?', 'Sắp xếp câu hỏi ĐK loại 3.', 'MEDIUM',
             v_topic_transportation_id),
            (53, 'REARRANGE', 'if / the / applied / had / he / for / job / he / gotten / have / might / it', NULL,
             'If he had applied for the job, he might have gotten it.', 'Sắp xếp câu ĐK loại 3 (dùng ''might'').',
             'HARD', v_topic_jobs_and_careers_id),
            (53, 'REARRANGE',
             'the / company / avoided / have / could / the / crisis / if / it / prepared / had / better', NULL,
             'The company could have avoided the crisis if it had prepared better.',
             'Sắp xếp câu ĐK loại 3 (dùng ''could'').', 'HARD', v_topic_jobs_and_careers_id),
            (53, 'REARRANGE',
             'if / they / (not) / ignored / had / the / warnings / the / flood / (not) / have / would / happened', NULL,
             'If they had not ignored the warnings, the flood would not have happened.',
             'Sắp xếp câu ĐK loại 3 (phủ định).', 'HARD', v_topic_environment_id),

            -- Type: COMPLETE_THE_SENTENCE
            (53, 'COMPLETE_THE_SENTENCE', 'If / I / be / there / I / help / you', NULL,
             'If I had been there, I would have helped you.', 'Hoàn thành câu ĐK loại 3.', 'EASY', v_topic_family_id),
            (53, 'COMPLETE_THE_SENTENCE', 'He / (not) / fall / if / he / be / careful', NULL,
             'He would not have fallen if he had been careful.', 'Hoàn thành câu ĐK loại 3 (phủ định).', 'EASY',
             v_topic_health_id),
            (53, 'COMPLETE_THE_SENTENCE', 'If / she / tell / me / I / (not) / forget', NULL,
             'If she had told me, I would not have forgotten.', 'Hoàn thành câu ĐK loại 3.', 'EASY',
             v_topic_daily_routines_id),
            (53, 'COMPLETE_THE_SENTENCE', 'We / go / to / the / concert / if / we / get / tickets', NULL,
             'We would have gone to the concert if we had gotten tickets.', 'Hoàn thành câu ĐK loại 3.', 'MEDIUM',
             v_topic_entertainment_id),
            (53, 'COMPLETE_THE_SENTENCE', 'If / he / (not) / drive / fast / he / (not) / have / accident', NULL,
             'If he had not driven fast, he would not have had an accident.', 'Hoàn thành câu ĐK loại 3 (phủ định).',
             'MEDIUM', v_topic_transportation_id),
            (53, 'COMPLETE_THE_SENTENCE', 'I / call / you / if / I / (not) / lose / my / phone', NULL,
             'I would have called you if I had not lost my phone.', 'Hoàn thành câu ĐK loại 3.', 'MEDIUM',
             v_topic_technology_id),
            (53, 'COMPLETE_THE_SENTENCE',
             'If / the / software / be / tested / better / it / (not) / fail / during / presentation', NULL,
             'If the software had been tested better, it would not have failed during the presentation.',
             'Hoàn thành câu ĐK loại 3 (bị động).', 'HARD', v_topic_technology_id),
            (53, 'COMPLETE_THE_SENTENCE',
             'The / patient / could / be / saved / if / the / hospital / have / the / equipment', NULL,
             'The patient could have been saved if the hospital had had the equipment.',
             'Hoàn thành câu ĐK loại 3 (dùng ''could'').', 'HARD', v_topic_health_id),
            (53, 'COMPLETE_THE_SENTENCE', 'If / the / election / be / fair / the / result / be / different', NULL,
             'If the election had been fair, the result would have been different.', 'Hoàn thành câu ĐK loại 3.',
             'HARD', v_topic_news_and_media_id),

            -- Type: REWRITE_THE_SENTENCE
            (53, 'REWRITE_THE_SENTENCE', 'I didn''t know you were coming, so I didn''t wait.', 'If I...',
             'If I had known you were coming, I would have waited.', 'Viết lại câu ĐK loại 3.', 'EASY',
             v_topic_daily_routines_id),
            (53, 'REWRITE_THE_SENTENCE', 'He was sick, so he didn''t join the meeting.', 'If he... (not)',
             'If he had not been sick, he would have joined the meeting.', 'Viết lại câu ĐK loại 3.', 'EASY',
             v_topic_jobs_and_careers_id),
            (53, 'REWRITE_THE_SENTENCE', 'The weather was bad, so we cancelled the trip.', 'If the weather...',
             'If the weather had not been bad, we would not have cancelled the trip.', 'Viết lại câu ĐK loại 3.',
             'EASY', v_topic_weather_id),
            (53, 'REWRITE_THE_SENTENCE', 'I didn''t have your number, so I couldn''t call you.', 'If I...',
             'If I had had your number, I could have called you.', 'Viết lại câu ĐK loại 3 (dùng ''could'').', 'MEDIUM',
             v_topic_family_id),
            (53, 'REWRITE_THE_SENTENCE', 'The team lost because the goalkeeper made a mistake.', 'If the goalkeeper...',
             'If the goalkeeper had not made a mistake, the team would not have lost.', 'Viết lại câu ĐK loại 3.',
             'MEDIUM', v_topic_sports_id),
            (53, 'REWRITE_THE_SENTENCE', 'I was so tired that I didn''t go to the party.', 'If I... (not)',
             'If I had not been so tired, I would have gone to the party.', 'Viết lại câu ĐK loại 3.', 'MEDIUM',
             v_topic_entertainment_id),
            (53, 'REWRITE_THE_SENTENCE', 'He didn''t follow the instructions, so the experiment failed.', 'If he...',
             'If he had followed the instructions, the experiment would not have failed.', 'Viết lại câu ĐK loại 3.',
             'HARD', v_topic_school_life_id),
            (53, 'REWRITE_THE_SENTENCE', 'The company was not prepared for the crisis, so it suffered huge losses.',
             'If the company...',
             'If the company had been prepared for the crisis, it would not have suffered huge losses.',
             'Viết lại câu ĐK loại 3.', 'HARD', v_topic_jobs_and_careers_id),
            (53, 'REWRITE_THE_SENTENCE', 'The forest was destroyed because the fire spread quickly.',
             'The forest would not...', 'The forest would not have been destroyed if the fire had not spread quickly.',
             'Viết lại câu ĐK loại 3.', 'HARD', v_topic_environment_id),

            -- =================================================================================
            -- Grammar ID: 54 - Câu Điều Kiện Hỗn Hợp (MỚI)
            -- =================================================================================

            -- Type: FILL_IN_THE_BLANK
            (54, 'FILL_IN_THE_BLANK', 'If you _____ (listen) to me, you wouldn''t be in this situation now. (3->2)',
             'listen', 'If you had listened to me, you would not be in this situation now.', 'ĐK Hỗn hợp (3->2).',
             'EASY', v_topic_family_id),
            (54, 'FILL_IN_THE_BLANK', 'If I _____ (be) taller, I would have joined the team. (2->3)', 'be',
             'If I were taller, I would have joined the team.', 'ĐK Hỗn hợp (2->3).', 'EASY', v_topic_sports_id),
            (54, 'FILL_IN_THE_BLANK', 'If I _____ (not buy) that phone, I would have money now. (3->2)',
             'had not bought', 'If I had not bought that phone, I would have money now.', 'ĐK Hỗn hợp (3->2).', 'EASY',
             v_topic_shopping_id),
            (54, 'FILL_IN_THE_BLANK', 'If I _____ (be) you, I wouldn''t have invested in that company. (2->3)', 'be',
             'If I were you, I would not have invested in that company.', 'ĐK Hỗn hợp (2->3).', 'MEDIUM',
             v_topic_jobs_and_careers_id),
            (54, 'FILL_IN_THE_BLANK', 'He _____ (be) a doctor now if he had gone to medical school. (3->2)', 'would be',
             'He would be a doctor now if he had gone to medical school.', 'ĐK Hỗn hợp (3->2).', 'MEDIUM',
             v_topic_jobs_and_careers_id),
            (54, 'FILL_IN_THE_BLANK', 'If she _____ (know) how to code, she would have fixed the bug. (2->3)', 'know',
             'If she knew how to code, she would have fixed the bug.', 'ĐK Hỗn hợp (2->3).', 'MEDIUM',
             v_topic_technology_id),
            (54, 'FILL_IN_THE_BLANK', 'If I _____ (not be) so lazy in school, I would have a better job today. (3->2)',
             'had not been', 'If I had not been so lazy in school, I would have a better job today.',
             'ĐK Hỗn hợp (3->2).', 'HARD', v_topic_school_life_id),
            (54, 'FILL_IN_THE_BLANK',
             'If the city _____ (have) better infrastructure, the flood wouldn''t have been so bad. (2->3)', 'have',
             'If the city had better infrastructure, the flood wouldn''t have been so bad.', 'ĐK Hỗn hợp (2->3).',
             'HARD', v_topic_environment_id),
            (54, 'FILL_IN_THE_BLANK', 'I _____ (not be) so stressed now if I hadn''t procrastinated last week. (3->2)',
             'would not be', 'I would not be so stressed now if I hadn''t procrastinated last week.',
             'ĐK Hỗn hợp (3->2).', 'HARD', v_topic_daily_routines_id),

            -- Type: REARRANGE
            (54, 'REARRANGE', 'if / I / had / slept / I / (not) / be / would / tired / now', NULL,
             'If I had slept, I would not be tired now.', 'Sắp xếp câu ĐK Hỗn hợp (3->2).', 'EASY', v_topic_health_id),
            (54, 'REARRANGE', 'if / I / you / were / I / gone / have / (not) / would', NULL,
             'If I were you, I would not have gone.', 'Sắp xếp câu ĐK Hỗn hợp (2->3).', 'EASY', v_topic_travel_id),
            (54, 'REARRANGE', 'he / be / would / rich / now / if / he / saved / had / money', NULL,
             'He would be rich now if he had saved money.', 'Sắp xếp câu ĐK Hỗn hợp (3->2).', 'EASY',
             v_topic_future_plans_id),
            (54, 'REARRANGE', 'if / she / (not) / were / afraid / spiders / she / have / would / helped / us', NULL,
             'If she were not afraid of spiders, she would have helped us.', 'Sắp xếp câu ĐK Hỗn hợp (2->3).', 'MEDIUM',
             v_topic_animals_id),
            (54, 'REARRANGE', 'if / I / taken / had / the / map / we / (not) / be / would / lost / now', NULL,
             'If I had taken the map, we would not be lost now.', 'Sắp xếp câu ĐK Hỗn hợp (3->2).', 'MEDIUM',
             v_topic_travel_id),
            (54, 'REARRANGE', 'if / he / better / were / at / English / he / gotten / have / would / the / job', NULL,
             'If he were better at English, he would have gotten the job.', 'Sắp xếp câu ĐK Hỗn hợp (2->3).', 'MEDIUM',
             v_topic_jobs_and_careers_id),
            (54, 'REARRANGE',
             'if / the / driver / (not) / been / had / tired / he / (not) / be / would / in / hospital / now', NULL,
             'If the driver had not been tired, he would not be in the hospital now.', 'Sắp xếp câu ĐK Hỗn hợp (3->2).',
             'HARD', v_topic_health_id),
            (54, 'REARRANGE', 'if / the / internet / faster / were / the / download / finished / have / would', NULL,
             'If the internet were faster, the download would have finished.', 'Sắp xếp câu ĐK Hỗn hợp (2->3).', 'HARD',
             v_topic_technology_id),
            (54, 'REARRANGE',
             'we / have / would / a / bigger / house / now / if / we / (not) / spent / had / the / money', NULL,
             'We would have a bigger house now if we had not spent the money.', 'Sắp xếp câu ĐK Hỗn hợp (3->2).',
             'HARD', v_topic_shopping_id),

            -- Type: COMPLETE_THE_SENTENCE
            (54, 'COMPLETE_THE_SENTENCE', 'If / I / win / the / lottery / last / year / I / be / rich / now', NULL,
             'If I had won the lottery last year, I would be rich now.', 'Hoàn thành câu ĐK Hỗn hợp (3->2).', 'EASY',
             v_topic_future_plans_id),
            (54, 'COMPLETE_THE_SENTENCE', 'If / I / be / you / I / accept / the / offer / yesterday', NULL,
             'If I were you, I would have accepted the offer yesterday.', 'Hoàn thành câu ĐK Hỗn hợp (2->3).', 'EASY',
             v_topic_jobs_and_careers_id),
            (54, 'COMPLETE_THE_SENTENCE', 'He / (not) / be / sick / now / if / he / (not) / eat / that / food', NULL,
             'He would not be sick now if he had not eaten that food.', 'Hoàn thành câu ĐK Hỗn hợp (3->2).', 'EASY',
             v_topic_food_and_drinks_id),
            (54, 'COMPLETE_THE_SENTENCE', 'If / he / (not) / be / so / shy / he / ask / her / out / last / night', NULL,
             'If he were not so shy, he would have asked her out last night.', 'Hoàn thành câu ĐK Hỗn hợp (2->3).',
             'MEDIUM', v_topic_family_id),
            (54, 'COMPLETE_THE_SENTENCE', 'If / she / (not) / miss / the / train / she / be / here / now', NULL,
             'If she had not missed the train, she would be here now.', 'Hoàn thành câu ĐK Hỗn hợp (3->2).', 'MEDIUM',
             v_topic_transportation_id),
            (54, 'COMPLETE_THE_SENTENCE', 'If / I / know / programming / I / apply / for / that / job / last / month',
             NULL, 'If I knew programming, I would have applied for that job last month.',
             'Hoàn thành câu ĐK Hỗn hợp (2->3).', 'MEDIUM', v_topic_technology_id),
            (54, 'COMPLETE_THE_SENTENCE', 'If / the / patient / take / the / medicine / he / be / alive / today', NULL,
             'If the patient had taken the medicine, he would be alive today.', 'Hoàn thành câu ĐK Hỗn hợp (3->2).',
             'HARD', v_topic_health_id),
            (54, 'COMPLETE_THE_SENTENCE', 'If / I / be / the / manager / I / (not) / let / him / fail / the / project',
             NULL, 'If I were the manager, I would not have let him fail the project.',
             'Hoàn thành câu ĐK Hỗn hợp (2->3).', 'HARD', v_topic_jobs_and_careers_id),
            (54, 'COMPLETE_THE_SENTENCE',
             'The / world / be / better / now / if / we / (not) / damage / the / environment / so / much', NULL,
             'The world would be better now if we had not damaged the environment so much.',
             'Hoàn thành câu ĐK Hỗn hợp (3->2).', 'HARD', v_topic_environment_id),

            -- Type: REWRITE_THE_SENTENCE
            (54, 'REWRITE_THE_SENTENCE', 'I didn''t win the lottery, so I''m not rich now.', 'If I...',
             'If I had won the lottery, I would be rich now.', 'Viết lại câu ĐK Hỗn hợp (3->2).', 'EASY',
             v_topic_future_plans_id),
            (54, 'REWRITE_THE_SENTENCE', 'I am not a good cook, so I didn''t make dinner last night.', 'If I...',
             'If I were a good cook, I would have made dinner last night.', 'Viết lại câu ĐK Hỗn hợp (2->3).', 'EASY',
             v_topic_food_and_drinks_id),
            (54, 'REWRITE_THE_SENTENCE', 'He didn''t study, so he is not a graduate now.', 'If he...',
             'If he had studied, he would be a graduate now.', 'Viết lại câu ĐK Hỗn hợp (3->2).', 'EASY',
             v_topic_school_life_id),
            (54, 'REWRITE_THE_SENTENCE', 'I didn''t buy the ticket, so I am not at the concert now.', 'If I...',
             'If I had bought the ticket, I would be at the concert now.', 'Viết lại câu ĐK Hỗn hợp (3->2).', 'MEDIUM',
             v_topic_entertainment_id),
            (54, 'REWRITE_THE_SENTENCE', 'He isn''t flexible, so he didn''t get the job.', 'If he...',
             'If he were more flexible, he would have gotten the job.', 'Viết lại câu ĐK Hỗn hợp (2->3).', 'MEDIUM',
             v_topic_jobs_and_careers_id),
            (54, 'REWRITE_THE_SENTENCE', 'She didn''t listen to my advice, so she is in trouble now.', 'If she...',
             'If she had listened to my advice, she would not be in trouble now.', 'Viết lại câu ĐK Hỗn hợp (3->2).',
             'MEDIUM', v_topic_family_id),
            (54, 'REWRITE_THE_SENTENCE', 'He isn''t a fast runner, so he didn''t win the race.', 'If he...',
             'If he were a fast runner, he would have won the race.', 'Viết lại câu ĐK Hỗn hợp (2->3).', 'HARD',
             v_topic_sports_id),
            (54, 'REWRITE_THE_SENTENCE', 'The company didn''t adapt, so it is bankrupt now.', 'If the company...',
             'If the company had adapted, it would not be bankrupt now.', 'Viết lại câu ĐK Hỗn hợp (3->2).', 'HARD',
             v_topic_jobs_and_careers_id),
            (54, 'REWRITE_THE_SENTENCE', 'I don''t have a key, so I couldn''t open the door.', 'If I...',
             'If I had a key, I could have opened the door.', 'Viết lại câu ĐK Hỗn hợp (2->3).', 'HARD',
             v_topic_daily_routines_id),

            -- =================================================================================
            -- Grammar ID: 55 - Câu Điều Kiện - Biến thể & Đảo ngữ (MỚI)
            -- =================================================================================

            -- Type: FILL_IN_THE_BLANK
            (55, 'FILL_IN_THE_BLANK', 'We can''t play _____ it stops raining.', 'unless',
             'We can''t play unless it stops raining.', 'Biến thể (Unless = If...not).', 'EASY', v_topic_weather_id),
            (55, 'FILL_IN_THE_BLANK', '_____ I rich, I would buy that boat.', 'Were',
             'Were I rich, I would buy that boat.', 'Đảo ngữ loại 2.', 'EASY', v_topic_shopping_id),
            (55, 'FILL_IN_THE_BLANK', '_____ you see John, tell him to call me.', 'Should',
             'Should you see John, tell him to call me.', 'Đảo ngữ loại 1.', 'EASY', v_topic_family_id),
            (55, 'FILL_IN_THE_BLANK', '_____ I studied, I would have failed.', 'Had...not',
             'Had I not studied, I would have failed.', 'Đảo ngữ loại 3 (phủ định).', 'MEDIUM', v_topic_school_life_id),
            (55, 'FILL_IN_THE_BLANK', 'The meeting will be cancelled _____ the manager arrives.', 'unless',
             'The meeting will be cancelled unless the manager arrives.', 'Biến thể (Unless).', 'MEDIUM',
             v_topic_jobs_and_careers_id),
            (55, 'FILL_IN_THE_BLANK', '_____ he to be promoted, he would move to London.', 'Were',
             'Were he to be promoted, he would move to London.', 'Đảo ngữ loại 2 (dạng Were + S + to V).', 'MEDIUM',
             v_topic_jobs_and_careers_id),
            (55, 'FILL_IN_THE_BLANK', '_____ the storm been predicted, we would have stayed home.', 'Had',
             'Had the storm been predicted, we would have stayed home.', 'Đảo ngữ loại 3.', 'HARD', v_topic_weather_id),
            (55, 'FILL_IN_THE_BLANK', '_____ the technology fail, we have a backup plan.', 'Should',
             'Should the technology fail, we have a backup plan.', 'Đảo ngữ loại 1.', 'HARD', v_topic_technology_id),
            (55, 'FILL_IN_THE_BLANK', 'You won''t get healthy _____ you change your diet.', 'unless',
             'You won''t get healthy unless you change your diet.', 'Biến thể (Unless).', 'HARD', v_topic_health_id),

            -- Type: REARRANGE
            (55, 'REARRANGE', 'unless / you / pay / (not) / get / will / you / ticket / a', NULL,
             'You will not get a ticket unless you pay.', 'Sắp xếp câu (Unless).', 'EASY', v_topic_entertainment_id),
            (55, 'REARRANGE', 'should / you / need / help / ask / just', NULL, 'Should you need help, just ask.',
             'Sắp xếp câu đảo ngữ loại 1.', 'EASY', v_topic_daily_routines_id),
            (55, 'REARRANGE', 'were / I / you / I / (not) / go / would', NULL, 'Were I you, I would not go.',
             'Sắp xếp câu đảo ngữ loại 2.', 'EASY', v_topic_travel_id),
            (55, 'REARRANGE', 'had / he / faster / run / he / won / have / would', NULL,
             'Had he run faster, he would have won.', 'Sắp xếp câu đảo ngữ loại 3.', 'MEDIUM', v_topic_sports_id),
            (55, 'REARRANGE', 'we / leave / must / now / unless / we / want / to / be / late', NULL,
             'We must leave now unless we want to be late.', 'Sắp xếp câu (Unless).', 'MEDIUM',
             v_topic_transportation_id),
            (55, 'REARRANGE', 'were / she / to / here / be / she / (not) / agree / would', NULL,
             'Were she to be here, she would not agree.', 'Sắp xếp câu đảo ngữ loại 2 (to V).', 'MEDIUM',
             v_topic_family_id),
            (55, 'REARRANGE', 'had / he / (not) / been / sick / he / come / have / would', NULL,
             'Had he not been sick, he would have come.', 'Sắp xếp câu đảo ngữ loại 3 (phủ định).', 'HARD',
             v_topic_health_id),
            (55, 'REARRANGE', 'should / there / be / fire / a / use / the / elevator / (not) / do', NULL,
             'Should there be a fire, do not use the elevator.', 'Sắp xếp câu đảo ngữ loại 1.', 'HARD',
             v_topic_daily_routines_id),
            (55, 'REARRANGE', 'unless / we / funding / get / the / fail / will / project', NULL,
             'The project will fail unless we get funding.', 'Sắp xếp câu (Unless).', 'HARD', v_topic_future_plans_id),

            -- Type: COMPLETE_THE_SENTENCE
            (55, 'COMPLETE_THE_SENTENCE', 'You / fail / unless / you / try / harder', NULL,
             'You will fail unless you try harder.', 'Hoàn thành câu (Unless).', 'EASY', v_topic_school_life_id),
            (55, 'COMPLETE_THE_SENTENCE', 'Should / it / snow / the / school / close', NULL,
             'Should it snow, the school will close.', 'Hoàn thành câu đảo ngữ loại 1.', 'EASY', v_topic_weather_id),
            (55, 'COMPLETE_THE_SENTENCE', 'Were / I / a / king / I / live / in / a / castle', NULL,
             'Were I a king, I would live in a castle.', 'Hoàn thành câu đảo ngữ loại 2.', 'EASY', v_topic_culture_id),
            (55, 'COMPLETE_THE_SENTENCE', 'Had / I / see / him / I / tell / him / the / news', NULL,
             'Had I seen him, I would have told him the news.', 'Hoàn thành câu đảo ngữ loại 3.', 'MEDIUM',
             v_topic_news_and_media_id),
            (55, 'COMPLETE_THE_SENTENCE', 'I / (not) / forgive / him / unless / he / apologize', NULL,
             'I will not forgive him unless he apologizes.', 'Hoàn thành câu (Unless).', 'MEDIUM', v_topic_family_id),
            (55, 'COMPLETE_THE_SENTENCE', 'Were / the / sun / to / explode / we / all / die', NULL,
             'Were the sun to explode, we would all die.', 'Hoàn thành câu đảo ngữ loại 2 (to V).', 'MEDIUM',
             v_topic_environment_id),
            (55, 'COMPLETE_THE_SENTENCE', 'Had / the / warning / be / issued / lives / could / be / saved', NULL,
             'Had the warning been issued, lives could have been saved.', 'Hoàn thành câu đảo ngữ loại 3 (bị động).',
             'HARD', v_topic_news_and_media_id),
            (55, 'COMPLETE_THE_SENTENCE', 'Should / this / product / fail / the / company / lose / millions', NULL,
             'Should this product fail, the company will lose millions.', 'Hoàn thành câu đảo ngữ loại 1.', 'HARD',
             v_topic_jobs_and_careers_id),
            (55, 'COMPLETE_THE_SENTENCE', 'The / system / (not) / be / secure / unless / you / update / it', NULL,
             'The system will not be secure unless you update it.', 'Hoàn thành câu (Unless).', 'HARD',
             v_topic_technology_id),

            -- Type: REWRITE_THE_SENTENCE
            (55, 'REWRITE_THE_SENTENCE', 'If you don''t pay, you can''t enter.', 'Unless...',
             'Unless you pay, you can''t enter.', 'Viết lại câu (Unless).', 'EASY', v_topic_entertainment_id),
            (55, 'REWRITE_THE_SENTENCE', 'If you see him, say hi.', 'Should...', 'Should you see him, say hi.',
             'Viết lại câu (Đảo ngữ loại 1).', 'EASY', v_topic_family_id),
            (55, 'REWRITE_THE_SENTENCE', 'If I were taller, I would play.', 'Were...', 'Were I taller, I would play.',
             'Viết lại câu (Đảo ngữ loại 2).', 'EASY', v_topic_sports_id),
            (55, 'REWRITE_THE_SENTENCE', 'If he had arrived on time, he would have met her.', 'Had...',
             'Had he arrived on time, he would have met her.', 'Viết lại câu (Đảo ngữ loại 3).', 'MEDIUM',
             v_topic_transportation_id),
            (55, 'REWRITE_THE_SENTENCE', 'We will cancel the picnic if it doesn''t stop raining.',
             'We will cancel the picnic unless...', 'We will cancel the picnic unless it stops raining.',
             'Viết lại câu (Unless).', 'MEDIUM', v_topic_holidays_id),
            (55, 'REWRITE_THE_SENTENCE', 'If he were to ask, she would say yes.', 'Were...',
             'Were he to ask, she would say yes.', 'Viết lại câu (Đảo ngữ loại 2).', 'MEDIUM', v_topic_family_id),
            (55, 'REWRITE_THE_SENTENCE', 'If the patient had not received treatment, he would have died.', 'Had...',
             'Had the patient not received treatment, he would have died.', 'Viết lại câu (Đảo ngữ loại 3).', 'HARD',
             v_topic_health_id),
            (55, 'REWRITE_THE_SENTENCE', 'If a security breach should occur, the system will lock down.', 'Should...',
             'Should a security breach occur, the system will lock down.', 'Viết lại câu (Đảo ngữ loại 1).', 'HARD',
             v_topic_technology_id),
            (55, 'REWRITE_THE_SENTENCE', 'The animal will attack if it feels threatened.',
             'The animal will not attack unless...', 'The animal will not attack unless it feels threatened.',
             'Viết lại câu (Unless).', 'HARD', v_topic_animals_id);

    END
$$;

DO
$$
    DECLARE
        -- Khai báo biến cho 20 chủ đề
        topic_id_1  INTEGER;
        topic_id_2  INTEGER;
        topic_id_3  INTEGER;
        topic_id_4  INTEGER;
        topic_id_5  INTEGER;
        topic_id_6  INTEGER;
        topic_id_7  INTEGER;
        topic_id_8  INTEGER;
        topic_id_9  INTEGER;
        topic_id_10 INTEGER;
        topic_id_11 INTEGER;
        topic_id_12 INTEGER;
        topic_id_13 INTEGER;
        topic_id_14 INTEGER;
        topic_id_15 INTEGER;
        topic_id_16 INTEGER;
        topic_id_17 INTEGER;
        topic_id_18 INTEGER;
        topic_id_19 INTEGER;
        topic_id_20 INTEGER;
    BEGIN
        -- Lấy ID cho 20 chủ đề và gán vào biến
        SELECT id INTO topic_id_1 FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_2 FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_3 FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_4 FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_5 FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_6 FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_7 FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_8 FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_9 FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_10 FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_11 FROM topics WHERE name = 'Technology' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_12 FROM topics WHERE name = 'Sports' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_13 FROM topics WHERE name = 'Environment' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_14 FROM topics WHERE name = 'Transportation' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_15 FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_16 FROM topics WHERE name = 'Holidays' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_17 FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_18 FROM topics WHERE name = 'News and Media' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_19 FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id_20 FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;

-- Chèn dữ liệu bài tập
        INSERT INTO grammar_exercises (grammar_id, question_type, question, extension, answer, explanation, level,
                                       topic_id)
        VALUES

-- ========== Grammar 56: Câu hỏi đuôi - Quy tắc cơ bản (Bộ MỚI) [36 câu] ==========

-- EASY
(56, 'FILL_IN_THE_BLANK', E'The dog is cute, _____?', E'be/it', E'The dog is cute, isn''t it?',
 E'Mệnh đề khẳng định (is), đuôi phủ định (isn''t). Chủ ngữ "The dog" -> "it".', 'EASY', topic_id_17),
(56, 'FILL_IN_THE_BLANK', E'You are not a student, _____?', E'be/you', E'You are not a student, are you?',
 E'Mệnh đề phủ định (are not), đuôi khẳng định (are).', 'EASY', topic_id_6),
(56, 'FILL_IN_THE_BLANK', E'He runs fast, _____?', E'do/he', E'He runs fast, doesn''t he?',
 E'Mệnh đề khẳng định (runs - HTĐ), mượn trợ động từ "does" (doesn''t).', 'EASY', topic_id_12),
(56, 'COMPLETE_THE_SENTENCE', E'She / can / swim / (tag?)', NULL, E'She can swim, can''t she?',
 E'Mệnh đề khẳng định (can), đuôi phủ định (can''t).', 'EASY', topic_id_12),
(56, 'COMPLETE_THE_SENTENCE', E'It / was / cold / yesterday / (tag?)', NULL, E'It was cold yesterday, wasn''t it?',
 E'Mệnh đề khẳng định (was), đuôi phủ định (wasn''t).', 'EASY', topic_id_2),
(56, 'COMPLETE_THE_SENTENCE', E'They / do not / like / homework / (tag?)', NULL, E'They do not like homework, do they?',
 E'Mệnh đề phủ định (do not), đuôi khẳng định (do).', 'EASY', topic_id_6),
(56, 'REARRANGE', E'she / ? / isn''t / beautiful, / She / is', NULL, E'She is beautiful, isn''t she?',
 E'Sắp xếp câu hỏi đuôi cơ bản (+, -).', 'EASY', topic_id_10),
(56, 'REARRANGE', E'they / ? / don''t / work / They / here, / do', NULL, E'They work here, don''t they?',
 E'Sắp xếp câu hỏi đuôi thì HTĐ (+, -).', 'EASY', topic_id_9),
(56, 'REARRANGE', E'it / ? / It / won''t / will / rain,', NULL, E'It won''t rain, will it?',
 E'Sắp xếp câu hỏi đuôi thì Tương lai (-, +).', 'EASY', topic_id_2),
(56, 'REWRITE_THE_SENTENCE', E'He is a doctor. (Add tag)', NULL, E'He is a doctor, isn''t he?',
 E'Mệnh đề khẳng định (+), đuôi phủ định (-).', 'EASY', topic_id_9),
(56, 'REWRITE_THE_SENTENCE', E'You are not busy. (Add tag)', NULL, E'You are not busy, are you?',
 E'Mệnh đề phủ định (-), đuôi khẳng định (+).', 'EASY', topic_id_1),
(56, 'REWRITE_THE_SENTENCE', E'She speaks English. (Add tag)', NULL, E'She speaks English, doesn''t she?',
 E'Mệnh đề khẳng định (speaks), đuôi phủ định (doesn''t).', 'EASY', topic_id_19),

-- MEDIUM
(56, 'FILL_IN_THE_BLANK', E'They hadn''t met before, _____?', E'have/they', E'They hadn''t met before, had they?',
 E'Mệnh đề phủ định (hadn''t), đuôi khẳng định (had).', 'MEDIUM', topic_id_10),
(56, 'FILL_IN_THE_BLANK', E'He should study harder, _____?', E'should/he', E'He should study harder, shouldn''t he?',
 E'Mệnh đề khẳng định (should), đuôi phủ định (shouldn''t).', 'MEDIUM', topic_id_6),
(56, 'FILL_IN_THE_BLANK', E'Your friends went to the party, _____?', E'do/they',
 E'Your friends went to the party, didn''t they?',
 E'Mệnh đề khẳng định (went - QKĐ), chủ ngữ "Your friends" -> "they", đuôi "didn''t".', 'MEDIUM', topic_id_15),
(56, 'COMPLETE_THE_SENTENCE', E'This / computer / doesn''t / work / (tag?)', NULL,
 E'This computer doesn''t work, does it?',
 E'Mệnh đề phủ định (doesn''t work), đuôi khẳng định (does). Chủ ngữ "This computer" -> "it".', 'MEDIUM', topic_id_11),
(56, 'COMPLETE_THE_SENTENCE', E'She / was / sleeping / (tag?)', NULL, E'She was sleeping, wasn''t she?',
 E'Mệnh đề khẳng định (was sleeping), đuôi phủ định (wasn''t).', 'MEDIUM', topic_id_1),
(56, 'COMPLETE_THE_SENTENCE', E'He / couldn''t / find / his / job / (tag?)', NULL,
 E'He couldn''t find his job, could he?', E'Mệnh đề phủ định (couldn''t), đuôi khẳng định (could).', 'MEDIUM',
 topic_id_9),
(56, 'REARRANGE', E'it / ? / isn''t / is / This / yours,', NULL, E'This is yours, isn''t it?',
 E'Sắp xếp câu hỏi đuôi (This -> it).', 'MEDIUM', topic_id_5),
(56, 'REARRANGE', E'she / ? / didn''t / She / forgot / it,', NULL, E'She forgot it, didn''t she?',
 E'Sắp xếp câu hỏi đuôi thì QKĐ (+, -).', 'MEDIUM', topic_id_1),
(56, 'REARRANGE', E'they / ? / have / They / haven''t / finished,', NULL, E'They haven''t finished, have they?',
 E'Sắp xếp câu hỏi đuôi thì HTHT (-, +).', 'MEDIUM', topic_id_9),
(56, 'REWRITE_THE_SENTENCE', E'The children are playing outside. (Add tag)', NULL,
 E'The children are playing outside, aren''t they?', E'Chủ ngữ "The children" -> "they".', 'MEDIUM', topic_id_10),
(56, 'REWRITE_THE_SENTENCE', E'He won''t be joining the team. (Add tag)', NULL,
 E'He won''t be joining the team, will he?', E'Mệnh đề phủ định (won''t), đuôi khẳng định (will).', 'MEDIUM',
 topic_id_12),
(56, 'REWRITE_THE_SENTENCE', E'This news sounds interesting. (Add tag)', NULL,
 E'This news sounds interesting, doesn''t it?',
 E'Chủ ngữ "This news" -> "it". Mệnh đề khẳng định (sounds), đuôi phủ định (doesn''t).', 'MEDIUM', topic_id_18),

-- HARD
(56, 'FILL_IN_THE_BLANK', E'He''d (He had) left before you came, _____?', E'have/he',
 E'He''d left before you came, hadn''t he?',
 E'''He''d'' = "He had". Mệnh đề khẳng định (had left), đuôi phủ định (hadn''t).', 'HARD', topic_id_1),
(56, 'FILL_IN_THE_BLANK', E'She''s (She has) never been to Japan, _____?', E'have/she',
 E'She''s never been to Japan, has she?', E'''She''s'' = "She has". Mệnh đề phủ định (never), đuôi khẳng định (has).',
 'HARD', topic_id_4),
(56, 'FILL_IN_THE_BLANK', E'You must be the new manager, _____?', E'be/you',
 E'You must be the new manager, aren''t you?', E'"must" (suy luận ở hiện tại), đuôi dùng "be" (aren''t).', 'HARD',
 topic_id_9),
(56, 'COMPLETE_THE_SENTENCE', E'He / has / his / breakfast / at / 7 / AM / (tag?)', NULL,
 E'He has his breakfast at 7 AM, doesn''t he?', E'"has" là động từ chính (HTĐ), mượn trợ động từ "does" (doesn''t).',
 'HARD', topic_id_1),
(56, 'COMPLETE_THE_SENTENCE', E'They / must / have / seen / the / report / (tag?)', NULL,
 E'They must have seen the report, haven''t they?', E'"must have + V3" (suy luận QK), đuôi dùng "have" (haven''t).',
 'HARD', topic_id_18),
(56, 'COMPLETE_THE_SENTENCE', E'She / had / better / leave / now / (tag?)', NULL,
 E'She had better leave now, hadn''t she?', E'"had better", đuôi dùng "had" (hadn''t).', 'HARD', topic_id_20),
(56, 'REARRANGE', E'he / ? / He / ought / apologize, / shouldn''t / to', NULL, E'He ought to apologize, shouldn''t he?',
 E'"ought to" có đuôi là "shouldn''t".', 'HARD', topic_id_18),
(56, 'REARRANGE', E'it / ? / didn''t / It / to / rain, / used', NULL, E'It used to rain, didn''t it?',
 E'"used to" có đuôi là "didn''t".', 'HARD', topic_id_2),
(56, 'REARRANGE', E'he / ? / He''s / (is) / doctor, / isn''t / a', NULL, E'He''s a doctor, isn''t he?',
 E'''He''s'' = "He is".', 'HARD', topic_id_9),
(56, 'REWRITE_THE_SENTENCE', E'That was a waste of time. (Add tag)', NULL, E'That was a waste of time, wasn''t it?',
 E'Chủ ngữ "That" -> "it".', 'HARD', topic_id_11),
(56, 'REWRITE_THE_SENTENCE', E'He''d (He would) rather not go. (Add tag)', NULL, E'He''d rather not go, would he?',
 E'''He''d'' = "He would". Mệnh đề phủ định (not go), đuôi khẳng định (would).', 'HARD', topic_id_7),
(56, 'REWRITE_THE_SENTENCE', E'This won''t take long. (Add tag)', NULL, E'This won''t take long, will it?',
 E'Chủ ngữ "This" -> "it". Mệnh đề phủ định (won''t), đuôi khẳng định (will).', 'HARD', topic_id_9),

-- ========== Grammar 57: Câu hỏi đuôi - Động từ đặc biệt (Bộ MỚI) [36 câu] ==========

-- EASY
(57, 'FILL_IN_THE_BLANK', E'I am a good student, _____?', E'be/I', E'I am a good student, aren''t I?',
 E'Mệnh đề "I am", đuôi là "aren''t I?".', 'EASY', topic_id_6),
(57, 'FILL_IN_THE_BLANK', E'Let''s go to the beach, _____?', E'shall/we', E'Let''s go to the beach, shall we?',
 E'Mệnh đề "Let''s", đuôi là "shall we?".', 'EASY', topic_id_16),
(57, 'FILL_IN_THE_BLANK', E'Help me, _____?', E'will/you', E'Help me, will you?',
 E'Câu mệnh lệnh khẳng định, đuôi là "will you?".', 'EASY', topic_id_5),
(57, 'COMPLETE_THE_SENTENCE', E'I / am / not / wrong / (tag?)', NULL, E'I am not wrong, am I?',
 E'Mệnh đề "I am not", đuôi là "am I?".', 'EASY', topic_id_18),
(57, 'COMPLETE_THE_SENTENCE', E'Let''s / eat / pizza / (tag?)', NULL, E'Let''s eat pizza, shall we?',
 E'Mệnh đề "Let''s", đuôi là "shall we?".', 'EASY', topic_id_3),
(57, 'COMPLETE_THE_SENTENCE', E'Don''t / talk / (tag?)', NULL, E'Don''t talk, will you?',
 E'Câu mệnh lệnh phủ định, đuôi là "will you?".', 'EASY', topic_id_6),
(57, 'REARRANGE', E'we / ? / shall / dance, / Let''s', NULL, E'Let''s dance, shall we?', E'Câu đề nghị "Let''s...".',
 'EASY', topic_id_15),
(57, 'REARRANGE', E'I / ? / I / am / aren''t / early,', NULL, E'I am early, aren''t I?', E'Câu "I am...".', 'EASY',
 topic_id_1),
(57, 'REARRANGE', E'you / ? / will / Stop / it,', NULL, E'Stop it, will you?', E'Câu mệnh lệnh.', 'EASY', topic_id_11),
(57, 'REWRITE_THE_SENTENCE', E'I am the winner. (Add tag)', NULL, E'I am the winner, aren''t I?',
 E'Mệnh đề "I am", đuôi là "aren''t I?".', 'EASY', topic_id_12),
(57, 'REWRITE_THE_SENTENCE', E'Let''s start. (Add tag)', NULL, E'Let''s start, shall we?',
 E'Mệnh đề "Let''s", đuôi là "shall we?".', 'EASY', topic_id_9),
(57, 'REWRITE_THE_SENTENCE', E'Wait here. (Add tag)', NULL, E'Wait here, will you?',
 E'Câu mệnh lệnh, đuôi là "will you?".', 'EASY', topic_id_14),

-- MEDIUM
(57, 'FILL_IN_THE_BLANK', E'Don''t touch that, _____?', E'will/you', E'Don''t touch that, will you?',
 E'Câu mệnh lệnh phủ định, đuôi là "will you?".', 'MEDIUM', topic_id_17),
(57, 'FILL_IN_THE_BLANK', E'I am the only one, _____?', E'be/I', E'I am the only one, aren''t I?',
 E'Mệnh đề "I am", đuôi là "aren''t I?".', 'MEDIUM', topic_id_10),
(57, 'FILL_IN_THE_BLANK', E'Let''s not argue, _____?', E'shall/we', E'Let''s not argue, shall we?',
 E'Mệnh đề "Let''s not", đuôi vẫn là "shall we?".', 'MEDIUM', topic_id_10),
(57, 'COMPLETE_THE_SENTENCE', E'I / am / not / invited / (tag?)', NULL, E'I am not invited, am I?',
 E'Mệnh đề "I am not", đuôi là "am I?".', 'MEDIUM', topic_id_16),
(57, 'COMPLETE_THE_SENTENCE', E'Try / again / (tag?)', NULL, E'Try again, will you?',
 E'Câu mệnh lệnh, đuôi là "will you?".', 'MEDIUM', topic_id_6),
(57, 'COMPLETE_THE_SENTENCE', E'Let''s / check / the / technology / (tag?)', NULL,
 E'Let''s check the technology, shall we?', E'Mệnh đề "Let''s", đuôi là "shall we?".', 'MEDIUM', topic_id_11),
(57, 'REARRANGE', E'I / ? / I / am / not / am / fired,', NULL, E'I am not fired, am I?', E'Câu "I am not...".',
 'MEDIUM', topic_id_9),
(57, 'REARRANGE', E'will / ? / you / forget / Don''t / to / lock / the / door,', NULL,
 E'Don''t forget to lock the door, will you?', E'Câu mệnh lệnh phủ định.', 'MEDIUM', topic_id_1),
(57, 'REARRANGE', E'we / ? / shall / travel / Let''s / together,', NULL, E'Let''s travel together, shall we?',
 E'Câu đề nghị "Let''s...".', 'MEDIUM', topic_id_4),
(57, 'REWRITE_THE_SENTENCE', E'I am working on it. (Add tag)', NULL, E'I am working on it, aren''t I?',
 E'Mệnh đề "I am", đuôi là "aren''t I?".', 'MEDIUM', topic_id_9),
(57, 'REWRITE_THE_SENTENCE', E'Let''s take a break. (Add tag)', NULL, E'Let''s take a break, shall we?',
 E'Mệnh đề "Let''s", đuôi là "shall we?".', 'MEDIUM', topic_id_1),
(57, 'REWRITE_THE_SENTENCE', E'Don''t shout. (Add tag)', NULL, E'Don''t shout, will you?', E'Câu mệnh lệnh phủ định.',
 'MEDIUM', topic_id_18),

-- HARD
(57, 'FILL_IN_THE_BLANK', E'I wish to see the manager, _____?', E'may/I', E'I wish to see the manager, may I?',
 E'Mệnh đề "I wish", đuôi là "may I?".', 'HARD', topic_id_9),
(57, 'FILL_IN_THE_BLANK', E'I am not the person responsible, _____?', E'be/I',
 E'I am not the person responsible, am I?', E'Mệnh đề "I am not", đuôi là "am I?".', 'HARD', topic_id_9),
(57, 'FILL_IN_THE_BLANK', E'Let us know your decision, _____?', E'will/you', E'Let us know your decision, will you?',
 E'"Let us" (cho phép, hãy) là câu mệnh lệnh, đuôi là "will you?".', 'HARD', topic_id_20),
(57, 'COMPLETE_THE_SENTENCE', E'I / wish / to / join / the / club / (tag?)', NULL, E'I wish to join the club, may I?',
 E'Mệnh đề "I wish", đuôi là "may I?".', 'HARD', topic_id_12),
(57, 'COMPLETE_THE_SENTENCE', E'Let / me / help / you / with / that / (tag?)', NULL,
 E'Let me help you with that, will you?', E'"Let me" (để tôi) là câu mệnh lệnh, đuôi là "will you?".', 'HARD',
 topic_id_10),
(57, 'COMPLETE_THE_SENTENCE', E'I''m / your / best / friend / (tag?)', NULL, E'I''m your best friend, aren''t I?',
 E'Mệnh đề "I''m", đuôi là "aren''t I?".', 'HARD', topic_id_10),
(57, 'REARRANGE', E'I / may / ? / I / leave / wish / to / early,', NULL, E'I wish to leave early, may I?',
 E'Câu "I wish...".', 'HARD', topic_id_9),
(57, 'REARRANGE', E'me / Let / go, / will / ? / you', NULL, E'Let me go, will you?', E'Câu "Let me" (cho phép).',
 'HARD', topic_id_15),
(57, 'REARRANGE', E'I / ? / I / aren''t / am / in / charge,', NULL, E'I am in charge, aren''t I?', E'Câu "I am...".',
 'HARD', topic_id_9),
(57, 'REWRITE_THE_SENTENCE', E'I am sure about this. (Add tag)', NULL, E'I am sure about this, aren''t I?',
 E'Mệnh đề "I am", đuôi là "aren''t I?".', 'HARD', topic_id_18),
(57, 'REWRITE_THE_SENTENCE', E'Always remember this rule. (Add tag)', NULL, E'Always remember this rule, will you?',
 E'Câu mệnh lệnh (khẳng định), đuôi là "will you?".', 'HARD', topic_id_6),
(57, 'REWRITE_THE_SENTENCE', E'Let''s analyze the data. (Add tag)', NULL, E'Let''s analyze the data, shall we?',
 E'Mệnh đề "Let''s", đuôi là "shall we?".', 'HARD', topic_id_11),

-- ========== Grammar 58: Câu hỏi đuôi - Chủ ngữ đặc biệt (Bộ MỚI) [36 câu] ==========

-- EASY
(58, 'FILL_IN_THE_BLANK', E'Somebody is crying, _____?', E'be/they', E'Somebody is crying, aren''t they?',
 E'Chủ ngữ "Somebody" -> "they". "is" -> "aren''t".', 'EASY', topic_id_10),
(58, 'FILL_IN_THE_BLANK', E'Everything looks clean, _____?', E'do/it', E'Everything looks clean, doesn''t it?',
 E'Chủ ngữ "Everything" -> "it". "looks" -> "doesn''t".', 'EASY', topic_id_1),
(58, 'FILL_IN_THE_BLANK', E'That isn''t right, _____?', E'be/it', E'That isn''t right, is it?',
 E'Chủ ngữ "That" -> "it".', 'EASY', topic_id_18),
(58, 'COMPLETE_THE_SENTENCE', E'Everyone / is / happy / (tag?)', NULL, E'Everyone is happy, aren''t they?',
 E'Chủ ngữ "Everyone" -> "they". "is" -> "aren''t".', 'EASY', topic_id_10),
(58, 'COMPLETE_THE_SENTENCE', E'Something / smells / good / (tag?)', NULL, E'Something smells good, doesn''t it?',
 E'Chủ ngữ "Something" -> "it". "smells" -> "doesn''t".', 'EASY', topic_id_3),
(58, 'COMPLETE_THE_SENTENCE', E'These / are / not / your / keys / (tag?)', NULL, E'These are not your keys, are they?',
 E'Chủ ngữ "These" -> "they".', 'EASY', topic_id_1),
(58, 'REARRANGE', E'they / ? / Everyone / passed, / didn''t', NULL, E'Everyone passed, didn''t they?',
 E'Chủ ngữ "Everyone" -> "they".', 'EASY', topic_id_6),
(58, 'REARRANGE', E'it / ? / This / isn''t / is / expensive,', NULL, E'This is expensive, isn''t it?',
 E'Chủ ngữ "This" -> "it".', 'EASY', topic_id_5),
(58, 'REARRANGE', E'it / ? / Anything / didn''t / break, / did', NULL, E'Anything didn''t break, did it?',
 E'Chủ ngữ "Anything" (phủ định) -> "it".', 'EASY', topic_id_11),
(58, 'REWRITE_THE_SENTENCE', E'Someone is coming. (Add tag)', NULL, E'Someone is coming, aren''t they?',
 E'Chủ ngữ "Someone" -> "they". "is" -> "aren''t".', 'EASY', topic_id_1),
(58, 'REWRITE_THE_SENTENCE', E'Those are big animals. (Add tag)', NULL, E'Those are big animals, aren''t they?',
 E'Chủ ngữ "Those" -> "they".', 'EASY', topic_id_17),
(58, 'REWRITE_THE_SENTENCE', E'Everything is ready. (Add tag)', NULL, E'Everything is ready, isn''t it?',
 E'Chủ ngữ "Everything" -> "it".', 'EASY', topic_id_16),

-- MEDIUM
(58, 'FILL_IN_THE_BLANK', E'Nobody knows the answer, _____?', E'do/they', E'Nobody knows the answer, do they?',
 E'Chủ ngữ "Nobody" -> "they". Mệnh đề phủ định, đuôi khẳng định (do).', 'MEDIUM', topic_id_6),
(58, 'FILL_IN_THE_BLANK', E'Nothing was lost, _____?', E'be/it', E'Nothing was lost, was it?',
 E'Chủ ngữ "Nothing" -> "it". Mệnh đề phủ định, đuôi khẳng định (was).', 'MEDIUM', topic_id_5),
(58, 'FILL_IN_THE_BLANK', E'These aren''t on sale, _____?', E'be/they', E'These aren''t on sale, are they?',
 E'Chủ ngữ "These" -> "they".', 'MEDIUM', topic_id_5),
(58, 'COMPLETE_THE_SENTENCE', E'Someone / has / used / my / computer / (tag?)', NULL,
 E'Someone has used my computer, haven''t they?', E'Chủ ngữ "Someone" -> "they". "has" -> "haven''t".', 'MEDIUM',
 topic_id_11),
(58, 'COMPLETE_THE_SENTENCE', E'Everything / in / the / environment / is / connected / (tag?)', NULL,
 E'Everything in the environment is connected, isn''t it?', E'Chủ ngữ "Everything" -> "it".', 'MEDIUM', topic_id_13),
(58, 'COMPLETE_THE_SENTENCE', E'No one / will / help / us / (tag?)', NULL, E'No one will help us, will they?',
 E'Chủ ngữ "No one" -> "they". Mệnh đề phủ định, đuôi khẳng định (will).', 'MEDIUM', topic_id_20),
(58, 'REARRANGE', E'it / ? / did / Nothing / changed,', NULL, E'Nothing changed, did it?',
 E'Chủ ngữ "Nothing" -> "it" (phủ định).', 'MEDIUM', topic_id_11),
(58, 'REARRANGE', E'they / ? / Those / are / aren''t / cheap,', NULL, E'Those aren''t cheap, are they?',
 E'Chủ ngữ "Those" -> "they".', 'MEDIUM', topic_id_5),
(58, 'REARRANGE', E'they / ? / has / Everyone / eaten, / haven''t', NULL, E'Everyone has eaten, haven''t they?',
 E'Chủ ngữ "Everyone" -> "they". "has" -> "haven''t".', 'MEDIUM', topic_id_3),
(58, 'REWRITE_THE_SENTENCE', E'Anybody can join the club. (Add tag)', NULL, E'Anybody can join the club, can''t they?',
 E'Chủ ngữ "Anybody" -> "they".', 'MEDIUM', topic_id_7),
(58, 'REWRITE_THE_SENTENCE', E'That wasn''t a good movie. (Add tag)', NULL, E'That wasn''t a good movie, was it?',
 E'Chủ ngữ "That" -> "it".', 'MEDIUM', topic_id_15),
(58, 'REWRITE_THE_SENTENCE', E'Nothing seems right. (Add tag)', NULL, E'Nothing seems right, does it?',
 E'Chủ ngữ "Nothing" -> "it". Mệnh đề phủ định (Nothing), đuôi khẳng định (does).', 'MEDIUM', topic_id_18),

-- HARD
(58, 'FILL_IN_THE_BLANK', E'What he proposed was brilliant, _____?', E'be/it',
 E'What he proposed was brilliant, wasn''t it?', E'Chủ ngữ là mệnh đề "What he proposed" -> "it".', 'HARD', topic_id_9),
(58, 'FILL_IN_THE_BLANK', E'Nobody had seen the news, _____?', E'have/they', E'Nobody had seen the news, had they?',
 E'Chủ ngữ "Nobody" -> "they". Mệnh đề phủ định, đuôi khẳng định (had).', 'HARD', topic_id_18),
(58, 'FILL_IN_THE_BLANK', E'Someone ought to report this, _____?', E'should/they',
 E'Someone ought to report this, shouldn''t they?', E'Chủ ngữ "Someone" -> "they". "ought to" -> "shouldn''t".', 'HARD',
 topic_id_18),
(58, 'COMPLETE_THE_SENTENCE', E'Everything / about / the / holiday / was / planned / (tag?)', NULL,
 E'Everything about the holiday was planned, wasn''t it?', E'Chủ ngữ "Everything" -> "it".', 'HARD', topic_id_16),
(58, 'COMPLETE_THE_SENTENCE', E'That / this / technology / failed / is / a / problem / (tag?)', NULL,
 E'That this technology failed is a problem, isn''t it?', E'Chủ ngữ là mệnh đề "That this..." -> "it".', 'HARD',
 topic_id_11),
(58, 'COMPLETE_THE_SENTENCE', E'No one / could / have / predicted / this / (tag?)', NULL,
 E'No one could have predicted this, could they?',
 E'Chủ ngữ "No one" -> "they". Mệnh đề phủ định, đuôi khẳng định (could).', 'HARD', topic_id_18),
(58, 'REARRANGE', E'it / ? / wasn''t / What / she / said / true, / was', NULL, E'What she said was true, wasn''t it?',
 E'Chủ ngữ là mệnh đề "What she said" -> "it".', 'HARD', topic_id_18),
(58, 'REARRANGE', E'they / ? / have / has / Nobody / to / leave,', NULL, E'Nobody has to leave, do they?',
 E'"has to" (HTĐ), mượn "do". "Nobody" -> "they".', 'HARD', topic_id_9),
(58, 'REARRANGE', E'it / ? / isn''t / is / clear, / Why / he / left', NULL, E'Why he left is clear, isn''t it?',
 E'Chủ ngữ là mệnh đề "Why he left" -> "it".', 'HARD', topic_id_10),
(58, 'REWRITE_THE_SENTENCE', E'Someone had better tell the boss. (Add tag)', NULL,
 E'Someone had better tell the boss, hadn''t they?', E'"had better" -> "hadn''t". "Someone" -> "they".', 'HARD',
 topic_id_9),
(58, 'REWRITE_THE_SENTENCE', E'Nothing in this report makes sense. (Add tag)', NULL,
 E'Nothing in this report makes sense, does it?', E'Chủ ngữ "Nothing" -> "it". Mệnh đề phủ định.', 'HARD', topic_id_18),
(58, 'REWRITE_THE_SENTENCE', E'Everyone will be impressed by this cultural show. (Add tag)', NULL,
 E'Everyone will be impressed by this cultural show, won''t they?', E'Chủ ngữ "Everyone" -> "they".', 'HARD',
 topic_id_19),

-- ========== Grammar 59: Câu hỏi đuôi với từ mang nghĩa phủ định (Bộ MỚI) [36 câu] ==========

-- EASY
(59, 'FILL_IN_THE_BLANK', E'He never plays sports, _____?', E'do/he', E'He never plays sports, does he?',
 E'"never" (phủ định), đuôi khẳng định (does).', 'EASY', topic_id_12),
(59, 'FILL_IN_THE_BLANK', E'She is rarely sick, _____?', E'be/she', E'She is rarely sick, is she?',
 E'"rarely" (phủ định), đuôi khẳng định (is).', 'EASY', topic_id_8),
(59, 'FILL_IN_THE_BLANK', E'They have no pets, _____?', E'do/they', E'They have no pets, do they?',
 E'"have no" (HTĐ), mượn "do".', 'EASY', topic_id_17),
(59, 'COMPLETE_THE_SENTENCE', E'He / seldom / eats / fast / food / (tag?)', NULL, E'He seldom eats fast food, does he?',
 E'"seldom" (phủ định), đuôi khẳng định (does).', 'EASY', topic_id_3),
(59, 'COMPLETE_THE_SENTENCE', E'Nobody / is / home / (tag?)', NULL, E'Nobody is home, are they?',
 E'"Nobody" (phủ định), chủ ngữ "they", đuôi "are".', 'EASY', topic_id_10),
(59, 'COMPLETE_THE_SENTENCE', E'She / has / no / friends / (tag?)', NULL, E'She has no friends, does she?',
 E'"has no" (HTĐ), mượn "does".', 'EASY', topic_id_10),
(59, 'REARRANGE', E'he / ? / He / does / visits, / seldom', NULL, E'He seldom visits, does he?',
 E'Mệnh đề chứa "seldom" (phủ định).', 'EASY', topic_id_10),
(59, 'REARRANGE', E'they / ? / knew, / did / Nobody', NULL, E'Nobody knew, did they?',
 E'Mệnh đề chứa "Nobody" (phủ định).', 'EASY', topic_id_18),
(59, 'REARRANGE', E'is / ? / She / she / never / late,', NULL, E'She is never late, is she?',
 E'Mệnh đề chứa "never" (phủ định).', 'EASY', topic_id_1),
(59, 'REWRITE_THE_SENTENCE', E'He never studies. (Add tag)', NULL, E'He never studies, does he?',
 E'"never" (phủ định), đuôi khẳng định.', 'EASY', topic_id_6),
(59, 'REWRITE_THE_SENTENCE', E'Nothing is wrong. (Add tag)', NULL, E'Nothing is wrong, is it?',
 E'"Nothing" (phủ định), đuôi khẳng định.', 'EASY', topic_id_11),
(59, 'REWRITE_THE_SENTENCE', E'She rarely drinks coffee. (Add tag)', NULL, E'She rarely drinks coffee, does she?',
 E'"rarely" (phủ định), đuôi khẳng định.', 'EASY', topic_id_3),

-- MEDIUM
(59, 'FILL_IN_THE_BLANK', E'You hardly know him, _____?', E'do/you', E'You hardly know him, do you?',
 E'"hardly" (phủ định), đuôi khẳng định (do).', 'MEDIUM', topic_id_10),
(59, 'FILL_IN_THE_BLANK', E'They found nothing, _____?', E'do/they', E'They found nothing, did they?',
 E'"nothing" (phủ định), đuôi khẳng định (did).', 'MEDIUM', topic_id_18),
(59, 'FILL_IN_THE_BLANK', E'She has barely slept, _____?', E'have/she', E'She has barely slept, has she?',
 E'"barely" (phủ định), đuôi khẳng định (has).', 'MEDIUM', topic_id_8),
(59, 'COMPLETE_THE_SENTENCE', E'Neither / answer / is / correct / (tag?)', NULL, E'Neither answer is correct, is it?',
 E'"Neither" (phủ định), chủ ngữ "it" (answer), đuôi khẳng định (is).', 'MEDIUM', topic_id_6),
(59, 'COMPLETE_THE_SENTENCE', E'He / scarcely / mentioned / the / plan / (tag?)', NULL,
 E'He scarcely mentioned the plan, did he?', E'"scarcely" (phủ định), đuôi khẳng định (did).', 'MEDIUM', topic_id_20),
(59, 'COMPLETE_THE_SENTENCE', E'There / is / little / time / left / (tag?)', NULL,
 E'There is little time left, is there?', E'"little" (ít, phủ định), đuôi khẳng định (is there).', 'MEDIUM',
 topic_id_1),
(59, 'REARRANGE', E'he / ? / He / can / does / speak, / hardly', NULL, E'He can hardly speak, can he?',
 E'Mệnh đề chứa "hardly" (phủ định).', 'MEDIUM', topic_id_8),
(59, 'REARRANGE', E'they / ? / did / of / No / one / agreed,', NULL, E'No one agreed, did they?',
 E'Mệnh đề chứa "No one" (phủ định).', 'MEDIUM', topic_id_18),
(59, 'REARRANGE', E'said / ? / has / He / nothing, / has / he', NULL, E'He has said nothing, has he?',
 E'Mệnh đề chứa "nothing" (phủ định).', 'MEDIUM', topic_id_18),
(59, 'REWRITE_THE_SENTENCE', E'He rarely travels. (Add tag)', NULL, E'He rarely travels, does he?',
 E'"rarely" (phủ định), đuôi khẳng định.', 'MEDIUM', topic_id_4),
(59, 'REWRITE_THE_SENTENCE', E'Nobody is listening. (Add tag)', NULL, E'Nobody is listening, are they?',
 E'"Nobody" (phủ định), chủ ngữ "they", đuôi "are".', 'MEDIUM', topic_id_15),
(59, 'REWRITE_THE_SENTENCE', E'This job has no future. (Add tag)', NULL, E'This job has no future, does it?',
 E'"has no" (HTĐ), mượn "do" (does).', 'MEDIUM', topic_id_20),

-- HARD
(59, 'FILL_IN_THE_BLANK', E'He had barely started when it rained, _____?', E'have/he',
 E'He had barely started when it rained, had he?', E'"barely" (phủ định), đuôi khẳng định (had).', 'HARD', topic_id_2),
(59, 'FILL_IN_THE_BLANK', E'No student failed the exam, _____?', E'do/they', E'No student failed the exam, did they?',
 E'"No student" (phủ định), đuôi khẳng định (did).', 'HARD', topic_id_6),
(59, 'FILL_IN_THE_BLANK', E'You should rarely use this technology, _____?', E'should/you',
 E'You should rarely use this technology, should you?', E'"rarely" (phủ định), đuôi khẳng định (should).', 'HARD',
 topic_id_11),
(59, 'COMPLETE_THE_SENTENCE', E'It / is / seldom / wise / to / argue / (tag?)', NULL,
 E'It is seldom wise to argue, is it?', E'"seldom" (phủ định), đuôi khẳng định (is).', 'HARD', topic_id_18),
(59, 'COMPLETE_THE_SENTENCE', E'None / of / these / animals / are / dangerous / (tag?)', NULL,
 E'None of these animals are dangerous, are they?', E'"None" (phủ định), chủ ngữ "they", đuôi khẳng định (are).',
 'HARD', topic_id_17),
(59, 'COMPLETE_THE_SENTENCE', E'He / never / thought / about / the / future / (tag?)', NULL,
 E'He never thought about the future, did he?', E'"never" (phủ định), đuôi khẳng định (did).', 'HARD', topic_id_20),
(59, 'REARRANGE', E'he / ? / He / has / does / car, / no', NULL, E'He has no car, does he?', E'Mệnh đề "has no" (HTĐ).',
 'HARD', topic_id_14),
(59, 'REARRANGE', E'they / ? / will / of / None / them / come,', NULL, E'None of them will come, will they?',
 E'Mệnh đề "None" (phủ định).', 'HARD', topic_id_20),
(59, 'REARRANGE', E'is / ? / in / There / hope, / is / it / little', NULL, E'There is little hope, is there?',
 E'"little" (phủ định).', 'HARD', topic_id_20),
(59, 'REWRITE_THE_SENTENCE', E'She seldom complains about her job. (Add tag)', NULL,
 E'She seldom complains about her job, does she?', E'"seldom" (phủ định), đuôi khẳng định.', 'HARD', topic_id_9),
(59, 'REWRITE_THE_SENTENCE', E'No news is good news. (Add tag)', NULL, E'No news is good news, is it?',
 E'Chủ ngữ "No news" (phủ định) -> "it".', 'HARD', topic_id_18),
(59, 'REWRITE_THE_SENTENCE', E'These animals hardly ever attack. (Add tag)', NULL,
 E'These animals hardly ever attack, do they?', E'"hardly ever" (phủ định), đuôi khẳng định (do).', 'HARD',
 topic_id_17),

-- ========== Grammar 60: Động từ khuyết thiếu - Khái niệm & Đặc điểm (Bộ MỚI) [36 câu] ==========

-- EASY
(60, 'FILL_IN_THE_BLANK', E'We _____ (must) hurry up.', E'must', E'We must hurry up.',
 E'Động từ khuyết thiếu "must" + V(nguyên thể "hurry").', 'EASY', topic_id_14),
(60, 'FILL_IN_THE_BLANK', E'It _____ (will) be sunny tomorrow.', E'will', E'It will be sunny tomorrow.',
 E'Động từ khuyết thiếu "will" + V(nguyên thể "be").', 'EASY', topic_id_2),
(60, 'FILL_IN_THE_BLANK', E'_____ (May) I borrow your pen?', E'May', E'May I borrow your pen?',
 E'Động từ khuyết thiếu "May" + S + V(nguyên thể "borrow").', 'EASY', topic_id_6),
(60, 'COMPLETE_THE_SENTENCE', E'You / should / eat / healthy / food.', NULL, E'You should eat healthy food.',
 E'Cấu trúc S + modal (should) + V(nguyên thể).', 'EASY', topic_id_8),
(60, 'COMPLETE_THE_SENTENCE', E'She / cannot / sing / well.', NULL, E'She cannot sing well.',
 E'Cấu trúc S + modal (cannot) + V(nguyên thể).', 'EASY', topic_id_15),
(60, 'COMPLETE_THE_SENTENCE', E'He / can / run / fast.', NULL, E'He can run fast.',
 E'Cấu trúc S + modal (can) + V(nguyên thể).', 'EASY', topic_id_12),
(60, 'REARRANGE', E'drive / He / can''t / a / car', NULL, E'He can''t drive a car.',
 E'S + modal (can''t) + V(nguyên thể).', 'EASY', topic_id_14),
(60, 'REARRANGE', E'We / go / should / now', NULL, E'We should go now.', E'S + modal (should) + V(nguyên thể).', 'EASY',
 topic_id_1),
(60, 'REARRANGE', E'not / You / touch / must / that', NULL, E'You must not touch that.',
 E'S + modal + not + V(nguyên thể).', 'EASY', topic_id_17),
(60, 'REWRITE_THE_SENTENCE', E'It is necessary to sleep.', E'must', E'You must sleep.',
 E'"must" (cần thiết) + V(nguyên thể).', 'EASY', topic_id_8),
(60, 'REWRITE_THE_SENTENCE', E'She knows how to cook.', E'can', E'She can cook.', E'"can" (khả năng) + V(nguyên thể).',
 'EASY', topic_id_3),
(60, 'REWRITE_THE_SENTENCE', E'It is a good idea to study.', E'should', E'You should study.',
 E'"should" (lời khuyên) + V(nguyên thể).', 'EASY', topic_id_6),

-- MEDIUM
(60, 'FILL_IN_THE_BLANK', E'He _____ (could) not attend the meeting yesterday.', E'could',
 E'He could not attend the meeting yesterday.', E'Dạng phủ định QK: modal (could) + not + V(nguyên thể).', 'MEDIUM',
 topic_id_9),
(60, 'FILL_IN_THE_BLANK', E'_____ (Will) you be at home tonight?', E'Will', E'Will you be at home tonight?',
 E'Dạng câu hỏi: Modal (Will) + S + V(nguyên thể).', 'MEDIUM', topic_id_1),
(60, 'FILL_IN_THE_BLANK', E'We _____ (ought) to respect the culture.', E'ought', E'We ought to respect the culture.',
 E'"ought to" + V(nguyên thể "respect").', 'MEDIUM', topic_id_19),
(60, 'COMPLETE_THE_SENTENCE', E'That / might / be / a / good / idea.', NULL, E'That might be a good idea.',
 E'"might" (suy đoán) + V(nguyên thể "be").', 'MEDIUM', topic_id_20),
(60, 'COMPLETE_THE_SENTENCE', E'You / should / not / waste / your / time.', NULL, E'You should not waste your time.',
 E'Dạng phủ định: modal (should) + not + V(nguyên thể).', 'MEDIUM', topic_id_7),
(60, 'COMPLETE_THE_SENTENCE', E'She / used / to / be / very / active.', NULL, E'She used to be very active.',
 E'"used to" (đã từng) + V(nguyên thể "be").', 'MEDIUM', topic_id_12),
(60, 'REARRANGE', E'She / be / must / joking', NULL, E'She must be joking.', E'S + modal (must) + V(nguyên thể "be").',
 'MEDIUM', topic_id_18),
(60, 'REARRANGE', E'not / He / come / might / to / the / party', NULL, E'He might not come to the party.',
 E'S + modal + not + V(nguyên thể).', 'MEDIUM', topic_id_16),
(60, 'REARRANGE', E'you / ? / Will / marry / me', NULL, E'Will you marry me?', E'Modal (Will) + S + V(nguyên thể).',
 'MEDIUM', topic_id_10),
(60, 'REWRITE_THE_SENTENCE', E'Is it okay if I open the window?', E'May', E'May I open the window?',
 E'"May" (xin phép) + S + V(nguyên thể).', 'MEDIUM', topic_id_2),
(60, 'REWRITE_THE_SENTENCE', E'It is not a good idea to travel alone.', E'shouldn''t', E'You shouldn''t travel alone.',
 E'"shouldn''t" (khuyên) + V(nguyên thể).', 'MEDIUM', topic_id_4),
(60, 'REWRITE_THE_SENTENCE', E'It''s possible she is lost.', E'might', E'She might be lost.',
 E'"might" (suy đoán) + V(nguyên thể).', 'MEDIUM', topic_id_4),

-- HARD
(60, 'FILL_IN_THE_BLANK', E'The new policy _____ (should) be implemented soon.', E'should',
 E'The new policy should be implemented soon.', E'"should" + be + V3 (Bị động).', 'HARD', topic_id_9),
(60, 'FILL_IN_THE_BLANK', E'He _____ (must) not have understood the instructions.', E'must',
 E'He must not have understood the instructions.', E'"must not" + have + V3 (Suy luận phủ định QK).', 'HARD',
 topic_id_6),
(60, 'FILL_IN_THE_BLANK', E'That _____ (can) not be the only solution.', E'can', E'That cannot be the only solution.',
 E'"cannot" (suy luận phủ định) + V(nguyên thể "be").', 'HARD', topic_id_11),
(60, 'COMPLETE_THE_SENTENCE', E'The / news / might / not / be / true.', NULL, E'The news might not be true.',
 E'"might not" (suy đoán phủ định) + V(nguyên thể "be").', 'HARD', topic_id_18),
(60, 'COMPLETE_THE_SENTENCE', E'You / had / better / check / the / data.', NULL, E'You had better check the data.',
 E'"had better" (nên) + V(nguyên thể "check").', 'HARD', topic_id_11),
(60, 'COMPLETE_THE_SENTENCE', E'This / animal / could / become / extinct.', NULL, E'This animal could become extinct.',
 E'"could" (khả năng) + V(nguyên thể "become").', 'HARD', topic_id_17),
(60, 'REARRANGE', E'be / This / cannot / serious', NULL, E'This cannot be serious.',
 E'S + modal (cannot) + V(nguyên thể "be").', 'HARD', topic_id_18),
(60, 'REARRANGE', E'He / finish / must / have / by / now', NULL, E'He must have finished by now.',
 E'S + modal (must) + have + V3.', 'HARD', topic_id_9),
(60, 'REARRANGE', E'not / You / enter / must / the / area', NULL, E'You must not enter the area.',
 E'S + modal + not + V(nguyên thể).', 'HARD', topic_id_9),
(60, 'REWRITE_THE_SENTENCE', E'It is forbidden to use this device.', E'must not', E'You must not use this device.',
 E'"must not" (cấm đoán) + V(nguyên thể).', 'HARD', topic_id_11),
(60, 'REWRITE_THE_SENTENCE', E'It is possible the environment will change.', E'might', E'The environment might change.',
 E'"might" (khả năng) + V(nguyên thể "change").', 'HARD', topic_id_13),
(60, 'REWRITE_THE_SENTENCE', E'He refuses to accept the news.', E'won''t', E'He won''t accept the news.',
 E'"won''t" (từ chối, cố chấp) + V(nguyên thể).', 'HARD', topic_id_18);

-- Chèn dữ liệu bài tập
        INSERT INTO grammar_exercises (grammar_id, question_type, question, extension, answer, explanation, level,
                                       topic_id)
        VALUES

-- ========== Grammar 56: Câu hỏi đuôi - Quy tắc cơ bản [36 câu] ==========

-- EASY
(56, 'FILL_IN_THE_BLANK', E'She is a teacher, _____?', E'be/she', E'She is a teacher, isn''t she?',
 E'Mệnh đề khẳng định (is), đuôi phủ định (isn''t).', 'EASY', topic_id_9),
(56, 'FILL_IN_THE_BLANK', E'He isn''t busy, _____?', E'be/he', E'He isn''t busy, is he?',
 E'Mệnh đề phủ định (isn''t), đuôi khẳng định (is).', 'EASY', topic_id_1),
(56, 'FILL_IN_THE_BLANK', E'You like cats, _____?', E'do/you', E'You like cats, don''t you?',
 E'Mệnh đề khẳng định (like - HTĐ), mượn trợ động từ "do" (don''t).', 'EASY', topic_id_17),
(56, 'COMPLETE_THE_SENTENCE', E'They / are / from / Spain / (tag?)', NULL, E'They are from Spain, aren''t they?',
 E'Mệnh đề khẳng định (are), đuôi phủ định (aren''t).', 'EASY', topic_id_19),
(56, 'COMPLETE_THE_SENTENCE', E'It / is / not / raining / (tag?)', NULL, E'It is not raining, is it?',
 E'Mệnh đề phủ định (is not), đuôi khẳng định (is).', 'EASY', topic_id_2),
(56, 'COMPLETE_THE_SENTENCE', E'He / plays / football / (tag?)', NULL, E'He plays football, doesn''t he?',
 E'Mệnh đề khẳng định (plays - HTĐ), mượn trợ động từ "does" (doesn''t).', 'EASY', topic_id_12),
(56, 'REARRANGE', E'you / ? / are / You / aren''t / tired,', NULL, E'You are tired, aren''t you?',
 E'Sắp xếp câu hỏi đuôi cơ bản (+, -).', 'EASY', topic_id_8),
(56, 'REARRANGE', E'she / ? / doesn''t / She / cook, / does', NULL, E'She doesn''t cook, does she?',
 E'Sắp xếp câu hỏi đuôi cơ bản (-, +).', 'EASY', topic_id_3),
(56, 'REARRANGE', E'it / ? / isn''t / beautiful, / It / is', NULL, E'It is beautiful, isn''t it?',
 E'Sắp xếp câu hỏi đuôi cơ bản (+, -).', 'EASY', topic_id_7),
(56, 'REWRITE_THE_SENTENCE', E'He is your brother. (Add tag)', NULL, E'He is your brother, isn''t he?',
 E'Mệnh đề khẳng định (+), đuôi phủ định (-).', 'EASY', topic_id_10),
(56, 'REWRITE_THE_SENTENCE', E'You don''t eat fish. (Add tag)', NULL, E'You don''t eat fish, do you?',
 E'Mệnh đề phủ định (-), đuôi khẳng định (+).', 'EASY', topic_id_3),
(56, 'REWRITE_THE_SENTENCE', E'They are happy. (Add tag)', NULL, E'They are happy, aren''t they?',
 E'Mệnh đề khẳng định (+), đuôi phủ định (-).', 'EASY', topic_id_10),

-- MEDIUM
(56, 'FILL_IN_THE_BLANK', E'You will come to the party, _____?', E'will/you',
 E'You will come to the party, won''t you?', E'Mệnh đề khẳng định (will), đuôi phủ định (won''t).', 'MEDIUM',
 topic_id_15),
(56, 'FILL_IN_THE_BLANK', E'He can''t speak Japanese, _____?', E'can/he', E'He can''t speak Japanese, can he?',
 E'Mệnh đề phủ định (can''t), đuôi khẳng định (can).', 'MEDIUM', topic_id_19),
(56, 'FILL_IN_THE_BLANK', E'She went to the market, _____?', E'do/she', E'She went to the market, didn''t she?',
 E'Mệnh đề khẳng định (went - QKĐ), mượn trợ động từ "did" (didn''t).', 'MEDIUM', topic_id_5),
(56, 'COMPLETE_THE_SENTENCE', E'They / have / finished / the / job / (tag?)', NULL,
 E'They have finished the job, haven''t they?',
 E'Mệnh đề khẳng định (have finished), dùng trợ động từ "have" (haven''t).', 'MEDIUM', topic_id_9),
(56, 'COMPLETE_THE_SENTENCE', E'He / didn''t / call / you / (tag?)', NULL, E'He didn''t call you, did he?',
 E'Mệnh đề phủ định (didn''t), đuôi khẳng định (did).', 'MEDIUM', topic_id_1),
(56, 'COMPLETE_THE_SENTENCE', E'You / should / see / a / doctor / (tag?)', NULL,
 E'You should see a doctor, shouldn''t you?', E'Mệnh đề khẳng định (should), đuôi phủ định (shouldn''t).', 'MEDIUM',
 topic_id_8),
(56, 'REARRANGE', E'you / ? / don''t / You / school, / do / like', NULL, E'You like school, don''t you?',
 E'Sắp xếp câu hỏi đuôi thì HTĐ.', 'MEDIUM', topic_id_6),
(56, 'REARRANGE', E'she / ? / has / She / hasn''t / arrived,', NULL, E'She hasn''t arrived, has she?',
 E'Sắp xếp câu hỏi đuôi thì HTHT (-, +).', 'MEDIUM', topic_id_14),
(56, 'REARRANGE', E'they / ? / didn''t / They / left / early,', NULL, E'They left early, didn''t they?',
 E'Sắp xếp câu hỏi đuôi thì QKĐ (+, -).', 'MEDIUM', topic_id_1),
(56, 'REWRITE_THE_SENTENCE', E'Your father works in a bank. (Add tag)', NULL,
 E'Your father works in a bank, doesn''t he?',
 E'Chủ ngữ "Your father" -> "he". Mệnh đề khẳng định (works), đuôi phủ định (doesn''t).', 'MEDIUM', topic_id_9),
(56, 'REWRITE_THE_SENTENCE', E'This movie wasn''t very good. (Add tag)', NULL, E'This movie wasn''t very good, was it?',
 E'Chủ ngữ "This movie" -> "it". Mệnh đề phủ định (wasn''t), đuôi khẳng định (was).', 'MEDIUM', topic_id_15),
(56, 'REWRITE_THE_SENTENCE', E'She has been studying all day. (Add tag)', NULL,
 E'She has been studying all day, hasn''t she?', E'Mệnh đề khẳng định (has been), đuôi phủ định (hasn''t).', 'MEDIUM',
 topic_id_6),

-- HARD
(56, 'FILL_IN_THE_BLANK', E'They had already eaten, _____?', E'have/they', E'They had already eaten, hadn''t they?',
 E'Mệnh đề khẳng định (had eaten - QKHT), đuôi phủ định (hadn''t).', 'HARD', topic_id_3),
(56, 'FILL_IN_THE_BLANK', E'He''s read the news, _____?', E'have/he', E'He''s read the news, hasn''t he?',
 E'''He''s'' = "He has". Mệnh đề khẳng định (has read), đuôi phủ định (hasn''t).', 'HARD', topic_id_18),
(56, 'FILL_IN_THE_BLANK', E'He''d rather go home, _____?', E'would/he', E'He''d rather go home, wouldn''t he?',
 E'''He''d'' = "He would". Mệnh đề khẳng định (would rather), đuôi phủ định (wouldn''t).', 'HARD', topic_id_1),
(56, 'COMPLETE_THE_SENTENCE', E'That / technology / must / be / expensive / (tag?)', NULL,
 E'That technology must be expensive, isn''t it?', E'Khi "must" chỉ sự suy luận ở hiện tại, dùng "is/are" ở đuôi.',
 'HARD', topic_id_11),
(56, 'COMPLETE_THE_SENTENCE', E'She / used / to / live / here / (tag?)', NULL, E'She used to live here, didn''t she?',
 E'"used to" được xem như QKĐ, đuôi mượn "did" (didn''t).', 'HARD', topic_id_10),
(56, 'COMPLETE_THE_SENTENCE', E'He / ought / to / apologize / (tag?)', NULL, E'He ought to apologize, shouldn''t he?',
 E'"ought to" (nên) có đuôi là "shouldn''t".', 'HARD', topic_id_18),
(56, 'REARRANGE', E'it / ? / That / true, / wasn''t / was / wasn''t', NULL, E'That was true, wasn''t it?',
 E'Sắp xếp câu hỏi đuôi thì QKĐ.', 'HARD', topic_id_18),
(56, 'REARRANGE', E'they / ? / had / They / hadn''t / left, / already', NULL, E'They had already left, hadn''t they?',
 E'Sắp xếp câu hỏi đuôi thì QKHT.', 'HARD', topic_id_4),
(56, 'REARRANGE', E'He / studying, / he / ? / isn''t / (is) / ''s', NULL, E'He''s studying, isn''t he?',
 E'''He''s'' = "He is".', 'HARD', topic_id_6),
(56, 'REWRITE_THE_SENTENCE', E'He had a serious accident. (Add tag)', NULL, E'He had a serious accident, didn''t he?',
 E'"had" là động từ chính (QKĐ), mượn trợ động từ "did".', 'HARD', topic_id_8),
(56, 'REWRITE_THE_SENTENCE', E'He''d (had) better stay in bed. (Add tag)', NULL,
 E'He''d better stay in bed, hadn''t he?', E'"had better" (nên), đuôi là "hadn''t".', 'HARD', topic_id_8),
(56, 'REWRITE_THE_SENTENCE', E'They must have missed the bus. (Add tag)', NULL,
 E'They must have missed the bus, haven''t they?', E'"must have + V3" (suy luận quá khứ), đuôi dùng "have/has".',
 'HARD', topic_id_14),

-- ========== Grammar 57: Câu hỏi đuôi - Động từ đặc biệt [36 câu] ==========

-- EASY
(57, 'FILL_IN_THE_BLANK', E'I am your classmate, _____?', E'be/I', E'I am your classmate, aren''t I?',
 E'Mệnh đề "I am", đuôi là "aren''t I?".', 'EASY', topic_id_6),
(57, 'FILL_IN_THE_BLANK', E'Let''s go shopping, _____?', E'shall/we', E'Let''s go shopping, shall we?',
 E'Mệnh đề "Let''s", đuôi là "shall we?".', 'EASY', topic_id_5),
(57, 'FILL_IN_THE_BLANK', E'Open the window, _____?', E'will/you', E'Open the window, will you?',
 E'Câu mệnh lệnh khẳng định, đuôi là "will you?".', 'EASY', topic_id_2),
(57, 'COMPLETE_THE_SENTENCE', E'I / am / late / (tag?)', NULL, E'I am late, aren''t I?',
 E'Mệnh đề "I am", đuôi là "aren''t I?".', 'EASY', topic_id_1),
(57, 'COMPLETE_THE_SENTENCE', E'Let''s / play / football / (tag?)', NULL, E'Let''s play football, shall we?',
 E'Mệnh đề "Let''s", đuôi là "shall we?".', 'EASY', topic_id_12),
(57, 'COMPLETE_THE_SENTENCE', E'Listen / carefully / (tag?)', NULL, E'Listen carefully, will you?',
 E'Câu mệnh lệnh, đuôi là "will you?".', 'EASY', topic_id_6),
(57, 'REARRANGE', E'we / ? / Let''s / shall / eat,', NULL, E'Let''s eat, shall we?', E'Câu đề nghị "Let''s...".',
 'EASY', topic_id_3),
(57, 'REARRANGE', E'I / ? / I / am / aren''t / smart,', NULL, E'I am smart, aren''t I?', E'Câu "I am...".', 'EASY',
 topic_id_6),
(57, 'REARRANGE', E'will / ? / you / Be / quiet,', NULL, E'Be quiet, will you?', E'Câu mệnh lệnh.', 'EASY', topic_id_6),
(57, 'REWRITE_THE_SENTENCE', E'I am right. (Add tag)', NULL, E'I am right, aren''t I?',
 E'Mệnh đề "I am", đuôi là "aren''t I?".', 'EASY', topic_id_18),
(57, 'REWRITE_THE_SENTENCE', E'Let''s have a party. (Add tag)', NULL, E'Let''s have a party, shall we?',
 E'Mệnh đề "Let''s", đuôi là "shall we?".', 'EASY', topic_id_16),
(57, 'REWRITE_THE_SENTENCE', E'Sit down. (Add tag)', NULL, E'Sit down, will you?',
 E'Câu mệnh lệnh, đuôi là "will you?".', 'EASY', topic_id_1),

-- MEDIUM
(57, 'FILL_IN_THE_BLANK', E'Don''t make noise, _____?', E'will/you', E'Don''t make noise, will you?',
 E'Câu mệnh lệnh phủ định, đuôi vẫn là "will you?".', 'MEDIUM', topic_id_6),
(57, 'FILL_IN_THE_BLANK', E'I am not lazy, _____?', E'be/I', E'I am not lazy, am I?',
 E'Mệnh đề "I am not", đuôi là "am I?".', 'MEDIUM', topic_id_9),
(57, 'FILL_IN_THE_BLANK', E'Let''s watch a movie, _____?', E'shall/we', E'Let''s watch a movie, shall we?',
 E'Mệnh đề "Let''s", đuôi là "shall we?".', 'MEDIUM', topic_id_15),
(57, 'COMPLETE_THE_SENTENCE', E'I / am / on / time / (tag?)', NULL, E'I am on time, aren''t I?',
 E'Mệnh đề "I am", đuôi là "aren''t I?".', 'MEDIUM', topic_id_9),
(57, 'COMPLETE_THE_SENTENCE', E'Don''t / be / late / (tag?)', NULL, E'Don''t be late, will you?',
 E'Câu mệnh lệnh phủ định, đuôi là "will you?".', 'MEDIUM', topic_id_1),
(57, 'COMPLETE_THE_SENTENCE', E'Let''s / start / the / project / (tag?)', NULL, E'Let''s start the project, shall we?',
 E'Mệnh đề "Let''s", đuôi là "shall we?".', 'MEDIUM', topic_id_20),
(57, 'REARRANGE', E'I / ? / I / am / not / wrong, / am', NULL, E'I am not wrong, am I?', E'Câu "I am not...".',
 'MEDIUM', topic_id_18),
(57, 'REARRANGE', E'will / ? / you / forget, / Don''t', NULL, E'Don''t forget, will you?', E'Câu mệnh lệnh phủ định.',
 'MEDIUM', topic_id_1),
(57, 'REARRANGE', E'we / ? / shall / holiday, / Let''s / plan / a', NULL, E'Let''s plan a holiday, shall we?',
 E'Câu đề nghị "Let''s...".', 'MEDIUM', topic_id_16),
(57, 'REWRITE_THE_SENTENCE', E'I am the best player. (Add tag)', NULL, E'I am the best player, aren''t I?',
 E'Mệnh đề "I am", đuôi là "aren''t I?".', 'MEDIUM', topic_id_12),
(57, 'REWRITE_THE_SENTENCE', E'Let''s not wait for him. (Add tag)', NULL, E'Let''s not wait for him, shall we?',
 E'Mệnh đề "Let''s not", đuôi vẫn là "shall we?".', 'MEDIUM', topic_id_1),
(57, 'REWRITE_THE_SENTENCE', E'Please help me with this bag. (Add tag)', NULL,
 E'Please help me with this bag, will you?', E'Câu mệnh lệnh (lịch sự), đuôi là "will you?".', 'MEDIUM', topic_id_5),

-- HARD
(57, 'FILL_IN_THE_BLANK', E'I wish to travel the world, _____?', E'may/I', E'I wish to travel the world, may I?',
 E'Mệnh đề "I wish", đuôi là "may I?".', 'HARD', topic_id_4),
(57, 'FILL_IN_THE_BLANK', E'I am supposed to be here, _____?', E'be/I', E'I am supposed to be here, aren''t I?',
 E'Mệnh đề "I am", đuôi là "aren''t I?".', 'HARD', topic_id_9),
(57, 'FILL_IN_THE_BLANK', E'Let me use your phone, _____?', E'will/you', E'Let me use your phone, will you?',
 E'"Let me/us" (cho phép tôi) là câu mệnh lệnh, đuôi là "will you?".', 'HARD', topic_id_11),
(57, 'COMPLETE_THE_SENTENCE', E'I / wish / to / make / a / complaint / (tag?)', NULL,
 E'I wish to make a complaint, may I?', E'Mệnh đề "I wish", đuôi là "may I?".', 'HARD', topic_id_5),
(57, 'COMPLETE_THE_SENTENCE', E'Let / us / go / home / now / (tag?)', NULL, E'Let us go home now, will you?',
 E'"Let us" (cho phép chúng tôi) là câu mệnh lệnh, đuôi là "will you?".', 'HARD', topic_id_1),
(57, 'COMPLETE_THE_SENTENCE', E'I''m / not / the / person / you / are / looking / for / (tag?)', NULL,
 E'I''m not the person you are looking for, am I?', E'Mệnh đề "I''m not", đuôi là "am I?".', 'HARD', topic_id_18),
(57, 'REARRANGE', E'I / may / ? / I / ask / question, / wish / to / a', NULL, E'I wish to ask a question, may I?',
 E'Câu "I wish...".', 'HARD', topic_id_6),
(57, 'REARRANGE', E'us / Let / finish / will / ? / you / this,', NULL, E'Let us finish this, will you?',
 E'Câu "Let us" (cho phép).', 'HARD', topic_id_9),
(57, 'REARRANGE', E'I / ? / I / aren''t / am / in / trouble,', NULL, E'I am in trouble, aren''t I?', E'Câu "I am...".',
 'HARD', topic_id_18),
(57, 'REWRITE_THE_SENTENCE', E'I am in charge of this project. (Add tag)', NULL,
 E'I am in charge of this project, aren''t I?', E'Mệnh đề "I am", đuôi là "aren''t I?".', 'HARD', topic_id_9),
(57, 'REWRITE_THE_SENTENCE', E'Do be careful. (Add tag)', NULL, E'Do be careful, will you?',
 E'Câu mệnh lệnh nhấn mạnh (Do + V), đuôi là "will you?".', 'HARD', topic_id_14),
(57, 'REWRITE_THE_SENTENCE', E'Let''s review this cultural tradition. (Add tag)', NULL,
 E'Let''s review this cultural tradition, shall we?', E'Mệnh đề "Let''s", đuôi là "shall we?".', 'HARD', topic_id_19),

-- ========== Grammar 58: Câu hỏi đuôi - Chủ ngữ đặc biệt [36 câu] ==========

-- EASY
(58, 'FILL_IN_THE_BLANK', E'Everyone is here, _____?', E'be/they', E'Everyone is here, aren''t they?',
 E'Chủ ngữ "Everyone" -> "they". "is" -> "aren''t".', 'EASY', topic_id_10),
(58, 'FILL_IN_THE_BLANK', E'Something is wrong, _____?', E'be/it', E'Something is wrong, isn''t it?',
 E'Chủ ngữ "Something" -> "it".', 'EASY', topic_id_11),
(58, 'FILL_IN_THE_BLANK', E'This is your book, _____?', E'be/it', E'This is your book, isn''t it?',
 E'Chủ ngữ "This" -> "it".', 'EASY', topic_id_6),
(58, 'COMPLETE_THE_SENTENCE', E'Everybody / likes / the / movie / (tag?)', NULL,
 E'Everybody likes the movie, don''t they?', E'Chủ ngữ "Everybody" -> "they". "likes" -> "don''t".', 'EASY',
 topic_id_15),
(58, 'COMPLETE_THE_SENTENCE', E'Everything / seems / okay / (tag?)', NULL, E'Everything seems okay, doesn''t it?',
 E'Chủ ngữ "Everything" -> "it". "seems" -> "doesn''t".', 'EASY', topic_id_8),
(58, 'COMPLETE_THE_SENTENCE', E'That / was / fun / (tag?)', NULL, E'That was fun, wasn''t it?',
 E'Chủ ngữ "That" -> "it".', 'EASY', topic_id_15),
(58, 'REARRANGE', E'they / ? / Everyone / came, / didn''t', NULL, E'Everyone came, didn''t they?',
 E'Chủ ngữ "Everyone" -> "they".', 'EASY', topic_id_10),
(58, 'REARRANGE', E'it / ? / This / isn''t / is / yours,', NULL, E'This is yours, isn''t it?',
 E'Chủ ngữ "This" -> "it".', 'EASY', topic_id_5),
(58, 'REARRANGE', E'it / ? / Anything / didn''t / happen, / did', NULL, E'Anything didn''t happen, did it?',
 E'Chủ ngữ "Anything" (trong câu phủ định) -> "it".', 'EASY', topic_id_18),
(58, 'REWRITE_THE_SENTENCE', E'Somebody is at the door. (Add tag)', NULL, E'Somebody is at the door, aren''t they?',
 E'Chủ ngữ "Somebody" -> "they". "is" -> "aren''t".', 'EASY', topic_id_1),
(58, 'REWRITE_THE_SENTENCE', E'These are your shoes. (Add tag)', NULL, E'These are your shoes, aren''t they?',
 E'Chủ ngữ "These" -> "they".', 'EASY', topic_id_5),
(58, 'REWRITE_THE_SENTENCE', E'Everything is expensive. (Add tag)', NULL, E'Everything is expensive, isn''t it?',
 E'Chủ ngữ "Everything" -> "it".', 'EASY', topic_id_5),

-- MEDIUM
(58, 'FILL_IN_THE_BLANK', E'Nobody called, _____?', E'do/they', E'Nobody called, did they?',
 E'Chủ ngữ "Nobody" -> "they". Mệnh đề phủ định, đuôi khẳng định (did).', 'MEDIUM', topic_id_18),
(58, 'FILL_IN_THE_BLANK', E'Nothing happened, _____?', E'do/it', E'Nothing happened, did it?',
 E'Chủ ngữ "Nothing" -> "it". Mệnh đề phủ định, đuôi khẳng định (did).', 'MEDIUM', topic_id_18),
(58, 'FILL_IN_THE_BLANK', E'Those aren''t your keys, _____?', E'be/they', E'Those aren''t your keys, are they?',
 E'Chủ ngữ "Those" -> "they".', 'MEDIUM', topic_id_1),
(58, 'COMPLETE_THE_SENTENCE', E'Someone / has / taken / my / pen / (tag?)', NULL,
 E'Someone has taken my pen, haven''t they?', E'Chủ ngữ "Someone" -> "they". "has" -> "haven''t".', 'MEDIUM',
 topic_id_6),
(58, 'COMPLETE_THE_SENTENCE', E'Everything / was / perfect / (tag?)', NULL, E'Everything was perfect, wasn''t it?',
 E'Chủ ngữ "Everything" -> "it".', 'MEDIUM', topic_id_16),
(58, 'COMPLETE_THE_SENTENCE', E'No one / is / ready / (tag?)', NULL, E'No one is ready, are they?',
 E'Chủ ngữ "No one" -> "they". Mệnh đề phủ định, đuôi khẳng định (are).', 'MEDIUM', topic_id_20),
(58, 'REARRANGE', E'it / ? / happened, / did / Nothing', NULL, E'Nothing happened, did it?',
 E'Chủ ngữ "Nothing" -> "it" (phủ định).', 'MEDIUM', topic_id_18),
(58, 'REARRANGE', E'they / ? / aren''t / Those / cars, / are / new', NULL, E'Those are new cars, aren''t they?',
 E'Chủ ngữ "Those" -> "they".', 'MEDIUM', topic_id_14),
(58, 'REARRANGE', E'they / ? / haven''t / Everyone / has / arrived,', NULL, E'Everyone has arrived, haven''t they?',
 E'Chủ ngữ "Everyone" -> "they". "has" -> "haven''t".', 'MEDIUM', topic_id_4),
(58, 'REWRITE_THE_SENTENCE', E'Anybody can answer this. (Add tag)', NULL, E'Anybody can answer this, can''t they?',
 E'Chủ ngữ "Anybody" -> "they".', 'MEDIUM', topic_id_6),
(58, 'REWRITE_THE_SENTENCE', E'That isn''t the right way. (Add tag)', NULL, E'That isn''t the right way, is it?',
 E'Chủ ngữ "That" -> "it".', 'MEDIUM', topic_id_4),
(58, 'REWRITE_THE_SENTENCE', E'Nothing was said. (Add tag)', NULL, E'Nothing was said, was it?',
 E'Chủ ngữ "Nothing" -> "it". Mệnh đề phủ định, đuôi khẳng định.', 'MEDIUM', topic_id_18),

-- HARD
(58, 'FILL_IN_THE_BLANK', E'What you said was wrong, _____?', E'be/it', E'What you said was wrong, wasn''t it?',
 E'Chủ ngữ là mệnh đề "What you said" -> "it".', 'HARD', topic_id_18),
(58, 'FILL_IN_THE_BLANK', E'Nobody has complained, _____?', E'have/they', E'Nobody has complained, have they?',
 E'Chủ ngữ "Nobody" -> "they". Mệnh đề phủ định, đuôi khẳng định (have).', 'HARD', topic_id_9),
(58, 'FILL_IN_THE_BLANK', E'Someone used to work here, _____?', E'do/they', E'Someone used to work here, didn''t they?',
 E'Chủ ngữ "Someone" -> "they". "used to" -> "didn''t".', 'HARD', topic_id_9),
(58, 'COMPLETE_THE_SENTENCE', E'Everything / about / the / culture / is / fascinating / (tag?)', NULL,
 E'Everything about the culture is fascinating, isn''t it?', E'Chủ ngữ "Everything" -> "it".', 'HARD', topic_id_19),
(58, 'COMPLETE_THE_SENTENCE', E'That / he / quit / his / job / is / surprising / (tag?)', NULL,
 E'That he quit his job is surprising, isn''t it?', E'Chủ ngữ là mệnh đề "That he quit..." -> "it".', 'HARD',
 topic_id_9),
(58, 'COMPLETE_THE_SENTENCE', E'No one / thinks / this / plan / will / work / (tag?)', NULL,
 E'No one thinks this plan will work, do they?',
 E'Chủ ngữ "No one" -> "they". Mệnh đề phủ định (No one), đuôi khẳng định (do).', 'HARD', topic_id_20),
(58, 'REARRANGE', E'it / ? / wasn''t / What / happened / was / terrible,', NULL,
 E'What happened was terrible, wasn''t it?', E'Chủ ngữ là mệnh đề "What happened" -> "it".', 'HARD', topic_id_18),
(58, 'REARRANGE', E'they / ? / have / has / Nobody / called,', NULL, E'Nobody has called, have they?',
 E'Chủ ngữ "Nobody" -> "they". "has" -> "have". Mệnh đề phủ định.', 'HARD', topic_id_1),
(58, 'REARRANGE', E'it / ? / isn''t / is / true, / That / he / lied', NULL, E'That he lied is true, isn''t it?',
 E'Chủ ngữ là mệnh đề "That he lied" -> "it".', 'HARD', topic_id_18),
(58, 'REWRITE_THE_SENTENCE', E'Someone had to finish the report. (Add tag)', NULL,
 E'Someone had to finish the report, didn''t they?', E'"had to" là QKĐ, mượn "did". "Someone" -> "they".', 'HARD',
 topic_id_9),
(58, 'REWRITE_THE_SENTENCE', E'Nothing in this shop is cheap. (Add tag)', NULL,
 E'Nothing in this shop is cheap, is it?', E'Chủ ngữ "Nothing" -> "it". Mệnh đề phủ định.', 'HARD', topic_id_5),
(58, 'REWRITE_THE_SENTENCE', E'Everybody is using this technology. (Add tag)', NULL,
 E'Everybody is using this technology, aren''t they?', E'Chủ ngữ "Everybody" -> "they". "is" -> "aren''t".', 'HARD',
 topic_id_11),

-- ========== Grammar 59: Câu hỏi đuôi với từ mang nghĩa phủ định [36 câu] ==========

-- EASY
(59, 'FILL_IN_THE_BLANK', E'He never eats fish, _____?', E'do/he', E'He never eats fish, does he?',
 E'"never" (phủ định), đuôi khẳng định (does).', 'EASY', topic_id_3),
(59, 'FILL_IN_THE_BLANK', E'She is seldom late, _____?', E'be/she', E'She is seldom late, is she?',
 E'"seldom" (phủ định), đuôi khẳng định (is).', 'EASY', topic_id_1),
(59, 'FILL_IN_THE_BLANK', E'They have no money, _____?', E'have/they', E'They have no money, do they?',
 E'"have no" (HTĐ), mượn "do". (Hoặc "have they?" - Anh-Anh).', 'EASY', topic_id_5),
(59, 'COMPLETE_THE_SENTENCE', E'He / rarely / smiles / (tag?)', NULL, E'He rarely smiles, does he?',
 E'"rarely" (phủ định), đuôi khẳng định (does).', 'EASY', topic_id_10),
(59, 'COMPLETE_THE_SENTENCE', E'Nobody / was / there / (tag?)', NULL, E'Nobody was there, were they?',
 E'"Nobody" (phủ định), chủ ngữ "they", đuôi "were".', 'EASY', topic_id_15),
(59, 'COMPLETE_THE_SENTENCE', E'She / has / never / traveled / (tag?)', NULL, E'She has never traveled, has she?',
 E'"never" (phủ định), đuôi khẳng định (has).', 'EASY', topic_id_4),
(59, 'REARRANGE', E'he / ? / He / does / comes, / never', NULL, E'He never comes, does he?',
 E'Mệnh đề chứa "never" (phủ định).', 'EASY', topic_id_1),
(59, 'REARRANGE', E'they / ? / called, / did / Nobody', NULL, E'Nobody called, did they?',
 E'Mệnh đề chứa "Nobody" (phủ định).', 'EASY', topic_id_1),
(59, 'REARRANGE', E'is / ? / She / seldom / she / happy,', NULL, E'She is seldom happy, is she?',
 E'Mệnh đề chứa "seldom" (phủ định).', 'EASY', topic_id_10),
(59, 'REWRITE_THE_SENTENCE', E'He never helps. (Add tag)', NULL, E'He never helps, does he?',
 E'"never" (phủ định), đuôi khẳng định.', 'EASY', topic_id_10),
(59, 'REWRITE_THE_SENTENCE', E'Nothing is free. (Add tag)', NULL, E'Nothing is free, is it?',
 E'"Nothing" (phủ định), đuôi khẳng định.', 'EASY', topic_id_5),
(59, 'REWRITE_THE_SENTENCE', E'She rarely watches TV. (Add tag)', NULL, E'She rarely watches TV, does she?',
 E'"rarely" (phủ định), đuôi khẳng định.', 'EASY', topic_id_15),

-- MEDIUM
(59, 'FILL_IN_THE_BLANK', E'You hardly ever come, _____?', E'do/you', E'You hardly ever come, do you?',
 E'"hardly" (phủ định), đuôi khẳng định (do).', 'MEDIUM', topic_id_1),
(59, 'FILL_IN_THE_BLANK', E'They saw no one, _____?', E'do/they', E'They saw no one, did they?',
 E'"no one" (phủ định), đuôi khẳng định (did).', 'MEDIUM', topic_id_18),
(59, 'FILL_IN_THE_BLANK', E'He has barely eaten anything, _____?', E'have/he', E'He has barely eaten anything, has he?',
 E'"barely" (phủ định), đuôi khẳng định (has).', 'MEDIUM', topic_id_8),
(59, 'COMPLETE_THE_SENTENCE', E'Neither / of / them / came / (tag?)', NULL, E'Neither of them came, did they?',
 E'"Neither" (phủ định), đuôi khẳng định (did).', 'MEDIUM', topic_id_10),
(59, 'COMPLETE_THE_SENTENCE', E'She / scarcely / remembers / him / (tag?)', NULL,
 E'She scarcely remembers him, does she?', E'"scarcely" (phủ định), đuôi khẳng định (does).', 'MEDIUM', topic_id_10),
(59, 'COMPLETE_THE_SENTENCE', E'There / is / no / food / left / (tag?)', NULL, E'There is no food left, is there?',
 E'"no" (phủ định), đuôi khẳng định (is there).', 'MEDIUM', topic_id_3),
(59, 'REARRANGE', E'he / ? / He / hardly / works, / does', NULL, E'He hardly works, does he?',
 E'Mệnh đề chứa "hardly" (phủ định).', 'MEDIUM', topic_id_9),
(59, 'REARRANGE', E'they / ? / did / of / them / Neither / complain,', NULL, E'Neither of them complained, did they?',
 E'Mệnh đề chứa "Neither" (phủ định).', 'MEDIUM', topic_id_9),
(59, 'REARRANGE', E'seen / ? / has / He / nothing, / has / he', NULL, E'He has seen nothing, has he?',
 E'Mệnh đề chứa "nothing" (phủ định).', 'MEDIUM', topic_id_18),
(59, 'REWRITE_THE_SENTENCE', E'He seldom visits his family. (Add tag)', NULL, E'He seldom visits his family, does he?',
 E'"seldom" (phủ định), đuôi khẳng định.', 'MEDIUM', topic_id_10),
(59, 'REWRITE_THE_SENTENCE', E'Nobody is perfect. (Add tag)', NULL, E'Nobody is perfect, are they?',
 E'"Nobody" (phủ định), chủ ngữ "they", đuôi "are".', 'MEDIUM', topic_id_19),
(59, 'REWRITE_THE_SENTENCE', E'They found hardly any information. (Add tag)', NULL,
 E'They found hardly any information, did they?', E'"hardly" (phủ định), đuôi khẳng định.', 'MEDIUM', topic_id_11),

-- HARD
(59, 'FILL_IN_THE_BLANK', E'He has no reason to be here, _____?', E'have/he', E'He has no reason to be here, does he?',
 E'"has no" (HTĐ), mượn "do" (does).', 'HARD', topic_id_18),
(59, 'FILL_IN_THE_BLANK', E'No one had recognized him, _____?', E'have/they', E'No one had recognized him, had they?',
 E'"No one" (phủ định), đuôi khẳng định (had).', 'HARD', topic_id_18),
(59, 'FILL_IN_THE_BLANK', E'They could barely see the signal, _____?', E'can/they',
 E'They could barely see the signal, could they?', E'"barely" (phủ định), đuôi khẳng định (could).', 'HARD',
 topic_id_11),
(59, 'COMPLETE_THE_SENTENCE', E'It / is / scarcely / possible / (tag?)', NULL, E'It is scarcely possible, is it?',
 E'"scarcely" (phủ định), đuôi khẳng định (is).', 'HARD', topic_id_20),
(59, 'COMPLETE_THE_SENTENCE', E'None / of / the / technology / works / (tag?)', NULL,
 E'None of the technology works, does it?',
 E'Chủ ngữ "None..." (vật) -> "it". Mệnh đề phủ định (None), đuôi khẳng định (does).', 'HARD', topic_id_11),
(59, 'COMPLETE_THE_SENTENCE', E'He / never / used / to / be / unhealthy / (tag?)', NULL,
 E'He never used to be unhealthy, did he?', E'"never used to" (phủ định), đuôi khẳng định (did).', 'HARD', topic_id_8),
(59, 'REARRANGE', E'he / ? / He / has / does / car, / no', NULL, E'He has no car, does he?', E'Mệnh đề "has no" (HTĐ).',
 'HARD', topic_id_14),
(59, 'REARRANGE', E'they / ? / had / of / Neither / them / eaten,', NULL, E'Neither of them had eaten, had they?',
 E'Mệnh đề "Neither" (phủ định), QKHT.', 'HARD', topic_id_3),
(59, 'REARRANGE', E'is / ? / in / There / hope / little / is / it,', NULL, E'There is little hope, is there?',
 E'"little" (ít, hầu như không) mang nghĩa phủ định.', 'HARD', topic_id_20),
(59, 'REWRITE_THE_SENTENCE', E'She rarely makes mistakes. (Add tag)', NULL, E'She rarely makes mistakes, does she?',
 E'"rarely" (phủ định), đuôi khẳng định.', 'HARD', topic_id_9),
(59, 'REWRITE_THE_SENTENCE', E'No news is good news. (Add tag)', NULL, E'No news is good news, is it?',
 E'Chủ ngữ "No news" (phủ định) -> "it".', 'HARD', topic_id_18),
(59, 'REWRITE_THE_SENTENCE', E'The animals scarcely find food. (Add tag)', NULL,
 E'The animals scarcely find food, do they?', E'"scarcely" (phủ định), đuôi khẳng định (do).', 'HARD', topic_id_17),

-- ========== Grammar 60: Động từ khuyết thiếu - Khái niệm & Đặc điểm [36 câu] ==========

-- EASY
(60, 'FILL_IN_THE_BLANK', E'You _____ (should) sleep more.', E'should', E'You should sleep more.',
 E'Động từ khuyết thiếu "should" + V(nguyên thể "sleep").', 'EASY', topic_id_8),
(60, 'FILL_IN_THE_BLANK', E'She _____ (can) play the piano.', E'can', E'She can play the piano.',
 E'Động từ khuyết thiếu "can" + V(nguyên thể "play").', 'EASY', topic_id_7),
(60, 'FILL_IN_THE_BLANK', E'We _____ (must) finish this today.', E'must', E'We must finish this today.',
 E'Động từ khuyết thiếu "must" + V(nguyên thể "finish").', 'EASY', topic_id_9),
(60, 'COMPLETE_THE_SENTENCE', E'He / will / call / you / later.', NULL, E'He will call you later.',
 E'Cấu trúc S + modal (will) + V(nguyên thể).', 'EASY', topic_id_20),
(60, 'COMPLETE_THE_SENTENCE', E'I / cannot / find / my / keys.', NULL, E'I cannot find my keys.',
 E'Cấu trúc S + modal (cannot) + V(nguyên thể).', 'EASY', topic_id_1),
(60, 'COMPLETE_THE_SENTENCE', E'May / I / come / in?', NULL, E'May I come in?',
 E'Cấu trúc câu hỏi: Modal (May) + S + V(nguyên thể).', 'EASY', topic_id_6),
(60, 'REARRANGE', E'swim / He / can / fast / very', NULL, E'He can swim very fast.',
 E'S + modal (can) + V(nguyên thể).', 'EASY', topic_id_12),
(60, 'REARRANGE', E'go / You / must / now', NULL, E'You must go now.', E'S + modal (must) + V(nguyên thể).', 'EASY',
 topic_id_1),
(60, 'REARRANGE', E'should / not / You / eat / fast / so', NULL, E'You should not eat so fast.',
 E'S + modal + not + V(nguyên thể).', 'EASY', topic_id_8),
(60, 'REWRITE_THE_SENTENCE', E'It is necessary to study.', E'must', E'You must study.',
 E'"must" (cần thiết) + V(nguyên thể).', 'EASY', topic_id_6),
(60, 'REWRITE_THE_SENTENCE', E'He has the ability to run.', E'can', E'He can run.',
 E'"can" (khả năng) + V(nguyên thể).', 'EASY', topic_id_12),
(60, 'REWRITE_THE_SENTENCE', E'It is a good idea to rest.', E'should', E'You should rest.',
 E'"should" (lời khuyên) + V(nguyên thể).', 'EASY', topic_id_8),

-- MEDIUM
(60, 'FILL_IN_THE_BLANK', E'You _____ (should) not make that mistake.', E'should', E'You should not make that mistake.',
 E'Dạng phủ định: modal + not + V(nguyên thể).', 'MEDIUM', topic_id_6),
(60, 'FILL_IN_THE_BLANK', E'_____ (Can) you help me with this?', E'Can', E'Can you help me with this?',
 E'Dạng câu hỏi: Modal + S + V(nguyên thể).', 'MEDIUM', topic_id_5),
(60, 'FILL_IN_THE_BLANK', E'It _____ (might) rain later.', E'might', E'It might rain later.',
 E'"might" (có thể) + V(nguyên thể "rain").', 'MEDIUM', topic_id_2),
(60, 'COMPLETE_THE_SENTENCE', E'She / must / be / tired / after / the / trip.', NULL,
 E'She must be tired after the trip.', E'"must" (suy luận) + V(nguyên thể "be").', 'MEDIUM', topic_id_4),
(60, 'COMPLETE_THE_SENTENCE', E'We / will / not / (won''t) / forget / your / help.', NULL,
 E'We will not (won''t) forget your help.', E'Dạng phủ định: modal + not + V(nguyên thể).', 'MEDIUM', topic_id_10),
(60, 'COMPLETE_THE_SENTENCE', E'He / could / speak / English / when / he / was / five.', NULL,
 E'He could speak English when he was five.', E'"could" (khả năng QK) + V(nguyên thể "speak").', 'MEDIUM', topic_id_19),
(60, 'REARRANGE', E'She / be / might / at / home', NULL, E'She might be at home.',
 E'S + modal (might) + V(nguyên thể "be").', 'MEDIUM', topic_id_1),
(60, 'REARRANGE', E'not / He / come / will / today', NULL, E'He will not come today.',
 E'S + modal + not + V(nguyên thể).', 'MEDIUM', topic_id_1),
(60, 'REARRANGE', E'you / ? / drive / Can / a / car', NULL, E'Can you drive a car?', E'Modal + S + V(nguyên thể).',
 'MEDIUM', topic_id_14),
(60, 'REWRITE_THE_SENTENCE', E'Is it okay if I use your phone?', E'May', E'May I use your phone?',
 E'"May" (xin phép) + S + V(nguyên thể).', 'MEDIUM', topic_id_11),
(60, 'REWRITE_THE_SENTENCE', E'It is not a good idea to smoke.', E'shouldn''t', E'You shouldn''t smoke.',
 E'"shouldn''t" (khuyên) + V(nguyên thể).', 'MEDIUM', topic_id_8),
(60, 'REWRITE_THE_SENTENCE', E'I promise I will be there.', E'will', E'I will be there.',
 E'"will" (lời hứa) + V(nguyên thể).', 'MEDIUM', topic_id_20),

-- HARD
(60, 'FILL_IN_THE_BLANK', E'You _____ (must) not touch the artifact.', E'must', E'You must not touch the artifact.',
 E'"must not" (cấm đoán) + V(nguyên thể).', 'HARD', topic_id_19),
(60, 'FILL_IN_THE_BLANK', E'This _____ (can) not be the right answer.', E'can', E'This cannot be the right answer.',
 E'"cannot" (suy luận phủ định) + V(nguyên thể "be").', 'HARD', topic_id_11),
(60, 'FILL_IN_THE_BLANK', E'He _____ (will) keep talking about the news.', E'will',
 E'He will keep talking about the news.', E'"will" (thói quen, cố chấp) + V(nguyên thể "keep").', 'HARD', topic_id_18),
(60, 'COMPLETE_THE_SENTENCE', E'The / system / should / be / updated / automatically.', NULL,
 E'The system should be updated automatically.', E'"should" (nên) + V(nguyên thể "be" - dạng bị động).', 'HARD',
 topic_id_11),
(60, 'COMPLETE_THE_SENTENCE', E'You / must / not / enter / this / area.', NULL, E'You must not enter this area.',
 E'"must not" (cấm đoán) + V(nguyên thể "enter").', 'HARD', topic_id_9),
(60, 'COMPLETE_THE_SENTENCE', E'This / chemical / could / be / dangerous.', NULL, E'This chemical could be dangerous.',
 E'"could" (khả năng, suy đoán) + V(nguyên thể "be").', 'HARD', topic_id_13),
(60, 'REARRANGE', E'be / This / cannot / true', NULL, E'This cannot be true.',
 E'S + modal (cannot) + V(nguyên thể "be").', 'HARD', topic_id_18),
(60, 'REARRANGE', E'He / finish / must / the / report', NULL, E'He must finish the report.',
 E'S + modal (must) + V(nguyên thể "finish").', 'HARD', topic_id_9),
(60, 'REARRANGE', E'not / You / touch / should / that / animal', NULL, E'You should not touch that animal.',
 E'S + modal + not + V(nguyên thể).', 'HARD', topic_id_17),
(60, 'REWRITE_THE_SENTENCE', E'It is forbidden to park here.', E'must not', E'You must not park here.',
 E'"must not" (cấm đoán) + V(nguyên thể).', 'HARD', topic_id_14),
(60, 'REWRITE_THE_SENTENCE', E'It is possible that the flight will be delayed.', E'might',
 E'The flight might be delayed.', E'"might" (khả năng) + V(nguyên thể "be").', 'HARD', topic_id_4),
(60, 'REWRITE_THE_SENTENCE', E'He refuses to listen to me.', E'won''t', E'He won''t listen to me.',
 E'"won''t" (từ chối, cố chấp) + V(nguyên thể).', 'HARD', topic_id_10);

-- Bắt đầu chèn dữ liệu bài tập
        INSERT INTO grammar_exercises (grammar_id, question_type, question, extension, answer, explanation, level,
                                       topic_id)
        VALUES

            -- =================================================================================
            -- Grammar ID 61: Động từ khuyết thiếu: Chức năng (Phần 1) - Ability, Permission, Obligation, Advice
            -- =================================================================================

            -- ID 61: FILL_IN_THE_BLANK (EASY) - 3 câu
            (61, 'FILL_IN_THE_BLANK', E'I _____ swim, but I can''t ride a bike.', E'can/must/should',
             E'I can swim, but I can''t ride a bike.', E'Dùng ''can'' để diễn tả khả năng ở hiện tại (tôi có thể bơi).',
             'EASY', topic_id_7),
            (61, 'FILL_IN_THE_BLANK', E'You _____ finish your homework before you play.', E'must/may/can',
             E'You must finish your homework before you play.',
             E'Dùng ''must'' để diễn tả sự bắt buộc (mang tính chủ quan từ người nói, vd: bố mẹ nói).', 'EASY',
             topic_id_1),
            (61, 'FILL_IN_THE_BLANK', E'It''s cold. You _____ wear a coat.', E'should/can/must',
             E'It''s cold. You should wear a coat.', E'Dùng ''should'' để đưa ra lời khuyên (bạn nên mặc áo khoác).',
             'EASY', topic_id_2),

            -- ID 61: COMPLETE_THE_SENTENCE (EASY) - 3 câu
            (61, 'COMPLETE_THE_SENTENCE', E'He / feel / sick. / He / see / doctor.', E'should',
             E'He feels sick. He should see a doctor.', E'Dùng ''should'' để đưa ra lời khuyên khi ai đó bị ốm.',
             'EASY', topic_id_8),
            (61, 'COMPLETE_THE_SENTENCE', E'_____ I / borrow / your / pencil?', E'Can', E'Can I borrow your pencil?',
             E'Dùng ''Can I...?'' để xin phép một cách thân mật (hỏi bạn bè).', 'EASY', topic_id_6),
            (61, 'COMPLETE_THE_SENTENCE', E'All passengers / show / their / passports.', E'have to',
             E'All passengers have to show their passports.',
             E'Dùng ''have to'' để chỉ sự bắt buộc khách quan (quy định ở sân bay).', 'EASY', topic_id_4),

            -- ID 61: REARRANGE (EASY) - 3 câu
            (61, 'REARRANGE', E'speak / I / English / can / fluently', NULL, E'I can speak English fluently.',
             E'Cấu trúc khẳng định với ''can'': S + can + V(nguyên mẫu).', 'EASY', topic_id_6),
            (61, 'REARRANGE', E'you / go / now / must / home', NULL, E'You must go home now.',
             E'Cấu trúc khẳng định với ''must'': S + must + V(nguyên mẫu).', 'EASY', topic_id_1),
            (61, 'REARRANGE', E'eat / more / You / vegetables / should', NULL, E'You should eat more vegetables.',
             E'Cấu trúc lời khuyên với ''should'': S + should + V(nguyên mẫu).', 'EASY', topic_id_3),

            -- ID 61: REWRITE_THE_SENTENCE (EASY) - 3 câu
            (61, 'REWRITE_THE_SENTENCE', E'It is a good idea to sleep early.', E'You _____ ...',
             E'You should sleep early.', E'''It is a good idea'' đồng nghĩa với lời khuyên ''You should...''.', 'EASY',
             topic_id_8),
            (61, 'REWRITE_THE_SENTENCE', E'Is it okay if I sit here?', E'_____ I sit here?', E'Can I sit here?',
             E'''Is it okay if I...'' là một cách hỏi xin phép, tương đương ''Can I...''.', 'EASY', topic_id_14),
            (61, 'REWRITE_THE_SENTENCE', E'It is necessary to buy a ticket.', E'You _____ buy a ticket.',
             E'You have to buy a ticket.',
             E'''It is necessary'' (cần thiết) diễn tả sự bắt buộc khách quan, dùng ''have to''.', 'EASY', topic_id_15),

            -- ID 61: FILL_IN_THE_BLANK (MEDIUM) - 3 câu
            (61, 'FILL_IN_THE_BLANK', E'When I was young, I _____ climb trees easily.', E'could/can/should',
             E'When I was young, I could climb trees easily.',
             E'Dùng ''could'' để diễn tả khả năng trong quá khứ (Khi tôi còn trẻ).', 'MEDIUM', topic_id_7),
            (61, 'FILL_IN_THE_BLANK', E'_____ I ask a question, please? (polite)', E'May/Can/Must',
             E'May I ask a question, please?',
             E'Dùng ''May'' để xin phép một cách lịch sự, trang trọng (ví dụ: trong lớp học, cuộc họp).', 'MEDIUM',
             topic_id_6),
            (61, 'FILL_IN_THE_BLANK', E'As a nurse, I _____ wear a uniform at work.', E'have to/must/should',
             E'As a nurse, I have to wear a uniform at work.',
             E'Dùng ''have to'' để chỉ sự bắt buộc khách quan (quy định của bệnh viện/nơi làm việc).', 'MEDIUM',
             topic_id_9),

            -- ID 61: COMPLETE_THE_SENTENCE (MEDIUM) - 3 câu
            (61, 'COMPLETE_THE_SENTENCE', E'She / study / harder / if / want / pass / exam.', E'needs to',
             E'She needs to study harder if she wants to pass the exam.',
             E'Dùng ''needs to'' để diễn tả sự cần thiết (cô ấy cần phải học chăm hơn).', 'MEDIUM', topic_id_6),
            (61, 'COMPLETE_THE_SENTENCE', E'I / not / find / my keys / yesterday. (ability)', E'be able to',
             E'I wasn''t able to find my keys yesterday.',
             E'Dùng ''wasn''t able to'' (dạng quá khứ của ''be able to'') để chỉ một khả năng (hoặc không có khả năng) làm gì tại một thời điểm cụ thể trong quá khứ.',
             'MEDIUM', topic_id_1),
            (61, 'COMPLETE_THE_SENTENCE', E'You / see / dentist / twice / year. (advice)', E'ought to',
             E'You ought to see a dentist twice a year.',
             E'''Ought to'' có nghĩa tương tự ''should'', dùng để đưa ra lời khuyên.', 'MEDIUM', topic_id_8),

            -- ID 61: REARRANGE (MEDIUM) - 3 câu
            (61, 'REARRANGE', E'permission / You / ask / must / for / you / leave / before', NULL,
             E'You must ask for permission before you leave.', E'Dùng ''must'' để chỉ sự bắt buộc (phải xin phép).',
             'MEDIUM', topic_id_9),
            (61, 'REARRANGE', E'drive / he / He / license / a / has / so / can / car / a', NULL,
             E'He has a license so he can drive a car.',
             E'Dùng ''can'' để chỉ khả năng (có bằng lái nên có thể lái xe).', 'MEDIUM', topic_id_14),
            (61, 'REARRANGE', E'your / I / use / dictionary? / Could / please,', NULL,
             E'Could I use your dictionary, please?', E'Dùng ''Could I...?'' để xin phép một cách lịch sự.', 'MEDIUM',
             topic_id_6),

            -- ID 61: REWRITE_THE_SENTENCE (MEDIUM) - 3 câu
            (61, 'REWRITE_THE_SENTENCE', E'It is obligatory for employees to attend the meeting.',
             E'Employees _____ ...', E'Employees have to attend the meeting.',
             E'''Obligatory'' (bắt buộc) đồng nghĩa với ''have to'' (sự bắt buộc khách quan, quy định).', 'MEDIUM',
             topic_id_9),
            (61, 'REWRITE_THE_SENTENCE', E'I was capable of running a marathon last year.',
             E'I _____ run a marathon last year.', E'I was able to run a marathon last year.',
             E'''Capable of'' (có khả năng) có thể được thay thế bằng ''was able to'' để chỉ khả năng làm được một việc cụ thể trong quá khứ.',
             'MEDIUM', topic_id_12),
            (61, 'REWRITE_THE_SENTENCE', E'I think it''s wrong to waste food.', E'People _____ waste food.',
             E'People shouldn''t waste food.',
             E'''I think it''s wrong'' (tôi nghĩ thật sai) là một cách đưa ra lời khuyên/ý kiến, dùng ''shouldn''t''.',
             'MEDIUM', topic_id_3),

            -- ID 61: FILL_IN_THE_BLANK (HARD) - 3 câu
            (61, 'FILL_IN_THE_BLANK', E'According to the contract, you _____ give two weeks'' notice before leaving.',
             E'have to/must/should', E'According to the contract, you have to give two weeks'' notice before leaving.',
             E'Dùng ''have to'' vì đây là sự bắt buộc khách quan (theo hợp đồng).', 'HARD', topic_id_9),
            (61, 'FILL_IN_THE_BLANK', E'She _____ speak three languages fluently by the time she was 10.',
             E'could/can/was able to', E'She could speak three languages fluently by the time she was 10.',
             E'Dùng ''could'' để diễn tả một khả năng tổng quát (general ability) trong quá khứ.', 'HARD', topic_id_19),
            (61, 'FILL_IN_THE_BLANK', E'I _____ finish the report despite the difficulties. (managed to)',
             E'was able to/could/must', E'I was able to finish the report despite the difficulties.',
             E'Dùng ''was able to'' (không dùng ''could'') để diễn tả khả năng xoay xở (manage to) làm được một việc cụ thể trong quá khứ.',
             'HARD', topic_id_9),

            -- ID 61: COMPLETE_THE_SENTENCE (HARD) - 3 câu
            (61, 'COMPLETE_THE_SENTENCE', E'The server / crash / so / we / not / access / data / this morning.',
             E'be able to', E'The server crashed, so we weren''t able to access the data this morning.',
             E'Dùng ''weren''t able to'' để chỉ việc không thể làm gì tại một thời điểm cụ thể trong quá khứ.', 'HARD',
             topic_id_11),
            (61, 'COMPLETE_THE_SENTENCE',
             E'To maintain / biodiversity, / we / protect / endangered species. (obligation)', E'must',
             E'To maintain biodiversity, we must protect endangered species.',
             E'Dùng ''must'' để nhấn mạnh sự bắt buộc mang tính cấp bách, đến từ ý thức chủ quan của người nói (chúng ta phải bảo vệ).',
             'HARD', topic_id_13),
            (61, 'COMPLETE_THE_SENTENCE', E'You / really / reconsider / your decision / before / quitting / your job.',
             E'ought to', E'You really ought to reconsider your decision before quitting your job.',
             E'Dùng ''ought to'' để đưa ra lời khuyên mạnh mẽ.', 'HARD', topic_id_9),

            -- ID 61: REARRANGE (HARD) - 3 câu
            (61, 'REARRANGE', E'in / you / future / all / will / be / communicate / to / able / English', NULL,
             E'In the future, you will be able to communicate in English.',
             E'''be able to'' có thể được chia ở thì tương lai (will be able to) để nói về khả năng trong tương lai, điều mà ''can'' không làm được.',
             'HARD', topic_id_20),
            (61, 'REARRANGE', E'self-study / I / that / I / for / realized / succeed / had / to / to', NULL,
             E'I realized that I had to self-study to succeed.',
             E'''have to'' có thể chia ở thì quá khứ (had to) để nói về một sự bắt buộc trong quá khứ.', 'HARD',
             topic_id_6),
            (61, 'REARRANGE', E'opening / window / Do / mind / I / if / the / ? / you', NULL,
             E'Do you mind if I open the window?',
             E'Đây là một cách xin phép lịch sự, trang trọng, thay thế cho ''Can/Could/May I...''.', 'HARD',
             topic_id_2),

            -- ID 61: REWRITE_THE_SENTENCE (HARD) - 3 câu
            (61, 'REWRITE_THE_SENTENCE', E'It wasn''t necessary for you to come so early.', E'You _____ come so early.',
             E'You didn''t have to come so early.',
             E'''It wasn''t necessary'' (đã không cần thiết) được diễn đạt bằng ''didn''t have to'' (không cần làm và đã không làm).',
             'HARD', topic_id_1),
            (61, 'REWRITE_THE_SENTENCE', E'I strongly advise you to check the data integrity.', E'You really _____ ...',
             E'You really must check the data integrity.',
             E'Khi lời khuyên rất mạnh (strongly advise), có thể dùng ''must'' để nhấn mạnh sự cần thiết.', 'HARD',
             topic_id_11),
            (61, 'REWRITE_THE_SENTENCE', E'He succeeded in passing the difficult exam.',
             E'He _____ pass the difficult exam.', E'He was able to pass the difficult exam.',
             E'''Succeeded in + V-ing'' (thành công/xoay xở) được diễn đạt bằng ''was able to + V''.', 'HARD',
             topic_id_6),

            -- =================================================================================
            -- Grammar ID 62: Động từ khuyết thiếu: Chức năng (Phần 2) - Prohibition, Deduction
            -- =================================================================================

            -- ID 62: FILL_IN_THE_BLANK (EASY) - 3 câu
            (62, 'FILL_IN_THE_BLANK', E'You _____ smoke here. It''s forbidden.', E'mustn''t/can''t/mightn''t',
             E'You mustn''t smoke here. It''s forbidden.',
             E'Dùng ''mustn''t'' (không được phép) để diễn tả sự cấm đoán mạnh, (forbidden = bị cấm).', 'EASY',
             topic_id_14),
            (62, 'FILL_IN_THE_BLANK', E'The lights are on. He _____ be home.', E'must/might/can''t',
             E'The lights are on. He must be home.',
             E'Dùng ''must'' để suy luận chắc chắn (90-100%) ở hiện tại (Đèn sáng -> chắc là anh ấy ở nhà).', 'EASY',
             topic_id_1),
            (62, 'FILL_IN_THE_BLANK', E'That story _____ be true. It sounds impossible!', E'can''t/mustn''t/might',
             E'That story can''t be true. It sounds impossible!',
             E'Dùng ''can''t'' để suy luận gần như chắc chắn rằng điều gì đó không thể xảy ra (không thể nào là thật).',
             'EASY', topic_id_18),

            -- ID 62: COMPLETE_THE_SENTENCE (EASY) - 3 câu
            (62, 'COMPLETE_THE_SENTENCE', E'It / rain / later. / Take / an umbrella.', E'might',
             E'It might rain later. Take an umbrella.',
             E'Dùng ''might'' để dự đoán không chắc chắn (50%) về tương lai (trời có thể mưa).', 'EASY', topic_id_2),
            (62, 'COMPLETE_THE_SENTENCE', E'Students / use / phones / in / the exam.', E'must not',
             E'Students must not use phones in the exam.',
             E'Dùng ''must not'' (mustn''t) để chỉ sự cấm đoán (quy định trong phòng thi).', 'EASY', topic_id_6),
            (62, 'COMPLETE_THE_SENTENCE', E'She / is / smiling. / She / be / happy.', E'must',
             E'She is smiling. She must be happy.',
             E'Dùng ''must'' để suy luận logic, chắc chắn ở hiện tại (Cười -> chắc là đang vui).', 'EASY', topic_id_10),

            -- ID 62: REARRANGE (EASY) - 3 câu
            (62, 'REARRANGE', E'here / You / park / can''t / car / your', NULL, E'You can''t park your car here.',
             E'Dùng ''can''t'' (không thể/không được phép) để chỉ một hành động không được phép.', 'EASY', topic_id_14),
            (62, 'REARRANGE', E'be / busy / He / must / now / very', NULL, E'He must be very busy now.',
             E'Suy luận ''must be'' (chắc hẳn là).', 'EASY', topic_id_9),
            (62, 'REARRANGE', E'key / wrong / This / be / must / the', NULL, E'This must be the wrong key.',
             E'Suy luận ''must be'' (chắc hẳn là sai chìa khóa).', 'EASY', topic_id_1),

            -- ID 62: REWRITE_THE_SENTENCE (EASY) - 3 câu
            (62, 'REWRITE_THE_SENTENCE', E'It is forbidden to walk on the grass.', E'You _____ ...',
             E'You mustn''t walk on the grass.',
             E'''It is forbidden'' (bị cấm) đồng nghĩa với cấm đoán mạnh ''mustn''t''.', 'EASY', topic_id_13),
            (62, 'REWRITE_THE_SENTENCE', E'I''m sure he is not American.', E'He _____ be American.',
             E'He can''t be American.',
             E'''I''m sure he is not...'' (tôi chắc là không) là một suy luận phủ định chắc chắn, dùng ''can''t''.',
             'EASY', topic_id_19),
            (62, 'REWRITE_THE_SENTENCE', E'Maybe she is at the library.', E'She _____ be at the library.',
             E'She may be at the library.', E'''Maybe'' (có thể) đồng nghĩa với suy luận không chắc chắn ''may''.',
             'EASY', topic_id_6),

            -- ID 62: FILL_IN_THE_BLANK (MEDIUM) - 3 câu
            (62, 'FILL_IN_THE_BLANK', E'He looks very pale. He _____ be sick.', E'must/can''t/might',
             E'He looks very pale. He must be sick.',
             E'Dùng ''must'' để suy luận logic dựa trên bằng chứng (nhìn xanh xao -> chắc là ốm).', 'MEDIUM',
             topic_id_8),
            (62, 'FILL_IN_THE_BLANK', E'Don''t wait for him. He _____ be late.', E'could/must/can''t',
             E'He could be late.',
             E'Dùng ''could'' (tương tự ''may/might'') để dự đoán một khả năng có thể xảy ra (anh ta có thể bị trễ).',
             'MEDIUM', topic_id_1),
            (62, 'FILL_IN_THE_BLANK', E'That _____ be the right answer. It doesn''t make sense.', E'can''t/must/might',
             E'That can''t be the right answer. It doesn''t make sense.',
             E'Dùng ''can''t'' để suy luận phủ định (không thể nào là đáp án đúng, vì nó vô lý).', 'MEDIUM',
             topic_id_11),

            -- ID 62: COMPLETE_THE_SENTENCE (MEDIUM) - 3 câu
            (62, 'COMPLETE_THE_SENTENCE', E'You / touch / that wire. / It / be / dangerous.', E'mustn''t / could',
             E'You mustn''t touch that wire. It could be dangerous.',
             E'Dùng ''mustn''t'' (cấm đoán) và ''could'' (khả năng có thể xảy ra).', 'MEDIUM', topic_id_11),
            (62, 'COMPLETE_THE_SENTENCE', E'The sky / is / very dark. / It / rain / soon.', E'must be going to / might',
             E'The sky is very dark. It must be going to rain soon.',
             E'Dùng ''must'' để suy luận về một sự việc sắp xảy ra dựa trên bằng chứng (trời đen -> chắc là sắp mưa). Có thể dùng ''It is going to rain.''',
             'MEDIUM', topic_id_2),
            (62, 'COMPLETE_THE_SENTENCE', E'He / bought / a new car. / He / have / a lot of money.', E'must',
             E'He bought a new car. He must have a lot of money.',
             E'Dùng ''must'' để suy luận logic về tình trạng ở hiện tại (Mua xe mới -> chắc là có nhiều tiền).',
             'MEDIUM', topic_id_5),

            -- ID 62: REARRANGE (MEDIUM) - 3 câu
            (62, 'REARRANGE', E'in / animals / feed / You / mustn''t / zoo / the / the', NULL,
             E'You mustn''t feed the animals in the zoo.', E'Cấm đoán (mustn''t) dựa trên quy định (ở sở thú).',
             'MEDIUM', topic_id_17),
            (62, 'REARRANGE', E'joking / be / You / must / serious / ! / can''t / be / you', NULL,
             E'You must be joking! You can''t be serious!',
             E'''Must be'' (chắc là đang đùa) và ''can''t be'' (không thể nào nghiêm túc).', 'MEDIUM', topic_id_18),
            (62, 'REARRANGE', E'a / be / difficult / It / problem / solve / to / might', NULL,
             E'It might be a difficult problem to solve.', E'Dùng ''might'' để dự đoán không chắc chắn.', 'MEDIUM',
             topic_id_11),

            -- ID 62: REWRITE_THE_SENTENCE (MEDIUM) - 3 câu
            (62, 'REWRITE_THE_SENTENCE', E'It''s possible that the flight will be delayed.', E'The flight _____ ...',
             E'The flight may be delayed.', E'''It''s possible'' (có khả năng) đồng nghĩa với ''may'' hoặc ''might''.',
             'MEDIUM', topic_id_4),
            (62, 'REWRITE_THE_SENTENCE', E'I''m certain that isn''t the right software.',
             E'That _____ be the right software.', E'That can''t be the right software.',
             E'''I''m certain that isn''t...'' (tôi chắc là không) là suy luận phủ định, dùng ''can''t''.', 'MEDIUM',
             topic_id_11),
            (62, 'REWRITE_THE_SENTENCE', E'It is not allowed for passengers to use electronic devices during takeoff.',
             E'Passengers _____ ...', E'Passengers must not use electronic devices during takeoff.',
             E'''It is not allowed'' (không được phép) là một cấm đoán, dùng ''must not''.', 'MEDIUM', topic_id_14),

            -- ID 62: FILL_IN_THE_BLANK (HARD) - 3 câu
            (62, 'FILL_IN_THE_BLANK', E'He''s been working for 12 hours. He _____ be exhausted.', E'must/might/can''t',
             E'He''s been working for 12 hours. He must be exhausted.',
             E'Suy luận logic mạnh mẽ (must) dựa trên bằng chứng (làm việc 12 tiếng -> chắc là kiệt sức).', 'HARD',
             topic_id_9),
            (62, 'FILL_IN_THE_BLANK',
             E'The data is inconclusive. The hypothesis _____ be correct, or it _____ be wrong.', E'might/must/can''t',
             E'The data is inconclusive. The hypothesis might be correct, or it might be wrong.',
             E'Dùng ''might'' (hoặc ''could/may'') khi dữ liệu không rõ ràng (inconclusive), chỉ sự không chắc chắn.',
             'HARD', topic_id_11),

            -- ID 62: COMPLETE_THE_SENTENCE (HARD) - 3 câu
            (62, 'COMPLETE_THE_SENTENCE', E'Based / on / shadows, / it / be / late / afternoon.', E'must',
             E'Based on the shadows, it must be late afternoon.',
             E'Suy luận logic (must) dựa trên quan sát (dựa vào bóng nắng).', 'HARD', topic_id_2),
            (62, 'COMPLETE_THE_SENTENCE',
             E'This / species / is / critically endangered. / We / take / immediate / action.', E'must',
             E'This species is critically endangered. We must take immediate action.',
             E'Dùng ''must'' để nhấn mạnh sự bắt buộc/cần thiết cấp bách (chủ quan).', 'HARD', topic_id_13),
            (62, 'COMPLETE_THE_SENTENCE', E'That / theory / contradict / known / laws / of physics. / It / be / valid.',
             E'can''t', E'That theory contradicts known laws of physics. It can''t be valid.',
             E'Suy luận phủ định chắc chắn (can''t) vì nó mâu thuẫn (contradicts) với sự thật.', 'HARD', topic_id_11),

            -- ID 62: REARRANGE (HARD) - 3 câu
            (62, 'REARRANGE', E'classified / information / You / disclose / not / must / this / anyone / to', NULL,
             E'You must not disclose this classified information to anyone.',
             E'Cấm đoán mạnh (must not) liên quan đến bảo mật, quy định.', 'HARD', topic_id_9),
            (62, 'REARRANGE', E'a / there / misunderstanding / be / seems / to / slight / might', NULL,
             E'There might be a slight misunderstanding.',
             E'Dùng ''might'' để đưa ra một khả năng/suy đoán một cách lịch sự, giảm nhẹ.', 'HARD', topic_id_18),
            (62, 'REARRANGE', E'logical / explanation / be / for / must / There / this / phenomenon / a', NULL,
             E'There must be a logical explanation for this phenomenon.',
             E'Suy luận chắc chắn (must be) rằng phải có một lời giải thích.', 'HARD', topic_id_11),

            -- ID 62: REWRITE_THE_SENTENCE (HARD) - 3 câu
            (62, 'REWRITE_THE_SENTENCE', E'I''m almost certain he isn''t telling the whole truth.',
             E'He _____ be telling the whole truth.', E'He can''t be telling the whole truth.',
             E'''I''m almost certain he isn''t...'' (gần như chắc là không) là suy luận phủ định, dùng ''can''t''.',
             'HARD', topic_id_18),
            (62, 'REWRITE_THE_SENTENCE', E'It is absolutely forbidden to tamper with the safety equipment.',
             E'You _____ tamper with the safety equipment.',
             E'You absolutely must not tamper with the safety equipment.',
             E'''Absolutely forbidden'' (tuyệt đối cấm) được nhấn mạnh bằng ''absolutely must not''.', 'HARD',
             topic_id_9),
            (62, 'REWRITE_THE_SENTENCE', E'There''s a slim chance the data is corrupted.',
             E'The data _____ be corrupted.', E'The data might be corrupted.',
             E'''A slim chance'' (khả năng nhỏ) đồng nghĩa với suy đoán không chắc chắn ''might''.', 'HARD',
             topic_id_11),

            -- ID 63: FILL_IN_THE_BLANK (EASY) - 3 câu
            (63, 'FILL_IN_THE_BLANK', E'I can''t find my keys. I _____ left them at home.',
             E'must have/should have/can''t have', E'I can''t find my keys. I must have left them at home.',
             E'Dùng ''must have + V3'' để suy luận chắc chắn về một sự việc trong quá khứ (chắc là đã để quên).',
             'EASY', topic_id_1),
            (63, 'FILL_IN_THE_BLANK', E'He failed the test. He _____ studied harder.',
             E'should have/must have/might have', E'He failed the test. He should have studied harder.',
             E'Dùng ''should have + V3'' để chỉ sự hối tiếc, lẽ ra nên làm gì (lẽ ra nên học chăm hơn).', 'EASY',
             topic_id_6),
            (63, 'FILL_IN_THE_BLANK', E'She''s late. She _____ missed the bus.', E'might have/must have/should have',
             E'She''s late. She might have missed the bus.',
             E'Dùng ''might have + V3'' để suy đoán không chắc chắn về quá khứ (có thể đã lỡ xe).', 'EASY',
             topic_id_14),

            -- ID 63: COMPLETE_THE_SENTENCE (EASY) - 3 câu
            (63, 'COMPLETE_THE_SENTENCE', E'The ground / is / wet. / It / rain / last night.', E'must have',
             E'The ground is wet. It must have rained last night.',
             E'Dùng ''must have + V3'' (must have rained) để suy luận logic về quá khứ dựa trên bằng chứng hiện tại.',
             'EASY', topic_id_2),
            (63, 'COMPLETE_THE_SENTENCE', E'I / feel / sick. / I / eat / so much cake.', E'shouldn''t have',
             E'I feel sick. I shouldn''t have eaten so much cake.',
             E'Dùng ''shouldn''t have + V3'' (lẽ ra không nên ăn) để chỉ sự hối tiếc.', 'EASY', topic_id_3),
            (63, 'COMPLETE_THE_SENTENCE', E'He / not / at / the party. / He / be / sick.', E'might have',
             E'He was not at the party. He might have been sick.',
             E'Dùng ''might have + V3'' (might have been) để suy đoán không chắc chắn về lý do trong quá khứ.', 'EASY',
             topic_id_15),

            -- ID 63: REARRANGE (EASY) - 3 câu
            (63, 'REARRANGE', E'forgotten / He / have / must / meeting / the', NULL,
             E'He must have forgotten the meeting.', E'Cấu trúc suy luận quá khứ: S + must have + V3.', 'EASY',
             topic_id_9),
            (63, 'REARRANGE', E'you / me / told / have / should / truth / the', NULL,
             E'You should have told me the truth.', E'Cấu trúc hối tiếc/chỉ trích: S + should have + V3.', 'EASY',
             topic_id_10),
            (63, 'REARRANGE', E'train / missed / have / They / the / might', NULL, E'They might have missed the train.',
             E'Cấu trúc suy đoán quá khứ: S + might have + V3.', 'EASY', topic_id_4),

            -- ID 63: REWRITE_THE_SENTENCE (EASY) - 3 câu
            (63, 'REWRITE_THE_SENTENCE', E'I''m sure he was at home.', E'He _____ been at home.',
             E'He must have been at home.',
             E'''I''m sure he was...'' (tôi chắc là đã) là suy luận chắc chắn về quá khứ, dùng ''must have been''.',
             'EASY', topic_id_1),
            (63, 'REWRITE_THE_SENTENCE', E'It was a bad idea to go out in the rain.',
             E'You _____ gone out in the rain.', E'You shouldn''t have gone out in the rain.',
             E'''It was a bad idea'' (ý tồi) đồng nghĩa với ''shouldn''t have'' (lẽ ra không nên).', 'EASY',
             topic_id_2),
            (63, 'REWRITE_THE_SENTENCE', E'Maybe she didn''t receive my email.', E'She _____ received my email.',
             E'She might not have received my email.',
             E'''Maybe she didn''t...'' (có thể đã không) là suy đoán phủ định không chắc chắn, dùng ''might not have''.',
             'EASY', topic_id_11),

            -- ID 64: FILL_IN_THE_BLANK (MEDIUM) - 3 câu
            (64, 'FILL_IN_THE_BLANK', E'The presentation was terrible. He _____ prepared more carefully.',
             E'ought to have/must have/could have',
             E'The presentation was terrible. He ought to have prepared more carefully.',
             E'Dùng ''ought to have + V3'' (giống ''should have'') để chỉ trích (lẽ ra đã nên).', 'MEDIUM', topic_id_9),
            (64, 'FILL_IN_THE_BLANK', E'He was driving a new sports car. He _____ won the lottery.',
             E'could have/must have/should have', E'He was driving a new sports car. He might have won the lottery.',
             E'Dùng ''might have'' (hoặc ''could have'') để suy đoán (có thể đã). ''Must have'' cũng có thể chấp nhận được nếu ngữ cảnh chắc chắn hơn.',
             'MEDIUM', topic_id_5),
            (64, 'FILL_IN_THE_BLANK', E'She didn''t answer the phone. She _____ heard it.',
             E'can''t have/must have/should have', E'She didn''t answer the phone. She can''t have heard it.',
             E'Dùng ''can''t have + V3'' để suy luận phủ định chắc chắn về quá khứ (không thể nào đã nghe thấy).',
             'MEDIUM', topic_id_1),

            -- ID 64: COMPLETE_THE_SENTENCE (MEDIUM) - 3 câu
            (64, 'COMPLETE_THE_SENTENCE', E'I / failed / exam. / I / study / harder.', E'should have',
             E'I failed the exam. I should have studied harder.',
             E'Dùng ''should have + V3'' (lẽ ra nên học) để diễn tả sự hối tiếc.', 'MEDIUM', topic_id_6),
            (64, 'COMPLETE_THE_SENTENCE', E'He / knew / the answer. / He / cheat.', E'must have',
             E'He knew the answer. He must have cheated.',
             E'Dùng ''must have + V3'' (chắc là đã gian lận) để suy luận logic về quá khứ.', 'MEDIUM', topic_id_6),
            (64, 'COMPLETE_THE_SENTENCE', E'Why / you / drive / so fast? / We / have / an accident.', E'could have',
             E'Why did you drive so fast? We could have had an accident.',
             E'Dùng ''could have + V3'' (lẽ ra đã có thể) để nói về một khả năng trong quá khứ nhưng không xảy ra (nh suýt bị tai nạn).',
             'MEDIUM', topic_id_14),

            -- ID 64: REARRANGE (MEDIUM) - 3 câu
            (64, 'REARRANGE', E'eaten / I / so / much / shouldn''t / chocolate / have', NULL,
             E'I shouldn''t have eaten so much chocolate.',
             E'Cấu trúc hối tiếc ''shouldn''t have + V3'' (lẽ ra không nên ăn).', 'MEDIUM', topic_id_3),
            (64, 'REARRANGE', E'that / known / She / impossible / ! / have / can''t', NULL,
             E'She can''t have known that! Impossible!',
             E'Suy luận phủ định ''can''t have + V3'' (không thể nào đã biết).', 'MEDIUM', topic_id_18),
            (64, 'REARRANGE', E'me / You / have / hurt / could / easily / !', NULL, E'You could have easily hurt me!',
             E'Chỉ trích về một khả năng nguy hiểm trong quá khứ (lẽ ra bạn có thể làm tôi bị thương).', 'MEDIUM',
             topic_id_12),

            -- ID 64: REWRITE_THE_SENTENCE (MEDIUM) - 3 câu
            (64, 'REWRITE_THE_SENTENCE', E'I''m sure she didn''t forget the meeting.',
             E'She _____ forgotten the meeting.', E'She can''t have forgotten the meeting.',
             E'''I''m sure she didn''t...'' (tôi chắc là đã không) là suy luận phủ định chắc chắn, dùng ''can''t have V3''.',
             'MEDIUM', topic_id_9),
            (64, 'REWRITE_THE_SENTENCE', E'It was possible for him to win the race, but he didn''t try.',
             E'He _____ won the race...', E'He could have won the race, but he didn''t try.',
             E'''It was possible... but he didn''t'' (đã có thể nhưng không) dùng ''could have V3''.', 'MEDIUM',
             topic_id_12),
            (64, 'REWRITE_THE_SENTENCE', E'You were wrong to shout at your sister.',
             E'You _____ shouted at your sister.', E'You shouldn''t have shouted at your sister.',
             E'''You were wrong to...'' (bạn đã sai khi) là một sự chỉ trích, dùng ''shouldn''t have V3''.', 'MEDIUM',
             topic_id_10),

            -- ID 64: FILL_IN_THE_BLANK (HARD) - 3 câu
            (64, 'FILL_IN_THE_BLANK', E'The dinosaur fossils were found here. This area _____ been a desert.',
             E'can''t have/must have/should have',
             E'The dinosaur fossils were found here. This area can''t have been a desert.',
             E'Suy luận phủ định (can''t have) dựa trên bằng chứng (hóa thạch khủng long -> không thể nào là sa mạc).',
             'HARD', topic_id_13),
            (64, 'FILL_IN_THE_BLANK', E'It wasn''t necessary for you to buy milk. We already had plenty.',
             E'You _____ bought milk.', E'You needn''t have bought milk.',
             E'Dùng ''needn''t have + V3'' (lẽ ra không cần) để chỉ một việc đã làm nhưng không cần thiết. (Khác với ''didn''t have to'': không cần và đã không làm).',
             'HARD', topic_id_5),
            (64, 'FILL_IN_THE_BLANK', E'If I had known about your problem, I _____ helped you.',
             E'could have/must have/should have', E'If I had known about your problem, I could have helped you.',
             E'Dùng ''could have + V3'' (lẽ ra đã có thể giúp) trong mệnh đề chính của câu điều kiện loại 3, chỉ khả năng trong quá khứ không xảy ra.',
             'HARD', topic_id_10),

            -- ID 64: COMPLETE_THE_SENTENCE (HARD) - 3 câu
            (64, 'COMPLETE_THE_SENTENCE', E'The system / failed / due to / a power surge. / It / be / anything else.',
             E'couldn''t have', E'The system failed due to a power surge. It couldn''t have been anything else.',
             E'Dùng ''couldn''t have + V3'' (tương tự ''can''t have'') để suy luận phủ định chắc chắn (không thể nào là).',
             'HARD', topic_id_11),
            (64, 'COMPLETE_THE_SENTENCE', E'You / be / more careful! / You / delete / all the data.',
             E'should have / could have', E'You should have been more careful! You could have deleted all the data.',
             E'Chỉ trích ''should have been'' (lẽ ra nên) và nói về khả năng tồi tệ đã có thể xảy ra ''could have deleted'' (lẽ ra đã xóa sạch).',
             'HARD', topic_id_11),
            (64, 'COMPLETE_THE_SENTENCE', E'He / arrived / so soon. / He / take / the express train.',
             E'can''t have / must have', E'He can''t have arrived so soon. He must have taken the express train.',
             E'Suy luận phủ định (can''t have) và suy luận khẳng định (must have) về cùng một sự việc.', 'HARD',
             topic_id_14),

            -- ID 64: REARRANGE (HARD) - 3 câu
            (64, 'REARRANGE', E'risk / You / shouldn''t / taken / such / have / a / terrible', NULL,
             E'You shouldn''t have taken such a terrible risk.',
             E'Chỉ trích mạnh mẽ ''shouldn''t have V3'' (lẽ ra không nên mạo hiểm).', 'HARD', topic_id_12),
            (64, 'REARRANGE', E'the / He / predicted / have / outcome / couldn''t / political / accurately', NULL,
             E'He couldn''t have predicted the political outcome accurately.',
             E'Suy luận phủ định (không thể nào đã dự đoán được).', 'HARD', topic_id_18),
            (64, 'REARRANGE', E'a / They / had / map / have / must / ; / lost / they / gotten / otherwise', NULL,
             E'They must have had a map; otherwise, they would have gotten lost.',
             E'Suy luận ''must have had'' (chắc là đã có) và vế sau là giả định với ''would have'' (nếu không thì đã bị lạc).',
             'HARD', topic_id_4),

            -- ID 64: REWRITE_THE_SENTENCE (HARD) - 3 câu
            (64, 'REWRITE_THE_SENTENCE', E'It was a wasted opportunity to not apply for the scholarship.',
             E'You _____ for the scholarship.', E'You should have applied for the scholarship.',
             E'''A wasted opportunity'' (cơ hội bị lãng phí) đồng nghĩa với hối tiếc ''should have + V3''.', 'HARD',
             topic_id_6),
            (64, 'REWRITE_THE_SENTENCE', E'I''m certain the file was corrupted during the transfer.',
             E'The file _____ corrupted during the transfer.',
             E'The file must have been corrupted during the transfer.',
             E'''I''m certain... was'' là suy luận chắc chắn về quá khứ, dùng ''must have been + V3'' (dạng bị động).',
             'HARD', topic_id_11),
            (64, 'REWRITE_THE_SENTENCE',
             E'You bought the expensive version, but the cheaper one was just as good. (unnecessary)',
             E'You _____ the expensive version.', E'You needn''t have bought the expensive version.',
             E'Hành động đã xảy ra (mua) nhưng không cần thiết (unnecessary), dùng ''needn''t have + V3''.', 'HARD',
             topic_id_5);

-- Bắt đầu chèn dữ liệu bài tập
        INSERT INTO grammar_exercises (grammar_id, question_type, question, extension, answer, explanation, level,
                                       topic_id)
        VALUES

            -- =================================================================================
            -- Grammar ID 61: Động từ khuyết thiếu: Chức năng (Phần 1) - 36 câu MỚI
            -- =================================================================================

            -- ID 61: FILL_IN_THE_BLANK (EASY) - 3 câu
            (61, 'FILL_IN_THE_BLANK', E'A fish _____ swim, but it _____ fly.', E'can/can''t',
             E'A fish can swim, but it can''t fly.',
             E'Dùng ''can'' (có thể) và ''can''t'' (không thể) để diễn tả khả năng ở hiện tại.', 'EASY', topic_id_17),
            (61, 'FILL_IN_THE_BLANK', E'You _____ eat fruit every day. It''s healthy.', E'should/must/may',
             E'You should eat fruit every day. It''s healthy.', E'Dùng ''should'' để đưa ra lời khuyên (bạn nên).',
             'EASY', topic_id_3),
            (61, 'FILL_IN_THE_BLANK', E'Students _____ be quiet during the test.', E'must/can/should',
             E'Students must be quiet during the test.',
             E'Dùng ''must'' để diễn tả sự bắt buộc (mang tính chủ quan hoặc quy định nhỏ).', 'EASY', topic_id_6),

            -- ID 61: COMPLETE_THE_SENTENCE (EASY) - 3 câu
            (61, 'COMPLETE_THE_SENTENCE', E'Excuse me, / _____ I / sit here? (Permission)', E'may',
             E'Excuse me, may I sit here?', E'Dùng ''May I...?'' để xin phép một cách lịch sự, trang trọng.', 'EASY',
             topic_id_14),
            (61, 'COMPLETE_THE_SENTENCE', E'My brother / is / only two. / He / not / talk / yet.', E'can''t',
             E'My brother is only two. He can''t talk yet.',
             E'Dùng ''can''t'' (không thể) để chỉ sự thiếu khả năng ở hiện tại.', 'EASY', topic_id_10),
            (61, 'COMPLETE_THE_SENTENCE', E'I / go / to the dentist / tomorrow. (Necessity)', E'have to',
             E'I have to go to the dentist tomorrow.',
             E'Dùng ''have to'' để chỉ sự cần thiết/bắt buộc do hoàn cảnh (ví dụ: đã đặt lịch hẹn).', 'EASY',
             topic_id_8),

            -- ID 61: REARRANGE (EASY) - 3 câu
            (61, 'REARRANGE', E'play / guitar / sister / My / the / can', NULL, E'My sister can play the guitar.',
             E'Cấu trúc khẳng định với ''can'': S + can + V(nguyên mẫu).', 'EASY', topic_id_7),
            (61, 'REARRANGE', E'your / wash / You / hands / should / often', NULL, E'You should wash your hands often.',
             E'Cấu trúc lời khuyên với ''should'': S + should + V(nguyên mẫu).', 'EASY', topic_id_8),
            (61, 'REARRANGE', E'tickets / We / buy / to / have / the / movie / watch / to', NULL,
             E'We have to buy tickets to watch the movie.',
             E'Cấu trúc bắt buộc với ''have to'': S + have to + V(nguyên mẫu).', 'EASY', topic_id_15),

            -- ID 61: REWRITE_THE_SENTENCE (EASY) - 3 câu
            (61, 'REWRITE_THE_SENTENCE', E'It is a good idea to drink water.', E'You _____ ...',
             E'You should drink water.',
             E'''It is a good idea'' (Đó là ý hay) đồng nghĩa với lời khuyên ''You should...''.', 'EASY', topic_id_3),
            (61, 'REWRITE_THE_SENTENCE', E'Is it okay if I close the window?', E'_____ I close the window?',
             E'Can I close the window?',
             E'''Is it okay if I...'' là một cách hỏi xin phép thân mật, tương đương ''Can I...''.', 'EASY',
             topic_id_2),
            (61, 'REWRITE_THE_SENTENCE', E'He has the ability to run fast.', E'He _____ run fast.', E'He can run fast.',
             E'''Has the ability to'' (có khả năng) đồng nghĩa với ''can''.', 'EASY', topic_id_12),

            -- ID 61: FILL_IN_THE_BLANK (MEDIUM) - 3 câu
            (61, 'FILL_IN_THE_BLANK', E'Last year, I _____ speak any Japanese. Now I can.',
             E'couldn''t/can''t/mustn''t', E'Last year, I couldn''t speak any Japanese. Now I can.',
             E'Dùng ''couldn''t'' để diễn tả việc không có khả năng trong quá khứ.', 'MEDIUM', topic_id_19),
            (61, 'FILL_IN_THE_BLANK', E'You _____ see a doctor if the pain continues.', E'ought to/can/may',
             E'You ought to see a doctor if the pain continues.',
             E'Dùng ''ought to'' (tương tự ''should'') để đưa ra lời khuyên mạnh mẽ.', 'MEDIUM', topic_id_8),
            (61, 'FILL_IN_THE_BLANK', E'I _____ wear glasses for reading now, which I didn''t use to.',
             E'need to/must/can', E'I need to wear glasses for reading now, which I didn''t use to.',
             E'Dùng ''need to'' để diễn tả một sự cần thiết mới phát sinh ở hiện tại.', 'MEDIUM', topic_id_1),

            -- ID 61: COMPLETE_THE_SENTENCE (MEDIUM) - 3 câu
            (61, 'COMPLETE_THE_SENTENCE', E'_____ I / take / a look / at that report? (Polite permission)', E'Could',
             E'Could I take a look at that report?',
             E'Dùng ''Could I...?'' để xin phép một cách lịch sự (lịch sự hơn ''Can I...?'').', 'MEDIUM', topic_id_9),
            (61, 'COMPLETE_THE_SENTENCE', E'The sign says "No Parking". / You / park / here.', E'mustn''t',
             E'The sign says "No Parking". You mustn''t park here.',
             E'Dùng ''mustn''t'' (cấm đoán) vì có biển báo, quy định. (Câu này cũng có thể thuộc Grammar ID 62).',
             'MEDIUM', topic_id_14),
            (61, 'COMPLETE_THE_SENTENCE', E'I / missed / the bus, / so I / walk / home / yesterday.', E'had to',
             E'I missed the bus, so I had to walk home yesterday.',
             E'Dùng ''had to'' (dạng quá khứ của ''have to'') để chỉ sự bắt buộc trong quá khứ.', 'MEDIUM',
             topic_id_14),

            -- ID 61: REARRANGE (MEDIUM) - 3 câu
            (61, 'REARRANGE', E'in / the / library / talk / You / not / must / loudly', NULL,
             E'You must not talk loudly in the library.', E'Dùng ''must not'' (mustn''t) để chỉ sự cấm đoán, quy định.',
             'MEDIUM', topic_id_6),
            (61, 'REARRANGE', E'finish / I / this / project / Friday / by / have / to', NULL,
             E'I have to finish this project by Friday.',
             E'Dùng ''have to'' để chỉ sự bắt buộc khách quan (ví dụ: deadline công việc).', 'MEDIUM', topic_id_9),
            (61, 'REARRANGE', E'brother / My / fix / his / was / to / bike / able / own', NULL,
             E'My brother was able to fix his own bike.',
             E'Dùng ''was able to'' để chỉ khả năng làm được một việc cụ thể trong quá khứ (xoay xở được).', 'MEDIUM',
             topic_id_7),

            -- ID 61: REWRITE_THE_SENTENCE (MEDIUM) - 3 câu
            (61, 'REWRITE_THE_SENTENCE', E'It is necessary for all employees to attend the meeting.',
             E'All employees _____ ...', E'All employees must attend the meeting.',
             E'''It is necessary'' (cần thiết) hoặc ''obligatory'' (bắt buộc) có thể dùng ''must'' (chủ quan từ sếp) hoặc ''have to'' (quy định).',
             'MEDIUM', topic_id_9),
            (61, 'REWRITE_THE_SENTENCE', E'I advise you to check your work carefully.',
             E'You _____ check your work carefully.', E'You should check your work carefully.',
             E'''I advise you'' (tôi khuyên bạn) đồng nghĩa với ''You should...''.', 'MEDIUM', topic_id_6),
            (61, 'REWRITE_THE_SENTENCE', E'She managed to pass the driving test.', E'She _____ pass the driving test.',
             E'She was able to pass the driving test.',
             E'''Managed to'' (xoay xở để) thường được thay thế bằng ''was able to'', không phải ''could''.', 'MEDIUM',
             topic_id_14),

            -- ID 61: FILL_IN_THE_BLANK (HARD) - 3 câu
            (61, 'FILL_IN_THE_BLANK', E'After months of training, she _____ finally swim across the channel.',
             E'was able to/could/can', E'After months of training, she was able to finally swim across the channel.',
             E'Dùng ''was able to'' (không dùng ''could'') để diễn tả khả năng cụ thể, thành tựu đạt được tại một thời điểm trong quá khứ.',
             'HARD', topic_id_12),
            (61, 'FILL_IN_THE_BLANK', E'If you want to improve your career, you _____ keep learning new skills.',
             E'must/may/can', E'If you want to improve your career, you must keep learning new skills.',
             E'Dùng ''must'' để đưa ra lời khuyên rất mạnh, hoặc một sự thật mang tính bắt buộc (chủ quan).', 'HARD',
             topic_id_20),
            (61, 'FILL_IN_THE_BLANK', E'Next year, we _____ travel more freely if the situation improves.',
             E'will be able to/can/could',
             E'Next year, we will be able to travel more freely if the situation improves.',
             E'Dùng ''will be able to'' để diễn tả khả năng trong tương lai (''can'' cũng có thể dùng, nhưng ''will be able to'' rõ nghĩa tương lai hơn).',
             'HARD', topic_id_4),

            -- ID 61: COMPLETE_THE_SENTENCE (HARD) - 3 câu
            (61, 'COMPLETE_THE_SENTENCE', E'The contract / stipulates / that payment / be made / within 30 days.',
             E'must', E'The contract stipulates that payment must be made within 30 days.',
             E'Dùng ''must'' trong văn bản trang trọng (hợp đồng) để chỉ sự bắt buộc tuyệt đối.', 'HARD', topic_id_9),
            (61, 'COMPLETE_THE_SENTENCE', E'When the server / was down, / no one / access / their email.',
             E'was able to', E'When the server was down, no one was able to access their email.',
             E'Dùng ''was able to'' (ở dạng phủ định ''wasn''t able to'') để chỉ khả năng tại một thời điểm cụ thể trong quá khứ.',
             'HARD', topic_id_11),
            (61, 'COMPLETE_THE_SENTENCE', E'I / finish / the report yesterday / because I / find / the data.',
             E'couldn''t / because I / couldn''t',
             E'I couldn''t finish the report yesterday because I couldn''t find the data.',
             E'Dùng ''couldn''t'' để chỉ sự bất lực (thiếu khả năng) chung trong quá khứ.', 'HARD', topic_id_9),

            -- ID 61: REARRANGE (HARD) - 3 câu
            (61, 'REARRANGE', E'in / past / people / the / communicate / not / able / were / instantly / to', NULL,
             E'In the past, people were not able to communicate instantly.',
             E'Dùng ''were not able to'' để chỉ sự thiếu khả năng trong quá khứ.', 'HARD', topic_id_11),
            (61, 'REARRANGE', E'the / you / follow / safety / procedures / to / have / exactly', NULL,
             E'You have to follow the safety procedures exactly.',
             E'Dùng ''have to'' để nhấn mạnh sự bắt buộc khách quan (quy trình an toàn).', 'HARD', topic_id_9),
            (61, 'REARRANGE', E'we / recycle / more / We / reduce / pollution / ought / to / to', NULL,
             E'We ought to recycle more to reduce pollution.',
             E'Dùng ''ought to'' để đưa ra lời khuyên mang tính đạo đức, trách nhiệm (với môi trường).', 'HARD',
             topic_id_13),

            -- ID 61: REWRITE_THE_SENTENCE (HARD) - 3 câu
            (61, 'REWRITE_THE_SENTENCE', E'It wasn''t necessary for you to wait for me.', E'You _____ wait for me.',
             E'You didn''t have to wait for me.',
             E'''It wasn''t necessary'' (không cần thiết) và hàm ý ''bạn đã không đợi'' (hoặc không biết bạn có đợi không), dùng ''didn''t have to''.',
             'HARD', topic_id_1),
            (61, 'REWRITE_THE_SENTENCE', E'I strongly suggest you update the software immediately.',
             E'You really _____ update the software immediately.', E'You really must update the software immediately.',
             E'''I strongly suggest'' (đề nghị mạnh) có thể được diễn đạt bằng ''must'' để nhấn mạnh tính cấp bách.',
             'HARD', topic_id_11),
            (61, 'REWRITE_THE_SENTENCE', E'He couldn''t drive a car before, but now he can.',
             E'He _____ drive a car, but now he can.', E'He wasn''t able to drive a car, but now he can.',
             E'Sử dụng ''be able to'' để tương phản quá khứ và hiện tại.', 'HARD', topic_id_14),

            -- =================================================================================
            -- Grammar ID 62: Động từ khuyết thiếu: Chức năng (Phần 2) - 36 câu MỚI
            -- =================================================================================

            -- ID 62: FILL_IN_THE_BLANK (EASY) - 3 câu
            (62, 'FILL_IN_THE_BLANK', E'The baby is sleeping. You _____ shout.', E'mustn''t/can''t/don''t have to',
             E'The baby is sleeping. You mustn''t shout.',
             E'Dùng ''mustn''t'' (không được) để chỉ sự cấm đoán, mệnh lệnh mạnh mẽ.', 'EASY', topic_id_10),
            (62, 'FILL_IN_THE_BLANK', E'It''s very cloudy. It _____ rain soon.', E'might/must/can''t',
             E'It''s very cloudy. It might rain soon.',
             E'Dùng ''might'' (có thể) để dự đoán không chắc chắn (khoảng 50%).', 'EASY', topic_id_2),
            (62, 'FILL_IN_THE_BLANK', E'John is not here. He _____ be sick.', E'may/must/can''t',
             E'John is not here. He may be sick.',
             E'Dùng ''may'' (có thể) để suy đoán một khả năng (anh ấy vắng mặt -> có thể bị ốm).', 'EASY', topic_id_1),

            -- ID 62: COMPLETE_THE_SENTENCE (EASY) - 3 câu
            (62, 'COMPLETE_THE_SENTENCE', E'He / always / wins / the game. / He / be / very good.', E'must',
             E'He always wins the game. He must be very good.',
             E'Dùng ''must'' (chắc hẳn) để suy luận logic (luôn thắng -> chắc là rất giỏi).', 'EASY', topic_id_12),
            (62, 'COMPLETE_THE_SENTENCE', E'This / is / a secret. / You / tell / anyone.', E'must not',
             E'This is a secret. You must not tell anyone.', E'Dùng ''must not'' (không được) để cấm đoán.', 'EASY',
             topic_id_10),
            (62, 'COMPLETE_THE_SENTENCE', E'That / noise / be / a dog. / It / sounds / strange.', E'can''t',
             E'That noise can''t be a dog. It sounds strange.',
             E'Dùng ''can''t'' (không thể nào) để suy luận phủ định chắc chắn.', 'EASY', topic_id_17),

            -- ID 62: REARRANGE (EASY) - 3 câu
            (62, 'REARRANGE', E'on / grass / walk / You / mustn''t / the', NULL, E'You mustn''t walk on the grass.',
             E'Cấm đoán ''mustn''t'' (không được phép).', 'EASY', topic_id_13),
            (62, 'REARRANGE', E'be / She / tired / must / working / after', NULL, E'She must be tired after working.',
             E'Suy luận logic ''must be'' (chắc hẳn là).', 'EASY', topic_id_9),
            (62, 'REARRANGE', E'home / They / at / be / might / now', NULL, E'They might be at home now.',
             E'Suy đoán không chắc chắn ''might be'' (có thể là).', 'EASY', topic_id_1),

            -- ID 62: REWRITE_THE_SENTENCE (EASY) - 3 câu
            (62, 'REWRITE_THE_SENTENCE', E'It is forbidden to eat here.', E'You _____ ...', E'You mustn''t eat here.',
             E'''It is forbidden'' (bị cấm) đồng nghĩa với ''mustn''t''.', 'EASY', topic_id_3),
            (62, 'REWRITE_THE_SENTENCE', E'I''m sure he is not the manager.', E'He _____ be the manager.',
             E'He can''t be the manager.',
             E'''I''m sure he is not...'' (tôi chắc là không) là suy luận phủ định, dùng ''can''t''.', 'EASY',
             topic_id_9),
            (62, 'REWRITE_THE_SENTENCE', E'Maybe the store is closed.', E'The store _____ be closed.',
             E'The store might be closed.', E'''Maybe'' (có thể) đồng nghĩa với ''might'' hoặc ''may''.', 'EASY',
             topic_id_5),

            -- ID 62: FILL_IN_THE_BLANK (MEDIUM) - 3 câu
            (62, 'FILL_IN_THE_BLANK', E'He drives a very expensive car. He _____ earn a lot of money.',
             E'must/might/can''t', E'He drives a very expensive car. He must earn a lot of money.',
             E'Dùng ''must'' để suy luận logic (xe đắt tiền -> chắc là kiếm nhiều tiền).', 'MEDIUM', topic_id_9),
            (62, 'FILL_IN_THE_BLANK', E'I''m not sure where she is. She _____ be at the gym.', E'could/must/can''t',
             E'I''m not sure where she is. She could be at the gym.',
             E'Dùng ''could'' (tương tự ''may/might'') để suy đoán không chắc chắn.', 'MEDIUM', topic_id_12),
            (62, 'FILL_IN_THE_BLANK', E'You _____ use your phone while driving. It''s illegal.',
             E'mustn''t/don''t have to/might not', E'You mustn''t use your phone while driving. It''s illegal.',
             E'Dùng ''mustn''t'' (cấm) vì nó bất hợp pháp (illegal).', 'MEDIUM', topic_id_14),

            -- ID 62: COMPLETE_THE_SENTENCE (MEDIUM) - 3 câu
            (62, 'COMPLETE_THE_SENTENCE', E'She / looks / upset. / She / have / some bad news.', E'might',
             E'She looks upset. She might have some bad news.',
             E'Dùng ''might'' (có thể) để suy đoán (trông buồn -> có thể có tin xấu). ''Must'' cũng có thể chấp nhận được.',
             'MEDIUM', topic_id_18),
            (62, 'COMPLETE_THE_SENTENCE', E'This / key / not / fit / the lock. / It / be / the wrong one.', E'must',
             E'This key doesn''t fit the lock. It must be the wrong one.',
             E'Dùng ''must'' (chắc hẳn) để suy luận (không vừa -> chắc là sai chìa).', 'MEDIUM', topic_id_1),
            (62, 'COMPLETE_THE_SENTENCE', E'That / species / is / extinct. / It / exist / anymore.', E'can''t',
             E'That species is extinct. It can''t exist anymore.',
             E'Dùng ''can''t'' (không thể nào) để suy luận phủ định (tuyệt chủng -> không thể nào còn tồn tại).',
             'MEDIUM', topic_id_17),

            -- ID 62: REARRANGE (MEDIUM) - 3 câu
            (62, 'REARRANGE', E'be / serious / You / ! / can''t / That''s / impossible / !', NULL,
             E'You can''t be serious! That''s impossible!',
             E'Dùng ''can''t be'' (không thể nào) để bày tỏ sự hoài nghi.', 'MEDIUM', topic_id_18),
            (62, 'REARRANGE', E'in / this / unauthorized / area / must / You / not / enter', NULL,
             E'You must not enter this unauthorized area.',
             E'Cấm đoán ''must not'' (không được) vì đây là khu vực cấm.', 'MEDIUM', topic_id_9),
            (62, 'REARRANGE', E'a / be / mistake / there / in / calculation / the / could', NULL,
             E'There could be a mistake in the calculation.', E'Dùng ''could be'' (có thể có) để đưa ra suy đoán.',
             'MEDIUM', topic_id_11),

            -- ID 62: REWRITE_THE_SENTENCE (MEDIUM) - 3 câu
            (62, 'REWRITE_THE_SENTENCE', E'It''s possible the news is fake.', E'The news _____ be fake.',
             E'The news could be fake.', E'''It''s possible'' (có khả năng) đồng nghĩa với ''could/may/might''.',
             'MEDIUM', topic_id_18),
            (62, 'REWRITE_THE_SENTENCE', E'I''m certain he doesn''t know the password.', E'He _____ know the password.',
             E'He can''t know the password.',
             E'''I''m certain he doesn''t...'' (tôi chắc là anh ấy không) là suy luận phủ định, dùng ''can''t''.',
             'MEDIUM', topic_id_11),
            (62, 'REWRITE_THE_SENTENCE', E'It is not permitted to take photos inside the museum.',
             E'You _____ take photos inside the museum.', E'You cannot take photos inside the museum.',
             E'''It is not permitted'' (không được phép) có thể dùng ''cannot'' hoặc ''mustn''t''.', 'MEDIUM',
             topic_id_19),

            -- ID 62: FILL_IN_THE_BLANK (HARD) - 3 câu
            (62, 'FILL_IN_THE_BLANK', E'The algorithm is failing. There _____ be a flaw in the logic.',
             E'must/might/can''t', E'The algorithm is failing. There must be a flaw in the logic.',
             E'Suy luận logic mạnh (must) dựa trên bằng chứng (thuật toán lỗi -> chắc là logic có lỗ hổng).', 'HARD',
             topic_id_11),
            (62, 'FILL_IN_THE_BLANK', E'He has a perfect alibi. He _____ be the culprit.', E'can''t/mustn''t/might not',
             E'He has a perfect alibi. He can''t be the culprit.',
             E'Suy luận phủ định chắc chắn (can''t) dựa trên bằng chứng (chứng cứ ngoại phạm).', 'HARD', topic_id_18),
            (62, 'FILL_IN_THE_BLANK', E'Be careful, that chemical reaction _____ be explosive.', E'could/must/can''t',
             E'Be careful, that chemical reaction could be explosive.',
             E'Dùng ''could'' (có thể) để cảnh báo về một khả năng nguy hiểm.', 'HARD', topic_id_11),

            -- ID 62: COMPLETE_THE_SENTENCE (HARD) - 3 câu
            (62, 'COMPLETE_THE_SENTENCE', E'The statistics / are / misleading. / We / rely / on them.', E'cannot',
             E'The statistics are misleading. We cannot rely on them.',
             E'Dùng ''cannot'' (không thể) để chỉ một hành động không được phép/không nên làm vì hậu quả (số liệu sai).',
             'HARD', topic_id_18),
            (62, 'COMPLETE_THE_SENTENCE', E'Based / on / the / radar, / the storm / change / its path.', E'might',
             E'Based on the radar, the storm might change its path.',
             E'Dùng ''might'' (có thể) để dự đoán không chắc chắn, dù có dữ liệu (radar).', 'HARD', topic_id_2),
            (62, 'COMPLETE_THE_SENTENCE', E'This document / is / highly confidential. / It / leave / this room.',
             E'must not', E'This document is highly confidential. It must not leave this room.',
             E'Cấm đoán mạnh (must not) do tính chất bảo mật (confidential).', 'HARD', topic_id_9),

            -- ID 62: REARRANGE (HARD) - 3 câu
            (62, 'REARRANGE', E'contradictory / evidence / The / is / be / interpretation / the / wrong / must', NULL,
             E'The evidence is contradictory. The interpretation must be wrong.',
             E'Suy luận logic ''must be'' (chắc hẳn là sai) dựa trên bằng chứng (mâu thuẫn).', 'HARD', topic_id_18),
            (62, 'REARRANGE', E'a / viable / be / alternative / there / but / investigate / we / must / might / it',
             NULL, E'There might be a viable alternative, but we must investigate it.',
             E'Kết hợp suy đoán ''might be'' (có thể) và sự bắt buộc ''must investigate'' (phải điều tra).', 'HARD',
             topic_id_20),
            (62, 'REARRANGE',
             E'underestimate / consequences / We / environmental / the / not / must / of / our / actions', NULL,
             E'We must not underestimate the environmental consequences of our actions.',
             E'Dùng ''must not'' (không được) để cảnh báo mạnh mẽ về trách nhiệm.', 'HARD', topic_id_13),

            -- ID 62: REWRITE_THE_SENTENCE (HARD) - 3 câu
            (62, 'REWRITE_THE_SENTENCE', E'It''s highly improbable that this is the final version.',
             E'This _____ be the final version.', E'This can''t be the final version.',
             E'''Highly improbable'' (rất không thể) là suy luận phủ định mạnh, dùng ''can''t''.', 'HARD', topic_id_11),
            (62, 'REWRITE_THE_SENTENCE', E'I theorize that the signal is from an unknown source.',
             E'The signal _____ be from an unknown source.', E'The signal could be from an unknown source.',
             E'''I theorize'' (tôi đưa ra giả thuyết) là một suy đoán, dùng ''could/may/might''.', 'HARD', topic_id_11),
            (62, 'REWRITE_THE_SENTENCE', E'It is absolutely forbidden to tamper with the safety equipment.',
             E'You _____ tamper with the safety equipment.', E'You must not tamper with the safety equipment.',
             E'''Absolutely forbidden'' (tuyệt đối cấm) đồng nghĩa với ''must not''.', 'HARD', topic_id_9),

            -- =================================================================================
            -- Grammar ID 63: Động từ khuyết thiếu hoàn thành - Khái niệm (36 câu MỚI - tập trung Must/Should/Might have)
            -- =================================================================================

            -- ID 63: FILL_IN_THE_BLANK (EASY) - 3 câu
            (63, 'FILL_IN_THE_BLANK', E'The streets are wet. It _____ rained.', E'must have/should have/might have',
             E'The streets are wet. It must have rained.',
             E'Dùng ''must have + V3'' để suy luận logic về quá khứ (đường ướt -> chắc là đã mưa).', 'EASY',
             topic_id_2),
            (63, 'FILL_IN_THE_BLANK', E'He looks sad. He _____ failed his exam.', E'might have/must have/should have',
             E'He looks sad. He might have failed his exam.',
             E'Dùng ''might have + V3'' để suy đoán không chắc chắn về quá khứ (trông buồn -> có thể đã rớt).', 'EASY',
             topic_id_6),
            (63, 'FILL_IN_THE_BLANK', E'I missed the bus. I _____ left home earlier.',
             E'should have/must have/could have', E'I missed the bus. I should have left home earlier.',
             E'Dùng ''should have + V3'' để chỉ sự hối tiếc (lẽ ra nên).', 'EASY', topic_id_14),

            -- ID 63: COMPLETE_THE_SENTENCE (EASY) - 3 câu
            (63, 'COMPLETE_THE_SENTENCE', E'I / cannot / find / my wallet. / I / drop / it.', E'must have',
             E'I cannot find my wallet. I must have dropped it.',
             E'Dùng ''must have + V3'' (chắc là đã) để suy luận về quá khứ.', 'EASY', topic_id_5),
            (63, 'COMPLETE_THE_SENTENCE', E'He / is / very hungry. / He / not / eat / breakfast.', E'must have',
             E'He is very hungry. He must not have eaten breakfast.',
             E'Dùng ''must not have + V3'' (chắc là đã không) để suy luận phủ định.', 'EASY', topic_id_3),
            (63, 'COMPLETE_THE_SENTENCE', E'Why / is / she / crying? / Someone / hurt / her feelings.', E'might have',
             E'Why is she crying? Someone might have hurt her feelings.',
             E'Dùng ''might have + V3'' (có thể đã) để suy đoán.', 'EASY', topic_id_10),

            -- ID 63: REARRANGE (EASY) - 3 câu
            (63, 'REARRANGE', E'gone / They / have / might / to / beach / the', NULL,
             E'They might have gone to the beach.', E'Suy đoán không chắc chắn ''might have + V3''.', 'EASY',
             topic_id_16),
            (63, 'REARRANGE', E'bought / have / You / milk / shouldn''t / more', NULL,
             E'You shouldn''t have bought more milk.',
             E'Chỉ trích/hối tiếc ''shouldn''t have + V3'' (lẽ ra không nên).', 'EASY', topic_id_5),
            (63, 'REARRANGE', E'the / He / must / window / left / have / open', NULL,
             E'He must have left the window open.', E'Suy luận logic ''must have + V3'' (chắc là đã).', 'EASY',
             topic_id_2),

            -- ID 63: REWRITE_THE_SENTENCE (EASY) - 3 câu
            (63, 'REWRITE_THE_SENTENCE', E'I''m sure he was at home.', E'He _____ been at home.',
             E'He must have been at home.',
             E'''I''m sure he was...'' (tôi chắc là đã) là suy luận quá khứ, dùng ''must have been''.', 'EASY',
             topic_id_1),
            (63, 'REWRITE_THE_SENTENCE', E'It was a mistake to tell him.', E'You _____ him.',
             E'You shouldn''t have told him.',
             E'''It was a mistake'' (là một sai lầm) đồng nghĩa với hối tiếc ''shouldn''t have''.', 'EASY',
             topic_id_10),
            (63, 'REWRITE_THE_SENTENCE', E'Maybe she forgot the time.', E'She _____ forgotten the time.',
             E'She might have forgotten the time.',
             E'''Maybe she forgot...'' (có thể cô ấy đã quên) là suy đoán, dùng ''might have''.', 'EASY', topic_id_1),

            -- ID 63: FILL_IN_THE_BLANK (MEDIUM) - 3 câu
            (63, 'FILL_IN_THE_BLANK', E'The light was red, but he didn''t stop. He _____ stopped.',
             E'should have/must have/might have', E'The light was red, but he didn''t stop. He should have stopped.',
             E'Dùng ''should have + V3'' để chỉ trích một hành động sai trái trong quá khứ (lẽ ra nên dừng).', 'MEDIUM',
             topic_id_14),
            (63, 'FILL_IN_THE_BLANK', E'I called you, but you didn''t answer. You _____ been asleep.',
             E'must have/should have/can''t have', E'I called you, but you didn''t answer. You must have been asleep.',
             E'Suy luận logic (gọi không nghe -> chắc là đang ngủ).', 'MEDIUM', topic_id_1),
            (63, 'FILL_IN_THE_BLANK', E'The package arrived late. It _____ gotten lost in the mail.',
             E'might have/must have/should have', E'The package arrived late. It might have gotten lost in the mail.',
             E'Suy đoán không chắc chắn (hàng đến trễ -> có thể đã bị lạc).', 'MEDIUM', topic_id_5),

            -- ID 63: COMPLETE_THE_SENTENCE (MEDIUM) - 3 câu
            (63, 'COMPLETE_THE_SENTENCE', E'You / look / exhausted! / You / sleep / more / last night.', E'should have',
             E'You look exhausted! You should have slept more last night.',
             E'Dùng ''should have + V3'' (lẽ ra nên ngủ) để đưa ra lời khuyên/hối tiếc về quá khứ.', 'MEDIUM',
             topic_id_8),
            (63, 'COMPLETE_THE_SENTENCE', E'The ancient Greeks / be / amazing engineers. / They built this.',
             E'must have', E'The ancient Greeks must have been amazing engineers. They built this.',
             E'Dùng ''must have been'' (chắc hẳn đã là) để suy luận về quá khứ dựa trên bằng chứng (công trình).',
             'MEDIUM', topic_id_19),
            (63, 'COMPLETE_THE_SENTENCE', E'She / not / know / about / the meeting. / Otherwise, she would have come.',
             E'must not have', E'She must not have known about the meeting. Otherwise, she would have come.',
             E'Suy luận phủ định ''must not have'' (chắc là đã không biết), dựa trên giả định (nếu không thì...).',
             'MEDIUM', topic_id_9),

            -- ID 63: REARRANGE (MEDIUM) - 3 câu
            (63, 'REARRANGE', E'more / We / food / have / should / bought / for / the / party', NULL,
             E'We should have bought more food for the party.', E'Hối tiếc ''should have + V3'' (lẽ ra nên mua).',
             'MEDIUM', topic_id_3),
            (63, 'REARRANGE', E'more / We / food / have / should / bought / for / the / party', NULL,
             E'We should have bought more food for the party.', E'Hối tiếc ''should have + V3'' (lẽ ra nên mua).',
             'MEDIUM', topic_id_3),
            (63, 'REARRANGE', E'email / I / sent / the / have / might / wrong / to / address / the', NULL,
             E'I might have sent the email to the wrong address.',
             E'Suy đoán không chắc chắn ''might have + V3'' (có thể đã gửi).', 'MEDIUM', topic_id_11),
            (63, 'REARRANGE', E'keys / He / his / have / lost / car / must / his', NULL,
             E'He must have lost his car keys.', E'Suy luận logic ''must have + V3'' (chắc là đã mất).', 'MEDIUM',
             topic_id_14),

            -- ID 63: REWRITE_THE_SENTENCE (MEDIUM) - 3 câu
            (63, 'REWRITE_THE_SENTENCE', E'I regret not studying for the test.', E'I _____ for the test.',
             E'I should have studied for the test.',
             E'''I regret not + V-ing'' (hối hận vì đã không) đồng nghĩa với ''I should have + V3''.', 'MEDIUM',
             topic_id_6),
            (63, 'REWRITE_THE_SENTENCE', E'It''s possible that the train was delayed.', E'The train _____ delayed.',
             E'The train might have been delayed.',
             E'''It''s possible that... was...'' (có thể là đã) là suy đoán, dùng ''might have been''.', 'MEDIUM',
             topic_id_14),
            (63, 'REWRITE_THE_SENTENCE', E'I''m sure they didn''t see me.', E'They _____ me.',
             E'They must not have seen me.',
             E'''I''m sure they didn''t...'' (tôi chắc là họ đã không) là suy luận phủ định, dùng ''must not have''.',
             'MEDIUM', topic_id_1),

            -- ID 63: FILL_IN_THE_BLANK (HARD) - 3 câu
            (63, 'FILL_IN_THE_BLANK', E'The presentation was a disaster. You _____ rehearsed it more.',
             E'ought to have/must have/might have',
             E'The presentation was a disaster. You ought to have rehearsed it more.',
             E'Dùng ''ought to have + V3'' (lẽ ra đã nên) để chỉ trích mạnh mẽ (mạnh hơn ''should have'').', 'HARD',
             topic_id_9),
            (63, 'FILL_IN_THE_BLANK', E'His proposal was rejected. He _____ considered the budget constraints.',
             E'should have/must have/might have',
             E'His proposal was rejected. He should have considered the budget constraints.',
             E'Chỉ trích/hối tiếc (lẽ ra nên cân nhắc) về một sai lầm trong quá khứ.', 'HARD', topic_id_9),
            (63, 'FILL_IN_THE_BLANK', E'The project''s failure _____ been due to poor leadership.',
             E'might well have/must/should have',
             E'The project''s failure might well have been due to poor leadership.',
             E'''Might well have'' là cách nói mạnh hơn ''might have'', chỉ khả năng rất có thể đã xảy ra.', 'HARD',
             topic_id_9),

            -- ID 63: COMPLETE_THE_SENTENCE (HARD) - 3 câu
            (63, 'COMPLETE_THE_SENTENCE', E'The artifacts / are / perfectly preserved. / The climate / be / very dry.',
             E'must have', E'The artifacts are perfectly preserved. The climate must have been very dry.',
             E'Dùng ''must have been'' (chắc hẳn đã là) để suy luận về điều kiện trong quá khứ.', 'HARD', topic_id_19),
            (63, 'COMPLETE_THE_SENTENCE', E'You / say / that. / Now he is very upset.', E'shouldn''t have',
             E'You shouldn''t have said that. Now he is very upset.',
             E'Dùng ''shouldn''t have + V3'' (lẽ ra không nên) để chỉ trích một hành động trong quá khứ có hậu quả ở hiện tại.',
             'HARD', topic_id_10),
            (63, 'COMPLETE_THE_SENTENCE', E'The company / lost / millions. / They / ignore / the market warnings.',
             E'shouldn''t have', E'The company lost millions. They shouldn''t have ignored the market warnings.',
             E'Hối tiếc/chỉ trích (lẽ ra không nên phớt lờ) về một quyết định kinh doanh sai lầm.', 'HARD', topic_id_9),

            -- ID 63: REARRANGE (HARD) - 3 câu
            (63, 'REARRANGE', E'warnings / scientists'' / government / The / have / ought / to / listened / the', NULL,
             E'The government ought to have listened to the scientists'' warnings.',
             E'Dùng ''ought to have + V3'' (lẽ ra đã nên) để chỉ trích mạnh mẽ.', 'HARD', topic_id_13),
            (63, 'REARRANGE', E'a / factor / been / have / There / contributing / might / different', NULL,
             E'There might have been a different contributing factor.',
             E'Suy đoán không chắc chắn ''might have been'' (có thể đã có).', 'HARD', topic_id_11),
            (63, 'REARRANGE', E'anticipated / They / must / the / demand / correctly / not / have / customer', NULL,
             E'They must not have anticipated the customer demand correctly.',
             E'Suy luận phủ định ''must not have + V3'' (chắc là đã không).', 'HARD', topic_id_5),

            -- ID 63: REWRITE_THE_SENTENCE (HARD) - 3 câu
            (63, 'REWRITE_THE_SENTENCE', E'I regret spending so much money on that game.', E'I _____ so much money...',
             E'I shouldn''t have spent so much money on that game.',
             E'''I regret + V-ing'' (hối hận vì đã) đồng nghĩa với ''I shouldn''t have + V3''.', 'HARD', topic_id_7),
            (63, 'REWRITE_THE_SENTENCE', E'It was foolish of you to quit your job.', E'You _____ your job.',
             E'You shouldn''t have quit your job.',
             E'''It was foolish of you'' (bạn thật ngốc) là một cách chỉ trích, dùng ''shouldn''t have''.', 'HARD',
             topic_id_9),
            (63, 'REWRITE_THE_SENTENCE', E'I''m fairly certain they misunderstood the instructions.',
             E'They _____ the instructions.', E'They must have misunderstood the instructions.',
             E'''I''m fairly certain'' (khá chắc) là một suy luận mạnh, dùng ''must have''.', 'HARD', topic_id_6),

            -- =================================================================================
            -- Grammar ID 64: Động từ khuyết thiếu hoàn thành - Cách dùng (36 câu MỚI - tập trung Can't/Could/Needn't have)
            -- =================================================================================

            -- ID 64: FILL_IN_THE_BLANK (EASY) - 3 câu
            (64, 'FILL_IN_THE_BLANK', E'He just ate a huge lunch. He _____ be hungry already.',
             E'can''t have/must have/should have', E'He just ate a huge lunch. He can''t be hungry already.',
             E'Dùng ''can''t'' (không thể nào) để suy luận phủ định ở hiện tại. (Câu này thuộc ID 62, sửa lại).',
             'EASY', topic_id_3),
            (64, 'FILL_IN_THE_BLANK', E'He just ate a huge lunch. He _____ finished it all.',
             E'can''t have/must have/should have', E'He just ate a huge lunch. He can''t have finished it all.',
             E'Dùng ''can''t have + V3'' (không thể nào đã) để suy luận phủ định về quá khứ.', 'EASY', topic_id_3),
            (64, 'FILL_IN_THE_BLANK', E'You _____ bought milk. We have three cartons.',
             E'needn''t have/didn''t have to/mustn''t have', E'You needn''t have bought milk. We have three cartons.',
             E'Dùng ''needn''t have + V3'' (lẽ ra không cần) để chỉ một việc đã làm nhưng không cần thiết.', 'EASY',
             topic_id_5),
            (64, 'FILL_IN_THE_BLANK', E'If you had asked, I _____ helped you.', E'could have/must have/should have',
             E'If you had asked, I could have helped you.',
             E'Dùng ''could have + V3'' (lẽ ra đã có thể) trong câu điều kiện loại 3, chỉ khả năng quá khứ không xảy ra.',
             'EASY', topic_id_10),

            -- ID 64: COMPLETE_THE_SENTENCE (EASY) - 3 câu
            (64, 'COMPLETE_THE_SENTENCE', E'He / was / at work all day. / He / see / the thief.', E'can''t have',
             E'He was at work all day. He can''t have seen the thief.',
             E'Dùng ''can''t have + V3'' (không thể nào đã) để suy luận phủ định (ở chỗ làm -> không thể thấy trộm).',
             'EASY', topic_id_18),
            (64, 'COMPLETE_THE_SENTENCE', E'You / were / lucky. / You / get / hurt / badly.', E'could have',
             E'You were lucky. You could have gotten hurt badly.',
             E'Dùng ''could have + V3'' (lẽ ra đã có thể) để chỉ một khả năng xấu trong quá khứ nhưng không xảy ra.',
             'EASY', topic_id_12),
            (64, 'COMPLETE_THE_SENTENCE', E'I / ran / to / the station, / but / I / do / that. / The train was late.',
             E'needn''t have', E'I ran to the station, but I needn''t have done that. The train was late.',
             E'Dùng ''needn''t have + V3'' (lẽ ra không cần làm) vì tàu bị trễ.', 'EASY', topic_id_14),

            -- ID 64: REARRANGE (EASY) - 3 câu
            (64, 'REARRANGE', E'known / He / have / can''t / the / answer', NULL, E'He can''t have known the answer.',
             E'Suy luận phủ định ''can''t have + V3'' (không thể nào đã biết).', 'EASY', topic_id_6),
            (64, 'REARRANGE', E'we / have / could / game / the / won', NULL, E'We could have won the game.',
             E'Chỉ khả năng trong quá khứ không xảy ra (lẽ ra đã có thể thắng).', 'EASY', topic_id_12),
            (64, 'REARRANGE', E'have / worried / You / so / needn''t / much', NULL,
             E'You needn''t have worried so much.', E'Chỉ hành động không cần thiết (lẽ ra không cần lo).', 'EASY',
             topic_id_8),

            -- ID 64: REWRITE_THE_SENTENCE (EASY) - 3 câu
            (64, 'REWRITE_THE_SENTENCE', E'I''m sure he didn''t steal the money.', E'He _____ stolen the money.',
             E'He can''t have stolen the money.',
             E'''I''m sure he didn''t...'' (tôi chắc là đã không) là suy luận phủ định, dùng ''can''t have V3''.',
             'EASY', topic_id_18),
            (64, 'REWRITE_THE_SENTENCE', E'It wasn''t necessary for you to come, but you came.', E'You _____ come.',
             E'You needn''t have come.',
             E'Hành động đã làm (bạn đã đến) nhưng không cần thiết, dùng ''needn''t have''.', 'EASY', topic_id_1),
            (64, 'REWRITE_THE_SENTENCE', E'It was possible for me to help, but I didn''t.', E'I _____ helped.',
             E'I could have helped.',
             E'''It was possible... but I didn''t'' (đã có thể nhưng không) dùng ''could have V3''.', 'EASY',
             topic_id_10),

            -- ID 64: FILL_IN_THE_BLANK (MEDIUM) - 3 câu
            (64, 'FILL_IN_THE_BLANK', E'The report is full of errors. He _____ checked it.',
             E'can''t have/must have/should have', E'The report is full of errors. He can''t have checked it.',
             E'Suy luận phủ định (nhiều lỗi -> không thể nào đã kiểm tra).', 'MEDIUM', topic_id_9),
            (64, 'FILL_IN_THE_BLANK', E'That was a dangerous move. You _____ caused a serious accident.',
             E'could have/must have/should have',
             E'That was a dangerous move. You could have caused a serious accident.',
             E'Chỉ một khả năng xấu trong quá khứ không xảy ra (lẽ ra đã có thể gây tai nạn).', 'MEDIUM', topic_id_14),
            (64, 'FILL_IN_THE_BLANK', E'You _____ washed the dishes. I was going to do it later.',
             E'needn''t have/didn''t have to/mustn''t have',
             E'You needn''t have washed the dishes. I was going to do it later.',
             E'Hành động đã làm (rửa bát) nhưng không cần thiết (lẽ ra không cần).', 'MEDIUM', topic_id_1),

            -- ID 64: COMPLETE_THE_SENTENCE (MEDIUM) - 3 câu
            (64, 'COMPLETE_THE_SENTENCE', E'She / speak / French perfectly. / She / live / in Paris / for a long time.',
             E'must have', E'She speaks French perfectly. She must have lived in Paris for a long time.',
             E'Suy luận logic ''must have + V3'' (chắc là đã sống).', 'MEDIUM', topic_id_19),
            (64, 'COMPLETE_THE_SENTENCE', E'If / I / had / more money, / I / buy / that house.', E'could have',
             E'If I had had more money, I could have bought that house.',
             E'Câu điều kiện loại 3, chỉ khả năng trong quá khứ (lẽ ra đã có thể mua).', 'MEDIUM', topic_id_5),
            (64, 'COMPLETE_THE_SENTENCE', E'It''s impossible. / They / finish / the project / in one day.',
             E'can''t have', E'It''s impossible. They can''t have finished the project in one day.',
             E'Suy luận phủ định mạnh (không thể nào đã hoàn thành).', 'MEDIUM', topic_id_9),

            -- ID 64: REARRANGE (MEDIUM) - 3 câu
            (64, 'REARRANGE', E'taken / He / have / can''t / car / my / ; / keys / the / here / are', NULL,
             E'He can''t have taken my car; the keys are here.',
             E'Suy luận phủ định ''can''t have + V3'' (không thể nào đã) dựa trên bằng chứng.', 'MEDIUM', topic_id_14),
            (64, 'REARRANGE', E'a / holiday / You / have / taken / could / instead / working / of', NULL,
             E'You could have taken a holiday instead of working.',
             E'Chỉ một lựa chọn/khả năng trong quá khứ đã không làm (lẽ ra đã có thể đi nghỉ).', 'MEDIUM', topic_id_16),
            (64, 'REARRANGE', E'bought / have / You / much / food / so / needn''t / ; / isn''t / one / coming / else',
             NULL, E'You needn''t have bought so much food; no one else is coming.',
             E'Hành động không cần thiết (lẽ ra không cần mua) vì tình huống đã thay đổi.', 'MEDIUM', topic_id_3),

            -- ID 64: REWRITE_THE_SENTENCE (MEDIUM) - 3 câu
            (64, 'REWRITE_THE_SENTENCE', E'I''m certain she wasn''t aware of the problem.',
             E'She _____ aware of the problem.', E'She can''t have been aware of the problem.',
             E'''I''m certain she wasn''t...'' (tôi chắc là đã không) là suy luận phủ định, dùng ''can''t have been''.',
             'MEDIUM', topic_id_11),
            (64, 'REWRITE_THE_SENTENCE', E'You had the ability to win, but you gave up.',
             E'You _____ won, but you gave up.', E'You could have won, but you gave up.',
             E'''Had the ability to'' (có khả năng) nhưng không làm, dùng ''could have V3''.', 'MEDIUM', topic_id_12),
            (64, 'REWRITE_THE_SENTENCE', E'It was unnecessary to rush the project, but we did.',
             E'We _____ the project.', E'We needn''t have rushed the project.',
             E'Hành động đã làm (gấp) nhưng không cần thiết, dùng ''needn''t have V3''.', 'MEDIUM', topic_id_9),

            -- ID 64: FILL_IN_THE_BLANK (HARD) - 3 câu
            (64, 'FILL_IN_THE_BLANK', E'The defendant had a solid alibi. The jury _____ found him guilty.',
             E'couldn''t have/mustn''t have/might not have',
             E'The defendant had a solid alibi. The jury couldn''t have found him guilty.',
             E'Dùng ''couldn''t have'' (tương tự ''can''t have'') để suy luận phủ định mạnh về quá khứ.', 'HARD',
             topic_id_18),
            (64, 'FILL_IN_THE_BLANK', E'If the driver had been more careful, the accident _____ been avoided.',
             E'could have/must have/should have',
             E'If the driver had been more careful, the accident could have been avoided.',
             E'Câu điều kiện loại 3 (dạng bị động), chỉ khả năng (lẽ ra đã có thể được tránh).', 'HARD', topic_id_14),
            (64, 'FILL_IN_THE_BLANK', E'You _____ mentioned the financial problems. Now everyone is panicking.',
             E'shouldn''t have/needn''t have/can''t have',
             E'You shouldn''t have mentioned the financial problems. Now everyone is panicking.',
             E'Chỉ trích mạnh (lẽ ra không nên) vì hành động gây hậu quả xấu.', 'HARD', topic_id_9),

            -- ID 64: COMPLETE_THE_SENTENCE (HARD) - 3 câu
            (64, 'COMPLETE_THE_SENTENCE',
             E'The data / anomaly / is / statistically impossible. / The sensor / report / correctly.', E'can''t have',
             E'The data anomaly is statistically impossible. The sensor can''t have reported correctly.',
             E'Suy luận phủ định mạnh (không thể nào đã) dựa trên dữ liệu (thống kê không thể).', 'HARD', topic_id_11),
            (64, 'COMPLETE_THE_SENTENCE', E'I / submitted / the application / earlier. / I / miss / the deadline.',
             E'should have / might have',
             E'I should have submitted the application earlier. I might have missed the deadline.',
             E'Hối tiếc ''should have'' (lẽ ra nên) và suy đoán ''might have'' (có thể đã lỡ).', 'HARD', topic_id_6),
            (64, 'COMPLETE_THE_SENTENCE', E'You / bring / your own laptop. / The company / provide / one for you.',
             E'needn''t have', E'You needn''t have brought your own laptop. The company provided one for you.',
             E'Hành động không cần thiết (lẽ ra không cần mang) vì đã có sẵn.', 'HARD', topic_id_9),

            -- ID 64: REARRANGE (HARD) - 3 câu
            (64, 'REARRANGE', E'have / the / You / risk / known / couldn''t / involved / political', NULL,
             E'You couldn''t have known the political risk involved.',
             E'Suy luận phủ định (bạn không thể nào đã biết).', 'HARD', topic_id_18),
            (64, 'REARRANGE', E'a / He / have / chosen / different / career / could / path / entirely', NULL,
             E'He could have chosen a different career path entirely.',
             E'Chỉ một khả năng, một con đường khác trong quá khứ đã không xảy ra.', 'HARD', topic_id_20),
            (64, 'REARRANGE',
             E'protocol / have / You / needn''t / the / bypassed / ; / exception / I / made / an / would / have', NULL,
             E'You needn''t have bypassed the protocol; I would have made an exception.',
             E'Hành động (vượt rào) là không cần thiết (lẽ ra không cần), vì đã có một giải pháp khác.', 'HARD',
             topic_id_11),

            -- ID 64: REWRITE_THE_SENTENCE (HARD) - 3 câu
            (64, 'REWRITE_THE_SENTENCE', E'It''s impossible that the system failed without any warning.',
             E'The system _____ failed without any warning.', E'The system can''t have failed without any warning.',
             E'''It''s impossible that...'' (không thể nào mà) là suy luận phủ định mạnh, dùng ''can''t have V3''.',
             'HARD', topic_id_11),
            (64, 'REWRITE_THE_SENTENCE', E'We had the potential to expand the business, but we were too cautious.',
             E'We _____ the business...', E'We could have expanded the business, but we were too cautious.',
             E'''Had the potential to'' (có tiềm năng) nhưng không làm, dùng ''could have V3''.', 'HARD', topic_id_9),
            (64, 'REWRITE_THE_SENTENCE',
             E'You booked the flight, but it wasn''t necessary because the meeting was cancelled.',
             E'You _____ the flight...', E'You needn''t have booked the flight because the meeting was cancelled.',
             E'Hành động đã làm (đặt vé) nhưng không cần thiết, dùng ''needn''t have V3''.', 'HARD', topic_id_4);

-- Chèn dữ liệu bài tập
        INSERT INTO grammar_exercises (grammar_id, question_type, question, extension, answer, explanation, level,
                                       topic_id)
        VALUES

            -- ========== Grammar ID: 65 (Thì Hiện Tại Đơn) [36 câu] ==========

            -- FILL_IN_THE_BLANK (EASY)
            (65, 'FILL_IN_THE_BLANK', E'I _____ (get) up at 6 AM every day.', E'get', E'I get up at 6 AM every day.',
             E'Dùng thì HTĐ (V nguyên thể) với chủ ngữ ''I'' để diễn tả thói quen.', 'EASY', topic_id_1),
            (65, 'FILL_IN_THE_BLANK', E'She _____ (like) apples.', E'like', E'She likes apples.',
             E'Dùng thì HTĐ (V-s/es) với chủ ngữ ngôi thứ 3 số ít (She).', 'EASY', topic_id_3),
            (65, 'FILL_IN_THE_BLANK', E'They _____ (not work) on Sundays.', E'not work',
             E'They do not work on Sundays.', E'Thể phủ định của HTĐ (do/does not + V).', 'EASY', topic_id_9),
            -- FILL_IN_THE_BLANK (MEDIUM)
            (65, 'FILL_IN_THE_BLANK', E'The sun _____ (rise) in the East.', E'rise', E'The sun rises in the East.',
             E'Dùng thì HTĐ để diễn tả một sự thật hiển nhiên (chủ ngữ: The sun).', 'MEDIUM', topic_id_2),
            (65, 'FILL_IN_THE_BLANK', E'_____ he _____ (live) in this city?', E'live', E'Does he live in this city?',
             E'Câu hỏi Yes/No (Do/Does + S + V?).', 'MEDIUM', topic_id_10),
            (65, 'FILL_IN_THE_BLANK', E'The train to Hanoi _____ (leave) at 8 o''clock.', E'leave',
             E'The train to Hanoi leaves at 8 o''clock.', E'Dùng thì HTĐ để diễn tả lịch trình, thời gian biểu.',
             'MEDIUM', topic_id_14),
            -- FILL_IN_THE_BLANK (HARD)
            (65, 'FILL_IN_THE_BLANK', E'Water _____ (boil) at 100 degrees Celsius.', E'boil',
             E'Water boils at 100 degrees Celsius.', E'Dùng thì HTĐ cho chân lý khoa học.', 'HARD', topic_id_3),
            (65, 'FILL_IN_THE_BLANK', E'He _____ (not often go) to the cinema.', E'not often go',
             E'He does not often go to the cinema.', E'Thể phủ định của HTĐ với trạng từ tần suất (often).', 'HARD',
             topic_id_15),
            (65, 'FILL_IN_THE_BLANK', E'What _____ your father _____ (do) for a living?', E'do',
             E'What does your father do for a living?', E'Câu hỏi Wh- (Wh- + do/does + S + V?) để hỏi về nghề nghiệp.',
             'HARD', topic_id_9),

            -- REARRANGE (EASY)
            (65, 'REARRANGE', E'I / usually / walk / to / school', NULL, E'I usually walk to school.',
             E'Trạng từ tần suất (usually) đứng trước động từ thường (walk).', 'EASY', topic_id_6),
            (65, 'REARRANGE', E'he / not / like / cats / does', NULL, E'He does not like cats.',
             E'Cấu trúc phủ định HTĐ: S + does not + V + O.', 'EASY', topic_id_17),
            (65, 'REARRANGE', E'every / day / brushes / she / teeth / her', NULL, E'She brushes her teeth every day.',
             E'Cấu trúc khẳng định HTĐ (V-es) với thói quen.', 'EASY', topic_id_1),
            -- REARRANGE (MEDIUM)
            (65, 'REARRANGE', E'on / Mondays / they / play / soccer / often', NULL,
             E'They often play soccer on Mondays.', E'Trạng từ (often) + Động từ (play) + Cụm thời gian (on Mondays).',
             'MEDIUM', topic_id_12),
            (65, 'REARRANGE', E'bus / the / arrive / does / time / what / ?', NULL, E'What time does the bus arrive?',
             E'Câu hỏi Wh- với ''does'' (S: the bus).', 'MEDIUM', topic_id_14),
            (65, 'REARRANGE', E'speaks / fluently / my / sister / English', NULL, E'My sister speaks English fluently.',
             E'S + V(s) + O + Adv.', 'MEDIUM', topic_id_19),
            -- REARRANGE (HARD)
            (65, 'REARRANGE', E'earth / the / around / sun / the / moves', NULL, E'The earth moves around the sun.',
             E'Diễn tả sự thật hiển nhiên (HTĐ).', 'HARD', topic_id_11),
            (65, 'REARRANGE', E'president / the / lives / in / White / House / the', NULL,
             E'The president lives in the White House.', E'Diễn tả sự thật ở hiện tại.', 'HARD', topic_id_18),
            (65, 'REARRANGE', E'how / you / go / to / do / often / library / the / ?', NULL,
             E'How often do you go to the library?', E'Câu hỏi về tần suất (How often).', 'HARD', topic_id_6),

            -- COMPLETE_THE_SENTENCE (EASY)
            (65, 'COMPLETE_THE_SENTENCE', E'He / play / guitar / well', NULL, E'He plays the guitar well.',
             E'HTĐ ngôi 3 số ít (plays).', 'EASY', topic_id_7),
            (65, 'COMPLETE_THE_SENTENCE', E'We / go / shopping / every / weekend', NULL,
             E'We go shopping every weekend.', E'HTĐ chỉ thói quen (go).', 'EASY', topic_id_5),
            (65, 'COMPLETE_THE_SENTENCE', E'My / cat / sleep / all / day', NULL, E'My cat sleeps all day.',
             E'HTĐ ngôi 3 số ít (sleeps).', 'EASY', topic_id_17),
            -- COMPLETE_THE_SENTENCE (MEDIUM)
            (65, 'COMPLETE_THE_SENTENCE', E'This / supermarket / open / at / 9 AM', NULL,
             E'This supermarket opens at 9 AM.', E'HTĐ chỉ lịch trình (opens).', 'MEDIUM', topic_id_5),
            (65, 'COMPLETE_THE_SENTENCE', E'She / not / teach / French / she / teach / Spanish', NULL,
             E'She does not teach French; she teaches Spanish.', E'Phủ định (does not teach) và khẳng định (teaches).',
             'MEDIUM', topic_id_6),
            (65, 'COMPLETE_THE_SENTENCE', E'Vegetarians / not / eat / meat', NULL, E'Vegetarians do not eat meat.',
             E'HTĐ chỉ một sự thật chung (do not eat).', 'MEDIUM', topic_id_3),
            -- COMPLETE_THE_SENTENCE (HARD)
            (65, 'COMPLETE_THE_SENTENCE', E'The / flight / from / London / arrive / in / 10 / minutes', NULL,
             E'The flight from London arrives in 10 minutes.', E'HTĐ dùng cho lịch trình (dù nói về tương lai gần).',
             'HARD', topic_id_4),
            (65, 'COMPLETE_THE_SENTENCE', E'He / always / forget / his / keys', NULL, E'He always forgets his keys.',
             E'HTĐ với ''always'' để chỉ thói quen lặp đi lặp lại.', 'HARD', topic_id_1),
            (65, 'COMPLETE_THE_SENTENCE', E'Pollution / cause / many / health / problems', NULL,
             E'Pollution causes many health problems.', E'HTĐ chỉ một sự thật/kết quả (causes).', 'HARD', topic_id_13),

            -- REWRITE_THE_SENTENCE (EASY)
            (65, 'REWRITE_THE_SENTENCE', E'She is a teacher.', E'She _____ (work)', E'She works as a teacher.',
             E'Viết lại câu dùng động từ thường (HTĐ).', 'EASY', topic_id_9),
            (65, 'REWRITE_THE_SENTENCE', E'They like swimming. (Make it negative)', E'They _____',
             E'They do not like swimming.', E'Chuyển câu khẳng định sang phủ định (HTĐ).', 'EASY', topic_id_12),
            (65, 'REWRITE_THE_SENTENCE', E'He watches TV every night. (Make a question)', E'_____ he _____',
             E'Does he watch TV every night?', E'Chuyển câu khẳng định sang câu hỏi (HTĐ).', 'EASY', topic_id_15),
            -- REWRITE_THE_SENTENCE (MEDIUM)
            (65, 'REWRITE_THE_SENTENCE', E'My father drives to work.', E'How _____',
             E'How does your father go to work?', E'Đặt câu hỏi (How) cho phương tiện đi lại (HTĐ).', 'MEDIUM',
             topic_id_14),
            (65, 'REWRITE_THE_SENTENCE', E'She visits her parents twice a month.', E'How often _____',
             E'How often does she visit her parents?', E'Đặt câu hỏi về tần suất (How often).', 'MEDIUM', topic_id_10),
            (65, 'REWRITE_THE_SENTENCE', E'The bank closes at 5 PM.', E'What time _____',
             E'What time does the bank close?', E'Đặt câu hỏi về thời gian (What time).', 'MEDIUM', topic_id_5),
            -- REWRITE_THE_SENTENCE (HARD)
            (65, 'REWRITE_THE_SENTENCE', E'It''s his habit to read news in the morning.', E'He _____',
             E'He reads news in the morning.', E'Dùng HTĐ để diễn tả thói quen.', 'HARD', topic_id_18),
            (65, 'REWRITE_THE_SENTENCE', E'The meeting starts at 10 AM.', E'The meeting _____ (use "take place")',
             E'The meeting takes place at 10 AM.', E'Sử dụng động từ đồng nghĩa (HTĐ).', 'HARD', topic_id_9),
            (65, 'REWRITE_THE_SENTENCE', E'He rarely stays up late.', E'He _____ (seldom)', E'He seldom stays up late.',
             E'Sử dụng trạng từ tần suất đồng nghĩa (rarely = seldom).', 'HARD', topic_id_1),

            -- ========== Grammar ID: 66 (Thì Hiện Tại Tiếp Diễn) [36 câu] ==========

            -- FILL_IN_THE_BLANK (EASY)
            (66, 'FILL_IN_THE_BLANK', E'Look! The cat _____ (climb) the tree.', E'climb',
             E'Look! The cat is climbing the tree.', E'Dùng HTTD (is climbing) sau mệnh lệnh ''Look!''.', 'EASY',
             topic_id_17),
            (66, 'FILL_IN_THE_BLANK', E'I _____ (read) a book right now.', E'read', E'I am reading a book right now.',
             E'Dùng HTTD (am reading) với ''right now''.', 'EASY', topic_id_7),
            (66, 'FILL_IN_THE_BLANK', E'They _____ (play) soccer at the moment.', E'play',
             E'They are playing soccer at the moment.', E'Dùng HTTD (are playing) với ''at the moment''.', 'EASY',
             topic_id_12),
            -- FILL_IN_THE_BLANK (MEDIUM)
            (66, 'FILL_IN_THE_BLANK', E'What _____ you _____ (do) now?', E'do', E'What are you doing now?',
             E'Câu hỏi Wh- ở thì HTTD (are you doing).', 'MEDIUM', topic_id_1),
            (66, 'FILL_IN_THE_BLANK', E'She _____ (not cook) dinner; she _____ (watch) TV.', E'not cook/watch',
             E'She is not cooking dinner; she is watching TV.',
             E'Thể phủ định (is not cooking) và khẳng định (is watching) của HTTD.', 'MEDIUM', topic_id_3),
            (66, 'FILL_IN_THE_BLANK', E'Be quiet! The baby _____ (sleep).', E'sleep',
             E'Be quiet! The baby is sleeping.', E'Dùng HTTD (is sleeping) sau mệnh lệnh ''Be quiet!''.', 'MEDIUM',
             topic_id_10),
            -- FILL_IN_THE_BLANK (HARD)
            (66, 'FILL_IN_THE_BLANK', E'He _____ (always lose) his keys!', E'always lose',
             E'He is always losing his keys!', E'Dùng HTTD với ''always'' để phàn nàn.', 'HARD', topic_id_1),
            (66, 'FILL_IN_THE_BLANK', E'The company _____ (build) a new office these days.', E'build',
             E'The company is building a new office these days.',
             E'Dùng HTTD cho hành động tạm thời, diễn ra xung quanh thời điểm nói (these days).', 'HARD', topic_id_9),
            (66, 'FILL_IN_THE_BLANK', E'Why _____ they _____ (laugh)?', E'laugh', E'Why are they laughing?',
             E'Câu hỏi Wh- (Why) ở thì HTTD.', 'HARD', topic_id_15),

            -- REARRANGE (EASY)
            (66, 'REARRANGE', E'it / raining / is / now', NULL, E'It is raining now.', E'S + is + V-ing + Adv (now).',
             'EASY', topic_id_2),
            (66, 'REARRANGE', E'I / am / homework / my / doing', NULL, E'I am doing my homework.',
             E'S + am + V-ing + O.', 'EASY', topic_id_6),
            (66, 'REARRANGE', E'are / they / TV / watching', NULL, E'They are watching TV.', E'S + are + V-ing + O.',
             'EASY', topic_id_15),
            -- REARRANGE (MEDIUM)
            (66, 'REARRANGE', E'is / not / he / listening / to / music', NULL, E'He is not listening to music.',
             E'Thể phủ định HTTD: S + is not + V-ing.', 'MEDIUM', topic_id_7),
            (66, 'REARRANGE', E'the / moment / are / what / they / at / discussing', NULL,
             E'What are they discussing at the moment?', E'Câu hỏi Wh- (What) ở thì HTTD.', 'MEDIUM', topic_id_18),
            (66, 'REARRANGE', E'she / a / is / new / learning / language / this / semester', NULL,
             E'She is learning a new language this semester.', E'HTTD cho hành động tạm thời (this semester).',
             'MEDIUM', topic_id_6),
            -- REARRANGE (HARD)
            (66, 'REARRANGE', E'the / is / population / world''s / increasing / fast', NULL,
             E'The world''s population is increasing fast.', E'HTTD dùng để mô tả sự thay đổi, xu hướng.', 'HARD',
             topic_id_13),
            (66, 'REARRANGE', E'he / for / is / a / looking / new / job / at / present', NULL,
             E'He is looking for a new job at present.', E'HTTD cho hành động xung quanh thời điểm nói (at present).',
             'HARD', topic_id_9),
            (66, 'REARRANGE', E'they / meeting / are / next / Tuesday / at / 10 AM', NULL,
             E'They are meeting at 10 AM next Tuesday.', E'HTTD dùng để diễn tả kế hoạch tương lai (chắc chắn).',
             'HARD', topic_id_20),

            -- COMPLETE_THE_SENTENCE (EASY)
            (66, 'COMPLETE_THE_SENTENCE', E'Listen! / Someone / sing', NULL, E'Listen! Someone is singing.',
             E'Dùng HTTD (is singing) sau ''Listen!''.', 'EASY', topic_id_15),
            (66, 'COMPLETE_THE_SENTENCE', E'I / wait / for / bus', NULL, E'I am waiting for the bus.',
             E'HTTD (am waiting) diễn tả hành động đang xảy ra.', 'EASY', topic_id_14),
            (66, 'COMPLETE_THE_SENTENCE', E'You / eat / my / chocolate', NULL, E'You are eating my chocolate!',
             E'HTTD (are eating) diễn tả hành động đang xảy ra.', 'EASY', topic_id_3),
            -- COMPLETE_THE_SENTENCE (MEDIUM)
            (66, 'COMPLETE_THE_SENTENCE', E'Why / you / wear / coat / ? / It / not / cold', NULL,
             E'Why are you wearing a coat? It is not cold.',
             E'Câu hỏi (are you wearing) và phủ định (is not cold) ở HTTD.', 'MEDIUM', topic_id_2),
            (66, 'COMPLETE_THE_SENTENCE', E'Hurry / up! / Everyone / wait / for / you', NULL,
             E'Hurry up! Everyone is waiting for you.', E'HTTD (is waiting) diễn tả hành động đang xảy ra.', 'MEDIUM',
             topic_id_4),
            (66, 'COMPLETE_THE_SENTENCE', E'I / read / interesting / book / these / days', NULL,
             E'I am reading an interesting book these days.', E'HTTD (am reading) cho hành động tạm thời (these days).',
             'MEDIUM', topic_id_7),
            -- COMPLETE_THE_SENTENCE (HARD)
            (66, 'COMPLETE_THE_SENTENCE', E'The / climate / get / warmer', NULL, E'The climate is getting warmer.',
             E'HTTD (is getting) mô tả sự thay đổi, xu hướng.', 'HARD', topic_id_13),
            (66, 'COMPLETE_THE_SENTENCE', E'She / study / university / in / Paris / this / year', NULL,
             E'She is studying at a university in Paris this year.',
             E'HTTD (is studying) cho tình huống tạm thời (this year).', 'HARD', topic_id_6),
            (66, 'COMPLETE_THE_SENTENCE', E'We / fly / to / Rome / next / Friday', NULL,
             E'We are flying to Rome next Friday.', E'HTTD (are flying) diễn tả kế hoạch tương lai đã định sẵn.',
             'HARD', topic_id_20),

            -- REWRITE_THE_SENTENCE (EASY)
            (66, 'REWRITE_THE_SENTENCE', E'She watches TV now.', E'(Correct the verb)', E'She is watching TV now.',
             E'Phải dùng HTTD (is watching) với ''now''.', 'EASY', topic_id_15),
            (66, 'REWRITE_THE_SENTENCE', E'He is working. (Make a question)', E'_____ he _____', E'Is he working?',
             E'Chuyển câu khẳng định HTTD sang câu hỏi.', 'EASY', topic_id_9),
            (66, 'REWRITE_THE_SENTENCE', E'They are playing. (Make it negative)', E'They _____',
             E'They are not playing.', E'Chuyển câu khẳng định HTTD sang phủ định.', 'EASY', topic_id_12),
            -- REWRITE_THE_SENTENCE (MEDIUM)
            (66, 'REWRITE_THE_SENTENCE', E'What do you do? (at this moment)', E'What _____',
             E'What are you doing (at this moment)?', E'Chuyển câu hỏi HTĐ sang HTTD (at this moment).', 'MEDIUM',
             topic_id_1),
            (66, 'REWRITE_THE_SENTENCE', E'She plans to visit her aunt this weekend.', E'(Use Present Continuous)',
             E'She is visiting her aunt this weekend.', E'Dùng HTTD (is visiting) diễn tả kế hoạch tương lai.',
             'MEDIUM', topic_id_10),
            (66, 'REWRITE_THE_SENTENCE', E'He never tidies his room. (Complain)', E'He is _____',
             E'He is always tidying his room late. (hoặc He is always forgetting to tidy his room)',
             E'Dùng HTTD với ''always'' (is always ...ing) để phàn nàn.', 'MEDIUM', topic_id_1),
            -- REWRITE_THE_SENTENCE (HARD)
            (66, 'REWRITE_THE_SENTENCE', E'The number of tourists is going up.', E'(Use "increase")',
             E'The number of tourists is increasing.', E'Dùng HTTD (is increasing) để mô tả xu hướng.', 'HARD',
             topic_id_4),
            (66, 'REWRITE_THE_SENTENCE', E'I don''t believe you.', E'(Use "believe" - Stative verb)',
             E'I do not believe you. (NOT: I am not believing)', E'Động từ tri giác (believe) không chia ở HTTD.',
             'HARD', topic_id_18),
            (66, 'REWRITE_THE_SENTENCE', E'He thinks about his holiday. (at this moment)', E'He _____',
             E'He is thinking about his holiday.',
             E'''Think'' (xem xét) có thể chia ở HTTD, khác với ''think'' (tin rằng).', 'HARD', topic_id_16),

            -- ========== Grammar ID: 67 (Thì Quá Khứ Đơn) [36 câu] ==========

            -- FILL_IN_THE_BLANK (EASY)
            (67, 'FILL_IN_THE_BLANK', E'I _____ (watch) TV yesterday.', E'watch', E'I watched TV yesterday.',
             E'QKĐ (V-ed) với ''yesterday''.', 'EASY', topic_id_15),
            (67, 'FILL_IN_THE_BLANK', E'She _____ (go) to the zoo last week.', E'go', E'She went to the zoo last week.',
             E'QKĐ (V2 - went) với ''last week''.', 'EASY', topic_id_17),
            (67, 'FILL_IN_THE_BLANK', E'They _____ (not play) games last night.', E'not play',
             E'They did not play games last night.', E'Phủ định QKĐ (did not + V).', 'EASY', topic_id_12),
            -- FILL_IN_THE_BLANK (MEDIUM)
            (67, 'FILL_IN_THE_BLANK', E'_____ you _____ (finish) your homework?', E'finish',
             E'Did you finish your homework?', E'Câu hỏi Yes/No ở QKĐ (Did + S + V?).', 'MEDIUM', topic_id_6),
            (67, 'FILL_IN_THE_BLANK', E'He _____ (be) sick yesterday.', E'be', E'He was sick yesterday.',
             E'Động từ ''be'' ở QKĐ (was).', 'MEDIUM', topic_id_8),
            (67, 'FILL_IN_THE_BLANK', E'We _____ (buy) this car two years ago.', E'buy',
             E'We bought this car two years ago.', E'QKĐ (V2 - bought) với ''ago''.', 'MEDIUM', topic_id_14),
            -- FILL_IN_THE_BLANK (HARD)
            (67, 'FILL_IN_THE_BLANK', E'What time _____ they _____ (arrive) at the party?', E'arrive',
             E'What time did they arrive at the party?', E'Câu hỏi Wh- (What time) ở QKĐ.', 'HARD', topic_id_16),
            (67, 'FILL_IN_THE_BLANK', E'The company _____ (build) this bridge in 1995.', E'build',
             E'The company built this bridge in 1995.', E'QKĐ (V2 - built) với ''in + (năm QK)''.', 'HARD',
             topic_id_14),
            (67, 'FILL_IN_THE_BLANK', E'She _____ (not hear) the phone because she _____ (be) outside.', E'not hear/be',
             E'She did not hear the phone because she was outside.',
             E'Phủ định QKĐ (did not hear) và ''be'' QKĐ (was).', 'HARD', topic_id_11),

            -- REARRANGE (EASY)
            (67, 'REARRANGE', E'we / football / played / yesterday', NULL, E'We played football yesterday.',
             E'S + V(ed) + O + Adv (yesterday).', 'EASY', topic_id_12),
            (67, 'REARRANGE', E'he / not / go / did / to / school', NULL, E'He did not go to school.',
             E'Phủ định QKĐ: S + did not + V + O.', 'EASY', topic_id_6),
            (67, 'REARRANGE', E'she / a / cake / made / yesterday', NULL, E'She made a cake yesterday.',
             E'S + V2 (made) + O + Adv.', 'EASY', topic_id_3),
            -- REARRANGE (MEDIUM)
            (67, 'REARRANGE', E'last / night / movie / did / you / watch / the / ?', NULL,
             E'Did you watch the movie last night?', E'Câu hỏi Yes/No QKĐ: Did + S + V + O + Adv?', 'MEDIUM',
             topic_id_15),
            (67, 'REARRANGE', E'I / met / him / ago / three / days', NULL, E'I met him three days ago.',
             E'S + V2 (met) + O + Adv (ago).', 'MEDIUM', topic_id_10),
            (67, 'REARRANGE', E'they / happy / were / not / with / results / the', NULL,
             E'They were not happy with the results.', E'Động từ ''be'' (were) ở QKĐ, thể phủ định.', 'MEDIUM',
             topic_id_18),
            -- REARRANGE (HARD)
            (67, 'REARRANGE', E'when / child / a / I / was / I / live / in / London / used / to', NULL,
             E'When I was a child, I used to live in London.', E'QKĐ (was) và cấu trúc (used to + V) chỉ thói quen QK.',
             'HARD', topic_id_19),
            (67, 'REARRANGE', E'he / why / yesterday / meeting / did / the / miss / ?', NULL,
             E'Why did he miss the meeting yesterday?', E'Câu hỏi Wh- (Why) ở QKĐ.', 'HARD', topic_id_9),
            (67, 'REARRANGE', E'the / founded / university / was / in / 1900', NULL,
             E'The university was founded in 1900.', E'Câu bị động (was founded) ở thì QKĐ.', 'HARD', topic_id_6),

            -- COMPLETE_THE_SENTENCE (EASY)
            (67, 'COMPLETE_THE_SENTENCE', E'She / visit / her / grandma / last / Sunday', NULL,
             E'She visited her grandma last Sunday.', E'QKĐ (visited) với ''last Sunday''.', 'EASY', topic_id_10),
            (67, 'COMPLETE_THE_SENTENCE', E'I / eat / breakfast / this / morning', NULL,
             E'I ate breakfast this morning.', E'QKĐ (ate) (this morning đã qua).', 'EASY', topic_id_1),
            (67, 'COMPLETE_THE_SENTENCE', E'They / travel / to / Spain / last / year', NULL,
             E'They traveled to Spain last year.', E'QKĐ (traveled) với ''last year''.', 'EASY', topic_id_4),
            -- COMPLETE_THE_SENTENCE (MEDIUM)
            (67, 'COMPLETE_THE_SENTENCE', E'He / not / buy / the / ticket / yesterday', NULL,
             E'He did not buy the ticket yesterday.', E'Phủ định QKĐ (did not buy).', 'MEDIUM', topic_id_5),
            (67, 'COMPLETE_THE_SENTENCE', E'What / you / do / last / weekend / ?', NULL,
             E'What did you do last weekend?', E'Câu hỏi Wh- (What) ở QKĐ.', 'MEDIUM', topic_id_7),
            (67, 'COMPLETE_THE_SENTENCE', E'My / family / move / to / this / city / in / 2010', NULL,
             E'My family moved to this city in 2010.', E'QKĐ (moved) với ''in + (năm QK)''.', 'MEDIUM', topic_id_10),
            -- COMPLETE_THE_SENTENCE (HARD)
            (67, 'COMPLETE_THE_SENTENCE', E'The / storm / destroy / many / houses / last / night', NULL,
             E'The storm destroyed many houses last night.', E'QKĐ (destroyed) với ''last night''.', 'HARD',
             topic_id_2),
            (67, 'COMPLETE_THE_SENTENCE', E'He / stop / smoking / 5 / years / ago', NULL,
             E'He stopped smoking 5 years ago.', E'QKĐ (stopped) với ''ago''.', 'HARD', topic_id_8),
            (67, 'COMPLETE_THE_SENTENCE', E'Alexander Graham Bell / invent / telephone', NULL,
             E'Alexander Graham Bell invented the telephone.', E'QKĐ (invented) cho sự kiện lịch sử đã chấm dứt.',
             'HARD', topic_id_11),

            -- REWRITE_THE_SENTENCE (EASY)
            (67, 'REWRITE_THE_SENTENCE', E'I am at home.', E'(Use "yesterday")', E'I was at home yesterday.',
             E'Chuyển ''am'' (HTĐ) sang ''was'' (QKĐ).', 'EASY', topic_id_1),
            (67, 'REWRITE_THE_SENTENCE', E'She goes shopping. (Use "last week")', E'She _____',
             E'She went shopping last week.', E'Chuyển ''goes'' (HTĐ) sang ''went'' (QKĐ).', 'EASY', topic_id_5),
            (67, 'REWRITE_THE_SENTENCE', E'He studied hard. (Make it negative)', E'He _____', E'He did not study hard.',
             E'Chuyển khẳng định QKĐ sang phủ định.', 'EASY', topic_id_6),
            -- REWRITE_THE_SENTENCE (MEDIUM)
            (67, 'REWRITE_THE_SENTENCE', E'They bought a new house. (Make a question)', E'_____ they _____',
             E'Did they buy a new house?', E'Chuyển khẳng định QKĐ sang câu hỏi.', 'MEDIUM', topic_id_10),
            (67, 'REWRITE_THE_SENTENCE', E'She was busy, so she didn''t come.',
             E'Because she _____', E'Because she was busy, she did not come.',
             E'Viết lại câu dùng ''Because'' (thì QKĐ).', 'MEDIUM', topic_id_16),
            (67, 'REWRITE_THE_SENTENCE', E'I finished the report in two hours.', E'How long _____',
             E'How long did it take you to finish the report?', E'Đặt câu hỏi (How long) cho QKĐ.', 'MEDIUM',
             topic_id_9),
            -- REWRITE_THE_SENTENCE (HARD)
            (67, 'REWRITE_THE_SENTENCE', E'He started working here 10 years ago.', E'(Use "began")',
             E'He began working here 10 years ago.', E'Dùng V2 đồng nghĩa (began).', 'HARD', topic_id_9),
            (67, 'REWRITE_THE_SENTENCE', E'I haven''t seen him for a long time.', E'The last time _____',
             E'The last time I saw him was a long time ago.', E'Chuyển HTHT sang QKĐ (The last time...).', 'HARD',
             topic_id_10),
            (67, 'REWRITE_THE_SENTENCE', E'She used to play piano when she was young.', E'(Use "played")',
             E'She played the piano when she was young.',
             E'''Used to V'' và V-ed (QKĐ) đều có thể diễn tả hành động trong QK.', 'HARD', topic_id_7),

            -- ========== Grammar ID: 68 (Thì Quá Khứ Tiếp Diễn) [36 câu] ==========

            -- FILL_IN_THE_BLANK (EASY)
            (68, 'FILL_IN_THE_BLANK', E'I _____ (read) at 9 PM last night.', E'read',
             E'I was reading at 9 PM last night.',
             E'QKTD (was reading) diễn tả hành động đang xảy ra tại 1 thời điểm QK.', 'EASY', topic_id_7),
            (68, 'FILL_IN_THE_BLANK', E'They _____ (play) chess when I came.', E'play',
             E'They were playing chess when I came.',
             E'QKTD (were playing) diễn tả hành động đang xảy ra (QKĐ xen vào: came).', 'EASY', topic_id_7),
            (68, 'FILL_IN_THE_BLANK', E'It _____ (rain) this morning.', E'rain', E'It was raining this morning.',
             E'QKTD (was raining) mô tả bối cảnh (sáng nay trời đang mưa).', 'EASY', topic_id_2),
            -- FILL_IN_THE_BLANK (MEDIUM)
            (68, 'FILL_IN_THE_BLANK', E'What _____ you _____ (do) at this time yesterday?', E'do',
             E'What were you doing at this time yesterday?', E'Câu hỏi Wh- (What) ở QKTD.', 'MEDIUM', topic_id_1),
            (68, 'FILL_IN_THE_BLANK', E'While I _____ (drive), I saw an accident.', E'drive',
             E'While I was driving, I saw an accident.', E'QKTD (was driving) và QKĐ (saw) với ''while''.', 'MEDIUM',
             topic_id_14),
            (68, 'FILL_IN_THE_BLANK', E'He _____ (not sleep) when I called him.', E'not sleep',
             E'He was not sleeping when I called him.', E'Phủ định QKTD (was not sleeping).', 'MEDIUM', topic_id_10),
            -- FILL_IN_THE_BLANK (HARD)
            (68, 'FILL_IN_THE_BLANK', E'At midnight, we _____ (still drive) home.', E'still drive',
             E'At midnight, we were still driving home.',
             E'QKTD (were still driving) nhấn mạnh hành động đang diễn ra tại mốc QK (At midnight).', 'HARD',
             topic_id_4),
            (68, 'FILL_IN_THE_BLANK', E'The sun _____ (shine) and the birds _____ (sing).', E'shine/sing',
             E'The sun was shining and the birds were singing.',
             E'QKTD (was shining / were singing) mô tả bối cảnh, không khí.', 'HARD', topic_id_2),
            (68, 'FILL_IN_THE_BLANK', E'_____ they _____ (wait) for you all morning?', E'wait',
             E'Were they waiting for you all morning?', E'Câu hỏi Yes/No (Were they waiting) ở QKTD.', 'HARD',
             topic_id_1),

            -- REARRANGE (EASY)
            (68, 'REARRANGE', E'he / was / sleeping / at / 10 PM', NULL, E'He was sleeping at 10 PM.',
             E'S + was + V-ing + Adv (at 10 PM).', 'EASY', topic_id_1),
            (68, 'REARRANGE', E'I / came / she / was / when / cooking', NULL, E'She was cooking when I came.',
             E'QKTD (was cooking) + when + QKĐ (came).', 'EASY', topic_id_3),
            (68, 'REARRANGE', E'were / watching / TV / they / ?', NULL, E'Were they watching TV?',
             E'Câu hỏi Yes/No: Were + S + V-ing + O?', 'EASY', topic_id_15),
            -- REARRANGE (MEDIUM)
            (68, 'REARRANGE', E'while / was / he / studying / rang / phone / the', NULL,
             E'While he was studying, the phone rang.', E'While + QKTD (was studying), QKĐ (rang).', 'MEDIUM',
             topic_id_6),
            (68, 'REARRANGE', E'it / not / was / raining / when / left / we', NULL, E'It was not raining when we left.',
             E'Phủ định QKTD (was not raining) + when + QKĐ (left).', 'MEDIUM', topic_id_2),
            (68, 'REARRANGE', E'what / yesterday / 8 PM / at / doing / you / were / ?', NULL,
             E'What were you doing at 8 PM yesterday?', E'Câu hỏi Wh- (What) ở QKTD.', 'MEDIUM', topic_id_1),
            -- REARRANGE (HARD)
            (68, 'REARRANGE', E'they / were / about / arguing / money / listening / when / I / was', NULL,
             E'When I was listening, they were arguing about money.',
             E'QKTD (was listening) và QKTD (were arguing) xảy ra song song.', 'HARD', topic_id_18),
            (68, 'REARRANGE', E'the / was / having / dinner / while / family / storm / started / the', NULL,
             E'The family was having dinner when the storm started.',
             E'QKTD (was having) bị xen vào bởi QKĐ (started).', 'HARD', topic_id_10),
            (68, 'REARRANGE', E'he / wearing / a / jacket / was / why / ?', NULL, E'Why was he wearing a jacket?',
             E'Câu hỏi Wh- (Why) ở QKTD.', 'HARD', topic_id_5),

            -- COMPLETE_THE_SENTENCE (EASY)
            (68, 'COMPLETE_THE_SENTENCE', E'I / study / when / she / call', NULL, E'I was studying when she called.',
             E'QKTD (was studying) + when + QKĐ (called).', 'EASY', topic_id_6),
            (68, 'COMPLETE_THE_SENTENCE', E'They / eat / dinner / at / 7 PM / last / night', NULL,
             E'They were eating dinner at 7 PM last night.', E'QKTD (were eating) tại 1 thời điểm QK.', 'EASY',
             topic_id_3),
            (68, 'COMPLETE_THE_SENTENCE', E'He / fall / asleep / while / he / watch / TV', NULL,
             E'He fell asleep while he was watching TV.', E'QKĐ (fell) + while + QKTD (was watching).', 'EASY',
             topic_id_15),
            -- COMPLETE_THE_SENTENCE (MEDIUM)
            (68, 'COMPLETE_THE_SENTENCE', E'We / walk / in / park / when / it / begin / to / rain', NULL,
             E'We were walking in the park when it began to rain.', E'QKTD (were walking) bị xen vào bởi QKĐ (began).',
             'MEDIUM', topic_id_7),
            (68, 'COMPLETE_THE_SENTENCE', E'She / talk / on / phone / while / her / mother / cook', NULL,
             E'She was talking on the phone while her mother was cooking.',
             E'Hai hành động QKTD (was talking, was cooking) xảy ra song song.', 'MEDIUM', topic_id_10),
            (68, 'COMPLETE_THE_SENTENCE', E'The / children / not / do / homework / at / 8 PM', NULL,
             E'The children were not doing their homework at 8 PM.',
             E'Phủ định QKTD (were not doing) tại 1 thời điểm QK.', 'MEDIUM', topic_id_6),
            -- COMPLETE_THE_SENTENCE (HARD)
            (68, 'COMPLETE_THE_SENTENCE', E'This / time / last / year / I / travel / in / Japan', NULL,
             E'This time last year, I was traveling in Japan.',
             E'QKTD (was traveling) tại 1 mốc QK (This time last year).', 'HARD', topic_id_4),
            (68, 'COMPLETE_THE_SENTENCE', E'The / company / lose / money / when / he / become / CEO', NULL,
             E'The company was losing money when he became CEO.', E'QKTD (was losing) là bối cảnh cho QKĐ (became).',
             'HARD', topic_id_9),
            (68, 'COMPLETE_THE_SENTENCE', E'You / listen / to / me / when / I / talk / to / you / ?', NULL,
             E'Were you listening to me when I was talking to you?',
             E'Câu hỏi Yes/No (Were you listening) và QKTD (was talking) song song.', 'HARD', topic_id_18),

            -- REWRITE_THE_SENTENCE (EASY)
            (68, 'REWRITE_THE_SENTENCE', E'I slept at 11 PM.', E'(Use "was ...ing")', E'I was sleeping at 11 PM.',
             E'Dùng QKTD để nhấn mạnh hành động đang diễn ra tại 1 thời điểm.', 'EASY', topic_id_1),
            (68, 'REWRITE_THE_SENTENCE', E'He read a book. The phone rang.', E'(Use "when")',
             E'He was reading a book when the phone rang.', E'Kết hợp câu dùng QKTD và QKĐ.', 'EASY', topic_id_7),
            (68, 'REWRITE_THE_SENTENCE', E'She cooked. I arrived.', E'(Use "while")',
             E'She was cooking while I was arriving. (Or: While she was cooking, I arrived.)',
             E'Kết hợp câu dùng QKTD (was cooking) và QKĐ (arrived).', 'EASY', topic_id_3),
            -- REWRITE_THE_SENTENCE (MEDIUM)
            (68, 'REWRITE_THE_SENTENCE', E'What did you do at 10 PM yesterday?', E'(Use "were ...ing")',
             E'What were you doing at 10 PM yesterday?', E'Chuyển câu hỏi QKĐ sang QKTD.', 'MEDIUM', topic_id_1),
            (68, 'REWRITE_THE_SENTENCE', E'During my lunch, I heard the news.', E'(Use "While I ...")',
             E'While I was having lunch, I heard the news.', E'Viết lại câu dùng ''While'' + QKTD.', 'MEDIUM',
             topic_id_18),
            (68, 'REWRITE_THE_SENTENCE', E'He started driving at 8 AM. He is still driving.',
             E'(At 9 AM yesterday ...)', E'At 9 AM yesterday, he was driving.',
             E'Dùng QKTD để mô tả hành động đang diễn ra tại 1 mốc QK.', 'MEDIUM', topic_id_14),
            -- REWRITE_THE_SENTENCE (HARD)
            (68, 'REWRITE_THE_SENTENCE', E'I was in the middle of writing my report.', E'(Use "was ...ing")',
             E'I was writing my report.', E'Viết lại (in the middle of) bằng QKTD (was writing).', 'HARD', topic_id_9),
            (68, 'REWRITE_THE_SENTENCE', E'He met his wife during his trip to Vietnam.', E'(Use "While he ...")',
             E'He met his wife while he was traveling in Vietnam.', E'Viết lại câu dùng ''While'' + QKTD.', 'HARD',
             topic_id_4),
            (68, 'REWRITE_THE_SENTENCE', E'They argued all evening.', E'(Use "were ...ing")',
             E'They were arguing all evening.', E'Dùng QKTD (were arguing) để nhấn mạnh sự kéo dài của hành động.',
             'HARD', topic_id_10),

            -- ========== Grammar ID: 69 (Thì Hiện Tại Hoàn Thành) [36 câu] ==========

            -- FILL_IN_THE_BLANK (EASY)
            (69, 'FILL_IN_THE_BLANK', E'I _____ (live) here for 5 years.', E'live', E'I have lived here for 5 years.',
             E'HTHT (have lived) + ''for'' (khoảng thời gian).', 'EASY', topic_id_10),
            (69, 'FILL_IN_THE_BLANK', E'She _____ (just finish) her homework.', E'just finish',
             E'She has just finished her homework.', E'HTHT (has finished) + ''just'' (vừa mới).', 'EASY', topic_id_6),
            (69, 'FILL_IN_THE_BLANK', E'They _____ (not eat) breakfast yet.', E'not eat',
             E'They have not eaten breakfast yet.', E'HTHT phủ định (have not eaten) + ''yet''.', 'EASY', topic_id_3),
            -- FILL_IN_THE_BLANK (MEDIUM)
            (69, 'FILL_IN_THE_BLANK', E'_____ you ever _____ (be) to Japan?', E'be', E'Have you ever been to Japan?',
             E'HTHT (Have you been) + ''ever'' (trải nghiệm).', 'MEDIUM', topic_id_4),
            (69, 'FILL_IN_THE_BLANK', E'He _____ (work) for this company since 2010.', E'work',
             E'He has worked for this company since 2010.', E'HTHT (has worked) + ''since'' (mốc thời gian).', 'MEDIUM',
             topic_id_9),
            (69, 'FILL_IN_THE_BLANK', E'We _____ (already see) this movie.', E'already see',
             E'We have already seen this movie.', E'HTHT (have seen) + ''already'' (rồi).', 'MEDIUM', topic_id_15),
            -- FILL_IN_THE_BLANK (HARD)
            (69, 'FILL_IN_THE_BLANK', E'This is the first time I _____ (eat) sushi.', E'eat',
             E'This is the first time I have eaten sushi.', E'HTHT (have eaten) dùng sau (This is the first time).',
             'HARD', topic_id_3),
            (69, 'FILL_IN_THE_BLANK', E'How long _____ she _____ (know) him?', E'know', E'How long has she known him?',
             E'Câu hỏi HTHT (How long) + (have/has + S + V3).', 'HARD', topic_id_10),
            (69, 'FILL_IN_THE_BLANK', E'I _____ (not see) him for ages.', E'not see', E'I have not seen him for ages.',
             E'HTHT phủ định (have not seen) + ''for'' (khoảng thời gian).', 'HARD', topic_id_1),

            -- REARRANGE (EASY)
            (69, 'REARRANGE', E'I / have / finished / my / work', NULL, E'I have finished my work.',
             E'S + have + V3 + O.', 'EASY', topic_id_9),
            (69, 'REARRANGE', E'she / has / never / tried / Thai / food', NULL, E'She has never tried Thai food.',
             E'HTHT (has tried) + ''never'' (trải nghiệm).', 'EASY', topic_id_3),
            (69, 'REARRANGE', E'they / yet / arrived / have / not', NULL, E'They have not arrived yet.',
             E'HTHT phủ định (have not arrived) + ''yet''.', 'EASY', topic_id_14),
            -- REARRANGE (MEDIUM)
            (69, 'REARRANGE', E'have / you / ever / seen / ghost / a / ?', NULL, E'Have you ever seen a ghost?',
             E'Câu hỏi HTHT (Have... seen) + ''ever''.', 'MEDIUM', topic_id_15),
            (69, 'REARRANGE', E'he / has / lived / here / since / 2015', NULL, E'He has lived here since 2015.',
             E'HTHT (has lived) + ''since''.', 'MEDIUM', topic_id_10),
            (69, 'REARRANGE', E'we / known / have / each / other / for / years / 10', NULL,
             E'We have known each other for 10 years.', E'HTHT (have known) + ''for''.', 'MEDIUM', topic_id_10),
            -- REARRANGE (HARD)
            (69, 'REARRANGE', E'this / most / is / book / I / boring / have / read / the / ever', NULL,
             E'This is the most boring book I have ever read.',
             E'HTHT (have ever read) dùng với So sánh nhất (the most boring).', 'HARD', topic_id_7),
            (69, 'REARRANGE', E'how / long / been / learning / have / English / you / ?', NULL,
             E'How long have you been learning English?', E'Thì HTHT Tiếp diễn (have been learning) hỏi về (How long).',
             'HARD', topic_id_6),
            (69, 'REARRANGE', E'the / has / just / government / new / law / a / announced', NULL,
             E'The government has just announced a new law.', E'HTHT (has announced) + ''just'' (kết quả ở hiện tại).',
             'HARD', topic_id_18),

            -- COMPLETE_THE_SENTENCE (EASY)
            (69, 'COMPLETE_THE_SENTENCE', E'He / just / go / out', NULL, E'He has just gone out.',
             E'HTHT (has gone) + ''just''.', 'EASY', topic_id_1),
            (69, 'COMPLETE_THE_SENTENCE', E'I / not / finish / my / lunch / yet', NULL,
             E'I have not finished my lunch yet.', E'HTHT phủ định (have not finished) + ''yet''.', 'EASY', topic_id_3),
            (69, 'COMPLETE_THE_SENTENCE', E'We / buy / new / car / recently', NULL,
             E'We have bought a new car recently.', E'HTHT (have bought) + ''recently''.', 'EASY', topic_id_14),
            -- COMPLETE_THE_SENTENCE (MEDIUM)
            (69, 'COMPLETE_THE_SENTENCE', E'I / know / her / since / we / be / children', NULL,
             E'I have known her since we were children.', E'HTHT (have known) + since + Mệnh đề QKĐ (were).', 'MEDIUM',
             topic_id_10),
            (69, 'COMPLETE_THE_SENTENCE', E'She / never / be / to / an / opera', NULL,
             E'She has never been to an opera.', E'HTHT (has been) + ''never'' (trải nghiệm).', 'MEDIUM', topic_id_15),
            (69, 'COMPLETE_THE_SENTENCE', E'My / health / improve / a lot / since / I / start / exercise', NULL,
             E'My health has improved a lot since I started exercising.',
             E'HTHT (has improved) + since + QKĐ (started).', 'MEDIUM', topic_id_8),
            -- COMPLETE_THE_SENTENCE (HARD)
            (69, 'COMPLETE_THE_SENTENCE', E'This / be / second / time / he / lose / his / job', NULL,
             E'This is the second time he has lost his job.', E'HTHT (has lost) dùng sau (This is the second time).',
             'HARD', topic_id_9),
            (69, 'COMPLETE_THE_SENTENCE', E'Technology / change / our / lives / completely', NULL,
             E'Technology has changed our lives completely.',
             E'HTHT (has changed) chỉ hành động QK có kết quả hiện tại.', 'HARD', topic_id_11),
            (69, 'COMPLETE_THE_SENTENCE', E'They / not / decide / on / holiday / destination / yet', NULL,
             E'They have not decided on a holiday destination yet.', E'HTHT phủ định (have not decided) + ''yet''.',
             'HARD', topic_id_20),

            -- REWRITE_THE_SENTENCE (EASY)
            (69, 'REWRITE_THE_SENTENCE', E'I am not hungry. I ate already.', E'(Use "have ...")',
             E'I am not hungry. I have already eaten.',
             E'Dùng HTHT (have eaten) + ''already'' để nhấn mạnh kết quả hiện tại.', 'EASY', topic_id_3),
            (69, 'REWRITE_THE_SENTENCE', E'She is in London. (She went 3 days ago)', E'She _____',
             E'She has been in London for 3 days.', E'Dùng HTHT (has been) + ''for''.', 'EASY', topic_id_4),
            (69, 'REWRITE_THE_SENTENCE', E'He started his job. (He just started)', E'He _____',
             E'He has just started his job.', E'Dùng HTHT (has started) + ''just''.', 'EASY', topic_id_9),
            -- REWRITE_THE_SENTENCE (MEDIUM)
            (69, 'REWRITE_THE_SENTENCE', E'I started working here in 2015.', E'(Use "have ... since")',
             E'I have worked here since 2015.', E'Chuyển QKĐ sang HTHT + ''since''.', 'MEDIUM', topic_id_9),
            (69, 'REWRITE_THE_SENTENCE', E'I started working here 10 years ago.', E'(Use "have ... for")',
             E'I have worked here for 10 years.', E'Chuyển QKĐ sang HTHT + ''for''.', 'MEDIUM', topic_id_9),
            (69, 'REWRITE_THE_SENTENCE', E'It''s my first time visiting London.', E'(Use "have never ...")',
             E'I have never visited London before.', E'Viết lại (first time) dùng (have never ... before).', 'MEDIUM',
             topic_id_4),
            -- REWRITE_THE_SENTENCE (HARD)
            (69, 'REWRITE_THE_SENTENCE', E'When did you buy this phone?', E'(Use "How long ...")',
             E'How long have you had this phone?', E'Chuyển câu hỏi QKĐ (When) sang HTHT (How long).', 'HARD',
             topic_id_11),
            (69, 'REWRITE_THE_SENTENCE', E'The last time I saw him was in June.', E'(Use "haven''t ...")',
             E'I have not seen him since June.', E'Chuyển (The last time) sang HTHT phủ định.', 'HARD', topic_id_10),
            (69, 'REWRITE_THE_SENTENCE', E'He is still writing the report.', E'(Use "hasn''t ... yet")',
             E'He has not finished writing the report yet.', E'Viết lại (still) dùng (hasn''t finished ... yet).',
             'HARD', topic_id_9);

-- Chèn dữ liệu bài tập
        INSERT INTO grammar_exercises (grammar_id, question_type, question, extension, answer, explanation, level,
                                       topic_id)
        VALUES

            -- ========== Grammar ID: 65 (Thì Hiện Tại Đơn) [36 câu MỚI] ==========

            -- FILL_IN_THE_BLANK (EASY)
            (65, 'FILL_IN_THE_BLANK', E'They _____ in a big house.', E'live', E'They live in a big house.',
             E'Dùng V nguyên thể với chủ ngữ ''They'' (HTĐ).', 'EASY', topic_id_10),
            (65, 'FILL_IN_THE_BLANK', E'My mom _____ dinner every night.', E'cook', E'My mom cooks dinner every night.',
             E'Dùng V-s (cooks) với chủ ngữ ngôi 3 số ít (My mom).', 'EASY', topic_id_1),
            (65, 'FILL_IN_THE_BLANK', E'_____ you _____ French?', E'speak', E'Do you speak French?',
             E'Câu hỏi Yes/No (Do + S + V) ở thì HTĐ.', 'EASY', topic_id_19),
            -- FILL_IN_THE_BLANK (MEDIUM)
            (65, 'FILL_IN_THE_BLANK', E'The museum _____ at 10 AM on weekdays.', E'open',
             E'The museum opens at 10 AM on weekdays.', E'Dùng V-s (opens) để chỉ lịch trình, thời gian biểu.',
             'MEDIUM', topic_id_15),
            (65, 'FILL_IN_THE_BLANK', E'He _____ his email regularly.', E'not check',
             E'He does not check his email regularly.', E'Phủ định HTĐ (does not + V) với ngôi 3 số ít.', 'MEDIUM',
             topic_id_9),
            (65, 'FILL_IN_THE_BLANK', E'What _____ this word _____?', E'mean', E'What does this word mean?',
             E'Câu hỏi Wh- (What does... mean?) ở thì HTĐ.', 'MEDIUM', topic_id_6),
            -- FILL_IN_THE_BLANK (HARD)
            (65, 'FILL_IN_THE_BLANK', E'The human body _____ 206 bones.', E'contain',
             E'The human body contains 206 bones.', E'HTĐ (contains) dùng cho sự thật khoa học.', 'HARD', topic_id_8),
            (65, 'FILL_IN_THE_BLANK', E'She _____ about her work.', E'rarely complain',
             E'She rarely complains about her work.', E'Trạng từ tần suất (rarely) + V-s (complains).', 'HARD',
             topic_id_9),
            (65, 'FILL_IN_THE_BLANK', E'This report _____ the market trends.', E'analyze',
             E'This report analyzes the market trends.', E'HTĐ (analyzes) mô tả chức năng của vật.', 'HARD',
             topic_id_18),

            -- REARRANGE (EASY)
            (65, 'REARRANGE', E'I / coffee / like / very / much', NULL, E'I like coffee very much.',
             E'Cấu trúc HTĐ: S + V + O.', 'EASY', topic_id_3),
            (65, 'REARRANGE', E'school / bus / he / by / to / goes', NULL, E'He goes to school by bus.',
             E'S + V(es) + O + (by + phương tiện).', 'EASY', topic_id_14),
            (65, 'REARRANGE', E'read / they / books / sometimes', NULL, E'They sometimes read books.',
             E'S + Adv (tần suất) + V + O.', 'EASY', topic_id_7),
            -- REARRANGE (MEDIUM)
            (65, 'REARRANGE', E'never / she / eats / meat / fast / food', NULL, E'She never eats fast food.',
             E'Trạng từ (never) + V(s) + O.', 'MEDIUM', topic_id_3),
            (65, 'REARRANGE', E'live / parents / do / where / your / ?', NULL, E'Where do your parents live?',
             E'Câu hỏi Wh- (Where do + S + V?).', 'MEDIUM', topic_id_10),
            (65, 'REARRANGE', E'class / 8:30 AM / starts / the / at', NULL, E'The class starts at 8:30 AM.',
             E'HTĐ (starts) dùng cho lịch trình.', 'MEDIUM', topic_id_6),
            -- REARRANGE (HARD)
            (65, 'REARRANGE', E'a / week / my / I / twice / calls / family', NULL, E'I call my family twice a week.',
             E'S + V + O + (twice a week).', 'HARD', topic_id_10),
            (65, 'REARRANGE', E'fluently / speaks / German / and / English / he', NULL,
             E'He speaks German and English fluently.', E'S + V(s) + O + Adv (fluently).', 'HARD', topic_id_19),
            (65, 'REARRANGE', E'a / healthy / leads / to / good / diet / health', NULL,
             E'A healthy diet leads to good health.', E'HTĐ (leads) dùng cho một sự thật chung.', 'HARD', topic_id_8),

            -- COMPLETE_THE_SENTENCE (EASY)
            (65, 'COMPLETE_THE_SENTENCE', E'My / dog / bark / loudly', NULL, E'My dog barks loudly.',
             E'HTĐ (barks) với ngôi 3 số ít.', 'EASY', topic_id_17),
            (65, 'COMPLETE_THE_SENTENCE', E'We / not / watch / TV / in / morning', NULL,
             E'We do not watch TV in the morning.', E'Phủ định HTĐ (do not watch).', 'EASY', topic_id_1),
            (65, 'COMPLETE_THE_SENTENCE', E'_____ / your / brother / play / sports / ?', NULL,
             E'Does your brother play sports?', E'Câu hỏi Yes/No HTĐ (Does + S + V?).', 'EASY', topic_id_12),
            -- COMPLETE_THE_SENTENCE (MEDIUM)
            (65, 'COMPLETE_THE_SENTENCE', E'It / often / rain / here / in / summer', NULL,
             E'It often rains here in summer.', E'HTĐ (rains) + Adv (often).', 'MEDIUM', topic_id_2),
            (65, 'COMPLETE_THE_SENTENCE', E'An / architect / design / buildings', NULL,
             E'An architect designs buildings.', E'HTĐ (designs) mô tả nghề nghiệp.', 'MEDIUM', topic_id_9),
            (65, 'COMPLETE_THE_SENTENCE', E'The / shops / close / at / 5 PM', NULL, E'The shops close at 5 PM.',
             E'HTĐ (close) chỉ lịch trình (shops - số nhiều).', 'MEDIUM', topic_id_5),
            -- COMPLETE_THE_SENTENCE (HARD)
            (65, 'COMPLETE_THE_SENTENCE', E'He / always / take / sugar / in / his / coffee', NULL,
             E'He always takes sugar in his coffee.', E'HTĐ (takes) + Adv (always) chỉ thói quen.', 'HARD', topic_id_3),
            (65, 'COMPLETE_THE_SENTENCE', E'The / conference / begin / next / Monday', NULL,
             E'The conference begins next Monday.', E'HTĐ (begins) dùng cho lịch trình tương lai.', 'HARD',
             topic_id_20),
            (65, 'COMPLETE_THE_SENTENCE', E'Plants / need / sunlight / to / grow', NULL,
             E'Plants need sunlight to grow.', E'HTĐ (need) chỉ sự thật khoa học.', 'HARD', topic_id_13),

            -- REWRITE_THE_SENTENCE (EASY)
            (65, 'REWRITE_THE_SENTENCE', E'He is a good driver.', E'He _____ (drive)', E'He drives well.',
             E'Viết lại câu dùng động từ thường (HTĐ).', 'EASY', topic_id_14),
            (65, 'REWRITE_THE_SENTENCE', E'I play tennis. (Make it negative)', E'I _____', E'I do not play tennis.',
             E'Chuyển câu khẳng định sang phủ định (HTĐ).', 'EASY', topic_id_12),
            (65, 'REWRITE_THE_SENTENCE', E'They live in Spain. (Make a question)', E'_____ they _____',
             E'Do they live in Spain?', E'Chuyển câu khẳng định sang câu hỏi (HTĐ).', 'EASY', topic_id_19),
            -- REWRITE_THE_SENTENCE (MEDIUM)
            (65, 'REWRITE_THE_SENTENCE', E'She works in a hospital.', E'Where _____', E'Where does she work?',
             E'Đặt câu hỏi (Where) cho nơi chốn (HTĐ).', 'MEDIUM', topic_id_9),
            (65, 'REWRITE_THE_SENTENCE', E'He visits his aunt once a month.', E'How often _____',
             E'How often does he visit his aunt?', E'Đặt câu hỏi về tần suất (How often).', 'MEDIUM', topic_id_10),
            (65, 'REWRITE_THE_SENTENCE', E'The movie starts at 7 PM.', E'What time _____',
             E'What time does the movie start?', E'Đặt câu hỏi về thời gian (What time).', 'MEDIUM', topic_id_15),
            -- REWRITE_THE_SENTENCE (HARD)
            (65, 'REWRITE_THE_SENTENCE', E'It''s his job to manage the team.', E'He _____', E'He manages the team.',
             E'Dùng HTĐ để diễn tả trách nhiệm công việc.', 'HARD', topic_id_9),
            (65, 'REWRITE_THE_SENTENCE', E'The library opens at 9 AM.', E'The opening time _____',
             E'The opening time of the library is 9 AM.', E'Viết lại câu dùng danh từ (opening time).', 'HARD',
             topic_id_6),
            (65, 'REWRITE_THE_SENTENCE', E'He doesn''t go out on Fridays often.', E'He _____ (rarely)',
             E'He rarely goes out on Fridays.', E'Sử dụng trạng từ tần suất (rarely).', 'HARD', topic_id_1),

            -- ========== Grammar ID: 66 (Thì Hiện Tại Tiếp Diễn) [36 câu MỚI] ==========

            -- FILL_IN_THE_BLANK (EASY)
            (66, 'FILL_IN_THE_BLANK', E'She _____ her favorite song.', E'sing', E'She is singing her favorite song.',
             E'HTTD (is singing) diễn tả hành động đang xảy ra.', 'EASY', topic_id_15),
            (66, 'FILL_IN_THE_BLANK', E'I _____ for my friend now.', E'wait', E'I am waiting for my friend now.',
             E'HTTD (am waiting) với ''now''.', 'EASY', topic_id_10),
            (66, 'FILL_IN_THE_BLANK', E'They _____ a sandcastle.', E'build', E'They are building a sandcastle.',
             E'HTTD (are building) mô tả hành động đang diễn ra.', 'EASY', topic_id_16),
            -- FILL_IN_THE_BLANK (MEDIUM)
            (66, 'FILL_IN_THE_BLANK', E'_____ he _____ right now?', E'sleep', E'Is he sleeping right now?',
             E'Câu hỏi Yes/No (Is... sleeping) ở HTTD.', 'MEDIUM', topic_id_1),
            (66, 'FILL_IN_THE_BLANK', E'We _____ this summer. We are staying home.', E'not travel',
             E'We are not traveling this summer. We are staying home.',
             E'HTTD (are not traveling) diễn tả kế hoạch tương lai (phủ định).', 'MEDIUM', topic_id_20),
            (66, 'FILL_IN_THE_BLANK', E'Why _____ you _____? What happened?', E'cry',
             E'Why are you crying? What happened?', E'Câu hỏi Wh- (Why... crying) ở HTTD.', 'MEDIUM', topic_id_10),
            -- FILL_IN_THE_BLANK (HARD)
            (66, 'FILL_IN_THE_BLANK', E'You _____ (always interrupt) me!', E'always interrupt',
             E'You are always interrupting me!', E'HTTD (are always interrupting) dùng để phàn nàn.', 'HARD',
             topic_id_18),
            (66, 'FILL_IN_THE_BLANK', E'The cost of living _____ rapidly.', E'increase',
             E'The cost of living is increasing rapidly.', E'HTTD (is increasing) mô tả xu hướng, sự thay đổi.', 'HARD',
             topic_id_5),
            (66, 'FILL_IN_THE_BLANK', E'I _____ at my uncle''s house this week.', E'stay',
             E'I am staying at my uncle''s house this week.', E'HTTD (am staying) cho hành động tạm thời.', 'HARD',
             topic_id_4),

            -- REARRANGE (EASY)
            (66, 'REARRANGE', E'is / she / dinner / cooking', NULL, E'She is cooking dinner.', E'S + is + V-ing + O.',
             'EASY', topic_id_3),
            (66, 'REARRANGE', E'I / am / English / learning', NULL, E'I am learning English.', E'S + am + V-ing + O.',
             'EASY', topic_id_6),
            (66, 'REARRANGE', E'they / not / are / playing / outside', NULL, E'They are not playing outside.',
             E'Phủ định HTTD: S + are not + V-ing.', 'EASY', topic_id_12),
            -- REARRANGE (MEDIUM)
            (66, 'REARRANGE', E'he / is / why / laughing / so / loudly', NULL, E'Why is he laughing so loudly?',
             E'Câu hỏi Wh- (Why) ở HTTD.', 'MEDIUM', topic_id_15),
            (66, 'REARRANGE', E'we / having / are / party / a / next / weekend', NULL,
             E'We are having a party next weekend.', E'HTTD (are having) diễn tả kế hoạch tương lai.', 'MEDIUM',
             topic_id_16),
            (66, 'REARRANGE', E'listening / you / me / are / to / ?', NULL, E'Are you listening to me?',
             E'Câu hỏi Yes/No HTTD (Are you listening).', 'MEDIUM', topic_id_18),
            -- REARRANGE (HARD)
            (66, 'REARRANGE', E'the / computers / getting / are / faster / cheaper / and', NULL,
             E'Computers are getting faster and cheaper.', E'HTTD (are getting) mô tả sự thay đổi (xu hướng).', 'HARD',
             topic_id_11),
            (66, 'REARRANGE', E'he / at / is / moment / a / project / working / new / on / the', NULL,
             E'He is working on a new project at the moment.', E'HTTD (is working) + (at the moment).', 'HARD',
             topic_id_9),
            (66, 'REARRANGE', E'always / he / is / keys / forgetting / his', NULL, E'He is always forgetting his keys.',
             E'HTTD (is always forgetting) dùng để phàn nàn.', 'HARD', topic_id_1),

            -- COMPLETE_THE_SENTENCE (EASY)
            (66, 'COMPLETE_THE_SENTENCE', E'Look! / The / dog / run', NULL, E'Look! The dog is running.',
             E'Dùng HTTD (is running) sau ''Look!''.', 'EASY', topic_id_17),
            (66, 'COMPLETE_THE_SENTENCE', E'I / do / my / homework / now', NULL, E'I am doing my homework now.',
             E'HTTD (am doing) với ''now''.', 'EASY', topic_id_6),
            (66, 'COMPLETE_THE_SENTENCE', E'They / not / swim / in / pool', NULL, E'They are not swimming in the pool.',
             E'Phủ định HTTD (are not swimming).', 'EASY', topic_id_12),
            -- COMPLETE_THE_SENTENCE (MEDIUM)
            (66, 'COMPLETE_THE_SENTENCE', E'Please / be / quiet / I / try / to / work', NULL,
             E'Please be quiet, I am trying to work.', E'HTTD (am trying) diễn tả hành động đang xảy ra.', 'MEDIUM',
             topic_id_9),
            (66, 'COMPLETE_THE_SENTENCE', E'What / she / read / at / moment / ?', NULL,
             E'What is she reading at the moment?', E'Câu hỏi Wh- (What) ở HTTD.', 'MEDIUM', topic_id_7),
            (66, 'COMPLETE_THE_SENTENCE', E'He / study / for / his / exam / this / week', NULL,
             E'He is studying for his exam this week.', E'HTTD (is studying) cho hành động tạm thời.', 'MEDIUM',
             topic_id_6),
            -- COMPLETE_THE_SENTENCE (HARD)
            (66, 'COMPLETE_THE_SENTENCE', E'The / Earth / get / warmer / every / year', NULL,
             E'The Earth is getting warmer every year.', E'HTTD (is getting) mô tả xu hướng đang diễn ra.', 'HARD',
             topic_id_13),
            (66, 'COMPLETE_THE_SENTENCE', E'They / meet / their / client / tomorrow / morning', NULL,
             E'They are meeting their client tomorrow morning.', E'HTTD (are meeting) diễn tả kế hoạch tương lai.',
             'HARD', topic_id_9),
            (66, 'COMPLETE_THE_SENTENCE', E'I / not / understand / this / problem', NULL,
             E'I do not understand this problem.', E'Động từ tri giác (understand) không chia ở HTTD.', 'HARD',
             topic_id_6),

            -- REWRITE_THE_SENTENCE (EASY)
            (66, 'REWRITE_THE_SENTENCE', E'He takes a shower now.', E'(Correct the verb)',
             E'He is taking a shower now.', E'Phải dùng HTTD (is taking) với ''now''.', 'EASY', topic_id_1),
            (66, 'REWRITE_THE_SENTENCE', E'It is raining. (Make a question)', E'_____ it _____', E'Is it raining?',
             E'Chuyển câu khẳng định HTTD sang câu hỏi.', 'EASY', topic_id_2),
            (66, 'REWRITE_THE_SENTENCE', E'She is working. (Make it negative)', E'She _____', E'She is not working.',
             E'Chuyển câu khẳng định HTTD sang phủ định.', 'EASY', topic_id_9),
            -- REWRITE_THE_SENTENCE (MEDIUM)
            (66, 'REWRITE_THE_SENTENCE', E'What is your plan for tonight?', E'(Use "doing")',
             E'What are you doing tonight?', E'Dùng HTTD (are doing) để hỏi về kế hoạch tương lai.', 'MEDIUM',
             topic_id_20),
            (66, 'REWRITE_THE_SENTENCE', E'We have arranged to play tennis on Sunday.', E'(Use Present Continuous)',
             E'We are playing tennis on Sunday.', E'Dùng HTTD (are playing) diễn tả kế hoạch đã sắp xếp.', 'MEDIUM',
             topic_id_12),
            (66, 'REWRITE_THE_SENTENCE', E'He complains all the time.', E'(Use "always ...ing")',
             E'He is always complaining.', E'Dùng HTTD (is always complaining) để phàn nàn.', 'MEDIUM', topic_id_18),
            -- REWRITE_THE_SENTENCE (HARD)
            (66, 'REWRITE_THE_SENTENCE', E'The number of online shoppers is growing.', E'(Use "increase")',
             E'The number of online shoppers is increasing.', E'Dùng HTTD (is increasing) mô tả xu hướng.', 'HARD',
             topic_id_5),
            (66, 'REWRITE_THE_SENTENCE', E'I think this food is delicious.', E'(Use "think" - Stative verb)',
             E'I think this food is delicious. (NOT: I am thinking)',
             E'Động từ chỉ quan điểm (think) không chia ở HTTD.', 'HARD', topic_id_3),
            (66, 'REWRITE_THE_SENTENCE', E'She is considering the job offer.', E'(Use "think about")',
             E'She is thinking about the job offer.', E'''Think about'' (cân nhắc) có thể chia ở HTTD.', 'HARD',
             topic_id_9),

            -- ========== Grammar ID: 67 (Thì Quá Khứ Đơn) [36 câu MỚI] ==========

            -- FILL_IN_THE_BLANK (EASY)
            (67, 'FILL_IN_THE_BLANK', E'He _____ a new phone yesterday.', E'buy', E'He bought a new phone yesterday.',
             E'QKĐ (V2 - bought) với ''yesterday''.', 'EASY', topic_id_11),
            (67, 'FILL_IN_THE_BLANK', E'We _____ Paris last year.', E'visit', E'We visited Paris last year.',
             E'QKĐ (V-ed) với ''last year''.', 'EASY', topic_id_4),
            (67, 'FILL_IN_THE_BLANK', E'I _____ you at the party last night.', E'not see',
             E'I did not see you at the party last night.', E'Phủ định QKĐ (did not + V).', 'EASY', topic_id_16),
            -- FILL_IN_THE_BLANK (MEDIUM)
            (67, 'FILL_IN_THE_BLANK', E'When _____ she _____?', E'leave', E'When did she leave?',
             E'Câu hỏi Wh- (When) ở QKĐ.', 'MEDIUM', topic_id_14),
            (67, 'FILL_IN_THE_BLANK', E'They _____ very tired after the long game.', E'be',
             E'They were very tired after the long game.', E'Động từ ''be'' (were) ở QKĐ.', 'MEDIUM', topic_id_12),
            (67, 'FILL_IN_THE_BLANK', E'He _____ history when he was in college.', E'study',
             E'He studied history when he was in college.', E'QKĐ (studied) cho hành động trong QK.', 'MEDIUM',
             topic_id_6),
            -- FILL_IN_THE_BLANK (HARD)
            (67, 'FILL_IN_THE_BLANK', E'Shakespeare _____ many famous plays.', E'write',
             E'Shakespeare wrote many famous plays.', E'QKĐ (wrote) cho sự kiện lịch sử đã chấm dứt.', 'HARD',
             topic_id_19),
            (67, 'FILL_IN_THE_BLANK', E'The Romans _____ roads all over Europe.', E'build',
             E'The Romans built roads all over Europe.', E'QKĐ (built) cho sự kiện lịch sử.', 'HARD', topic_id_19),
            (67, 'FILL_IN_THE_BLANK', E'She _____ the exam because she _____ hard.', E'not pass/not study',
             E'She did not pass the exam because she did not study hard.', E'Hai mệnh đề phủ định ở QKĐ.', 'HARD',
             topic_id_6),

            -- REARRANGE (EASY)
            (67, 'REARRANGE', E'I / museum / visited / the / yesterday', NULL, E'I visited the museum yesterday.',
             E'S + V(ed) + O + Adv.', 'EASY', topic_id_15),
            (67, 'REARRANGE', E'she / not / did / come / to / class', NULL, E'She did not come to class.',
             E'Phủ định QKĐ: S + did not + V + O.', 'EASY', topic_id_6),
            (67, 'REARRANGE', E'he / a / letter / wrote / morning / this', NULL, E'He wrote a letter this morning.',
             E'S + V2 (wrote) + O + Adv (this morning - đã qua).', 'EASY', topic_id_18),
            -- REARRANGE (MEDIUM)
            (67, 'REARRANGE', E'last / night / you / sleep / well / did / ?', NULL, E'Did you sleep well last night?',
             E'Câu hỏi Yes/No QKĐ: Did + S + V + Adv?', 'MEDIUM', topic_id_8),
            (67, 'REARRANGE', E'we / a / good / time / had / at / party / the', NULL,
             E'We had a good time at the party.', E'S + V2 (had) + O.', 'MEDIUM', topic_id_16),
            (67, 'REARRANGE', E'they / finished / project / their / ago / two / weeks', NULL,
             E'They finished their project two weeks ago.', E'S + V(ed) + O + Adv (ago).', 'MEDIUM', topic_id_9),
            -- REARRANGE (HARD)
            (67, 'REARRANGE', E'in / 1969 / moon / on / the / man / first / walked / the', NULL,
             E'The first man walked on the moon in 1969.', E'Sự kiện lịch sử (QKĐ - walked) + (in + năm QK).', 'HARD',
             topic_id_11),
            (67, 'REARRANGE', E'he / why / his / did / job / quit / ?', NULL, E'Why did he quit his job?',
             E'Câu hỏi Wh- (Why) ở QKĐ.', 'HARD', topic_id_9),
            (67, 'REARRANGE', E'the / car / suddenly / down / broke', NULL, E'The car broke down suddenly.',
             E'S + V2 (broke down) + Adv.', 'HARD', topic_id_14),

            -- COMPLETE_THE_SENTENCE (EASY)
            (67, 'COMPLETE_THE_SENTENCE', E'He / play / game / last / night', NULL, E'He played a game last night.',
             E'QKĐ (played) với ''last night''.', 'EASY', topic_id_7),
            (67, 'COMPLETE_THE_SENTENCE', E'I / see / her / at / store / yesterday', NULL,
             E'I saw her at the store yesterday.', E'QKĐ (saw) với ''yesterday''.', 'EASY', topic_id_5),
            (67, 'COMPLETE_THE_SENTENCE', E'They / not / win / match', NULL, E'They did not win the match.',
             E'Phủ định QKĐ (did not win).', 'EASY', topic_id_12),
            -- COMPLETE_THE_SENTENCE (MEDIUM)
            (67, 'COMPLETE_THE_SENTENCE', E'What / time / you / go / to / bed / last / night / ?', NULL,
             E'What time did you go to bed last night?', E'Câu hỏi Wh- (What time) ở QKĐ.', 'MEDIUM', topic_id_1),
            (67, 'COMPLETE_THE_SENTENCE', E'She / be / born / in / 2000', NULL, E'She was born in 2000.',
             E'Bị động QKĐ (was born) + (in + năm QK).', 'MEDIUM', topic_id_10),
            (67, 'COMPLETE_THE_SENTENCE', E'My / brother / graduate / from / university / last / year', NULL,
             E'My brother graduated from university last year.', E'QKĐ (graduated) với ''last year''.', 'MEDIUM',
             topic_id_6),
            -- COMPLETE_THE_SENTENCE (HARD)
            (67, 'COMPLETE_THE_SENTENCE', E'The / ancient / Egyptians / build / pyramids', NULL,
             E'The ancient Egyptians built the pyramids.', E'QKĐ (built) cho sự kiện lịch sử.', 'HARD', topic_id_19),
            (67, 'COMPLETE_THE_SENTENCE', E'He / use / to / live / in / London', NULL, E'He used to live in London.',
             E'Cấu trúc (used to + V) chỉ thói quen QK.', 'HARD', topic_id_19),
            (67, 'COMPLETE_THE_SENTENCE', E'How / much / that / new / laptop / cost / ?', NULL,
             E'How much did that new laptop cost?', E'Câu hỏi Wh- (How much) ở QKĐ (cost - V2).', 'HARD', topic_id_11),

            -- REWRITE_THE_SENTENCE (EASY)
            (67, 'REWRITE_THE_SENTENCE', E'They are busy.', E'(Use "last week")', E'They were busy last week.',
             E'Chuyển ''are'' (HTĐ) sang ''were'' (QKĐ).', 'EASY', topic_id_9),
            (67, 'REWRITE_THE_SENTENCE', E'She cleans her room. (Use "yesterday")', E'She _____',
             E'She cleaned her room yesterday.', E'Chuyển ''cleans'' (HTĐ) sang ''cleaned'' (QKĐ).', 'EASY',
             topic_id_1),
            (67, 'REWRITE_THE_SENTENCE', E'We ate dinner. (Make it negative)', E'We _____', E'We did not eat dinner.',
             E'Chuyển khẳng định QKĐ sang phủ định.', 'EASY', topic_id_3),
            -- REWRITE_THE_SENTENCE (MEDIUM)
            (67, 'REWRITE_THE_SENTENCE', E'He wrote a book. (Make a question)', E'_____ he _____',
             E'Did he write a book?', E'Chuyển khẳng định QKĐ sang câu hỏi.', 'MEDIUM', topic_id_18),
            (67, 'REWRITE_THE_SENTENCE', E'I was ill, so I didn''t go to work.', E'Because I _____',
             E'Because I was ill, I did not go to work.', E'Viết lại câu dùng ''Because'' (thì QKĐ).', 'MEDIUM',
             topic_id_8),
            (67, 'REWRITE_THE_SENTENCE', E'She bought the red dress.', E'Which dress _____',
             E'Which dress did she buy?', E'Đặt câu hỏi (Which) cho QKĐ.', 'MEDIUM', topic_id_5),
            -- REWRITE_THE_SENTENCE (HARD)
            (67, 'REWRITE_THE_SENTENCE', E'He started his own company 5 years ago.', E'(Use "founded")',
             E'He founded his own company 5 years ago.', E'Dùng V2 đồng nghĩa (founded).', 'HARD', topic_id_9),
            (67, 'REWRITE_THE_SENTENCE', E'I haven''t been to the cinema for months.', E'The last time _____',
             E'The last time I went to the cinema was months ago.', E'Chuyển HTHT sang QKĐ (The last time...).', 'HARD',
             topic_id_15),
            (67, 'REWRITE_THE_SENTENCE', E'In the past, people didn''t travel by plane.', E'(Use "used to")',
             E'People did not use to travel by plane.', E'Viết lại câu dùng (did not use to).', 'HARD', topic_id_14),

            -- ========== Grammar ID: 68 (Thì Quá Khứ Tiếp Diễn) [36 câu MỚI] ==========

            -- FILL_IN_THE_BLANK (EASY)
            (68, 'FILL_IN_THE_BLANK', E'I _____ TV when you called last night.', E'watch',
             E'I was watching TV when you called last night.', E'QKTD (was watching) bị xen vào bởi QKĐ (called).',
             'EASY', topic_id_15),
            (68, 'FILL_IN_THE_BLANK', E'It _____ at 6 AM this morning.', E'snow',
             E'It was snowing at 6 AM this morning.', E'QKTD (was snowing) tại 1 thời điểm QK.', 'EASY', topic_id_2),
            (68, 'FILL_IN_THE_BLANK', E'They _____ lunch at noon yesterday.', E'have',
             E'They were having lunch at noon yesterday.', E'QKTD (were having) tại 1 thời điểm QK.', 'EASY',
             topic_id_3),
            -- FILL_IN_THE_BLANK (MEDIUM)
            (68, 'FILL_IN_THE_BLANK', E'What _____ he _____ when the accident happened?', E'do',
             E'What was he doing when the accident happened?', E'Câu hỏi Wh- (What) ở QKTD.', 'MEDIUM', topic_id_14),
            (68, 'FILL_IN_THE_BLANK', E'While she _____, the children _____.', E'read/play',
             E'While she was reading, the children were playing.',
             E'Hai hành động QKTD (was reading, were playing) xảy ra song song.', 'MEDIUM', topic_id_10),
            (68, 'FILL_IN_THE_BLANK', E'He _____ to the teacher during the lesson.', E'not listen',
             E'He was not listening to the teacher during the lesson.', E'Phủ định QKTD (was not listening).', 'MEDIUM',
             topic_id_6),
            -- FILL_IN_THE_BLANK (HARD)
            (68, 'FILL_IN_THE_BLANK', E'At 10 PM, I _____ for my final exam.', E'still study',
             E'At 10 PM, I was still studying for my final exam.',
             E'QKTD (was still studying) nhấn mạnh hành động đang diễn ra tại mốc QK.', 'HARD', topic_id_6),
            (68, 'FILL_IN_THE_BLANK', E'The wind _____ and the rain _____ hard.', E'blow/fall',
             E'The wind was blowing and the rain was falling hard.',
             E'QKTD (was blowing / was falling) mô tả bối cảnh (thời tiết).', 'HARD', topic_id_2),
            (68, 'FILL_IN_THE_BLANK', E'_____ you _____ about me all morning?', E'talk',
             E'Were you talking about me all morning?', E'Câu hỏi Yes/No (Were you talking) ở QKTD.', 'HARD',
             topic_id_18),

            -- REARRANGE (EASY)
            (68, 'REARRANGE', E'I / was / reading / 9 PM / at', NULL, E'I was reading at 9 PM.',
             E'S + was + V-ing + Adv (at 9 PM).', 'EASY', topic_id_7),
            (68, 'REARRANGE', E'he / arrived / was / it / when / raining', NULL, E'It was raining when he arrived.',
             E'QKTD (was raining) + when + QKĐ (arrived).', 'EASY', topic_id_2),
            (68, 'REARRANGE', E'were / dinner / they / cooking / ?', NULL, E'Were they cooking dinner?',
             E'Câu hỏi Yes/No: Were + S + V-ing + O?', 'EASY', topic_id_3),
            -- REARRANGE (MEDIUM)
            (68, 'REARRANGE', E'while / was / he / sleeping / broke / someone / in', NULL,
             E'While he was sleeping, someone broke in.', E'While + QKTD (was sleeping), QKĐ (broke in).', 'MEDIUM',
             topic_id_10),
            (68, 'REARRANGE', E'she / not / was / paying / attention', NULL, E'She was not paying attention.',
             E'Phủ định QKTD (was not paying).', 'MEDIUM', topic_id_6),
            (68, 'REARRANGE', E'what / yesterday / this / doing / you / were / time / ?', NULL,
             E'What were you doing this time yesterday?', E'Câu hỏi Wh- (What) ở QKTD.', 'MEDIUM', topic_id_1),
            -- REARRANGE (HARD)
            (68, 'REARRANGE', E'they / TV / were / watching / I / studying / while / was', NULL,
             E'They were watching TV while I was studying.',
             E'Hai hành động QKTD (were watching, was studying) xảy ra song song.', 'HARD', topic_id_1),
            (68, 'REARRANGE', E'the / was / having / a / boss / meeting / all / morning', NULL,
             E'The boss was having a meeting all morning.',
             E'QKTD (was having) nhấn mạnh hành động kéo dài (all morning).', 'HARD', topic_id_9),
            (68, 'REARRANGE', E'why / running / he / was / so / fast / ?', NULL, E'Why was he running so fast?',
             E'Câu hỏi Wh- (Why) ở QKTD.', 'HARD', topic_id_12),

            -- COMPLETE_THE_SENTENCE (EASY)
            (68, 'COMPLETE_THE_SENTENCE', E'He / sleep / when / I / call', NULL, E'He was sleeping when I called.',
             E'QKTD (was sleeping) + when + QKĐ (called).', 'EASY', topic_id_1),
            (68, 'COMPLETE_THE_SENTENCE', E'They / play / football / at / 4 PM / yesterday', NULL,
             E'They were playing football at 4 PM yesterday.', E'QKTD (were playing) tại 1 thời điểm QK.', 'EASY',
             topic_id_12),
            (68, 'COMPLETE_THE_SENTENCE', E'I / find / my / keys / while / I / clean / room', NULL,
             E'I found my keys while I was cleaning my room.', E'QKĐ (found) + while + QKTD (was cleaning).', 'EASY',
             topic_id_1),
            -- COMPLETE_THE_SENTENCE (MEDIUM)
            (68, 'COMPLETE_THE_SENTENCE', E'She / talk / to / her / friend / when / teacher / ask / question', NULL,
             E'She was talking to her friend when the teacher asked a question.',
             E'QKTD (was talking) bị xen vào bởi QKĐ (asked).', 'MEDIUM', topic_id_6),
            (68, 'COMPLETE_THE_SENTENCE', E'He / drive / while / he / listen / to / radio', NULL,
             E'He was driving while he was listening to the radio.',
             E'Hai hành động QKTD (was driving, was listening) xảy ra song song.', 'MEDIUM', topic_id_14),
            (68, 'COMPLETE_THE_SENTENCE', E'The / children / not / make / noise / at / 10 PM', NULL,
             E'The children were not making noise at 10 PM.', E'Phủ định QKTD (were not making) tại 1 thời điểm QK.',
             'MEDIUM', topic_id_10),
            -- COMPLETE_THE_SENTENCE (HARD)
            (68, 'COMPLETE_THE_SENTENCE', E'This / time / last / week / we / fly / to / New York', NULL,
             E'This time last week, we were flying to New York.',
             E'QKTD (were flying) tại 1 mốc QK (This time last week).', 'HARD', topic_id_4),
            (68, 'COMPLETE_THE_SENTENCE', E'The / team / prepare / for / big / game / all / last / week', NULL,
             E'The team was preparing for the big game all last week.',
             E'QKTD (was preparing) nhấn mạnh sự kéo dài (all last week).', 'HARD', topic_id_12),
            (68, 'COMPLETE_THE_SENTENCE', E'You / wear / your / new / coat / when / I / see / you / ?', NULL,
             E'Were you wearing your new coat when I saw you?', E'Câu hỏi Yes/No (Were you wearing) + QKĐ (saw).',
             'HARD', topic_id_5),

            -- REWRITE_THE_SENTENCE (EASY)
            (68, 'REWRITE_THE_SENTENCE', E'I cooked at 7 PM.', E'(Use "was ...ing")', E'I was cooking at 7 PM.',
             E'Dùng QKTD để nhấn mạnh hành động đang diễn ra tại 1 thời điểm.', 'EASY', topic_id_3),
            (68, 'REWRITE_THE_SENTENCE', E'She studied. Her friend arrived.', E'(Use "when")',
             E'She was studying when her friend arrived.', E'Kết hợp câu dùng QKTD và QKĐ.', 'EASY', topic_id_6),
            (68, 'REWRITE_THE_SENTENCE', E'He washed the car. I cleaned the house.', E'(Use "while")',
             E'He was washing the car while I was cleaning the house.', E'Kết hợp 2 hành động song song dùng QKTD.',
             'EASY', topic_id_1),
            -- REWRITE_THE_SENTENCE (MEDIUM)
            (68, 'REWRITE_THE_SENTENCE', E'What did you do at noon yesterday?', E'(Use "were ...ing")',
             E'What were you doing at noon yesterday?', E'Chuyển câu hỏi QKĐ sang QKTD.', 'MEDIUM', topic_id_1),
            (68, 'REWRITE_THE_SENTENCE', E'During his travel, he lost his passport.', E'(Use "While he ...")',
             E'While he was traveling, he lost his passport.', E'Viết lại câu dùng ''While'' + QKTD.', 'MEDIUM',
             topic_id_4),
            (68, 'REWRITE_THE_SENTENCE', E'He started his speech at 10 AM. It is 10:30 AM.',
             E'(At 10:15 AM yesterday ...)', E'At 10:15 AM yesterday, he was giving his speech.',
             E'Dùng QKTD để mô tả hành động đang diễn ra tại 1 mốc QK.', 'MEDIUM', topic_id_9),
            -- REWRITE_THE_SENTENCE (HARD)
            (68, 'REWRITE_THE_SENTENCE', E'I was in the process of fixing the computer.', E'(Use "was ...ing")',
             E'I was fixing the computer.', E'Viết lại (in the process of) bằng QKTD (was fixing).', 'HARD',
             topic_id_11),
            (68, 'REWRITE_THE_SENTENCE', E'She hurt her back during her yoga session.', E'(Use "While she ...")',
             E'She hurt her back while she was doing yoga.', E'Viết lại câu dùng ''While'' + QKTD.', 'HARD',
             topic_id_8),
            (68, 'REWRITE_THE_SENTENCE', E'They talked for hours.', E'(Use "were ...ing")',
             E'They were talking for hours.', E'Dùng QKTD (were talking) để nhấn mạnh sự kéo dài của hành động.',
             'HARD', topic_id_18),

            -- ========== Grammar ID: 69 (Thì Hiện Tại Hoàn Thành) [36 câu MỚI] ==========

            -- FILL_IN_THE_BLANK (EASY)
            (69, 'FILL_IN_THE_BLANK', E'She _____ that book three times.', E'read',
             E'She has read that book three times.', E'HTHT (has read) diễn tả kinh nghiệm lặp lại (three times).',
             'EASY', topic_id_7),
            (69, 'FILL_IN_THE_BLANK', E'I _____ my project yet.', E'not finish', E'I have not finished my project yet.',
             E'HTHT phủ định (have not finished) + ''yet''.', 'EASY', topic_id_6),
            (69, 'FILL_IN_THE_BLANK', E'_____ you _____ lunch yet?', E'eat', E'Have you eaten lunch yet?',
             E'Câu hỏi HTHT (Have... eaten) + ''yet''.', 'EASY', topic_id_3),
            -- FILL_IN_THE_BLANK (MEDIUM)
            (69, 'FILL_IN_THE_BLANK', E'He _____ here for three years.', E'work',
             E'He has worked here for three years.', E'HTHT (has worked) + ''for'' (khoảng thời gian).', 'MEDIUM',
             topic_id_9),
            (69, 'FILL_IN_THE_BLANK', E'We _____ a whale.', E'never see', E'We have never seen a whale.',
             E'HTHT (have never seen) diễn tả trải nghiệm (chưa từng).', 'MEDIUM', topic_id_17),
            (69, 'FILL_IN_THE_BLANK', E'How long _____ they _____ married?', E'be', E'How long have they been married?',
             E'Câu hỏi HTHT (How long) + (have/has + S + V3).', 'MEDIUM', topic_id_10),
            -- FILL_IN_THE_BLANK (HARD)
            (69, 'FILL_IN_THE_BLANK', E'This is the best meal I _____ (ever have).', E'ever have',
             E'This is the best meal I have ever had.', E'HTHT (have ever had) dùng với So sánh nhất (the best).',
             'HARD', topic_id_3),
            (69, 'FILL_IN_THE_BLANK', E'She _____ in this city since she was born.', E'live',
             E'She has lived in this city since she was born.',
             E'HTHT (has lived) + ''since'' + Mệnh đề QKĐ (was born).', 'HARD', topic_id_10),
            (69, 'FILL_IN_THE_BLANK', E'The company _____ 100 new employees so far.', E'hire',
             E'The company has hired 100 new employees so far.', E'HTHT (has hired) + ''so far''.', 'HARD', topic_id_9),

            -- REARRANGE (EASY)
            (69, 'REARRANGE', E'I / have / cleaned / room / my', NULL, E'I have cleaned my room.',
             E'S + have + V3 + O.', 'EASY', topic_id_1),
            (69, 'REARRANGE', E'she / has / visited / never / France', NULL, E'She has never visited France.',
             E'HTHT (has visited) + ''never''.', 'EASY', topic_id_4),
            (69, 'REARRANGE', E'they / just / have / left', NULL, E'They have just left.', E'S + have + just + V3.',
             'EASY', topic_id_14),
            -- REARRANGE (MEDIUM)
            (69, 'REARRANGE', E'have / you / finished / homework / your / yet / ?', NULL,
             E'Have you finished your homework yet?', E'Câu hỏi HTHT (Have... finished) + ''yet''.', 'MEDIUM',
             topic_id_6),
            (69, 'REARRANGE', E'he / has / here / worked / 2018 / since', NULL, E'He has worked here since 2018.',
             E'HTHT (has worked) + ''since''.', 'MEDIUM', topic_id_9),
            (69, 'REARRANGE', E'we / seen / have / already / film / that', NULL, E'We have already seen that film.',
             E'S + have + already + V3 + O.', 'MEDIUM', topic_id_15),
            -- REARRANGE (HARD)
            (69, 'REARRANGE', E'this / most / is / movie / I / exciting / have / seen / the / ever', NULL,
             E'This is the most exciting movie I have ever seen.', E'HTHT (have ever seen) dùng với So sánh nhất.',
             'HARD', topic_id_15),
            (69, 'REARRANGE', E'how / long / been / playing / have / guitar / you / the / ?', NULL,
             E'How long have you been playing the guitar?', E'Thì HTHT Tiếp diễn (have been playing).', 'HARD',
             topic_id_7),
            (69, 'REARRANGE', E'the / has / new / manager / just / arrived', NULL, E'The new manager has just arrived.',
             E'HTHT (has arrived) + ''just'' (kết quả ở hiện tại).', 'HARD', topic_id_9),

            -- COMPLETE_THE_SENTENCE (EASY)
            (69, 'COMPLETE_THE_SENTENCE', E'He / just / call / his / mom', NULL, E'He has just called his mom.',
             E'HTHT (has called) + ''just''.', 'EASY', topic_id_10),
            (69, 'COMPLETE_THE_SENTENCE', E'I / not / see / him / today', NULL, E'I have not seen him today.',
             E'HTHT phủ định (have not seen) (today chưa kết thúc).', 'EASY', topic_id_1),
            (69, 'COMPLETE_THE_SENTENCE', E'We / buy / groceries / recently', NULL,
             E'We have bought groceries recently.', E'HTHT (have bought) + ''recently''.', 'EASY', topic_id_5),
            -- COMPLETE_THE_SENTENCE (MEDIUM)
            (69, 'COMPLETE_THE_SENTENCE', E'I / be / friends / with / her / since / high / school', NULL,
             E'I have been friends with her since high school.', E'HTHT (have been) + since + Mốc thời gian.', 'MEDIUM',
             topic_id_10),
            (69, 'COMPLETE_THE_SENTENCE', E'He / never / ride / horse', NULL, E'He has never ridden a horse.',
             E'HTHT (has ridden) + ''never'' (trải nghiệm).', 'MEDIUM', topic_id_17),
            (69, 'COMPLETE_THE_SENTENCE', E'My / Spanish / improve / since / I / move / to / Spain', NULL,
             E'My Spanish has improved since I moved to Spain.', E'HTHT (has improved) + since + QKĐ (moved).',
             'MEDIUM', topic_id_19),
            -- COMPLETE_THE_SENTENCE (HARD)
            (69, 'COMPLETE_THE_SENTENCE', E'This / be / third / time / she / call / me / today', NULL,
             E'This is the third time she has called me today.',
             E'HTHT (has called) dùng sau (This is the third time).', 'HARD', topic_id_11),
            (69, 'COMPLETE_THE_SENTENCE', E'The / internet / change / way / we / communicate', NULL,
             E'The internet has changed the way we communicate.',
             E'HTHT (has changed) chỉ hành động QK có kết quả hiện tại.', 'HARD', topic_id_11),
            (69, 'COMPLETE_THE_SENTENCE', E'They / not / make / decision / about / vacation / yet', NULL,
             E'They have not made a decision about their vacation yet.', E'HTHT phủ định (have not made) + ''yet''.',
             'HARD', topic_id_20),

            -- REWRITE_THE_SENTENCE (EASY)
            (69, 'REWRITE_THE_SENTENCE', E'I am not tired. I slept already.', E'(Use "have ...")',
             E'I am not tired. I have already slept.',
             E'Dùng HTHT (have slept) + ''already'' để nhấn mạnh kết quả hiện tại.', 'EASY', topic_id_8),
            (69, 'REWRITE_THE_SENTENCE', E'She is in the hospital. (She went 2 days ago)', E'She _____',
             E'She has been in the hospital for 2 days.', E'Dùng HTHT (has been) + ''for''.', 'EASY', topic_id_8),
            (69, 'REWRITE_THE_SENTENCE', E'He started the meeting. (He just started)', E'He _____',
             E'He has just started the meeting.', E'Dùng HTHT (has started) + ''just''.', 'EASY', topic_id_9),
            -- REWRITE_THE_SENTENCE (MEDIUM)
            (69, 'REWRITE_THE_SENTENCE', E'She bought this bike in 2020.', E'(Use "have ... since")',
             E'She has had this bike since 2020.', E'Chuyển QKĐ (bought) sang HTHT (has had) + ''since''.', 'MEDIUM',
             topic_id_14),
            (69, 'REWRITE_THE_SENTENCE', E'He started learning Chinese 3 years ago.', E'(Use "have ... for")',
             E'He has learned Chinese for 3 years.', E'Chuyển QKĐ sang HTHT + ''for''.', 'MEDIUM', topic_id_6),
            (69, 'REWRITE_THE_SENTENCE', E'It''s my first time driving a car.', E'(Use "have never ...")',
             E'I have never driven a car before.', E'Viết lại (first time) dùng (have never ... before).', 'MEDIUM',
             topic_id_14),
            -- REWRITE_THE_SENTENCE (HARD)
            (69, 'REWRITE_THE_SENTENCE', E'When did you start your job?', E'(Use "How long ...")',
             E'How long have you had your job?', E'Chuyển câu hỏi QKĐ (When) sang HTHT (How long).', 'HARD',
             topic_id_9),
            (69, 'REWRITE_THE_SENTENCE', E'The last time I ate pizza was in January.', E'(Use "haven''t ...")',
             E'I have not eaten pizza since January.', E'Chuyển (The last time) sang HTHT phủ định.', 'HARD',
             topic_id_3),
            (69, 'REWRITE_THE_SENTENCE', E'The game is still going on.', E'(Use "hasn''t ... yet")',
             E'The game has not finished yet.', E'Viết lại (still) dùng (hasn''t finished ... yet).', 'HARD',
             topic_id_12);

    END
$$;

-- Flyway script to insert grammar exercises for grammars 70-74
DO
$$
    DECLARE
        -- Declare variables for topic IDs
        topic_id1  INTEGER; -- Daily Routines
        topic_id2  INTEGER; -- Weather
        topic_id3  INTEGER; -- Food and Drinks
        topic_id4  INTEGER; -- Travel
        topic_id5  INTEGER; -- Shopping
        topic_id6  INTEGER; -- School Life
        topic_id7  INTEGER; -- Hobbies
        topic_id8  INTEGER; -- Health
        topic_id9  INTEGER; -- Jobs and Careers
        topic_id10 INTEGER; -- Family
        topic_id11 INTEGER; -- Technology
        topic_id12 INTEGER; -- Sports
        topic_id13 INTEGER; -- Environment
        topic_id14 INTEGER; -- Transportation
        topic_id15 INTEGER; -- Entertainment
        topic_id16 INTEGER; -- Holidays
        topic_id17 INTEGER; -- Animals
        topic_id18 INTEGER; -- News and Media
        topic_id19 INTEGER; -- Culture
        topic_id20 INTEGER; -- Future Plans
    BEGIN
        -- Select Topic IDs into variables
        SELECT id INTO topic_id1 FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id2 FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id3 FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id4 FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id5 FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id6 FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id7 FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id8 FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id9 FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id10 FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id11 FROM topics WHERE name = 'Technology' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id12 FROM topics WHERE name = 'Sports' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id13 FROM topics WHERE name = 'Environment' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id14 FROM topics WHERE name = 'Transportation' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id15 FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id16 FROM topics WHERE name = 'Holidays' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id17 FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id18 FROM topics WHERE name = 'News and Media' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id19 FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;
        SELECT id INTO topic_id20 FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;

-- Insert exercises
        INSERT INTO grammar_exercises (grammar_id, question_type, question, extension, answer, explanation, level,
                                       topic_id)
        VALUES

            -- =================================================================
            -- Grammar 70: Thì Tương Lai Đơn (Simple Future with will)
            -- =================================================================

            -- FILL_IN_THE_BLANK
            (70, 'FILL_IN_THE_BLANK', E'It''s cold. I _____ the window.', E'will close',
             E'It''s cold. I will close the window.', E'Dùng "will" cho một quyết định đưa ra ngay tại thời điểm nói.',
             'EASY', topic_id1),
            (70, 'FILL_IN_THE_BLANK', E'I think our team _____ the match.', E'will win',
             E'I think our team will win the match.',
             E'Dùng "will" cho một dự đoán (không có căn cứ chắc chắn) trong tương lai.', 'MEDIUM', topic_id12),
            (70, 'FILL_IN_THE_BLANK', E'Don''t worry, I _____ you with your project.', E'will help',
             E'Don''t worry, I will help you with your project.', E'Dùng "will" cho một lời hứa hoặc đề nghị giúp đỡ.',
             'HARD', topic_id6),

            -- REARRANGE
            (70, 'REARRANGE', E'you / call / I / tomorrow / will', NULL, E'I will call you tomorrow.',
             E'Sắp xếp các từ để tạo thành câu khẳng định với "will".', 'EASY', topic_id20),
            (70, 'REARRANGE', E'rain / it / heavily / probably / will / afternoon / this', NULL,
             E'It will probably rain heavily this afternoon.',
             E'Sắp xếp câu, lưu ý vị trí của trạng từ "probably" đứng sau "will".', 'MEDIUM', topic_id2),
            (70, 'REARRANGE', E'manager / the / be / won''t / meeting / at / the', NULL,
             E'The manager won''t be at the meeting.', E'Sắp xếp câu phủ định với "won''t" (will not).', 'HARD',
             topic_id9),

            -- COMPLETE_THE_SENTENCE
            (70, 'COMPLETE_THE_SENTENCE', E'She / be / 18 / next / year', NULL, E'She will be 18 next year.',
             E'Hoàn thành câu sử dụng "will be" cho một sự thật trong tương lai.', 'EASY', topic_id10),
            (70, 'COMPLETE_THE_SENTENCE', E'What time / train / arrive?', NULL, E'What time will the train arrive?',
             E'Hoàn thành câu hỏi với "Will + S + V?".', 'MEDIUM', topic_id14),
            (70, 'COMPLETE_THE_SENTENCE', E'They / not / agree / our / proposal', NULL,
             E'They will not agree to our proposal.', E'Hoàn thành câu phủ định "will not" (hoặc won''t).', 'HARD',
             topic_id9),

            -- REWRITE_THE_SENTENCE
            (70, 'REWRITE_THE_SENTENCE', E'I promise to finish the report by 5 PM.', E'I _____',
             E'I will finish the report by 5 PM.', E'Dùng "will" để diễn tả một lời hứa (promise).', 'EASY', topic_id6),
            (70, 'REWRITE_THE_SENTENCE', E'Do you have any predictions about the weather?', E'Do you think _____',
             E'Do you think it will rain?', E'Viết lại câu hỏi về dự đoán bằng "will".', 'MEDIUM', topic_id2),
            (70, 'REWRITE_THE_SENTENCE', E'He has decided to quit his job.', E'He _____', E'He will quit his job.',
             E'Dùng "will" để thông báo một quyết định (mặc dù "going to" cũng có thể dùng, "will" nhấn mạnh sự thông báo).',
             'HARD', topic_id20),

            -- =================================================================
            -- Grammar 71: Câu Bị Động (The Passive Voice)
            -- =================================================================

            -- FILL_IN_THE_BLANK
            (71, 'FILL_IN_THE_BLANK', E'This cake _____ by my mother.', E'was made',
             E'This cake was made by my mother.', E'Câu bị động thì Quá khứ đơn: S + was/were + V3/ed.', 'EASY',
             topic_id3),
            (71, 'FILL_IN_THE_BLANK', E'The new policy _____ next month.', E'will be announced',
             E'The new policy will be announced next month.', E'Câu bị động thì Tương lai đơn: S + will be + V3/ed.',
             'MEDIUM', topic_id18),
            (71, 'FILL_IN_THE_BLANK', E'The problem _____ by the engineers right now.', E'is being discussed',
             E'The problem is being discussed by the engineers right now.',
             E'Câu bị động thì Hiện tại tiếp diễn: S + am/is/are + being + V3/ed.', 'HARD', topic_id11),

            -- REARRANGE
            (71, 'REARRANGE', E'by / was / the / painted / Leonardo da Vinci / Mona Lisa', NULL,
             E'The Mona Lisa was painted by Leonardo da Vinci.', E'Sắp xếp câu bị động thì Quá khứ đơn.', 'EASY',
             topic_id19),
            (71, 'REARRANGE', E'must / the / finished / report / be / tomorrow / by', NULL,
             E'The report must be finished by tomorrow.',
             E'Sắp xếp câu bị động với động từ khuyết thiếu: S + modal verb + be + V3/ed.', 'MEDIUM', topic_id9),
            (71, 'REARRANGE', E'been / house / the / for / hasn''t / cleaned / weeks', NULL,
             E'The house hasn''t been cleaned for weeks.',
             E'Sắp xếp câu bị động thì Hiện tại hoàn thành (phủ định): S + have/has not + been + V3/ed.', 'HARD',
             topic_id1),

            -- COMPLETE_THE_SENTENCE
            (71, 'COMPLETE_THE_SENTENCE', E'My bike / steal / last night', NULL, E'My bike was stolen last night.',
             E'Hoàn thành câu bị động thì Quá khứ đơn.', 'EASY', topic_id14),
            (71, 'COMPLETE_THE_SENTENCE', E'English / speak / many countries', NULL,
             E'English is spoken in many countries.', E'Hoàn thành câu bị động thì Hiện tại đơn, diễn tả sự thật.',
             'MEDIUM', topic_id19),
            (71, 'COMPLETE_THE_SENTENCE', E'The new bridge / build / since / 2020', NULL,
             E'The new bridge has been built since 2020.', E'Hoàn thành câu bị động thì Hiện tại hoàn thành.', 'HARD',
             topic_id14),

            -- REWRITE_THE_SENTENCE
            (71, 'REWRITE_THE_SENTENCE', E'Someone cleans this room every day.', E'This room _____',
             E'This room is cleaned every day.', E'Chuyển từ chủ động (HTĐ) sang bị động (HTĐ).', 'EASY', topic_id1),
            (71, 'REWRITE_THE_SENTENCE', E'They are building a new hospital near the park.', E'A new hospital _____',
             E'A new hospital is being built near the park.', E'Chuyển từ chủ động (HTTD) sang bị động (HTTD).',
             'MEDIUM', topic_id8),
            (71, 'REWRITE_THE_SENTENCE', E'The company has offered him a new job.', E'He _____',
             E'He has been offered a new job by the company.',
             E'Chuyển từ chủ động (HTHT) sang bị động (HTHT) với 2 tân ngữ.', 'HARD', topic_id9),

            -- =================================================================
            -- Grammar 72: Động từ khuyết thiếu (Modal Verbs)
            -- =================================================================

            -- FILL_IN_THE_BLANK
            (72, 'FILL_IN_THE_BLANK', E'She _____ swim very fast.', E'can', E'She can swim very fast.',
             E'Dùng "can" để diễn tả khả năng ở hiện tại.', 'EASY', topic_id12),
            (72, 'FILL_IN_THE_BLANK', E'You _____ be quiet. The baby is sleeping.', E'must',
             E'You must be quiet. The baby is sleeping.', E'Dùng "must" để diễn tả sự bắt buộc.', 'MEDIUM', topic_id10),
            (72, 'FILL_IN_THE_BLANK', E'You look tired. You _____ go to bed early.', E'should',
             E'You look tired. You should go to bed early.', E'Dùng "should" để đưa ra lời khuyên.', 'HARD', topic_id8),

            -- REARRANGE
            (72, 'REARRANGE', E'I / use / may / your / please / phone / ?', NULL, E'May I use your phone, please?',
             E'Sắp xếp câu hỏi xin phép lịch sự dùng "May".', 'EASY', topic_id11),
            (72, 'REARRANGE', E'in / you / park / mustn''t / here / car / your', NULL,
             E'You mustn''t park your car in here.', E'Sắp xếp câu dùng "mustn''t" (cấm đoán).', 'MEDIUM', topic_id14),
            (72, 'REARRANGE', E'speak / he / five / he / couldn''t / was / English / when', NULL,
             E'He couldn''t speak English when he was five.', E'Sắp xếp câu dùng "couldn''t" (khả năng trong quá khứ).',
             'HARD', topic_id6),

            -- COMPLETE_THE_SENTENCE
            (72, 'COMPLETE_THE_SENTENCE', E'We / finish / homework / before / go / out', NULL,
             E'We must finish our homework before we go out.', E'Hoàn thành câu diễn tả sự bắt buộc (must).', 'EASY',
             topic_id6),
            (72, 'COMPLETE_THE_SENTENCE', E'You / not / eat / too much / junk food', NULL,
             E'You should not eat too much junk food.', E'Hoàn thành câu khuyên bảo (should not).', 'MEDIUM',
             topic_id3),
            (72, 'COMPLETE_THE_SENTENCE', E'She / might / come / party / later', NULL,
             E'She might come to the party later.',
             E'Hoàn thành câu diễn tả khả năng (không chắc chắn) trong tương lai (might).', 'HARD', topic_id15),

            -- REWRITE_THE_SENTENCE
            (72, 'REWRITE_THE_SENTENCE', E'It is possible for her to win the race.', E'She _____',
             E'She can win the race.', E'Viết lại câu dùng "can" để diễn tả khả năng (possible).', 'EASY', topic_id12),
            (72, 'REWRITE_THE_SENTENCE', E'You are not allowed to smoke here.', E'You _____',
             E'You mustn''t smoke here.', E'Viết lại câu dùng "mustn''t" (cấm đoán).', 'MEDIUM', topic_id8),
            (72, 'REWRITE_THE_SENTENCE', E'It''s a good idea to see a doctor.', E'You _____',
             E'You should see a doctor.', E'Viết lại câu dùng "should" (lời khuyên).', 'HARD', topic_id8),

            -- =================================================================
            -- Grammar 73: Mạo từ (a / an / the)
            -- =================================================================

            -- FILL_IN_THE_BLANK
            (73, 'FILL_IN_THE_BLANK', E'I have _____ cat and _____ dog.', E'a/a', E'I have a cat and a dog.',
             E'Dùng "a" trước danh từ đếm được số ít, bắt đầu bằng phụ âm, khi nhắc đến lần đầu.', 'EASY', topic_id17),
            (73, 'FILL_IN_THE_BLANK', E'She is _____ university student.', E'a', E'She is a university student.',
             E'Dùng "a" vì "university" bắt đầu bằng âm /j/ (phụ âm), dù viết là "u".', 'MEDIUM', topic_id6),
            (73, 'FILL_IN_THE_BLANK', E'_____ moon goes around _____ earth.', E'The/the',
             E'The moon goes around the earth.', E'Dùng "the" cho những vật thể là duy nhất (mặt trăng, trái đất).',
             'HARD', topic_id11),

            -- REARRANGE
            (73, 'REARRANGE', E'apple / a / day / an / keeps / doctor / away / the', NULL,
             E'An apple a day keeps the doctor away.',
             E'Sắp xếp thành ngữ, chú ý "an" (apple), "a" (day), "the" (doctor - khái niệm chung).', 'EASY', topic_id3),
            (73, 'REARRANGE', E'book / is / on / table / interesting / the / very / the', NULL,
             E'The book on the table is very interesting.',
             E'Sắp xếp câu, dùng "the" vì "book" đã được xác định (cuốn sách ở trên bàn).', 'MEDIUM', topic_id15),
            (73, 'REARRANGE', E'Mount Everest / highest / mountain / is / world / in / the / the', NULL,
             E'Mount Everest is the highest mountain in the world.',
             E'Sắp xếp câu. Dùng "the" trước so sánh nhất (highest) và vật thể duy nhất (world). Không dùng "the" trước tên ngọn núi.',
             'HARD', topic_id4),

            -- COMPLETE_THE_SENTENCE
            (73, 'COMPLETE_THE_SENTENCE', E'He / is / honest / man', NULL, E'He is an honest man.',
             E'Dùng "an" vì "honest" bắt đầu bằng âm câm "h", tính là nguyên âm /ɒ/.', 'EASY', topic_id9),
            (73, 'COMPLETE_THE_SENTENCE', E'I / need / buy / new / computer', NULL, E'I need to buy a new computer.',
             E'Dùng "a" khi nhắc đến một vật (computer) chung chung, lần đầu.', 'MEDIUM', topic_id11),
            (73, 'COMPLETE_THE_SENTENCE', E'He / live / small / village / in / countryside', NULL,
             E'He lives in a small village in the countryside.',
             E'Dùng "a" (small village - lần đầu) và "the" (countryside - khái niệm quen thuộc, xác định).', 'HARD',
             topic_id10),

            -- REWRITE_THE_SENTENCE
            (73, 'REWRITE_THE_SENTENCE', E'I saw one dog. The dog was friendly.', E'I saw _____',
             E'I saw a dog. The dog was friendly.', E'Dùng "a" cho lần nhắc đầu tiên và "the" cho lần nhắc thứ hai.',
             'EASY', topic_id17),
            (73, 'REWRITE_THE_SENTENCE', E'His father works as an engineer.', E'His father is _____',
             E'His father is an engineer.', E'Dùng "an" trước một nghề nghiệp bắt đầu bằng nguyên âm.', 'MEDIUM',
             topic_id9),
            (73, 'REWRITE_THE_SENTENCE', E'We ate at a restaurant. The restaurant was expensive.',
             E'_____ restaurant we ate at was expensive.', E'The restaurant we ate at was expensive.',
             E'Dùng "the" vì nhà hàng đã được xác định (cái mà chúng ta đã ăn).', 'HARD', topic_id3),

            -- =================================================================
            -- Grammar 74: Giới từ chỉ thời gian (Prepositions of Time)
            -- =================================================================

            -- FILL_IN_THE_BLANK
            (74, 'FILL_IN_THE_BLANK', E'The class starts _____ 9 AM.', E'at', E'The class starts at 9 AM.',
             E'Dùng "at" cho giờ cụ thể.', 'EASY', topic_id6),
            (74, 'FILL_IN_THE_BLANK', E'My birthday is _____ July.', E'in', E'My birthday is in July.',
             E'Dùng "in" cho tháng.', 'MEDIUM', topic_id10),
            (74, 'FILL_IN_THE_BLANK', E'We will have a big party _____ New Year''s Eve.', E'on',
             E'We will have a big party on New Year''s Eve.', E'Dùng "on" cho một ngày cụ thể (Đêm giao thừa).', 'HARD',
             topic_id16),

            -- REARRANGE
            (74, 'REARRANGE', E'I / go / supermarket / on / usually / the / Saturday', NULL,
             E'I usually go to the supermarket on Saturday.', E'Sắp xếp câu, dùng "on" cho ngày trong tuần.', 'EASY',
             topic_id5),
            (74, 'REARRANGE', E'born / was / 1990 / my / brother / in', NULL, E'My brother was born in 1990.',
             E'Sắp xếp câu, dùng "in" cho năm.', 'MEDIUM', topic_id10),
            (74, 'REARRANGE', E'at / wake / 6 o''clock / I / morning / the / in / up', NULL,
             E'I wake up at 6 o''clock in the morning.',
             E'Sắp xếp câu, dùng "at" cho giờ và "in" cho buổi (in the morning).', 'HARD', topic_id1),

            -- COMPLETE_THE_SENTENCE
            (74, 'COMPLETE_THE_SENTENCE', E'The movie / start / 8 PM', NULL, E'The movie will start at 8 PM.',
             E'Hoàn thành câu, dùng "at" cho giờ.', 'EASY', topic_id15),
            (74, 'COMPLETE_THE_SENTENCE', E'He / always / read / books / night', NULL,
             E'He always reads books at night.', E'Hoàn thành câu, dùng "at night" (trường hợp đặc biệt).', 'MEDIUM',
             topic_id7),
            (74, 'COMPLETE_THE_SENTENCE', E'The meeting / is / Friday / morning', NULL,
             E'The meeting is on Friday morning.',
             E'Hoàn thành câu, dùng "on" khi có cả ngày (Friday) và buổi (morning).', 'HARD', topic_id9),

            -- REWRITE_THE_SENTENCE
            (74, 'REWRITE_THE_SENTENCE', E'The festival happens in December.', E'The festival is _____',
             E'The festival is in December.', E'Sử dụng "in" cho tháng.', 'EASY', topic_id16),
            (74, 'REWRITE_THE_SENTENCE', E'The store is open from 8 AM to 9 PM.',
             E'The store opens _____ 8 AM and closes _____ 9 PM.', E'The store opens at 8 AM and closes at 9 PM.',
             E'Viết lại câu, sử dụng "at" cho các mốc thời gian cụ thể.', 'MEDIUM', topic_id5),
            (74, 'REWRITE_THE_SENTENCE', E'I''ll see you on Christmas Day.', E'I''ll see you _____',
             E'I''ll see you on Christmas Day.',
             E'Dùng "on" cho ngày lễ cụ thể (Christmas Day), phân biệt với "at Christmas" (dịp lễ).', 'HARD',
             topic_id16);

-- Insert exercises
        INSERT INTO grammar_exercises (grammar_id, question_type, question, extension, answer, explanation, level,
                                       topic_id)
        VALUES

            -- =================================================================
            -- Grammar 70: Thì Tương Lai Đơn (Simple Future with will) (36 sentences)
            -- =================================================================

            -- FILL_IN_THE_BLANK (EASY)
            (70, 'FILL_IN_THE_BLANK', E'The phone is ringing. I _____ it.', E'will answer',
             E'The phone is ringing. I will answer it.', E'Dùng "will" cho quyết định tức thời.', 'EASY', topic_id1),
            (70, 'FILL_IN_THE_BLANK', E'I promise I _____ tell anyone.', E'will not',
             E'I promise I will not tell anyone.', E'Dùng "will not" (won''t) cho một lời hứa.', 'EASY', topic_id10),
            (70, 'FILL_IN_THE_BLANK', E'He _____ be here tomorrow.', E'will be', E'He will be here tomorrow.',
             E'Dùng "will" cho một sự kiện trong tương lai.', 'EASY', topic_id20),

            -- FILL_IN_THE_BLANK (MEDIUM)
            (70, 'FILL_IN_THE_BLANK', E'I''m not sure, but maybe we _____ to Japan next year.', E'will travel',
             E'I''m not sure, but maybe we will travel to Japan next year.',
             E'Dùng "will" cho một dự đoán không chắc chắn (maybe).', 'MEDIUM', topic_id4),
            (70, 'FILL_IN_THE_BLANK', E'That bag looks heavy. I _____ you carry it.', E'will help',
             E'That bag looks heavy. I will help you carry it.', E'Dùng "will" cho một lời đề nghị giúp đỡ.', 'MEDIUM',
             topic_id5),
            (70, 'FILL_IN_THE_BLANK', E'Do you think they _____ the new proposal?', E'will accept',
             E'Do you think they will accept the new proposal?', E'Dùng "will" trong câu hỏi dự đoán (think).',
             'MEDIUM', topic_id9),

            -- FILL_IN_THE_BLANK (HARD)
            (70, 'FILL_IN_THE_BLANK', E'The government _____ new regulations to protect the environment.',
             E'will implement', E'The government will implement new regulations to protect the environment.',
             E'Dùng "will" để thông báo một kế hoạch hoặc quyết định chính thức.', 'HARD', topic_id13),
            (70, 'FILL_IN_THE_BLANK', E'If you study hard, you _____ the exam.', E'will pass',
             E'If you study hard, you will pass the exam.',
             E'Dùng "will" trong mệnh đề chính của câu điều kiện loại 1.', 'HARD', topic_id6),
            (70, 'FILL_IN_THE_BLANK', E'I''m afraid the technology _____ obsolete in a few years.', E'will become',
             E'I''m afraid the technology will become obsolete in a few years.',
             E'Dùng "will" cho một dự đoán dựa trên quan điểm (I''m afraid).', 'HARD', topic_id11),

            -- REARRANGE (EASY)
            (70, 'REARRANGE', E'go / I / to / supermarket / the / will / later', NULL,
             E'I will go to the supermarket later.', E'Sắp xếp câu khẳng định với "will".', 'EASY', topic_id5),
            (70, 'REARRANGE', E'tomorrow / sunny / be / it / will', NULL, E'It will be sunny tomorrow.',
             E'Sắp xếp câu dự đoán thời tiết.', 'EASY', topic_id2),
            (70, 'REARRANGE', E'not / come / party / she / will / the / to', NULL, E'She will not come to the party.',
             E'Sắp xếp câu phủ định với "will not".', 'EASY', topic_id15),

            -- REARRANGE (MEDIUM)
            (70, 'REARRANGE', E'you / what / do / weekend / will / the / on / ?', NULL,
             E'What will you do on the weekend?', E'Sắp xếp câu hỏi Wh- với "will".', 'MEDIUM', topic_id7),
            (70, 'REARRANGE', E'believe / I / win / our / team / championship / the / will', NULL,
             E'I believe our team will win the championship.', E'Sắp xếp câu dự đoán có "believe".', 'MEDIUM',
             topic_id12),
            (70, 'REARRANGE', E'flight / be / the / delayed / probably / will / due / storm / to / the', NULL,
             E'The flight will probably be delayed due to the storm.',
             E'Sắp xếp câu, lưu ý vị trí của "probably" sau "will" và trước "be".', 'MEDIUM', topic_id4),

            -- REARRANGE (HARD)
            (70, 'REARRANGE', E'company / new / launch / a / product / next / will / quarter / the', NULL,
             E'The company will launch a new product next quarter.', E'Sắp xếp câu thông báo kế hoạch tương lai.',
             'HARD', topic_id9),
            (70, 'REARRANGE', E'won''t / I / you / I / unless / promise / help / me / help', NULL,
             E'I won''t help you unless you promise to help me.', E'Sắp xếp câu phức sử dụng "won''t" và "unless".',
             'HARD', topic_id20),
            (70, 'REARRANGE', E'future / in / people / live / Mars / perhaps / on / will / the', NULL,
             E'Perhaps people will live on Mars in the future.', E'Sắp xếp câu dự đoán không chắc chắn (perhaps).',
             'HARD', topic_id11),

            -- COMPLETE_THE_SENTENCE (EASY)
            (70, 'COMPLETE_THE_SENTENCE', E'I / tired / I / go / bed', NULL, E'I am tired. I will go to bed.',
             E'Hoàn thành câu, dùng "will" cho quyết định tức thời.', 'EASY', topic_id1),
            (70, 'COMPLETE_THE_SENTENCE', E'We / have / pizza / dinner', NULL, E'We will have pizza for dinner.',
             E'Hoàn thành câu, dùng "will" cho quyết định về bữa ăn.', 'EASY', topic_id3),
            (70, 'COMPLETE_THE_SENTENCE', E'He / call / you / back', NULL, E'He will call you back.',
             E'Hoàn thành câu, dùng "will" cho lời hứa hẹn.', 'EASY', topic_id10),

            -- COMPLETE_THE_SENTENCE (MEDIUM)
            (70, 'COMPLETE_THE_SENTENCE', E'They / probably / arrive / late / tonight', NULL,
             E'They will probably arrive late tonight.', E'Hoàn thành câu dự đoán với "probably".', 'MEDIUM',
             topic_id14),
            (70, 'COMPLETE_THE_SENTENCE', E'I / not / buy / that / car / expensive', NULL,
             E'I will not buy that car. It is too expensive.', E'Hoàn thành câu phủ định "will not".', 'MEDIUM',
             topic_id5),
            (70, 'COMPLETE_THE_SENTENCE', E'When / you / finish / homework?', NULL,
             E'When will you finish your homework?', E'Hoàn thành câu hỏi Wh- với "will".', 'MEDIUM', topic_id6),

            -- COMPLETE_THE_SENTENCE (HARD)
            (70, 'COMPLETE_THE_SENTENCE', E'The / new / medicine / hopefully / cure / disease', NULL,
             E'The new medicine will hopefully cure the disease.', E'Hoàn thành câu dự đoán với hy vọng (hopefully).',
             'HARD', topic_id8),
            (70, 'COMPLETE_THE_SENTENCE', E'If / we / not / protect / environment / problems / get / worse', NULL,
             E'If we do not protect the environment, the problems will get worse.', E'Hoàn thành câu điều kiện loại 1.',
             'HARD', topic_id13),
            (70, 'COMPLETE_THE_SENTENCE', E'The / CEO / make / announcement / tomorrow / morning', NULL,
             E'The CEO will make an announcement tomorrow morning.',
             E'Hoàn thành câu về một sự kiện đã được lên lịch (nhưng dùng will mang tính thông báo).', 'HARD',
             topic_id18),

            -- REWRITE_THE_SENTENCE (EASY)
            (70, 'REWRITE_THE_SENTENCE', E'It''s a promise that I will be on time.', E'I promise _____',
             E'I promise I will be on time.', E'Viết lại câu nhấn mạnh lời hứa.', 'EASY', topic_id1),
            (70, 'REWRITE_THE_SENTENCE', E'I decide to have a coffee.', E'I think _____',
             E'I think I will have a coffee.', E'Viết lại câu thể hiện quyết định tức thời.', 'EASY', topic_id3),
            (70, 'REWRITE_THE_SENTENCE', E'They plan to visit their parents next week.', E'They _____',
             E'They will visit their parents next week.',
             E'Viết lại câu dùng "will" (mặc dù "going to" cũng phổ biến).', 'EASY', topic_id10),

            -- REWRITE_THE_SENTENCE (MEDIUM)
            (70, 'REWRITE_THE_SENTENCE', E'I predict a storm is coming.', E'I think _____',
             E'I think it will rain soon.', E'Viết lại câu dự đoán (predict).', 'MEDIUM', topic_id2),
            (70, 'REWRITE_THE_SENTENCE', E'Would you like me to open the door?', E'_____ I open the door for you?',
             E'Shall I open the door for you?', E'Dùng "Shall I...?" (tương tự will) cho lời đề nghị.', 'MEDIUM',
             topic_id1),
            (70, 'REWRITE_THE_SENTENCE', E'It is certain that he won''t accept the offer.', E'He certainly _____',
             E'He certainly won''t accept the offer.', E'Viết lại câu khẳng định sự chắc chắn (certain) với "won''t".',
             'MEDIUM', topic_id9),

            -- REWRITE_THE_SENTENCE (HARD)
            (70, 'REWRITE_THE_SENTENCE', E'He refuses to listen to my advice.', E'He _____',
             E'He won''t listen to my advice.',
             E'Dùng "won''t" (will not) để diễn tả sự từ chối (refuse) hoặc một thói quen cố hữu.', 'HARD', topic_id8),
            (70, 'REWRITE_THE_SENTENCE', E'The company''s spokesperson is scheduled to give a statement.',
             E'The spokesperson _____', E'The spokesperson will give a statement.',
             E'Viết lại câu dùng "will" để thông báo một sự kiện trong lịch trình.', 'HARD', topic_id18),
            (70, 'REWRITE_THE_SENTENCE', E'We will face serious consequences if the ice caps melt.',
             E'If the ice caps melt, _____', E'If the ice caps melt, we will face serious consequences.',
             E'Viết lại câu điều kiện loại 1, đảo mệnh đề.', 'HARD', topic_id13),

            -- =================================================================
            -- Grammar 71: Câu Bị Động (The Passive Voice) (36 sentences)
            -- =================================================================

            -- FILL_IN_THE_BLANK (EASY)
            (71, 'FILL_IN_THE_BLANK', E'The windows _____ every week.', E'are cleaned',
             E'The windows are cleaned every week.', E'Bị động thì Hiện tại đơn (S + am/is/are + V3/ed).', 'EASY',
             topic_id1),
            (71, 'FILL_IN_THE_BLANK', E'This book _____ by a famous author.', E'was written',
             E'This book was written by a famous author.', E'Bị động thì Quá khứ đơn (S + was/were + V3/ed).', 'EASY',
             topic_id15),
            (71, 'FILL_IN_THE_BLANK', E'The food _____ by the chef now.', E'is being prepared',
             E'The food is being prepared by the chef now.',
             E'Bị động thì Hiện tại tiếp diễn (S + is + being + V3/ed).', 'EASY', topic_id3),

            -- FILL_IN_THE_BLANK (MEDIUM)
            (71, 'FILL_IN_THE_BLANK', E'The package _____ tomorrow.', E'will be delivered',
             E'The package will be delivered tomorrow.', E'Bị động thì Tương lai đơn (S + will be + V3/ed).', 'MEDIUM',
             topic_id5),
            (71, 'FILL_IN_THE_BLANK', E'My wallet _____ while I was on the bus.', E'was stolen',
             E'My wallet was stolen while I was on the bus.', E'Bị động thì Quá khứ đơn.', 'MEDIUM', topic_id14),
            (71, 'FILL_IN_THE_BLANK', E'The results _____ yet.', E'have not been announced',
             E'The results have not been announced yet.', E'Bị động thì Hiện tại hoàn thành (phủ định).', 'MEDIUM',
             topic_id6),

            -- FILL_IN_THE_BLANK (HARD)
            (71, 'FILL_IN_THE_BLANK', E'The project _____ by the end of next month.', E'will have been completed',
             E'The project will have been completed by the end of next month.',
             E'Bị động thì Tương lai hoàn thành (S + will have been + V3/ed).', 'HARD', topic_id9),
            (71, 'FILL_IN_THE_BLANK', E'When I arrived, the presentation _____ by the manager.', E'was being given',
             E'When I arrived, the presentation was being given by the manager.',
             E'Bị động thì Quá khứ tiếp diễn (S + was + being + V3/ed).', 'HARD', topic_id9),
            (71, 'FILL_IN_THE_BLANK', E'This system _____ for security flaws regularly.', E'must be checked',
             E'This system must be checked for security flaws regularly.',
             E'Bị động với Động từ khuyết thiếu (S + must be + V3/ed).', 'HARD', topic_id11),

            -- REARRANGE (EASY)
            (71, 'REARRANGE', E'cat / the / fed / was / morning / this', NULL, E'The cat was fed this morning.',
             E'Sắp xếp câu bị động thì Quá khứ đơn.', 'EASY', topic_id17),
            (71, 'REARRANGE', E'house / built / was / the / 1990 / in', NULL, E'The house was built in 1990.',
             E'Sắp xếp câu bị động thì Quá khứ đơn.', 'EASY', topic_id10),
            (71, 'REARRANGE', E'is / dinner / cooked / now / being', NULL, E'Dinner is being cooked now.',
             E'Sắp xếp câu bị động thì Hiện tại tiếp diễn.', 'EASY', topic_id3),

            -- REARRANGE (MEDIUM)
            (71, 'REARRANGE', E'game / the / will / cancelled / be / if / rains / it', NULL,
             E'The game will be cancelled if it rains.', E'Sắp xếp câu bị động (Tương lai đơn) trong câu điều kiện.',
             'MEDIUM', topic_id12),
            (71, 'REARRANGE', E'English / spoken / is / world / the / over / all', NULL,
             E'English is spoken all over the world.', E'Sắp xếp câu bị động thì Hiện tại đơn.', 'MEDIUM', topic_id19),
            (71, 'REARRANGE', E'car / my / repaired / being / is / moment / the / at', NULL,
             E'My car is being repaired at the moment.', E'Sắp xếp câu bị động thì Hiện tại tiếp diễn.', 'MEDIUM',
             topic_id14),

            -- REARRANGE (HARD)
            (71, 'REARRANGE', E'information / be / stored / must / securely / the', NULL,
             E'The information must be stored securely.', E'Sắp xếp câu bị động với "must".', 'HARD', topic_id11),
            (71, 'REARRANGE', E'been / flight / our / has / delayed / just', NULL, E'Our flight has just been delayed.',
             E'Sắp xếp câu bị động thì Hiện tại hoàn thành (với "just").', 'HARD', topic_id4),
            (71, 'REARRANGE', E'the / given / a / prize / winner / was / big', NULL,
             E'The winner was given a big prize.',
             E'Sắp xếp câu bị động với 2 tân ngữ (tân ngữ gián tiếp làm chủ ngữ).', 'HARD', topic_id15),

            -- COMPLETE_THE_SENTENCE (EASY)
            (71, 'COMPLETE_THE_SENTENCE', E'The / letter / send / yesterday', NULL, E'The letter was sent yesterday.',
             E'Hoàn thành câu bị động thì Quá khứ đơn.', 'EASY', topic_id18),
            (71, 'COMPLETE_THE_SENTENCE', E'Rice / grow / Vietnam', NULL, E'Rice is grown in Vietnam.',
             E'Hoàn thành câu bị động thì Hiện tại đơn (sự thật).', 'EASY', topic_id19),
            (71, 'COMPLETE_THE_SENTENCE', E'The / movie / show / tomorrow', NULL, E'The movie will be shown tomorrow.',
             E'Hoàn thành câu bị động thì Tương lai đơn.', 'EASY', topic_id15),

            -- COMPLETE_THE_SENTENCE (MEDIUM)
            (71, 'COMPLETE_THE_SENTENCE', E'My / keys / cannot / find', NULL, E'My keys cannot be found.',
             E'Hoàn thành câu bị động với "cannot".', 'MEDIUM', topic_id1),
            (71, 'COMPLETE_THE_SENTENCE', E'The / bridge / damage / storm / last night', NULL,
             E'The bridge was damaged by the storm last night.', E'Hoàn thành câu bị động thì Quá khứ đơn (có "by").',
             'MEDIUM', topic_id2),
            (71, 'COMPLETE_THE_SENTENCE', E'These / computers / make / China', NULL,
             E'These computers are made in China.', E'Hoàn thành câu bị động thì Hiện tại đơn.', 'MEDIUM', topic_id11),

            -- COMPLETE_THE_SENTENCE (HARD)
            (71, 'COMPLETE_THE_SENTENCE', E'The / patient / take / hospital / now', NULL,
             E'The patient is being taken to the hospital now.', E'Hoàn thành câu bị động thì Hiện tại tiếp diễn.',
             'HARD', topic_id8),
            (71, 'COMPLETE_THE_SENTENCE', E'The / law / should / change / long time ago', NULL,
             E'The law should have been changed a long time ago.', E'Hoàn thành câu bị động với "should have + V3/ed".',
             'HARD', topic_id18),
            (71, 'COMPLETE_THE_SENTENCE', E'He / report / see / at / crime scene', NULL,
             E'He was reported to have been seen at the crime scene.',
             E'Hoàn thành câu bị động dạng phức (It was reported that...).', 'HARD', topic_id18),

            -- REWRITE_THE_SENTENCE (EASY)
            (71, 'REWRITE_THE_SENTENCE', E'My father built this house.', E'This house _____',
             E'This house was built by my father.', E'Chuyển từ chủ động (QKĐ) sang bị động (QKĐ).', 'EASY',
             topic_id10),
            (71, 'REWRITE_THE_SENTENCE', E'They sell tickets at the counter.', E'Tickets _____',
             E'Tickets are sold at the counter.', E'Chuyển từ chủ động (HTĐ) sang bị động (HTĐ).', 'EASY', topic_id5),
            (71, 'REWRITE_THE_SENTENCE', E'The cat is chasing the mouse.', E'The mouse _____',
             E'The mouse is being chased by the cat.', E'Chuyển từ chủ động (HTTD) sang bị động (HTTD).', 'EASY',
             topic_id17),

            -- REWRITE_THE_SENTENCE (MEDIUM)
            (71, 'REWRITE_THE_SENTENCE', E'Someone has stolen my passport.', E'My passport _____',
             E'My passport has been stolen.', E'Chuyển từ chủ động (HTHT) sang bị động (HTHT).', 'MEDIUM', topic_id4),
            (71, 'REWRITE_THE_SENTENCE', E'You must wear a helmet.', E'A helmet _____', E'A helmet must be worn.',
             E'Chuyển từ chủ động (Modal verb) sang bị động.', 'MEDIUM', topic_id14),
            (71, 'REWRITE_THE_SENTENCE', E'They were painting the walls when I arrived.', E'The walls _____',
             E'The walls were being painted when I arrived.', E'Chuyển từ chủ động (QKTD) sang bị động (QKTD).',
             'MEDIUM', topic_id1),

            -- REWRITE_THE_SENTENCE (HARD)
            (71, 'REWRITE_THE_SENTENCE', E'They gave the employees a bonus.', E'The employees _____',
             E'The employees were given a bonus.',
             E'Chuyển sang bị động, dùng tân ngữ gián tiếp (employees) làm chủ ngữ.', 'HARD', topic_id9),
            (71, 'REWRITE_THE_SENTENCE', E'They believe that he is a good doctor.', E'He _____',
             E'He is believed to be a good doctor.', E'Chuyển câu bị động dạng "S + be + V3/ed + to V".', 'HARD',
             topic_id8),
            (71, 'REWRITE_THE_SENTENCE', E'They are going to build a new airport.', E'A new airport _____',
             E'A new airport is going to be built.', E'Chuyển câu bị động với "be going to".', 'HARD', topic_id14),

            -- =================================================================
            -- Grammar 72: Động từ khuyết thiếu (Modal Verbs) (36 sentences)
            -- =================================================================

            -- FILL_IN_THE_BLANK (EASY)
            (72, 'FILL_IN_THE_BLANK', E'_____ I borrow your pen?', E'Can', E'Can I borrow your pen?',
             E'Dùng "Can" để xin phép.', 'EASY', topic_id6),
            (72, 'FILL_IN_THE_BLANK', E'He _____ run very fast when he was young.', E'could',
             E'He could run very fast when he was young.', E'Dùng "could" cho khả năng trong quá khứ.', 'EASY',
             topic_id12),
            (72, 'FILL_IN_THE_BLANK', E'You _____ touch the animals in the zoo.', E'mustn''t',
             E'You mustn''t touch the animals in the zoo.', E'Dùng "mustn''t" (cấm đoán).', 'EASY', topic_id17),

            -- FILL_IN_THE_BLANK (MEDIUM)
            (72, 'FILL_IN_THE_BLANK', E'It _____ rain later. The sky is very dark.', E'may',
             E'It may rain later. The sky is very dark.', E'Dùng "may" (hoặc might) cho dự đoán (có thể xảy ra).',
             'MEDIUM', topic_id2),
            (72, 'FILL_IN_THE_BLANK', E'You _____ eat more vegetables. It''s good for you.', E'should',
             E'You should eat more vegetables. It''s good for you.', E'Dùng "should" cho lời khuyên.', 'MEDIUM',
             topic_id8),
            (72, 'FILL_IN_THE_BLANK', E'We _____ be at the airport by 7 PM.', E'have to',
             E'We have to be at the airport by 7 PM.', E'Dùng "have to" (tương tự must) cho sự bắt buộc từ bên ngoài.',
             'MEDIUM', topic_id4),

            -- FILL_IN_THE_BLANK (HARD)
            (72, 'FILL_IN_THE_BLANK', E'You _____ have told me sooner. Now it''s too late.', E'should',
             E'You should have told me sooner. Now it''s too late.',
             E'Dùng "should have + V3" (lẽ ra nên) để chỉ trích/hối tiếc trong quá khứ.', 'HARD', topic_id18),
            (72, 'FILL_IN_THE_BLANK', E'She _____ be at home. Her lights are off.', E'can''t',
             E'She can''t be at home. Her lights are off.', E'Dùng "can''t" cho suy đoán chắc chắn (không thể nào).',
             'HARD', topic_id10),
            (72, 'FILL_IN_THE_BLANK', E'He _____ be tired. He has been working for 12 hours.', E'must',
             E'He must be tired. He has been working for 12 hours.',
             E'Dùng "must" cho suy đoán logic, chắc chắn (ắt hẳn là).', 'HARD', topic_id9),

            -- REARRANGE (EASY)
            (72, 'REARRANGE', E'swim / cannot / I', NULL, E'I cannot swim.', E'Sắp xếp câu phủ định với "cannot".',
             'EASY', topic_id12),
            (72, 'REARRANGE', E'you / help / I / can / ?', NULL, E'Can I help you?',
             E'Sắp xếp câu hỏi đề nghị giúp đỡ.', 'EASY', topic_id5),
            (72, 'REARRANGE', E'must / homework / do / your / you', NULL, E'You must do your homework.',
             E'Sắp xếp câu bắt buộc (must).', 'EASY', topic_id6),

            -- REARRANGE (MEDIUM)
            (72, 'REARRANGE', E'should / you / doctor / a / see', NULL, E'You should see a doctor.',
             E'Sắp xếp câu khuyên bảo (should).', 'MEDIUM', topic_id8),
            (72, 'REARRANGE', E'I / please / window / open / may / the / ?', NULL, E'May I open the window, please?',
             E'Sắp xếp câu xin phép lịch sự (May I).', 'MEDIUM', topic_id1),
            (72, 'REARRANGE', E'when / was / I / five / couldn''t / I / read', NULL,
             E'I couldn''t read when I was five.', E'Sắp xếp câu phủ định (couldn''t) trong quá khứ.', 'MEDIUM',
             topic_id6),

            -- REARRANGE (HARD)
            (72, 'REARRANGE', E'have / you / passport / show / your / must', NULL, E'You must show your passport.',
             E'Sắp xếp câu bắt buộc (must) ở sân bay.', 'HARD', topic_id4),
            (72, 'REARRANGE', E'to / don''t / work / we / go / have / tomorrow', NULL,
             E'We don''t have to go to work tomorrow.', E'Sắp xếp câu (don''t have to - không cần thiết).', 'HARD',
             topic_id16),
            (72, 'REARRANGE', E'home / she / stayed / might / have / yesterday', NULL,
             E'She might have stayed home yesterday.', E'Sắp xếp câu phỏng đoán (might have + V3) trong quá khứ.',
             'HARD', topic_id10),

            -- COMPLETE_THE_SENTENCE (EASY)
            (72, 'COMPLETE_THE_SENTENCE', E'He / play / guitar', NULL, E'He can play the guitar.',
             E'Hoàn thành câu chỉ khả năng (can).', 'EASY', topic_id7),
            (72, 'COMPLETE_THE_SENTENCE', E'It / rain / today', NULL, E'It might rain today.',
             E'Hoàn thành câu dự đoán (might).', 'EASY', topic_id2),
            (72, 'COMPLETE_THE_SENTENCE', E'We / hurry / late', NULL, E'We must hurry. We are late.',
             E'Hoàn thành câu bắt buộc (must).', 'EASY', topic_id14),

            -- COMPLETE_THE_SENTENCE (MEDIUM)
            (72, 'COMPLETE_THE_SENTENCE', E'You / not / smoke / hospital', NULL, E'You mustn''t smoke in the hospital.',
             E'Hoàn thành câu cấm đoán (mustn''t).', 'MEDIUM', topic_id8),
            (72, 'COMPLETE_THE_SENTENCE', E'She / speak / French / fluently', NULL, E'She can speak French fluently.',
             E'Hoàn thành câu chỉ khả năng (can).', 'MEDIUM', topic_id19),
            (72, 'COMPLETE_THE_SENTENCE', E'You / be / joking!', NULL, E'You must be joking!',
             E'Hoàn thành câu suy đoán (must be).', 'MEDIUM', topic_id18),

            -- COMPLETE_THE_SENTENCE (HARD)
            (72, 'COMPLETE_THE_SENTENCE', E'He / forgotten / keys / (maybe)', NULL, E'He may have forgotten the keys.',
             E'Hoàn thành câu dự đoán (may have + V3) trong quá khứ.', 'HARD', topic_id1),
            (72, 'COMPLETE_THE_SENTENCE', E'You / not / need / buy / milk (not necessary)', NULL,
             E'You don''t have to buy milk.', E'Hoàn thành câu (don''t have to - không cần thiết).', 'HARD', topic_id3),
            (72, 'COMPLETE_THE_SENTENCE', E'We / ought / help / environment / more', NULL,
             E'We ought to help the environment more.', E'Hoàn thành câu khuyên (ought to = should).', 'HARD',
             topic_id13),

            -- REWRITE_THE_SENTENCE (EASY)
            (72, 'REWRITE_THE_SENTENCE', E'It is necessary to stop here.', E'You _____', E'You must stop here.',
             E'Viết lại câu dùng "must" (necessary).', 'EASY', topic_id14),
            (72, 'REWRITE_THE_SENTENCE', E'I know how to ride a bike.', E'I _____', E'I can ride a bike.',
             E'Viết lại câu dùng "can" (know how to).', 'EASY', topic_id12),
            (72, 'REWRITE_THE_SENTENCE', E'Is it okay if I sit here?', E'_____ I sit here?', E'Can I sit here?',
             E'Viết lại câu xin phép dùng "Can".', 'EASY', topic_id15),

            -- REWRITE_THE_SENTENCE (MEDIUM)
            (72, 'REWRITE_THE_SENTENCE', E'It is forbidden to talk in the library.', E'You _____',
             E'You mustn''t talk in the library.', E'Viết lại câu cấm đoán (forbidden) dùng "mustn''t".', 'MEDIUM',
             topic_id6),
            (72, 'REWRITE_THE_SENTENCE', E'It''s a good idea to drink water.', E'You _____', E'You should drink water.',
             E'Viết lại câu khuyên (good idea) dùng "should".', 'MEDIUM', topic_id8),
            (72, 'REWRITE_THE_SENTENCE', E'Perhaps she is sick.', E'She _____', E'She might be sick.',
             E'Viết lại câu dự đoán (perhaps) dùng "might".', 'MEDIUM', topic_id8),

            -- REWRITE_THE_SENTENCE (HARD)
            (72, 'REWRITE_THE_SENTENCE', E'I''m sure he didn''t steal the money.', E'He _____',
             E'He can''t have stolen the money.',
             E'Viết lại câu suy đoán chắc chắn (phủ định) trong quá khứ (can''t have + V3).', 'HARD', topic_id18),
            (72, 'REWRITE_THE_SENTENCE', E'It wasn''t necessary for you to wait.', E'You _____',
             E'You didn''t have to wait.', E'Viết lại câu (không cần thiết) trong quá khứ (didn''t have to).', 'HARD',
             topic_id1),
            (72, 'REWRITE_THE_SENTENCE', E'I advise you to update the software.', E'You _____',
             E'You should update the software.', E'Viết lại câu khuyên (advise) dùng "should".', 'HARD', topic_id11),

            -- =================================================================
            -- Grammar 73: Mạo từ (a / an / the) (36 sentences)
            -- =================================================================

            -- FILL_IN_THE_BLANK (EASY)
            (73, 'FILL_IN_THE_BLANK', E'I need _____ pen.', E'a', E'I need a pen.',
             E'Dùng "a" khi nói chung chung, chưa xác định.', 'EASY', topic_id6),
            (73, 'FILL_IN_THE_BLANK', E'She ate _____ apple.', E'an', E'She ate an apple.',
             E'Dùng "an" trước danh từ bắt đầu bằng nguyên âm (apple).', 'EASY', topic_id3),
            (73, 'FILL_IN_THE_BLANK', E'I saw _____ new movie last night.', E'a', E'I saw a new movie last night.',
             E'Dùng "a" khi nhắc đến lần đầu.', 'EASY', topic_id15),

            -- FILL_IN_THE_BLANK (MEDIUM)
            (73, 'FILL_IN_THE_BLANK', E'_____ man you met yesterday is my teacher.', E'The',
             E'The man you met yesterday is my teacher.',
             E'Dùng "the" vì "man" đã được xác định (người mà bạn gặp hôm qua).', 'MEDIUM', topic_id9),
            (73, 'FILL_IN_THE_BLANK', E'He works as _____ engineer.', E'an', E'He works as an engineer.',
             E'Dùng "an" trước tên nghề nghiệp bắt đầu bằng nguyên âm (engineer).', 'MEDIUM', topic_id9),
            (73, 'FILL_IN_THE_BLANK', E'We live in _____ small apartment.', E'a', E'We live in a small apartment.',
             E'Dùng "a" khi giới thiệu (lần đầu).', 'MEDIUM', topic_id10),

            -- FILL_IN_THE_BLANK (HARD)
            (73, 'FILL_IN_THE_BLANK', E'_____ rich should help _____ poor.', E'The/the',
             E'The rich should help the poor.', E'Dùng "The + adj" để chỉ một nhóm người.', 'HARD', topic_id19),
            (73, 'FILL_IN_THE_BLANK', E'_____ Amazon is _____ longest river in the world.', E'The/the',
             E'The Amazon is the longest river in the world.',
             E'Dùng "the" trước tên sông (Amazon) và so sánh nhất (longest).', 'HARD', topic_id13),
            (73, 'FILL_IN_THE_BLANK', E'I go to _____ school by bus.', E'NULL', E'I go to school by bus.',
             E'Không dùng mạo từ khi "school" mang nghĩa là đi học (mục đích chính).', 'HARD', topic_id6),

            -- REARRANGE (EASY)
            (73, 'REARRANGE', E'is / animal / a / lion / big / the', NULL, E'The lion is a big animal.',
             E'Sắp xếp câu, "The lion" (chỉ loài) và "a big animal" (giới thiệu).', 'EASY', topic_id17),
            (73, 'REARRANGE', E'I / orange / want / an', NULL, E'I want an orange.',
             E'Sắp xếp câu, dùng "an" (orange).', 'EASY', topic_id3),
            (73, 'REARRANGE', E'car / he / a / has / new', NULL, E'He has a new car.',
             E'Sắp xếp câu, dùng "a" (new car).', 'EASY', topic_id14),

            -- REARRANGE (MEDIUM)
            (73, 'REARRANGE', E'moon / beautiful / is / the / tonight', NULL, E'The moon is beautiful tonight.',
             E'Sắp xếp câu, dùng "the" (moon - duy nhất).', 'MEDIUM', topic_id2),
            (73, 'REARRANGE', E'book / read / I / interesting / was / the', NULL, E'The book I read was interesting.',
             E'Sắp xếp câu, dùng "the" (book - đã xác định, cuốn sách tôi đọc).', 'MEDIUM', topic_id7),
            (73, 'REARRANGE', E'hour / it / takes / an / to / get / there', NULL, E'It takes an hour to get there.',
             E'Sắp xếp câu, dùng "an" (hour - âm h câm).', 'MEDIUM', topic_id14),

            -- REARRANGE (HARD)
            (73, 'REARRANGE', E'United / Kingdom / from / he / is / the', NULL, E'He is from the United Kingdom.',
             E'Sắp xếp câu, dùng "the" trước tên quốc gia có (Kingdom, States, Republic...).', 'HARD', topic_id19),
            (73, 'REARRANGE', E'breakfast / important / is / meal / most / the / day / of / the', NULL,
             E'Breakfast is the most important meal of the day.',
             E'Sắp xếp câu, dùng "the" (so sánh nhất) và "the" (day).', 'HARD', topic_id3),
            (73, 'REARRANGE', E'I / TV / like / watching / don''t', NULL, E'I don''t like watching TV.',
             E'Sắp xếp câu. Không dùng mạo từ (watching TV - nói chung).', 'HARD', topic_id15),

            -- COMPLETE_THE_SENTENCE (EASY)
            (73, 'COMPLETE_THE_SENTENCE', E'It / is / beautiful / day', NULL, E'It is a beautiful day.',
             E'Hoàn thành câu, dùng "a".', 'EASY', topic_id2),
            (73, 'COMPLETE_THE_SENTENCE', E'Where / is / bathroom?', NULL, E'Where is the bathroom?',
             E'Hoàn thành câu, dùng "the" (người nghe và nói đều hiểu).', 'EASY', topic_id1),
            (73, 'COMPLETE_THE_SENTENCE', E'My / mother / is / doctor', NULL, E'My mother is a doctor.',
             E'Hoàn thành câu, dùng "a" (nghề nghiệp).', 'EASY', topic_id9),

            -- COMPLETE_THE_SENTENCE (MEDIUM)
            (73, 'COMPLETE_THE_SENTENCE', E'He / bought / car / I / told / him / about', NULL,
             E'He bought the car I told him about.', E'Hoàn thành câu, dùng "the" (car - đã xác định).', 'MEDIUM',
             topic_id5),
            (73, 'COMPLETE_THE_SENTENCE', E'She / is / honest / person', NULL, E'She is an honest person.',
             E'Hoàn thành câu, dùng "an" (honest - âm h câm).', 'MEDIUM', topic_id10),
            (73, 'COMPLETE_THE_SENTENCE', E'They / went / to / France / on / holiday', NULL,
             E'They went to France on holiday.', E'Hoàn thành câu. Không dùng mạo từ trước tên nước (France).',
             'MEDIUM', topic_id16),

            -- COMPLETE_THE_SENTENCE (HARD)
            (73, 'COMPLETE_THE_SENTENCE', E'He / plays / guitar / very / well', NULL, E'He plays the guitar very well.',
             E'Hoàn thành câu, dùng "the" trước tên nhạc cụ.', 'HARD', topic_id7),
            (73, 'COMPLETE_THE_SENTENCE', E'I / usually / have / breakfast / 7 AM', NULL,
             E'I usually have breakfast at 7 AM.', E'Hoàn thành câu. Không dùng mạo từ trước "breakfast" (nói chung).',
             'HARD', topic_id1),
            (73, 'COMPLETE_THE_SENTENCE', E'It / is / one-way / street', NULL, E'It is a one-way street.',
             E'Hoàn thành câu, dùng "a" (one-way bắt đầu bằng âm /w/).', 'HARD', topic_id14),

            -- REWRITE_THE_SENTENCE (EASY)
            (73, 'REWRITE_THE_SENTENCE', E'The sun is shining.', E'_____ sun is shining.', E'The sun is shining.',
             E'Dùng "the" (sun - duy nhất).', 'EASY', topic_id2),
            (73, 'REWRITE_THE_SENTENCE', E'I have one brother and one sister.',
             E'I have _____ brother and _____ sister.', E'I have a brother and a sister.', E'Dùng "a" khi giới thiệu.',
             'EASY', topic_id10),
            (73, 'REWRITE_THE_SENTENCE', E'I bought a shirt. The shirt is blue.',
             E'I bought _____ shirt. _____ shirt is blue.', E'I bought a shirt. The shirt is blue.',
             E'Dùng "a" (lần 1) và "the" (lần 2).', 'EASY', topic_id5),

            -- REWRITE_THE_SENTENCE (MEDIUM)
            (73, 'REWRITE_THE_SENTENCE', E'He lives in the USA.', E'He lives in _____ USA.', E'He lives in the USA.',
             E'Dùng "the" (USA).', 'MEDIUM', topic_id19),
            (73, 'REWRITE_THE_SENTENCE', E'She is the best student in my class.',
             E'She is _____ best student in my class.', E'She is the best student in my class.',
             E'Dùng "the" (so sánh nhất).', 'MEDIUM', topic_id6),
            (73, 'REWRITE_THE_SENTENCE', E'I like dogs.', E'I like _____ dogs.', E'I like dogs.',
             E'Không dùng mạo từ (dogs - nói chung).', 'MEDIUM', topic_id17),

            -- REWRITE_THE_SENTENCE (HARD)
            (73, 'REWRITE_THE_SENTENCE', E'He was the first man to walk on the moon.',
             E'He was _____ first man to walk on _____ moon.', E'He was the first man to walk on the moon.',
             E'Dùng "the" (số thứ tự) và "the" (duy nhất).', 'HARD', topic_id11),
            (73, 'REWRITE_THE_SENTENCE', E'Life is difficult.', E'_____ life is difficult.', E'Life is difficult.',
             E'Không dùng mạo từ (Life - nói chung).', 'HARD', topic_id19),
            (73, 'REWRITE_THE_SENTENCE', E'My father went to the school to meet my teacher.',
             E'My father went to _____ school to meet my teacher.', E'My father went to the school to meet my teacher.',
             E'Dùng "the school" (đến đó không phải để học, mà với mục đích khác).', 'HARD', topic_id6),

            -- =================================================================
            -- Grammar 74: Giới từ chỉ thời gian (Prepositions of Time) (36 sentences)
            -- =================================================================

            -- FILL_IN_THE_BLANK (EASY)
            (74, 'FILL_IN_THE_BLANK', E'I was born _____ 2000.', E'in', E'I was born in 2000.', E'Dùng "in" cho năm.',
             'EASY', topic_id10),
            (74, 'FILL_IN_THE_BLANK', E'Let''s meet _____ Sunday.', E'on', E'Let''s meet on Sunday.',
             E'Dùng "on" cho ngày trong tuần.', 'EASY', topic_id15),
            (74, 'FILL_IN_THE_BLANK', E'He wakes up _____ 7 o''clock.', E'at', E'He wakes up at 7 o''clock.',
             E'Dùng "at" cho giờ.', 'EASY', topic_id1),

            -- FILL_IN_THE_BLANK (MEDIUM)
            (74, 'FILL_IN_THE_BLANK', E'The shop closes _____ midnight.', E'at', E'The shop closes at midnight.',
             E'Dùng "at" (at midnight).', 'MEDIUM', topic_id5),
            (74, 'FILL_IN_THE_BLANK', E'We often go skiing _____ winter.', E'in', E'We often go skiing in winter.',
             E'Dùng "in" cho mùa.', 'MEDIUM', topic_id12),
            (74, 'FILL_IN_THE_BLANK', E'His birthday is _____ May 5th.', E'on', E'His birthday is on May 5th.',
             E'Dùng "on" cho ngày cụ thể (có cả tháng và ngày).', 'MEDIUM', topic_id10),

            -- FILL_IN_THE_BLANK (HARD)
            (74, 'FILL_IN_THE_BLANK', E'I will finish the project _____ two weeks.', E'in',
             E'I will finish the project in two weeks.', E'Dùng "in" (trong vòng bao lâu).', 'HARD', topic_id9),
            (74, 'FILL_IN_THE_BLANK', E'He arrived _____ the same time as me.', E'at',
             E'He arrived at the same time as me.', E'Dùng "at" (at the same time).', 'HARD', topic_id1),
            (74, 'FILL_IN_THE_BLANK', E'The meeting will last _____ 9 AM _____ 11 AM.', E'from/to',
             E'The meeting will last from 9 AM to 11 AM.', E'Dùng "from... to..." cho khoảng thời gian.', 'HARD',
             topic_id9),

            -- REARRANGE (EASY)
            (74, 'REARRANGE', E'in / I / the / morning / exercise', NULL, E'I exercise in the morning.',
             E'Sắp xếp câu, dùng "in" (buổi).', 'EASY', topic_id8),
            (74, 'REARRANGE', E'at / party / starts / 8 PM / the', NULL, E'The party starts at 8 PM.',
             E'Sắp xếp câu, dùng "at" (giờ).', 'EASY', topic_id15),
            (74, 'REARRANGE', E'on / we / have / English / Mondays', NULL, E'We have English on Mondays.',
             E'Sắp xếp câu, dùng "on" (thứ).', 'EASY', topic_id6),

            -- REARRANGE (MEDIUM)
            (74, 'REARRANGE', E'travel / to / we / like / in / summer / the', NULL, E'We like to travel in the summer.',
             E'Sắp xếp câu, dùng "in" (mùa).', 'MEDIUM', topic_id4),
            (74, 'REARRANGE', E'at / I / noon / usually / lunch / eat', NULL, E'I usually eat lunch at noon.',
             E'Sắp xếp câu, dùng "at" (at noon).', 'MEDIUM', topic_id3),
            (74, 'REARRANGE', E'on / my / appointment / Wednesday / is / afternoon', NULL,
             E'My appointment is on Wednesday afternoon.', E'Sắp xếp câu, dùng "on" (có cả ngày và buổi).', 'MEDIUM',
             topic_id8),

            -- REARRANGE (HARD)
            (74, 'REARRANGE', E'arrived / just / in / time / he / for / plane / the', NULL,
             E'He arrived just in time for the plane.', E'Sắp xếp câu, "in time" (vừa kịp lúc).', 'HARD', topic_id14),
            (74, 'REARRANGE', E'on / plane / time / the / arrived', NULL, E'The plane arrived on time.',
             E'Sắp xếp câu, "on time" (đúng giờ).', 'HARD', topic_id14),
            (74, 'REARRANGE', E'the / beginning / at / book / of / boring / was / the', NULL,
             E'The book was boring at the beginning.', E'Sắp xếp câu, "at the beginning".', 'HARD', topic_id15),

            -- COMPLETE_THE_SENTENCE (EASY)
            (74, 'COMPLETE_THE_SENTENCE', E'See / you / Friday', NULL, E'See you on Friday.',
             E'Hoàn thành câu, dùng "on" (thứ).', 'EASY', topic_id20),
            (74, 'COMPLETE_THE_SENTENCE', E'I / go / bed / 11 PM', NULL, E'I go to bed at 11 PM.',
             E'Hoàn thành câu, dùng "at" (giờ).', 'EASY', topic_id1),
            (74, 'COMPLETE_THE_SENTENCE', E'We / visit / grandparents / Christmas', NULL,
             E'We visit grandparents at Christmas.', E'Hoàn thành câu, dùng "at" (dịp lễ).', 'EASY', topic_id16),

            -- COMPLETE_THE_SENTENCE (MEDIUM)
            (74, 'COMPLETE_THE_SENTENCE', E'The / store / is / closed / Sundays', NULL,
             E'The store is closed on Sundays.', E'Hoàn thành câu, dùng "on" (vào các ngày Chủ nhật).', 'MEDIUM',
             topic_id5),
            (74, 'COMPLETE_THE_SENTENCE', E'He / was / born / the / 1990s', NULL, E'He was born in the 1990s.',
             E'Hoàn thành câu, dùng "in" (thập kỷ).', 'MEDIUM', topic_id10),
            (74, 'COMPLETE_THE_SENTENCE', E'I / finish / work / an / hour', NULL, E'I will finish work in an hour.',
             E'Hoàn thành câu, dùng "in" (trong vòng 1 tiếng nữa).', 'MEDIUM', topic_id9),

            -- COMPLETE_THE_SENTENCE (HARD)
            (74, 'COMPLETE_THE_SENTENCE', E'The / deadline / is / end / month', NULL,
             E'The deadline is at the end of the month.', E'Hoàn thành câu, dùng "at the end of".', 'HARD', topic_id6),
            (74, 'COMPLETE_THE_SENTENCE', E'She / worked / here / 2010 / 2015', NULL,
             E'She worked here from 2010 to 2015.', E'Hoàn thành câu, dùng "from... to...".', 'HARD', topic_id9),
            (74, 'COMPLETE_THE_SENTENCE', E'He / left / Tuesday / morning', NULL, E'He left on Tuesday morning.',
             E'Hoàn thành câu, dùng "on" (có ngày + buổi).', 'HARD', topic_id4),

            -- REWRITE_THE_SENTENCE (EASY)
            (74, 'REWRITE_THE_SENTENCE', E'The train leaves at 3:00.', E'The train leaves _____ 3:00.',
             E'The train leaves at 3:00.', E'Dùng "at" (giờ).', 'EASY', topic_id14),
            (74, 'REWRITE_THE_SENTENCE', E'My birthday is in August.', E'My birthday is _____ August.',
             E'My birthday is in August.', E'Dùng "in" (tháng).', 'EASY', topic_id10),
            (74, 'REWRITE_THE_SENTENCE', E'The game is on Saturday.', E'The game is _____ Saturday.',
             E'The game is on Saturday.', E'Dùng "on" (thứ).', 'EASY', topic_id12),

            -- REWRITE_THE_SENTENCE (MEDIUM)
            (74, 'REWRITE_THE_SENTENCE', E'He will be back in a few minutes.', E'He will be back _____ a few minutes.',
             E'He will be back in a few minutes.', E'Dùng "in" (khoảng thời gian trong tương lai).', 'MEDIUM',
             topic_id1),
            (74, 'REWRITE_THE_SENTENCE', E'The bank opens at 9 AM and closes at 5 PM.',
             E'The bank is open _____ 9 AM _____ 5 PM.', E'The bank is open from 9 AM to 5 PM.',
             E'Dùng "from... to...".', 'MEDIUM', topic_id5),
            (74, 'REWRITE_THE_SENTENCE', E'We eat turkey on Thanksgiving Day.',
             E'We eat turkey _____ Thanksgiving Day.', E'We eat turkey on Thanksgiving Day.',
             E'Dùng "on" (ngày lễ cụ thể).', 'MEDIUM', topic_id16),

            -- REWRITE_THE_SENTENCE (HARD)
            (74, 'REWRITE_THE_SENTENCE', E'The event happened in the 21st century.',
             E'The event happened _____ the 21st century.', E'The event happened in the 21st century.',
             E'Dùng "in" (thế kỷ).', 'HARD', topic_id19),
            (74, 'REWRITE_THE_SENTENCE', E'He has been waiting since 10 o''clock.',
             E'He has been waiting _____ 10 o''clock.', E'He has been waiting since 10 o''clock.',
             E'Dùng "since" (từ khi - HTHT).', 'HARD', topic_id1),
            (74, 'REWRITE_THE_SENTENCE', E'I will see you at the weekend.', E'I will see you _____ the weekend.',
             E'I will see you at the weekend.',
             E'Dùng "at" (cuối tuần - Anh-Anh) (Lưu ý: "on" cũng được dùng trong Anh-Mỹ).', 'HARD', topic_id7);

    END
$$;
