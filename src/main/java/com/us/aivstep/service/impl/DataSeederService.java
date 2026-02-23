package com.us.aivstep.service.impl;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import java.sql.Date;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

@Service
public class DataSeederService {

    // --- CRITICAL VARIABLES ---
    private static final int TARGET_ROWS = 2000000;
    private static final int BATCH_SIZE = 10000;

    private final JdbcTemplate jdbcTemplate;

    public DataSeederService(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    /**
     * Executes the mass-seeding.
     * WARNING: @Transactional is intentionally omitted here.
     * Wrapping 260M+ inserts into a single transaction will cause PostgreSQL lock exhaustion/OOM.
     * Instead, each JdbcTemplate batch chunk naturally commits itself.
     */
    public void seedAllData() {
        long startTime = System.currentTimeMillis();
        System.out.println("Starting Database Seeder...");

        // ==========================================================
        // LEVEL 0: NO DEPENDENCIES (Core tables)
        // ==========================================================
        executeBatch("users",
            "INSERT INTO users (fullname, email, password, phone, google_id, facebook_id, role, status) VALUES (?, ?, 'hashed_pass_mock', ?, ?, ?, ?::user_role_t, ?::user_status_t)",
            i -> new Object[]{"User " + i, "user" + i + "@mock.com", String.format("%011d", i), "G_" + i, "F_" + i, "USER", "ACTIVE"}
        );

        executeBatch("topics",
            "INSERT INTO topics (name, type) VALUES (?, ?::topic_type_t)",
            i -> new Object[]{"Topic " + i, "POST"}
        );

        executeBatch("grammars",
            "INSERT INTO grammars (name, content, example, label) VALUES (?, ?, ?, ?::content_label_t)",
            i -> new Object[]{"Grammar " + i, "Content data " + i, "Example " + i, "VSTEP"}
        );

        executeBatch("pronunciations",
            "INSERT INTO pronunciations (audio_url, ipa, confusing_ipa_id) VALUES (?, ?, ?)",
            i -> new Object[]{"http://audio/" + i + ".mp3", "ipa_" + i, i == 1 ? null : i - 1} // Self-reference safe mapping
        );

        executeBatch("tests",
            "INSERT INTO tests (name, test_label) VALUES (?, ?::test_label_t)",
            i -> new Object[]{"Test Pack " + i, i % 2 == 0 ? "VSTEP" : "FLYER"}
        );

        executeBatch("token_definition",
            "INSERT INTO token_definition (code, description, type, currency) VALUES (?, ?, ?::token_definition_t, ?::currency_type_t)",
            i -> new Object[]{"TDK_" + i, "Definition " + i, "AWARD", "VND"}
        );


        executeBatch("feature_groups",
            "INSERT INTO feature_groups (group_code, name) VALUES (?, ?)",
            i -> new Object[]{"FG_" + i, "Feature Group " + i}
        );

        executeBatch("vstep_listening_part_transcript",
            "INSERT INTO vstep_listening_part_transcript (topic, transcript) VALUES (?, ?)",
            i -> new Object[]{"Audio Topic " + i, "Full transcript content " + i}
        );

        // ==========================================================
        // LEVEL 1: DIRECT DEPENDENCIES ON LEVEL 0
        // ==========================================================
        executeBatch("vocabularies",
            "INSERT INTO vocabularies (part_of_speech, ipa, word, meaning, definition, level, label, topic_id) VALUES (?, ?, ?, ?, ?, ?::vocabulary_level_t, ?::content_label_t, ?)",
            i -> new Object[]{"Noun", "ipa", "word_" + i, "nghia_" + i, "definition_" + i, "B1", "VSTEP", i}
        );

        executeBatch("posts",
            "INSERT INTO posts (title, content, topic_id, author_id, status, slug) VALUES (?, ?, ?, ?, ?::post_status_t, ?)",
            i -> new Object[]{"Post Title " + i, "Post content " + i, i, i, "PUBLISHED", "slug-title-" + i}
        );

        executeBatch("notifications",
            "INSERT INTO notifications (user_id, title, message, type, status) VALUES (?, ?, ?, ?::notification_type_t, ?::notification_status_t)",
            i -> new Object[]{i, "Notif " + i, "Notif message", "SYSTEM", "UNREAD"}
        );

        executeBatch("notebooks",
            "INSERT INTO notebooks (type, owner_id) VALUES (?::notebook_type_t, ?)",
            i -> new Object[]{"VOCABULARY", i}
        );

        executeBatch("feature_list",
            "INSERT INTO feature_list (code, group_code, name) VALUES (?, ?, ?)",
            i -> new Object[]{"FEAT_" + i, "FG_" + i, "Feature " + i}
        );

        executeBatch("payment_transactions",
            "INSERT INTO payment_transactions (user_id, transaction_reference, amount, currency, token_amount, status) VALUES (?, ?, ?, ?::currency_type_t, ?, ?::payment_status_t)",
            i -> new Object[]{i, "TXN_REF_" + i, 100000.00, "VND", 500, "SUCCESS"}
        );

        executeBatch("vstep_sections",
            "INSERT INTO vstep_sections (duration_minutes, name, skill, test_id) VALUES (?, ?, ?::vstep_test_part_skill_t, ?)",
            i -> new Object[]{60, "VSTEP Section " + i, "S", i} // "S" skill maintains unique pair with test_id
        );

        executeBatch("flyer_sections",
            "INSERT INTO flyer_sections (duration_minutes, name, skill, test_id) VALUES (?, ?, ?::flyer_test_part_skill_t, ?)",
            i -> new Object[]{45, "FLYER Section " + i, "S", i} // "S" skill maintains unique pair with test_id
        );

        executeBatch("conversation",
            "INSERT INTO conversation (title, user_id) VALUES (?, ?)",
            i -> new Object[]{"Conv title " + i, i}
        );

        // ==========================================================
        // LEVEL 2: DEPENDENCIES ON LEVEL 1
        // ==========================================================
        executeBatch("user_comments",
            "INSERT INTO user_comments (author_id, post_id, parent_comment_id, content, status) VALUES (?, ?, ?, ?, ?::comment_status_t)",
            i -> new Object[]{i, i, i == 1 ? null : i - 1, "Comment content " + i, "PUBLISHED"}
        );

        executeBatch("notebook_entries",
            "INSERT INTO notebook_entries (notebook_id, vocabulary_id, grammar_id) VALUES (?, ?, ?)",
            i -> new Object[]{i, i % 2 == 0 ? i : null, i % 2 != 0 ? i : null} // Check constraint enforcement
        );

        executeBatch("grammar_exercises",
            "INSERT INTO grammar_exercises (question, answer, level, question_type, topic_id, grammar_id) VALUES (?, ?, ?::exercise_level_t, ?::grammar_exercises_type_t, ?, ?)",
            i -> new Object[]{"Q " + i, "A " + i, "MEDIUM", "FILL_IN_THE_BLANK", i, i}
        );

        executeBatch("pronunciation_exercises",
            "INSERT INTO pronunciation_exercises (question, ipa, meaning, topic_id, level, type, pronunciation_id) VALUES (?, ?, ?, ?, ?::exercise_level_t, ?::pronunciation_exercise_type_t, ?)",
            i -> new Object[]{"Q " + i, "ipa " + i, "mean " + i, i, "MEDIUM", "WORD", i}
        );

        executeBatch("listening_exercises",
            "INSERT INTO listening_exercises (transcript, question, answer, level, topic_id, question_type) VALUES (?, ?, ?, ?::exercise_level_t, ?, ?::listening_exercises_type_t)",
            i -> new Object[]{"Transcript " + i, "Q " + i, "A " + i, "MEDIUM", i, "DICTATION"}
        );

        executeBatch("learn_vocabulary_histories",
            "INSERT INTO learn_vocabulary_histories (learner_id, vocabulary_id) VALUES (?, ?)",
            i -> new Object[]{i, i}
        );

        executeBatch("learn_grammar_histories",
            "INSERT INTO learn_grammar_histories (learner_id, grammar_id) VALUES (?, ?)",
            i -> new Object[]{i, i}
        );

        executeBatch("learn_pronunciation_histories",
            "INSERT INTO learn_pronunciation_histories (learner_id, pronunciation_id) VALUES (?, ?)",
            i -> new Object[]{i, i}
        );

        executeBatch("full_vstep_test_histories",
            "INSERT INTO full_vstep_test_histories (start_time, status, user_id, test_id) VALUES (?, ?::test_status_t, ?, ?)",
            i -> new Object[]{new Timestamp(System.currentTimeMillis()), "COMPLETED", i, i}
        );

        executeBatch("full_flyer_test_histories",
            "INSERT INTO full_flyer_test_histories (start_time, status, user_id, test_id) VALUES (?, ?::test_status_t, ?, ?)",
            i -> new Object[]{new Timestamp(System.currentTimeMillis()), "COMPLETED", i, i}
        );

        executeBatch("vstep_speaking_parts",
            "INSERT INTO vstep_speaking_parts (description, transcript_sample, topic_id, section_id) VALUES (?, ?, ?, ?)",
            i -> new Object[]{"Desc " + i, "Sample " + i, i, i}
        );

        executeBatch("vstep_writing_parts",
            "INSERT INTO vstep_writing_parts (description, sample, topic_id, section_id) VALUES (?, ?, ?, ?)",
            i -> new Object[]{"Desc " + i, "Sample " + i, i, i}
        );

        executeBatch("vstep_reading_parts",
            "INSERT INTO vstep_reading_parts (topic, passage, section_id) VALUES (?, ?, ?)",
            i -> new Object[]{"Topic " + i, "Passage " + i, i}
        );

        executeBatch("vstep_listening_parts",
            "INSERT INTO vstep_listening_parts (section_id, paragraph1, paragraph2, paragraph3) VALUES (?, ?, ?, ?)",
            i -> new Object[]{i, i, i, i}
        );

        executeBatch("flyer_reading_writing_parts",
            "INSERT INTO flyer_reading_writing_parts (section_id, topic_id) VALUES (?, ?)",
            i -> new Object[]{i, i}
        );

        executeBatch("flyer_listening_parts",
            "INSERT INTO flyer_listening_parts (section_id) VALUES (?)",
            i -> new Object[]{i}
        );

        executeBatch("flyer_speaking_parts",
            "INSERT INTO flyer_speaking_parts (section_id) VALUES (?)",
            i -> new Object[]{i}
        );

        executeBatch("token_transactions",
            "INSERT INTO token_transactions (receiver_id, giver_user, amount, transaction_type, payment_transaction_id, balance_after) VALUES (?, ?, ?, ?::token_transaction_type_t, ?, ?)",
            i -> new Object[]{i, i, 50, "REWARD", i, 550}
        );

        executeBatch("chat_histories",
            "INSERT INTO chat_histories (role, conversation_id, message) VALUES (?::chat_role_t, ?, ?)",
            i -> new Object[]{"USER", i, "Chat message log " + i}
        );

        // ==========================================================
        // LEVEL 3: DEPENDENCIES ON LEVEL 2
        // ==========================================================
        executeBatch("comment_histories",
            "INSERT INTO comment_histories (old_content, updated_at, comment_id) VALUES (?, ?, ?)",
            i -> new Object[]{"Old cmt " + i, new Timestamp(System.currentTimeMillis()), i}
        );

        executeBatch("listening_exercise_histories",
            "INSERT INTO listening_exercise_histories (learner_id, listening_exercise_id) VALUES (?, ?)",
            i -> new Object[]{i, i}
        );

        executeBatch("grammar_exercise_histories",
            "INSERT INTO grammar_exercise_histories (learner_id, grammar_exercise_id) VALUES (?, ?)",
            i -> new Object[]{i, i}
        );

        executeBatch("pronunciation_exercise_histories",
            "INSERT INTO pronunciation_exercise_histories (learner_id, learned_at, pronunciation_exercise_id) VALUES (?, ?, ?)",
            i -> new Object[]{i, new Timestamp(System.currentTimeMillis()), i}
        );

        executeBatch("vstep_section_histories",
            "INSERT INTO vstep_section_histories (start_time, status, user_id, section_id, full_test_history_id) VALUES (?, ?::test_status_t, ?, ?, ?)",
            i -> new Object[]{new Timestamp(System.currentTimeMillis()), "COMPLETED", i, i, i}
        );

        executeBatch("multiple_choice_questions",
            "INSERT INTO multiple_choice_questions (question, option_a, option_b, option_c, option_d, question_number, type, topic_id, part_id) VALUES (?, ?, ?, ?, ?, ?, ?::mcq_type_t, ?, ?)",
            i -> new Object[]{"Q" + i, "A", "B", "C", "D", 1, "L", i, i}
        );

        executeBatch("flyer_section_histories",
            "INSERT INTO flyer_section_histories (start_time, status, user_id, section_id, full_test_history_id) VALUES (?, ?::test_status_t, ?, ?, ?)",
            i -> new Object[]{new Timestamp(System.currentTimeMillis()), "COMPLETED", i, i, i}
        );

        executeBatch("flyer_questions",
            "INSERT INTO flyer_questions (question_text, question_number, topic_id, type, part_id) VALUES (?, ?, ?, ?::flyer_question_type_t, ?)",
            i -> new Object[]{"Q" + i, 1, i, "L", i}
        );

        // ==========================================================
        // LEVEL 4: DEEP DEPENDENCIES
        // ==========================================================
        executeBatch("user_vstep_part_answers",
            "INSERT INTO user_vstep_part_answers (section_history_id, part_id, type) VALUES (?, ?, ?::vstep_test_part_skill_t)",
            i -> new Object[]{i, i, "S"}
        );

        executeBatch("user_flyer_part_answers",
            "INSERT INTO user_flyer_part_answers (section_history_id, part_id, type) VALUES (?, ?, ?::flyer_test_part_skill_t)",
            i -> new Object[]{i, i, "S"}
        );

        executeBatch("flyer_part_answers",
            "INSERT INTO flyer_part_answers (part_id, question_id, type) VALUES (?, ?, ?::flyer_question_type_t)",
            i -> new Object[]{i, i, "L"}
        );

        System.out.println("Data Seeding Completed! Time elapsed: " + (System.currentTimeMillis() - startTime) + "ms");
    }

    /**
     * Core Execution Engine. Formats and executes SQL inserts in batches.
     */
    private void executeBatch(String tableName, String sql, BatchDataSupplier supplier) {
        System.out.println("Seeding table: " + tableName + "...");
        List<Object[]> batch = new ArrayList<>(BATCH_SIZE);

        for (int i = 1; i <= TARGET_ROWS; i++) {
            batch.add(supplier.get(i));

            if (i % BATCH_SIZE == 0 || i == TARGET_ROWS) {
                jdbcTemplate.batchUpdate(sql, batch);
                batch.clear(); // Flushes GC, prevents OutOfMemory exceptions
            }
        }
    }

    /**
     * Functional interface dynamically mapping iterators to Object Arrays to construct the JDBC batch chunk.
     */
    @FunctionalInterface
    private interface BatchDataSupplier {
        Object[] get(int i);
    }
}