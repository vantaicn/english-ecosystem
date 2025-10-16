-- V3__flyer_sections.sql

-- Flyer (references test)
CREATE TABLE IF NOT EXISTS flyer_section
(
    id               INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    part             VARCHAR(10),
    duration_minutes INTEGER NOT NULL,
    name             VARCHAR(255),
    attempt_count    INTEGER DEFAULT 0,
    skill            part_skill_t,
    test_id          INTEGER,
    CONSTRAINT fk_flyer_section_test FOREIGN KEY (test_id) REFERENCES test (id)
);
-- Speaking/Writing/Reading/Listening parts (id references flyer_section.id)
CREATE TABLE IF NOT EXISTS reading_writing_flyer_part
(
    id       INTEGER PRIMARY KEY,
    content  TEXT,
    topic_id INTEGER NOT NULL,
    CONSTRAINT fk_read_write_part_flyer FOREIGN KEY (id) REFERENCES flyer_section (id),
    CONSTRAINT fk_read_write_part_topic FOREIGN KEY (topic_id) REFERENCES topics (id)
);
CREATE TABLE IF NOT EXISTS listening_flyer_part
(
    id         INTEGER PRIMARY KEY,
    audio_link VARCHAR(255),
    transcript TEXT,
    image_link VARCHAR(255),
    CONSTRAINT fk_listen_part_flyer FOREIGN KEY (id) REFERENCES flyer_section (id)
);
-- CREATE TABLE IF NOT EXISTS speaking_vstep_part (id INTEGER PRIMARY KEY, name VARCHAR(255), description TEXT, audio_sample VARCHAR(255), transcript_sample TEXT, topic_id INTEGER NOT NULL, CONSTRAINT fk_speak_part_vstep FOREIGN KEY (id) REFERENCES vstep_part (id), CONSTRAINT fk_speak_part_topic FOREIGN KEY (topic_id) REFERENCES question_topic (id));
DO
$$
    BEGIN
        IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'question_type_t') THEN
            CREATE TYPE question_type_t AS ENUM ('L', 'RW');
        END IF;
    END
$$;

CREATE TABLE IF NOT EXISTS flyer_question
(
    id                INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    question          TEXT    NOT NULL,
    correct_answer_id INTEGER NOT NULL,
    explanation       TEXT,
    image_link        VARCHAR(255),
    question_number   INTEGER NOT NULL,
    question_topic_id INTEGER,
    type              question_type_t,
    part_id           INTEGER NOT NULL,
    CONSTRAINT uq_q_type_part UNIQUE (type, part_id),
    CONSTRAINT fk_question_topic FOREIGN KEY (question_topic_id) REFERENCES question_topic (id),
    CONSTRAINT fk_correct_answer_id FOREIGN KEY (correct_answer_id) REFERENCES flyer_part_answer (id)
);
CREATE TABLE IF NOT EXISTS flyer_part_answer
(
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    image_link  VARCHAR(255),
    part_id     INTEGER NOT NULL,
    question_id INTEGER,
    CONSTRAINT fk_question_flyer FOREIGN KEY (question_id) REFERENCES flyer_question (id),
    CONSTRAINT fk_question_part FOREIGN KEY (part_id) REFERENCES flyer_section (id)
);
CREATE TABLE IF NOT EXISTS flyer_section_history
(
    id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    start_time TIMESTAMP,
    end_time   TIMESTAMP,
    score      NUMERIC,
    status     VARCHAR(10),
    user_id    INTEGER,
    part_id    INTEGER,
    CONSTRAINT fk_fph_user FOREIGN KEY (user_id) REFERENCES users (id),
    CONSTRAINT fk_fph_part FOREIGN KEY (part_id) REFERENCES flyer_section (id)
);
CREATE TABLE IF NOT EXISTS user_answer_flyer_section
(
    id              INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    answer          TEXT,
    part_history_id INTEGER NOT NULL,
    CONSTRAINT fk_user_answer_fph FOREIGN KEY (part_history_id) REFERENCES flyer_section_history (id)
);
