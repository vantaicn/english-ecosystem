CREATE INDEX IF NOT EXISTS idx_users_fullname ON users (fullname);

CREATE INDEX IF NOT EXISTS idx_conversation_user_id ON conversation (user_id);

CREATE INDEX IF NOT EXISTS idx_chat_histories_conversation_id ON chat_histories (conversation_id);

create INDEX IF NOT EXISTS idx_payment_transactions_user_id ON payment_transactions (user_id);

create INDEX IF NOT EXISTS idx_token_transactions_receiver_id ON token_transactions (receiver_id);

create INDEX IF NOT EXISTS idx_token_transactions_payment_transaction_id ON token_transactions (payment_transaction_id);

create INDEX IF NOT EXISTS idx_vocabularies_topic_id ON Vocabularies (topic_id);

create INDEX IF NOT EXISTS idx_Posts_author_id ON Posts (author_id);

create INDEX IF NOT EXISTS idx_Posts_topic_id ON Posts (topic_id);

create INDEX IF NOT EXISTS idx_user_comments_receiver_id ON user_comments (author_id);

create INDEX IF NOT EXISTS idx_user_comments_post_id ON user_comments (post_id);

create INDEX IF NOT EXISTS idx_user_comments_parent_comment_id ON user_comments (parent_comment_id);

create INDEX IF NOT EXISTS idx_comment_histories_comment_id   ON comment_histories (comment_id);

create INDEX IF NOT EXISTS idx_notifications_user_id ON notifications (user_id);

create INDEX IF NOT EXISTS idx_user_notebooks_owner_id  ON notebooks (owner_id );


create INDEX IF NOT EXISTS idx_grammar_exercises_topic_id ON grammar_exercises (topic_id);

create INDEX IF NOT EXISTS idx_grammar_exercises_grammar_id ON grammar_exercises (grammar_id);

create INDEX IF NOT EXISTS idx_pronunciation_exercises_post_id ON pronunciation_exercises (pronunciation_id);

create INDEX IF NOT EXISTS idx_pronunciation_exercises_topic_id ON pronunciation_exercises (topic_id);

create INDEX IF NOT EXISTS idx_listening_exercises_topic_id ON listening_exercises (topic_id);

create INDEX IF NOT EXISTS idx_learn_vocabulary_histories_learner_id ON learn_vocabulary_histories (learner_id);

create INDEX IF NOT EXISTS idx_learn_vocabulary_histories_vocabulary_id ON learn_vocabulary_histories (vocabulary_id);

create INDEX IF NOT EXISTS idx_learn_grammar_histories_learner_id ON learn_grammar_histories (learner_id);

create INDEX IF NOT EXISTS idx_learn_grammar_histories_grammar_id ON learn_grammar_histories (grammar_id);

create INDEX IF NOT EXISTS idx_learn_pronunciation_histories_learner_id ON learn_pronunciation_histories (learner_id);

create INDEX IF NOT EXISTS idx_learn_pronunciation_histories_pronunciation_id ON learn_pronunciation_histories (pronunciation_id);

create INDEX IF NOT EXISTS idx_listening_exercise_histories_learner_id ON listening_exercise_histories (learner_id);

create INDEX IF NOT EXISTS idx_listening_exercise_histories_listening_exercise_id ON listening_exercise_histories (listening_exercise_id);

create INDEX IF NOT EXISTS idx_grammar_exercise_histories_learner_id ON grammar_exercise_histories (learner_id);

create INDEX IF NOT EXISTS idx_grammar_exercise_histories_grammar_exercise_id ON grammar_exercise_histories (grammar_exercise_id);

create INDEX IF NOT EXISTS idx_pronunciation_exercise_histories_learner_id ON pronunciation_exercise_histories (learner_id);

create INDEX IF NOT EXISTS idx_pronunciation_exercise_histories_pronunciation_exercise_id ON pronunciation_exercise_histories (pronunciation_exercise_id);

