-- ================================================================================= --
-- FILE: V2__insert_forum_sample_data_enhanced.sql
-- DESCRIPTION: Inserts enhanced sample data with more comments, nested replies,
--              edit histories, and both LIKE/DISLIKE interactions.
-- ================================================================================= --

DO
$$
    DECLARE
        -- Topic IDs
        topic_vstep_listening_id INTEGER;
        topic_flyer_exp_id       INTEGER;
        topic_general_id         INTEGER;

        -- Post IDs
        post_1_id                INTEGER;
        post_2_id                INTEGER;
        post_3_id                INTEGER;
        post_4_id                INTEGER;
        post_5_id                INTEGER;

        -- Comment IDs
        comment_1_1_id           INTEGER;
        comment_1_2_id           INTEGER;
        comment_1_3_id           INTEGER;
        comment_2_1_id           INTEGER;
        comment_2_2_id           INTEGER;
        comment_2_3_id           INTEGER;
        comment_2_4_id           INTEGER;
        comment_3_1_id           INTEGER;
        comment_3_2_id           INTEGER;
        comment_4_1_id           INTEGER;
        comment_5_1_id           INTEGER;
        comment_5_2_id           INTEGER;
        comment_5_3_id           INTEGER;
        comment_5_4_id           INTEGER;
        comment_5_5_id           INTEGER;
        comment_5_6_id           INTEGER;
        comment_5_7_id           INTEGER;
        comment_5_8_id           INTEGER;
        comment_5_9_id           INTEGER;
        comment_5_10_id          INTEGER;
        comment_5_11_id          INTEGER;
        comment_5_12_id          INTEGER;

    BEGIN
        -- SECTION 1: INSERT TOPICS
        -----------------------------------------------------------------------------------
        RAISE NOTICE 'Inserting topics...';
        INSERT INTO topics (name, type)
        VALUES ('Mẹo học Nghe VSTEP', 'POST')
        RETURNING id INTO topic_vstep_listening_id;
        INSERT INTO topics (name, type) VALUES ('Kinh nghiệm thi Flyer', 'POST') RETURNING id INTO topic_flyer_exp_id;
        INSERT INTO topics (name, type) VALUES ('Thảo luận chung', 'POST') RETURNING id INTO topic_general_id;


        -- SECTION 2: POST 1 (VSTEP Listening Note-taking) BY USER 2
        -----------------------------------------------------------------------------------
        RAISE NOTICE 'Inserting Post 1 and its interactions...';
        INSERT INTO posts (author_id, topic_id, title, content, status, slug, like_count, dislike_count, comment_count,
                           view_count)
        VALUES (2, topic_vstep_listening_id, ' Hoi dap',
                'Chào mọi người, mình thấy phần take-notes khi nghe rất quan trọng. Mọi người có tips nào hay không? Mình thường dùng viết tắt và vẽ sơ đồ mindmap nhỏ...',
                'PUBLISHED', 'chien-thuat-take-notes-hieu-qua', 3, 0, 3, 250)
        RETURNING id INTO post_1_id;

        INSERT INTO user_comments (author_id, post_id, content, status, like_count)
        VALUES (4, post_1_id, 'Đúng vậy, mình cũng thấy viết tắt rất hiệu quả. Cảm ơn bạn đã chia sẻ.', 'PUBLISHED', 1)
        RETURNING id INTO comment_1_1_id;

        INSERT INTO user_comments (author_id, post_id, parent_comment_id, content, status, like_count)
        VALUES (7, post_1_id, comment_1_1_id,
                'Thêm một mẹo nữa là hãy tập trung nghe từ khóa (keywords) thay vì cố gắng ghi lại cả câu.',
                'PUBLISHED', 2)
        RETURNING id INTO comment_1_2_id;

        INSERT INTO user_comments (author_id, post_id, parent_comment_id, content, status, like_count)
        VALUES (2, post_1_id, comment_1_2_id, 'Cảm ơn tip của bạn nhé, rất hữu ích!', 'PUBLISHED', 0)
        RETURNING id INTO comment_1_3_id;

        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_1_id, 1, 'LIKE');
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_1_id, 4, 'LIKE');
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_1_id, 7, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_1_1_id, 2, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_1_2_id, 2, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_1_2_id, 4, 'LIKE');


        -- SECTION 3: POST 2 (VSTEP Listening Part 3) BY USER 8 - MORE INTERACTIONS
        -----------------------------------------------------------------------------------
        RAISE NOTICE 'Inserting Post 2 and its interactions...';
        INSERT INTO posts (author_id, topic_id, title, content, status, slug, like_count, dislike_count, comment_count,
                           view_count)
        VALUES (8, topic_vstep_listening_id, 'title-1',
                'VSTEP Listening Part 3 khó quá, có ai giống mình không? Phần hội thoại dài thực sự là ác mộng với mình. Tốc độ nói nhanh và nhiều thông tin gây nhiễu. Mọi người ôn phần này như thế nào ạ?',
                'PUBLISHED', 'vstep-listening-part-3-kho', 3, 0, 4, 195)
        RETURNING id INTO post_2_id;

        INSERT INTO user_comments(author_id, post_id, content, status, like_count)
        VALUES (2, post_2_id,
                'Mình cũng vật lộn với phần này. Mình thường nghe đi nghe lại nhiều lần một audio và chép chính tả để quen với tốc độ.',
                'PUBLISHED', 1)
        RETURNING id INTO comment_2_1_id;

        -- New negative comment and replies
        INSERT INTO user_comments(author_id, post_id, content, status, like_count, dislike_count)
        VALUES (5, post_2_id, 'Có thể do kỹ năng nghe của bạn chưa tốt thôi. Cứ luyện tập thêm các bài cơ bản đi.',
                'PUBLISHED', 0, 2)
        RETURNING id INTO comment_2_2_id;

        INSERT INTO user_comments(author_id, post_id, parent_comment_id, content, status, like_count)
        VALUES (8, post_2_id, comment_2_2_id,
                'Mình biết mình cần luyện tập, nhưng mình chỉ đang muốn hỏi kinh nghiệm ôn tập phần này thôi mà.',
                'PUBLISHED', 2)
        RETURNING id INTO comment_2_3_id;

        INSERT INTO user_comments(author_id, post_id, parent_comment_id, content, status, like_count)
        VALUES (4, post_2_id, comment_2_2_id, 'Bạn @user5 nên góp ý nhẹ nhàng hơn. Ai cũng có lúc bắt đầu mà.',
                'PUBLISHED', 3)
        RETURNING id INTO comment_2_4_id;

        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_2_id, 5, 'LIKE');
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_2_id, 6, 'LIKE');
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_2_id, 1, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_2_1_id, 8, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_2_2_id, 8, 'DISLIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_2_2_id, 4, 'DISLIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_2_3_id, 2, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_2_3_id, 4, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_2_4_id, 8, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_2_4_id, 2, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_2_4_id, 1, 'LIKE');

        -- SECTION 4: POST 3 (Flyer Time Management) BY USER 5
        -----------------------------------------------------------------------------------
        RAISE NOTICE 'Inserting Post 3...';
        -- No changes here for brevity, but counts are updated in a real scenario
        INSERT INTO posts (author_id, topic_id, title, content, status, slug, like_count, comment_count, view_count)
        VALUES (5, topic_flyer_exp_id, 'title-2',
                'Phần này khá dài. Kinh nghiệm của mình là dành 20 phút đầu cho các part dễ ăn điểm trước, sau đó mới làm các part khó hơn. Mọi người thì sao?',
                'PUBLISHED', 'quan-ly-thoi-gian-flyer-rw', 4, 2, 210)
        RETURNING id INTO post_3_id;

        INSERT INTO user_comments(author_id, post_id, content, status)
        VALUES (6, post_3_id, 'Part 7 (viết truyện) tốn thời gian quá bạn ơi, có cách nào viết nhanh hơn không?',
                'PUBLISHED')
        RETURNING id INTO comment_3_1_id;
        INSERT INTO user_comments(author_id, post_id, parent_comment_id, content, status, like_count)
        VALUES (5, post_3_id, comment_3_1_id,
                'À, phần đó bạn nên lập dàn ý nhanh khoảng 2 phút trước khi viết, chỉ cần gạch đầu dòng các ý chính thôi. Sẽ giúp bạn không bị bí ý tưởng.',
                'PUBLISHED', 1)
        RETURNING id INTO comment_3_2_id;
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_3_id, 3, 'LIKE');
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_3_id, 6, 'LIKE');
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_3_id, 9, 'LIKE');
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_3_id, 10, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_3_2_id, 6, 'LIKE');

        -- SECTION 5: POST 4 (Flyer Achievement) BY USER 3
        -----------------------------------------------------------------------------------
        RAISE NOTICE 'Inserting Post 4...';
        INSERT INTO posts (author_id, topic_id, title, content, status, slug, like_count, comment_count, view_count)
        VALUES (3, topic_flyer_exp_id, 'title-3',
                'Sau 3 tháng ôn luyện cùng con, cuối cùng bé nhà mình cũng đạt được 15 khiên Flyer. Vui quá nên chia sẻ để mọi người cùng có động lực!',
                'PUBLISHED', 'khoe-thanh-tich-15-khien', 5, 1, 300)
        RETURNING id INTO post_4_id;

        INSERT INTO user_comments(author_id, post_id, content, status, like_count)
        VALUES (1, post_4_id, 'Chúc mừng hai mẹ con nhé! Ngưỡng mộ quá.', 'PUBLISHED', 1)
        RETURNING id INTO comment_4_1_id;
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_4_id, 1, 'LIKE');
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_4_id, 2, 'LIKE');
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_4_id, 4, 'LIKE');
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_4_id, 5, 'LIKE');
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_4_id, 10, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_4_1_id, 3, 'LIKE');


        -- SECTION 6: POST 5 (General Discussion) - HEAVILY ENHANCED
        -----------------------------------------------------------------------------------
        RAISE NOTICE 'Inserting Post 5 and its enhanced interactions...';
        INSERT INTO posts (author_id, topic_id, title, content, status, slug, like_count, dislike_count, comment_count,
                           view_count)
        VALUES (1, topic_general_id, 'title-4',
                'Chào cả nhà, mình đang muốn tìm thêm các nguồn học tiếng Anh uy tín, đặc biệt là về từ vựng và phát âm. Mọi người có gợi ý nào không ạ? Cảm ơn nhiều.',
                'PUBLISHED', 'xin-review-app-hoc-tieng-anh', 5, 1, 12, 450)
        RETURNING id INTO post_5_id;

        -- Original comments
        INSERT INTO user_comments(author_id, post_id, content, status, like_count)
        VALUES (9, post_5_id, 'Về từ vựng mình hay dùng Anki (app flashcard) kết hợp với từ điển Oxford.', 'PUBLISHED',
                1)
        RETURNING id INTO comment_5_1_id;
        INSERT INTO user_comments(author_id, post_id, parent_comment_id, content, status)
        VALUES (1, post_5_id, comment_5_1_id, 'Cảm ơn gợi ý của bạn, để mình thử xem.', 'PUBLISHED')
        RETURNING id INTO comment_5_3_id;

        -- Comment with a debate thread
        INSERT INTO user_comments(author_id, post_id, content, status, like_count)
        VALUES (10, post_5_id, 'Phát âm thì bạn có thể dùng app ELSA Speak, nó chấm điểm phát âm khá chính xác đó.',
                'PUBLISHED', 3)
        RETURNING id INTO comment_5_2_id;
        INSERT INTO user_comments(author_id, post_id, parent_comment_id, content, status, like_count)
        VALUES (4, post_5_id, comment_5_2_id,
                'App này có đắt không bạn? Mình thấy quảng cáo nhiều mà hơi ngại vì là sinh viên.', 'PUBLISHED', 1)
        RETURNING id INTO comment_5_4_id;
        INSERT INTO user_comments(author_id, post_id, parent_comment_id, content, status, like_count)
        VALUES (10, post_5_id, comment_5_4_id,
                'Bạn canh đợt sale mua gói trọn đời ấy, tính ra lại rẻ. Mình mua có hơn 1 củ dùng mãi mãi.',
                'PUBLISHED', 2)
        RETURNING id INTO comment_5_5_id;
        INSERT INTO user_comments(author_id, post_id, parent_comment_id, content, status, like_count, dislike_count)
        VALUES (6, post_5_id, comment_5_5_id,
                'Mình dùng thử rồi và thấy AI của nó đôi khi hơi máy móc, không tự nhiên lắm. Với giá đó mình thà thuê gia sư 1-1 vài buổi còn hơn.',
                'PUBLISHED', 1, 1)
        RETURNING id INTO comment_5_6_id;
        INSERT INTO user_comments(author_id, post_id, parent_comment_id, content, status, like_count)
        VALUES (5, post_5_id, comment_5_6_id,
                'Đồng ý với bạn @user6. Dùng Google Assistant luyện phát âm miễn phí cũng là một cách hay.',
                'PUBLISHED', 3)
        RETURNING id INTO comment_5_7_id;

        -- Comment with edit history
        INSERT INTO user_comments(author_id, post_id, content, status, like_count)
        VALUES (7, post_5_id,
                'Mình thấy Duolingo tốt để xây dựng thói quen từ vựng, nhưng để học ngữ pháp chuyên sâu thì mình thích đọc sách "English Grammar in Use" hơn.',
                'PUBLISHED', 4)
        RETURNING id INTO comment_5_8_id;
        -- History for comment 5.8
        INSERT INTO comment_histories(comment_id, old_content, updated_at)
        VALUES (comment_5_8_id, 'Mình dùng Duolingo.', NOW() - INTERVAL '2 hour');
        INSERT INTO comment_histories(comment_id, old_content, updated_at)
        VALUES (comment_5_8_id, 'Mình dùng Duolingo cho từ vựng, nhưng nó không tốt cho ngữ pháp lắm.',
                NOW() - INTERVAL '1 hour');

        -- New thread about podcasts
        INSERT INTO user_comments(author_id, post_id, content, status, like_count)
        VALUES (8, post_5_id, 'Có ai thử học qua podcasts chưa ạ? Xin ít gợi ý với.', 'PUBLISHED', 2)
        RETURNING id INTO comment_5_9_id;
        INSERT INTO user_comments(author_id, post_id, parent_comment_id, content, status, like_count)
        VALUES (3, post_5_id, comment_5_9_id,
                'Bạn nghe "6 Minute English" của BBC đi, vừa ngắn vừa dễ hiểu, có cả transcript.', 'PUBLISHED', 2)
        RETURNING id INTO comment_5_10_id;
        INSERT INTO user_comments(author_id, post_id, parent_comment_id, content, status)
        VALUES (8, post_5_id, comment_5_10_id, 'Cảm ơn bạn nhiều!', 'PUBLISHED')
        RETURNING id INTO comment_5_11_id;

        -- Interactions for Post 5
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_5_id, 8, 'LIKE');
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_5_id, 9, 'LIKE');
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_5_id, 3, 'LIKE');
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_5_id, 4, 'LIKE');
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_5_id, 5, 'LIKE');
        INSERT INTO user_post_interactions(post_id, user_id, type) VALUES (post_5_id, 2, 'DISLIKE');

        -- Interactions for comments in Post 5
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_1_id, 1, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_2_id, 1, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_2_id, 4, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_2_id, 5, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_4_id, 10, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_5_id, 4, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_5_id, 1, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_6_id, 5, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_6_id, 10, 'DISLIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_7_id, 6, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_7_id, 4, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_7_id, 1, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_8_id, 1, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_8_id, 3, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_8_id, 9, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_8_id, 10, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_9_id, 1, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_9_id, 3, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_10_id, 8, 'LIKE');
        INSERT INTO user_comment_interactions(comment_id, user_id, type) VALUES (comment_5_10_id, 1, 'LIKE');

        -- SECTION 7: RANKING
        -----------------------------------------------------------------------------------
        INSERT INTO user_leaderboard
            (user_id, timeframe, period_start, score, rank, updated_at)
        VALUES
            --
            -- Bảng xếp hạng "Từ đầu" (ALL_TIME)
            -- (period_start được cố định là '1970-01-01' để đại diện)
            --
            (3, 'ALL_TIME', '1970-01-01', 5080, 1, CURRENT_TIMESTAMP),
            (1, 'ALL_TIME', '1970-01-01', 4520, 2, CURRENT_TIMESTAMP),
            (5, 'ALL_TIME', '1970-01-01', 3100, 3, CURRENT_TIMESTAMP),
            (2, 'ALL_TIME', '1970-01-01', 2800, 4, CURRENT_TIMESTAMP),
            (4, 'ALL_TIME', '1970-01-01', 1500, 5, CURRENT_TIMESTAMP),

            --
            -- Bảng xếp hạng "Tháng này" (MONTHLY)
            -- (period_start là ngày đầu tiên của tháng 10/2025)
            --
            (1, 'MONTHLY', '2025-10-01', 750, 1, CURRENT_TIMESTAMP),
            (3, 'MONTHLY', '2025-10-01', 680, 2, CURRENT_TIMESTAMP),
            (2, 'MONTHLY', '2025-10-01', 500, 3, CURRENT_TIMESTAMP),
            (5, 'MONTHLY', '2025-10-01', 410, 4, CURRENT_TIMESTAMP),
            (4, 'MONTHLY', '2025-10-01', 220, 5, CURRENT_TIMESTAMP),

            --
            -- Bảng xếp hạng "Tuần này" (WEEKLY)
            -- (period_start là ngày Thứ Hai của tuần này, 13/10/2025)
            --
            (5, 'WEEKLY', '2025-10-13', 150, 1, CURRENT_TIMESTAMP),
            (1, 'WEEKLY', '2025-10-13', 125, 2, CURRENT_TIMESTAMP),
            (2, 'WEEKLY', '2025-10-13', 90, 3, CURRENT_TIMESTAMP),
            (3, 'WEEKLY', '2025-10-13', 70, 4, CURRENT_TIMESTAMP),
            (4, 'WEEKLY', '2025-10-13', 30, 5, CURRENT_TIMESTAMP);
        RAISE NOTICE 'Enhanced sample forum data insertion completed successfully!';
    END
$$;