create INDEX IF NOT EXISTS idx_vstep_sections_test_id ON vstep_sections (test_id);

create INDEX IF NOT EXISTS idx_vstep_speaking_parts_section_id ON vstep_speaking_parts (section_id);

create INDEX IF NOT EXISTS idx_vstep_speaking_parts_topic_id ON vstep_speaking_parts (topic_id);

create INDEX IF NOT EXISTS idx_vstep_writing_parts_section_id ON vstep_writing_parts (section_id);

create INDEX IF NOT EXISTS idx_vstep_writing_parts_topic_id ON vstep_writing_parts (topic_id);

create INDEX IF NOT EXISTS idx_vstep_reading_parts_section_id ON vstep_reading_parts (section_id);

create INDEX IF NOT EXISTS idx_vstep_listening_parts_section_id ON vstep_listening_parts (section_id);

create INDEX IF NOT EXISTS idx_multiple_choice_questions_topic_id ON multiple_choice_questions (topic_id);

create INDEX IF NOT EXISTS idx_multiple_choice_questions_part_id_type ON multiple_choice_questions (part_id,type);

create INDEX IF NOT EXISTS idx_full_vstep_test_histories_user_id ON full_vstep_test_histories (user_id);

create INDEX IF NOT EXISTS idx_full_vstep_test_histories_test_id ON full_vstep_test_histories (test_id);

create INDEX IF NOT EXISTS idx_vstep_section_histories_user_id ON vstep_section_histories (user_id);

create INDEX IF NOT EXISTS idx_vstep_section_histories_section_id ON vstep_section_histories (section_id);

create INDEX IF NOT EXISTS idx_vstep_section_histories_full_test_history_id ON vstep_section_histories (full_test_history_id);

create INDEX IF NOT EXISTS idx_user_vstep_part_answers_section_history_id ON user_vstep_part_answers (section_history_id);

create INDEX IF NOT EXISTS idx_user_vstep_part_answers_part_id_type ON user_vstep_part_answers (part_id, type);

create INDEX IF NOT EXISTS idx_flyer_sections_test_id ON flyer_sections (test_id);

create INDEX IF NOT EXISTS idx_flyer_reading_writing_parts_section_id ON flyer_reading_writing_parts (section_id);

create INDEX IF NOT EXISTS idx_flyer_reading_writing_parts_topic_id ON flyer_reading_writing_parts (topic_id);

create INDEX IF NOT EXISTS idx_flyer_listening_parts_section_id ON flyer_listening_parts (section_id);

create INDEX IF NOT EXISTS idx_flyer_speaking_parts_section_id ON flyer_speaking_parts (section_id);

create INDEX IF NOT EXISTS idx_flyer_questions_topic_id ON flyer_questions (topic_id);

create INDEX IF NOT EXISTS idx_flyer_questions_part_id_type ON flyer_questions (part_id, type);

create INDEX IF NOT EXISTS idx_flyer_part_answers_question_id ON flyer_part_answers (question_id);

create INDEX IF NOT EXISTS idx_flyer_part_answers_type ON flyer_part_answers (part_id, type);

create INDEX IF NOT EXISTS idx_full_flyer_test_histories_user_id ON full_flyer_test_histories (user_id);

create INDEX IF NOT EXISTS idx_full_flyer_test_histories_test_id ON full_flyer_test_histories (test_id);

create INDEX IF NOT EXISTS idx_flyer_section_histories_user_id ON flyer_section_histories (user_id);

create INDEX IF NOT EXISTS idx_flyer_section_histories_section_id ON flyer_section_histories (section_id);

create INDEX IF NOT EXISTS idx_flyer_section_histories_full_test_history_id ON flyer_section_histories (full_test_history_id);

create INDEX IF NOT EXISTS idx_user_flyer_part_answers_section_history_id ON user_flyer_part_answers (section_history_id);

create INDEX IF NOT EXISTS idx_user_flyer_part_answers_part_id ON user_flyer_part_answers (part_id, type);
