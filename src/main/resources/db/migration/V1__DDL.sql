-- ================================================================================= --
-- SECTION 1: ENUM TYPES DEFINITION
-- Định nghĩa các kiểu dữ liệu enum dùng chung cho toàn bộ cơ sở dữ liệu.
-- Việc này giúp đảm bảo tính nhất quán và giới hạn các giá trị hợp lệ cho các cột.
-- ================================================================================= --

DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'user_role_t') THEN CREATE TYPE user_role_t AS ENUM ('ADMIN', 'USER');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'user_status_t') THEN CREATE TYPE user_status_t AS ENUM ('ACTIVE', 'DEACTIVE');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'post_status_t') THEN CREATE TYPE post_status_t AS ENUM ('DRAFT', 'REJECTED', 'PUBLISHED', 'DELETED');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'comment_status_t') THEN CREATE TYPE comment_status_t AS ENUM ('REJECTED', 'PUBLISHED', 'DELETED');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'interaction_type_t') THEN CREATE TYPE interaction_type_t AS ENUM ('LIKE', 'DISLIKE');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'notification_status_t') THEN CREATE TYPE notification_status_t AS ENUM ('UNREAD', 'READ', 'DELETED');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'activity_status_t') THEN CREATE TYPE activity_status_t AS ENUM ('FORUM', 'TEST', 'LEARN', 'PRACTICE', 'SYSTEM');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'test_label_t') THEN CREATE TYPE test_label_t AS ENUM ('FLYER', 'VSTEP');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'vocabulary_level_t') THEN CREATE TYPE vocabulary_level_t AS ENUM ('A1', 'A2', 'B1', 'B2', 'C1', 'C2');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'exercise_level_t') THEN CREATE TYPE exercise_level_t AS ENUM ('EASY', 'MEDIUM', 'HARD');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'content_label_t') THEN CREATE TYPE content_label_t AS ENUM ('FLYER', 'VSTEP', 'NOTEBOOK');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'topic_type_t') THEN CREATE TYPE topic_type_t AS ENUM ('POST', 'VOCABULARY', 'QUESTION', 'EXERCISE');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'learning_type_t') THEN CREATE TYPE learning_type_t AS ENUM ('V', 'G', 'P');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'vstep_test_part_skill_t') THEN CREATE TYPE vstep_test_part_skill_t AS ENUM ('S', 'L', 'R', 'W');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'flyer_test_part_skill_t') THEN CREATE TYPE flyer_test_part_skill_t AS ENUM ('S', 'L', 'RW');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'test_status_t') THEN CREATE TYPE test_status_t AS ENUM ('IN_PROGRESS', 'COMPLETED', 'CANCELLED');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'mcq_answer_t') THEN CREATE TYPE mcq_answer_t AS ENUM ('A', 'B', 'C', 'D');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'mcq_type_t') THEN CREATE TYPE mcq_type_t AS ENUM ('L', 'R');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'pronunciation_exercise_type_t') THEN CREATE TYPE pronunciation_exercise_type_t AS ENUM ('WORD', 'SENTENCE', 'PARAGRAPH');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'flyer_question_type_t') THEN CREATE TYPE flyer_question_type_t AS ENUM ('L', 'RW', 'S');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'leaderboard_timeframe_t') THEN CREATE TYPE leaderboard_timeframe_t AS ENUM ('WEEKLY', 'MONTHLY', 'ALL_TIME');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'grammar_exercises_type_t') THEN CREATE TYPE grammar_exercises_type_t AS ENUM ('FILL_IN_THE_BLANK', 'COMPLETE_THE_SENTENCE', 'REARRANGE', 'REWRITE_THE_SENTENCE');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'listening_exercises_type_t') THEN CREATE TYPE listening_exercises_type_t AS ENUM ('FILL_IN_THE_BLANK', 'DICTATION');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'token_transaction_type_t') THEN CREATE TYPE token_transaction_type_t AS ENUM ('GIVE', 'REWARD', 'RECHARGE');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'currency_type_t') THEN CREATE TYPE currency_type_t AS ENUM ('VND', 'USD');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'payment_status_t') THEN CREATE TYPE payment_status_t AS ENUM ('PENDING', 'SUCCESS', 'FAILED');
        END IF;
    END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'notebook_type_t') THEN CREATE TYPE notebook_type_t AS ENUM ('VOCABULARY', 'GRAMMAR');
        END IF;
    END
$$;
DO
$$
BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'notification_type_t') THEN CREATE TYPE notification_type_t AS ENUM ('FORUM', 'TEST', 'LEARN', 'PRACTICE', 'SYSTEM');
END IF;
END
$$;
DO
$$
BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'token_definition_t') THEN CREATE TYPE token_definition_t AS ENUM ('AWARD', 'LEADERBOARD', 'STREAK', 'RECHARGE');
END IF;
END
$$;
DO
$$
    BEGIN
        IF NOT EXISTS(SELECT 1 FROM pg_type WHERE typname = 'chat_role_t') THEN CREATE TYPE chat_role_t AS ENUM ('USER', 'AI');
        END IF;
    END
$$;
-- ================================================================================= --
-- SECTION 2: CORE TABLES
-- Các bảng cốt lõi của hệ thống, không có hoặc có rất ít phụ thuộc.
-- Bao gồm người dùng, chủ đề, và các nội dung học tập chính.
-- ================================================================================= --

-- Bảng lưu trữ thông tin người dùng
CREATE TABLE IF NOT EXISTS users
(
    id             INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username       VARCHAR(255) UNIQUE NOT NULL,
    email          VARCHAR(255) UNIQUE NOT NULL,
    password       VARCHAR(1000)       NOT NULL,
    phone          VARCHAR(11) UNIQUE,
    avatar_url     VARCHAR(255),
    google_id      VARCHAR(255) UNIQUE,
    facebook_id    VARCHAR(255) UNIQUE,
    streak         INTEGER   DEFAULT 0,
    longest_streak INTEGER   DEFAULT 0,
    token_amount   INTEGER   DEFAULT 0,
    last_login_at  TIMESTAMP,
    role           user_role_t DEFAULT 'USER',
    status         user_status_t DEFAULT 'ACTIVE',
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at     TIMESTAMP
);
COMMENT ON TABLE users IS 'Lưu trữ thông tin tài khoản của người dùng.';
COMMENT ON COLUMN users.id IS 'ID định danh duy nhất cho mỗi người dùng.';
COMMENT ON COLUMN users.username IS 'Tên đăng nhập duy nhất của người dùng.';
COMMENT ON COLUMN users.email IS 'Địa chỉ email duy nhất của người dùng.';
COMMENT ON COLUMN users.password IS 'Mật khẩu đã được băm (hashed).';
COMMENT ON COLUMN users.phone IS 'Số điện thoại duy nhất của người dùng (tùy chọn).';
COMMENT ON COLUMN users.avatar_url IS 'URL đến ảnh đại diện của người dùng.';
COMMENT ON COLUMN users.google_id IS 'ID Google duy nhất dùng cho đăng nhập bằng Google.';
COMMENT ON COLUMN users.facebook_id IS 'ID Facebook duy nhất dùng cho đăng nhập bằng Facebook.';
COMMENT ON COLUMN users.streak IS 'Số ngày học liên tiếp hiện tại.';
COMMENT ON COLUMN users.longest_streak IS 'Chuỗi ngày học liên tiếp dài nhất từng đạt được.';
COMMENT ON COLUMN users.token_amount IS 'Số lượng token hiện tại mà người dùng sở hữu.';
COMMENT ON COLUMN users.last_login_at IS 'Thời điểm đăng nhập lần cuối.';
COMMENT ON COLUMN users.role IS 'Vai trò của người dùng trong hệ thống (ADMIN, USER).';
COMMENT ON COLUMN users.status IS 'Trạng thái tài khoản (ACTIVE, DEACTIVE).';
COMMENT ON COLUMN users.created_at IS 'Thời điểm tài khoản được tạo.';
COMMENT ON COLUMN users.updated_at IS 'Thời điểm thông tin tài khoản được cập nhật lần cuối.';

--Tạo bảng lưu lịch sử tin nhắn với chatbot
CREATE TABLE chat_histories (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    role chat_role_t,
    user_id INTEGER NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    message TEXT NOT NULL,
    image_path   VARCHAR(255),
    prompt_tokens INTEGER,
    completion_tokens INTEGER,
    FOREIGN KEY (user_id) REFERENCES users (id)
);
COMMENT ON TABLE chat_histories IS 'Lưu trữ chi tiết lịch sử trò chuyện giữa người dùng và Chatbot AI.';
COMMENT ON COLUMN chat_histories.id IS 'ID định danh duy nhất cho mỗi tin nhắn.';
COMMENT ON COLUMN chat_histories.role IS 'Vai trò của thực thể gửi tin nhắn (USER, AI).';
COMMENT ON COLUMN chat_histories.user_id IS 'ID người dùng tham gia cuộc hội thoại.';
COMMENT ON COLUMN chat_histories.message IS 'Nội dung tin nhắn văn bản.';
COMMENT ON COLUMN chat_histories.image_path IS 'Đường dẫn lưu trữ hình ảnh nếu hội thoại có kèm ảnh phân tích.';
COMMENT ON COLUMN chat_histories.prompt_tokens IS 'Số lượng token đầu vào tính theo cơ chế của mô hình AI.';
COMMENT ON COLUMN chat_histories.completion_tokens IS 'Số lượng token phản hồi được tạo ra bởi AI.';

CREATE TABLE token_definition (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    code VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT true,
    description TEXT,
    token_amount INT DEFAULT 0,
    current_price            DECIMAL(12, 2),
    currency         currency_type_t,
    type token_definition_t

);
COMMENT ON TABLE token_definition IS 'Định nghĩa các gói nạp token hoặc các sự kiện tích lũy token.';
COMMENT ON COLUMN token_definition.id IS 'ID định danh duy nhất.';
COMMENT ON COLUMN token_definition.code IS 'Mã định danh gói hoặc sự kiện (VD: "RECHARGE_BASIC", "DAILY_STREAK").';
COMMENT ON COLUMN token_definition.is_active IS 'Định nghĩa này có đang kích hoạt hay không.';
COMMENT ON COLUMN token_definition.description IS 'Mô tả về gói nạp hoặc lý do nhận token.';
COMMENT ON COLUMN token_definition.token_amount IS 'Số lượng token tương ứng của định nghĩa này.';
COMMENT ON COLUMN token_definition.current_price IS 'Giá tiền thực tế để mua gói (áp dụng cho type = RECHARGE).';
COMMENT ON COLUMN token_definition.currency IS 'Đơn vị tiền tệ thanh toán (VND, USD).';
COMMENT ON COLUMN token_definition.type IS 'Phân loại nguồn gốc token: AWARD (thưởng), LEADERBOARD (xếp hạng), STREAK (chuỗi ngày học).';

CREATE TABLE payment_transactions
(
    id                     INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id                INT              NOT NULL,
    transaction_reference  VARCHAR(100)     NOT NULL UNIQUE,
    amount                 DECIMAL(12, 2)   NOT NULL,
    currency               currency_type_t  NOT NULL,
    token_amount           INT              NOT NULL,
    status                 payment_status_t NOT NULL DEFAULT 'PENDING',
    payment_method         VARCHAR(50),
    gateway_transaction_id VARCHAR(255),
    gateway_message        TEXT,
    created_at             TIMESTAMP                 DEFAULT CURRENT_TIMESTAMP,
    updated_at             TIMESTAMP,
    completed_at           TIMESTAMP,
    FOREIGN KEY (user_id)  REFERENCES users (id)
);
COMMENT ON TABLE payment_transactions IS 'Lưu trữ các giao dịch thanh toán bằng tiền thật (money transactions).';
COMMENT ON COLUMN payment_transactions.id IS 'ID định danh duy nhất cho mỗi giao dịch.';
COMMENT ON COLUMN payment_transactions.user_id IS 'ID người dùng thực hiện giao dịch.';
COMMENT ON COLUMN payment_transactions.transaction_reference IS 'Mã giao dịch duy nhất do hệ thống tạo ra để gửi cho cổng thanh toán.';
COMMENT ON COLUMN payment_transactions.amount IS 'Snapshot: Giá tiền thật tại thời điểm giao dịch được tạo.';
COMMENT ON COLUMN payment_transactions.currency IS 'Loại tiền tệ được sử dụng trong giao dịch (VD: VND, USD).';
COMMENT ON COLUMN payment_transactions.token_amount IS 'Snapshot: Số token sẽ nhận được tại thời điểm giao dịch được tạo.';
COMMENT ON COLUMN payment_transactions.status IS 'Trạng thái của giao dịch tiền thật (PENDING, SUCCESS, FAILED).';
COMMENT ON COLUMN payment_transactions.payment_method IS 'Hệ thống thanh toán mà người dùng chọn (SePAY, PayOS).';
COMMENT ON COLUMN payment_transactions.gateway_transaction_id IS 'Mã giao dịch hệ thống thanh toán (SePAY, PayOS) trả về để đối soát.';
COMMENT ON COLUMN payment_transactions.gateway_message IS 'Lưu trữ thông điệp, mã lỗi, hoặc lý do thất bại chi tiết từ cổng thanh toán trả về.';
COMMENT ON COLUMN payment_transactions.created_at IS 'Thời điểm giao dịch được tạo trong hệ thống.';
COMMENT ON COLUMN payment_transactions.updated_at IS 'Thời điểm giao dịch được cập nhật gần nhất (VD: thay đổi trạng thái).';
COMMENT ON COLUMN payment_transactions.completed_at IS 'Thời điểm giao dịch được xác nhận là SUCCESS hoặc FAILED.';

CREATE TABLE token_transactions
(
    id                     INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    receiver_id            INT                        NOT NULL,
    giver_user             INT,
    amount                 INT                        NOT NULL,
    transaction_type       token_transaction_type_t   NOT NULL,
    payment_transaction_id INT,
    balance_after          INT                        NOT NULL,
    created_at             TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (receiver_id) REFERENCES users (id),
    FOREIGN KEY (giver_user) REFERENCES users (id),
    FOREIGN KEY (payment_transaction_id) REFERENCES payment_transactions (id)
);

COMMENT ON TABLE token_transactions IS 'Hoạt động như một sổ cái (ledger), ghi lại TẤT CẢ các thay đổi (cộng/trừ) token.';
COMMENT ON COLUMN token_transactions.id IS 'ID định danh duy nhất cho mỗi giao dịch token.';
COMMENT ON COLUMN token_transactions.receiver_id IS 'ID người dùng thực hiện giao dịch token và là người nhận token.';
COMMENT ON COLUMN token_transactions.giver_user IS 'ID người dùng thực hiện giao dịch token và là người cho token.';
COMMENT ON COLUMN token_transactions.amount IS 'Số lượng token thay đổi (Dương: nạp/thưởng, Âm: tiêu dùng).';
COMMENT ON COLUMN token_transactions.transaction_type IS 'Loại giao dịch token (GIVE, REWARD, RECHARGE).';
COMMENT ON COLUMN token_transactions.payment_transaction_id IS 'Khóa ngoại (chỉ có giá trị khi nạp) liên kết đến giao dịch tiền thật tương ứng.';
COMMENT ON COLUMN token_transactions.balance_after IS 'Số dư token của người dùng ngay sau khi giao dịch này hoàn tất.';
COMMENT ON COLUMN token_transactions.created_at IS 'Thời điểm giao dịch token được ghi nhận trong hệ thống.';

CREATE TABLE settings
(
                          id                     INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                          name VARCHAR(255),
                          value JSONB,
                          created_at             TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                          updated_at    TIMESTAMP
);
COMMENT ON TABLE settings IS 'Lưu trữ các cấu hình hệ thống dưới dạng key-value (JSONB).';
COMMENT ON COLUMN settings.id IS 'ID định danh cấu hình hệ thống dưới dạng key-value (JSONB).';
COMMENT ON COLUMN settings.name IS 'Tên định danh của cấu hình.';
COMMENT ON COLUMN settings.value IS 'Giá trị cấu hình lưu dưới dạng JSON để linh hoạt giá trị.';

CREATE TABLE feature_groups
(
                                id                     INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                                group_code VARCHAR(50) UNIQUE NOT NULL,
                                name VARCHAR(255) NOT NULL,
                                description TEXT,
                                created_at             TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                                updated_at    TIMESTAMP
);
COMMENT ON TABLE feature_groups IS 'Phân nhóm các tính năng của hệ thống (VD: "Học tập", "Cộng đồng", "AI").';
COMMENT ON COLUMN feature_groups.id IS 'ID định danh nhóm tính năng của hệ thống.';
COMMENT ON COLUMN feature_groups.group_code IS 'Mã nhóm viết hoa, không dấu (VD: "LEARNING_TOOLS").';
COMMENT ON COLUMN feature_groups.name IS 'Tên hiển thị của nhóm tính năng.';

CREATE TABLE feature_list (
                              id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                              code VARCHAR(100) UNIQUE NOT NULL,
                              group_code VARCHAR(50) REFERENCES feature_groups(group_code) ON DELETE CASCADE,
                              name VARCHAR(255) NOT NULL,
                              description TEXT,
                              is_plus BOOLEAN DEFAULT false,
                              token_demand INTEGER DEFAULT 0,
                              is_active BOOLEAN DEFAULT true,
                              role user_role_t,
                              created_at             TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                              updated_at    TIMESTAMP
);
COMMENT ON TABLE feature_list IS 'Danh sách các tính năng chi tiết của hệ thống.';
COMMENT ON COLUMN feature_list.id IS 'ID định danh duy nhất cho mỗi tính năng.';
COMMENT ON COLUMN feature_list.code IS 'Mã code duy nhất của tính năng (VD: "AI_WRITING_CHECK", "PREMIUM_TEST").';
COMMENT ON COLUMN feature_list.group_code IS 'Mã nhóm tính năng, tham chiếu từ bảng feature_groups.';
COMMENT ON COLUMN feature_list.name IS 'Tên hiển thị của tính năng.';
COMMENT ON COLUMN feature_list.description IS 'Mô tả chi tiết về chức năng và cách hoạt động.';
COMMENT ON COLUMN feature_list.is_plus IS 'Đánh dấu tính năng dành riêng cho tài khoản Plus (true: Có, false: Không).';
COMMENT ON COLUMN feature_list.token_demand IS 'Số lượng token tiêu tốn cho mỗi lần sử dụng tính năng này.';
COMMENT ON COLUMN feature_list.is_active IS 'Trạng thái kích hoạt của tính năng trên hệ thống.';
COMMENT ON COLUMN feature_list.role IS 'Vai trò tối thiểu (ADMIN, USER) để sử dụng tính năng.';


-- Bảng lưu trữ các chủ đề chung
CREATE TABLE IF NOT EXISTS topics
(
    id   INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    type topic_type_t NOT NULL,
    UNIQUE (name, type)
);
COMMENT ON TABLE topics IS 'Lưu trữ các chủ đề (topics) cho bài viết, từ vựng, câu hỏi.';
COMMENT ON COLUMN topics.id IS 'ID định danh duy nhất cho mỗi chủ đề.';
COMMENT ON COLUMN topics.name IS 'Tên của chủ đề.';
COMMENT ON COLUMN topics.type IS 'Loại chủ đề (POST, VOCABULARY, QUESTION, LISTENING_EXERCISE) để phân biệt các chủ đề trùng tên nhưng khác ngữ cảnh.';


-- Bảng lưu trữ kiến thức ngữ pháp
CREATE TABLE IF NOT EXISTS grammars
(
    id            INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name          VARCHAR(255) NOT NULL,
    content       TEXT         NOT NULL,
    example       TEXT,
    label         content_label_t,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at    TIMESTAMP,
    is_deleted    BOOLEAN DEFAULT FALSE
);
COMMENT ON TABLE grammars IS 'Lưu trữ các bài học về ngữ pháp.';
COMMENT ON COLUMN grammars.id IS 'ID định danh duy nhất cho mỗi điểm ngữ pháp.';
COMMENT ON COLUMN grammars.name IS 'Tên của điểm ngữ pháp.';
COMMENT ON COLUMN grammars.content IS 'Nội dung chi tiết giải thích điểm ngữ pháp.';
COMMENT ON COLUMN grammars.example IS 'Ví dụ minh họa.';
COMMENT ON COLUMN grammars.label IS 'Nhãn phân loại (FLYER, VSTEP).';
COMMENT ON COLUMN grammars.created_at IS 'Thời gian tạo.';
COMMENT ON COLUMN grammars.updated_at IS 'Thời gian cập nhật.';
COMMENT ON COLUMN grammars.is_deleted IS 'Trạng thái xóa.';


-- Bảng lưu trữ kiến thức phát âm
CREATE TABLE IF NOT EXISTS pronunciations
(
    id               INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    audio_url        VARCHAR(255) NOT NULL,
    video_url        VARCHAR(255),
    ipa              VARCHAR(50),
    explanation      TEXT,
    confusing_ipa_id INTEGER,
    differentiation  TEXT,
    example          TEXT,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at    TIMESTAMP,
    is_deleted    BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_pronunciations_self FOREIGN KEY (confusing_ipa_id) REFERENCES pronunciations (id)
);
COMMENT ON TABLE pronunciations IS 'Lưu trữ các bài học về phát âm.';
COMMENT ON COLUMN pronunciations.id IS 'ID định danh duy nhất cho mỗi bài học phát âm.';
COMMENT ON COLUMN pronunciations.audio_url IS 'URL đến file âm thanh phát âm mẫu.';
COMMENT ON COLUMN pronunciations.video_url IS 'URL đến video hướng dẫn phát âm (nếu có).';
COMMENT ON COLUMN pronunciations.ipa IS 'Ký hiệu phiên âm quốc tế.';
COMMENT ON COLUMN pronunciations.explanation IS 'Giải thích chi tiết về cách phát âm.';
COMMENT ON COLUMN pronunciations.confusing_ipa_id IS 'Tham chiếu đến một âm khác dễ gây nhầm lẫn (self-reference).';
COMMENT ON COLUMN pronunciations.differentiation IS 'Giải thích sự khác biệt với âm dễ nhầm lẫn.';
COMMENT ON COLUMN pronunciations.example IS 'Ví dụ từ hoặc câu sử dụng âm này.';
COMMENT ON COLUMN pronunciations.created_at IS 'Thời gian tạo.';
COMMENT ON COLUMN pronunciations.updated_at IS 'Thời gian cập nhật.';
COMMENT ON COLUMN pronunciations.is_deleted IS 'Trạng thái xóa.';

-- Bảng từ vựng
CREATE TABLE IF NOT EXISTS vocabularies
(
    id             INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    part_of_speech VARCHAR(50)  NOT NULL,
    ipa            VARCHAR(50)  NOT NULL,
    word           VARCHAR(255) NOT NULL,
    meaning        VARCHAR(255) NOT NULL,
    definition     TEXT         NOT NULL,
    example        TEXT,
    level          vocabulary_level_t,
    label          content_label_t,
    topic_id       INTEGER      NOT NULL,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at    TIMESTAMP,
    is_deleted    BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_vocabularies_topics FOREIGN KEY (topic_id) REFERENCES topics (id)
);
COMMENT ON TABLE vocabularies IS 'Lưu trữ kho từ vựng chung của hệ thống.';
COMMENT ON COLUMN vocabularies.id IS 'ID định danh duy nhất cho mỗi từ vựng.';
COMMENT ON COLUMN vocabularies.part_of_speech IS 'Loại từ (danh từ, động từ...).';
COMMENT ON COLUMN vocabularies.ipa IS 'Phiên âm quốc tế của từ.';
COMMENT ON COLUMN vocabularies.word IS 'Từ vựng.';
COMMENT ON COLUMN vocabularies.meaning IS 'Nghĩa tiếng Việt của từ.';
COMMENT ON COLUMN vocabularies.definition IS 'Định nghĩa chi tiết bằng tiếng Anh hoặc tiếng Việt.';
COMMENT ON COLUMN vocabularies.example IS 'Câu ví dụ sử dụng từ vựng.';
COMMENT ON COLUMN vocabularies.level IS 'Cấp độ từ vựng theo khung CEFR.';
COMMENT ON COLUMN vocabularies.label IS 'Nhãn phân loại (FLYER, VSTEP).';
COMMENT ON COLUMN vocabularies.topic_id IS 'Từ vựng này thuộc chủ đề nào.';
COMMENT ON COLUMN vocabularies.created_at IS 'Thời gian tạo.';
COMMENT ON COLUMN vocabularies.updated_at IS 'Thời gian cập nhật.';
COMMENT ON COLUMN vocabularies.is_deleted IS 'Trạng thái xóa.';

-- Bảng lưu trữ các bài thi (đề thi tổng quát)
CREATE TABLE IF NOT EXISTS tests
(
    id            INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name          VARCHAR(255) NOT NULL,
    attempt_count INTEGER DEFAULT 0,
    test_label    test_label_t NOT NULL
);
COMMENT ON TABLE tests IS 'Lưu trữ thông tin về các đề thi gốc (VSTEP, Flyer).';
COMMENT ON COLUMN tests.id IS 'ID định danh duy nhất cho mỗi đề thi.';
COMMENT ON COLUMN tests.name IS 'Tên của đề thi, ví dụ: "Đề thi VSTEP mẫu số 1".';
COMMENT ON COLUMN tests.attempt_count IS 'Tổng số lượt làm bài thi này.';
COMMENT ON COLUMN tests.test_label IS 'Nhãn để phân loại loại bài thi (FLYER, VSTEP).';

-- Bảng bài đăng (posts) của người dùng hoặc admin
CREATE TABLE IF NOT EXISTS posts
(
    id            INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title         TEXT    NOT NULL UNIQUE,
    content       TEXT    NOT NULL,
    topic_id      INTEGER NOT NULL,
    author_id     INTEGER NOT NULL,
    status        post_status_t,
    like_count    INTEGER   DEFAULT 0,
    dislike_count INTEGER   DEFAULT 0,
    comment_count INTEGER   DEFAULT 0,
    view_count    INTEGER   DEFAULT 0,
    slug          VARCHAR(255) UNIQUE,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at    TIMESTAMP,
    CONSTRAINT fk_posts_topics FOREIGN KEY (topic_id) REFERENCES topics (id),
    CONSTRAINT fk_posts_users FOREIGN KEY (author_id) REFERENCES users (id)
);
COMMENT ON TABLE posts IS 'Lưu trữ các bài đăng trên diễn đàn hoặc blog.';
COMMENT ON COLUMN posts.id IS 'ID định danh duy nhất cho mỗi bài đăng.';
COMMENT ON COLUMN posts.content IS 'Tiêu đề của bài đăng.';
COMMENT ON COLUMN posts.content IS 'Nội dung của bài đăng.';
COMMENT ON COLUMN posts.topic_id IS 'Khóa ngoại tham chiếu đến chủ đề của bài đăng.';
COMMENT ON COLUMN posts.author_id IS 'ID của người tạo bài đăng.';
COMMENT ON COLUMN posts.status IS 'Trạng thái của bài đăng (''DRAFT'', ''REJECTED'', ''PUBLISHED'', ''DELETED'').';
COMMENT ON COLUMN posts.like_count IS 'Tổng số lượt thích.';
COMMENT ON COLUMN posts.dislike_count IS 'Tổng số lượt không thích.';
COMMENT ON COLUMN posts.comment_count IS 'Tổng số bình luận.';
COMMENT ON COLUMN posts.view_count IS 'Tổng số lượt xem.';
COMMENT ON COLUMN posts.slug IS 'Chuỗi định danh duy nhất cho URL thân thiện.';
COMMENT ON COLUMN posts.created_at IS 'Thời điểm tạo bài đăng.';
COMMENT ON COLUMN posts.updated_at IS 'Thời điểm cập nhật bài đăng lần cuối.';


-- Bảng bình luận của người dùng
CREATE TABLE IF NOT EXISTS user_comments
(
    id                INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    author_id         INTEGER NOT NULL,
    post_id           INTEGER NOT NULL,
    parent_comment_id INTEGER,
    like_count        INTEGER   DEFAULT 0,
    dislike_count     INTEGER   DEFAULT 0,
    content           TEXT    NOT NULL,
    status            comment_status_t NOT NULL,
    created_at        TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at        TIMESTAMP,
    CONSTRAINT fk_user_comments_users FOREIGN KEY (author_id) REFERENCES users (id),
    CONSTRAINT fk_user_comments_posts FOREIGN KEY (post_id) REFERENCES posts (id),
    CONSTRAINT fk_user_comments_self FOREIGN KEY (parent_comment_id) REFERENCES user_comments (id)
);
COMMENT ON TABLE user_comments IS 'Lưu trữ các bình luận cho bài đăng.';
COMMENT ON COLUMN user_comments.id IS 'ID định danh duy nhất cho mỗi bình luận.';
COMMENT ON COLUMN user_comments.author_id IS 'ID của người viết bình luận.';
COMMENT ON COLUMN user_comments.post_id IS 'ID của bài đăng mà bình luận này thuộc về.';
COMMENT ON COLUMN user_comments.parent_comment_id IS 'ID của bình luận cha (dùng cho bình luận trả lời).';
COMMENT ON COLUMN user_comments.like_count IS 'Tổng số lượt thích.';
COMMENT ON COLUMN user_comments.dislike_count IS 'Tổng số lượt không thích.';
COMMENT ON COLUMN user_comments.content IS 'Nội dung của bình luận.';
COMMENT ON COLUMN user_comments.status IS 'Trạng thái của bình luận (''REJECTED'', ''PUBLISHED'', ''DELETED'').';
COMMENT ON COLUMN user_comments.created_at IS 'Thời điểm tạo bình luận.';
COMMENT ON COLUMN user_comments.updated_at IS 'Thời điểm cập nhật bình luận lần cuối.';


-- Bảng lịch sử chỉnh sửa bình luận
CREATE TABLE IF NOT EXISTS comment_histories
(
    id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    old_content    TEXT      NOT NULL,
    updated_at TIMESTAMP NOT NULL,
    comment_id INTEGER   NOT NULL,
    CONSTRAINT fk_comment_histories_user_comments FOREIGN KEY (comment_id) REFERENCES user_comments (id)
);
COMMENT ON TABLE comment_histories IS 'Lưu vết các lần chỉnh sửa nội dung của một bình luận.';
COMMENT ON COLUMN comment_histories.id IS 'ID định danh duy nhất cho mỗi lịch sử chỉnh sửa.';
COMMENT ON COLUMN comment_histories.old_content IS 'Nội dung cũ của bình luận trước khi chỉnh sửa.';
COMMENT ON COLUMN comment_histories.updated_at IS 'Thời điểm thực hiện chỉnh sửa.';
COMMENT ON COLUMN comment_histories.comment_id IS 'ID của bình luận đã được chỉnh sửa.';


-- Bảng ghi nhận tương tác (like/dislike) của người dùng với bình luận
CREATE TABLE IF NOT EXISTS user_comment_interactions
(
    comment_id INTEGER            NOT NULL,
    user_id    INTEGER            NOT NULL,
    type       interaction_type_t NOT NULL,
    PRIMARY KEY (comment_id, user_id),
    CONSTRAINT fk_interactions_user_comments FOREIGN KEY (comment_id) REFERENCES user_comments (id),
    CONSTRAINT fk_interactions_users_c FOREIGN KEY (user_id) REFERENCES users (id)
);
COMMENT ON TABLE user_comment_interactions IS 'Bảng trung gian lưu trữ lượt thích/không thích của người dùng cho mỗi bình luận.';
COMMENT ON COLUMN user_comment_interactions.comment_id IS 'ID của bình luận được tương tác.';
COMMENT ON COLUMN user_comment_interactions.user_id IS 'ID của người dùng thực hiện tương tác.';
COMMENT ON COLUMN user_comment_interactions.type IS 'Loại tương tác (LIKE hoặc DISLIKE).';


-- Bảng ghi nhận tương tác (like/dislike) của người dùng với bài đăng
CREATE TABLE IF NOT EXISTS user_post_interactions
(
    post_id INTEGER            NOT NULL,
    user_id INTEGER            NOT NULL,
    type    interaction_type_t NOT NULL,
    PRIMARY KEY (post_id, user_id),
    CONSTRAINT fk_interactions_posts FOREIGN KEY (post_id) REFERENCES posts (id),
    CONSTRAINT fk_interactions_users_p FOREIGN KEY (user_id) REFERENCES users (id)
);
COMMENT ON TABLE user_post_interactions IS 'Bảng trung gian lưu trữ lượt thích/không thích của người dùng cho mỗi bài đăng.';
COMMENT ON COLUMN user_post_interactions.post_id IS 'ID của bài đăng được tương tác.';
COMMENT ON COLUMN user_post_interactions.user_id IS 'ID của người dùng thực hiện tương tác.';
COMMENT ON COLUMN user_post_interactions.type IS 'Loại tương tác (LIKE hoặc DISLIKE).';

CREATE TABLE IF NOT EXISTS user_leaderboard
(
    user_id      INTEGER                 NOT NULL,
    timeframe    leaderboard_timeframe_t NOT NULL,
    period_start DATE                    NOT NULL,
    score        INTEGER   DEFAULT 0,
    rank         INTEGER,
    updated_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, timeframe, period_start),
    CONSTRAINT fk_leaderboard_users FOREIGN KEY (user_id) REFERENCES users (id)
);

COMMENT ON TABLE user_leaderboard IS 'Lưu trữ điểm và thứ hạng đã tính toán cho người dùng theo tuần, tháng, và toàn thời gian.';
COMMENT ON COLUMN user_leaderboard.user_id IS 'ID của người dùng được xếp hạng.';
COMMENT ON COLUMN user_leaderboard.timeframe IS 'Khung thời gian xếp hạng (WEEKLY, MONTHLY, ALL_TIME).';
COMMENT ON COLUMN user_leaderboard.period_start IS 'Ngày bắt đầu của chu kỳ tính điểm.';
--   - WEEKLY: Ngày thứ Hai của tuần (vd: '2025-10-13')
--   - MONTHLY: Ngày đầu tiên của tháng (vd: '2025-10-01')
--   - ALL_TIME: Một ngày cố định, vd '1970-01-01'
COMMENT ON COLUMN user_leaderboard.score IS 'Tổng điểm tính toán được.';
COMMENT ON COLUMN user_leaderboard.rank IS 'Thứ hạng của người dùng trong chu kỳ này.';
COMMENT ON COLUMN user_leaderboard.updated_at IS 'Thời điểm tính toán và cập nhật hàng này lần cuối.';
-- ================================================================================= --
-- SECTION 4: USER-SPECIFIC DATA (History, Notifications, Notebooks)
-- Các bảng lưu trữ dữ liệu cá nhân của người dùng như lịch sử, thông báo, sổ tay.
-- ================================================================================= --

-- Bảng thông báo
CREATE TABLE IF NOT EXISTS notifications
(
    id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id    INTEGER NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    title      VARCHAR(255),
    message    TEXT NOT NULL,
    url        VARCHAR(255),
    type       notification_type_t NOT NULL,
    status     notification_status_t DEFAULT 'UNREAD',
    CONSTRAINT fk_notifications_users_receiver FOREIGN KEY (user_id) REFERENCES users (id)
);
COMMENT ON TABLE notifications IS 'Lưu trữ thông báo gửi đến người dùng.';
COMMENT ON COLUMN notifications.id IS 'ID định danh duy nhất cho mỗi thông báo.';
COMMENT ON COLUMN notifications.user_id IS 'Người nhận thông báo.';
COMMENT ON COLUMN notifications.created_at IS 'Thời điểm tạo thông báo.';
COMMENT ON COLUMN notifications.title IS 'Tiêu đề của thông báo.';
COMMENT ON COLUMN notifications.message IS 'Nội dung chi tiết của thông báo.';
COMMENT ON COLUMN notifications.url IS 'URL liên kết (nếu có) để người dùng nhấp vào.';
COMMENT ON COLUMN notifications.type IS 'Loại thông báo (''FORUM'', ''TEST'', ''LEARN'', ''PRACTICE'', ''SYSTEM'').';
COMMENT ON COLUMN notifications.status IS 'Trạng thái của thông báo (UNREAD, READ, DELETED).';


-- Bảng lịch sử hoạt động
CREATE TABLE IF NOT EXISTS activity_histories
(
    id            INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id       INTEGER NOT NULL,
    status        activity_status_t NOT NULL,
    url           VARCHAR(255),
    title         VARCHAR(255),
    message       TEXT NOT NULL,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_activity_histories_users FOREIGN KEY (user_id) REFERENCES users (id)
);
COMMENT ON TABLE activity_histories IS 'Ghi lại các hoạt động quan trọng của người dùng trên hệ thống.';
COMMENT ON COLUMN activity_histories.id IS 'ID định danh duy nhất cho mỗi hoạt động.';
COMMENT ON COLUMN activity_histories.user_id IS 'ID của người dùng thực hiện hoạt động.';
COMMENT ON COLUMN activity_histories.status IS 'Loại hoạt động (''SUCCESS'', ''FAILED'', ''CANCELLED'').';
COMMENT ON COLUMN activity_histories.url IS 'URL liên quan đến hoạt động.';
COMMENT ON COLUMN activity_histories.title IS 'Tiêu đề tóm tắt hoạt động.';
COMMENT ON COLUMN activity_histories.message IS 'Mô tả chi tiết về hoạt động.';
COMMENT ON COLUMN activity_histories.created_at IS 'Thời điểm hoạt động diễn ra.';


-- Sổ tay cá nhân
CREATE TABLE IF NOT EXISTS notebooks
(
    id             INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    created_at     TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
    type           notebook_type_t NOT NULL,
    owner_id       INTEGER      NOT NULL,
    CONSTRAINT fk_notebooks_users FOREIGN KEY (owner_id) REFERENCES users (id)
);
COMMENT ON TABLE notebooks IS 'Lưu trữ sổ tay cá nhân của người dùng.';
COMMENT ON COLUMN notebooks.id IS 'ID định danh duy nhất cho mỗi từ trong sổ tay.';
COMMENT ON COLUMN notebooks.created_at IS 'Thời điểm tạo sổ tay.';
COMMENT ON COLUMN notebooks.type IS 'Loại của sổ tay(VOCABULARY, GRAMMAR).';
COMMENT ON COLUMN notebooks.owner_id IS 'ID của người sở hữu sổ tay.';


CREATE TABLE IF NOT EXISTS notebook_entries
(
    id             INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    notebook_id INT NOT NULL,
    vocabulary_id INT,
    grammar_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    learned_at TIMESTAMP,
    updated_at TIMESTAMP,
    last_review_time TIMESTAMP,
    CONSTRAINT chk_entry_type CHECK (
        (vocabulary_id IS NOT NULL AND grammar_id IS NULL) OR
        (vocabulary_id IS NULL AND grammar_id IS NOT NULL)),
    CONSTRAINT uq_vocab_in_notebook UNIQUE (notebook_id, vocabulary_id),
    CONSTRAINT uq_grammar_in_notebook UNIQUE (notebook_id, grammar_id),
    CONSTRAINT fk_vocabulary_nb   FOREIGN KEY (vocabulary_id) REFERENCES vocabularies (id),
    CONSTRAINT fk_grammar_nb      FOREIGN KEY (grammar_id) REFERENCES grammars (id),
    CONSTRAINT fk_notebook FOREIGN KEY (notebook_id) REFERENCES notebooks (id)
);
COMMENT ON TABLE notebook_entries IS
'Lưu trữ các mục (từ vựng hoặc ngữ pháp) mà người dùng đã thêm vào sổ tay cá nhân.
Mỗi dòng chỉ đại diện cho một mục thuộc loại từ vựng hoặc ngữ pháp, được xác định bởi CHECK constraint.';
COMMENT ON COLUMN notebook_entries.id IS
'ID định danh duy nhất cho mỗi mục trong sổ tay.';
COMMENT ON COLUMN notebook_entries.notebook_id IS
'ID của sổ tay mà mục này thuộc về.';
COMMENT ON COLUMN notebook_entries.vocabulary_id IS
'ID của từ vựng nếu đây là mục từ vựng (grammar_id sẽ NULL).';
COMMENT ON COLUMN notebook_entries.grammar_id IS
'ID của điểm ngữ pháp nếu đây là mục ngữ pháp (vocabulary_id sẽ NULL).';
COMMENT ON COLUMN notebook_entries.created_at IS
'Thời điểm mục được thêm vào sổ tay.';
COMMENT ON COLUMN notebook_entries.learned_at IS
'Thời điểm người dùng bắt đầu học mục này.';
COMMENT ON COLUMN notebook_entries.updated_at IS
'Thời điểm thông tin mục trong sổ tay được cập nhật gần nhất.';
COMMENT ON COLUMN notebook_entries.last_review_time IS
'Thời điểm gần nhất người dùng ôn tập lại mục này.';


-- ================================================================================= --
-- SECTION 5: EXERCISES & LEARNING HISTORIES
-- Các bảng bài tập và lịch sử học/làm bài tập.
-- ================================================================================= --

-- Bài tập ngữ pháp
CREATE TABLE IF NOT EXISTS grammar_exercises
(
    id            INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    question      TEXT NOT NULL,
    answer        TEXT NOT NULL,
    extension     TEXT,
    explanation   TEXT,
    level         exercise_level_t NOT NULL,
    question_type grammar_exercises_type_t NOT NULL,
    topic_id      INTEGER,
    grammar_id    INTEGER,
    CONSTRAINT fk_grammar_exercises_topics FOREIGN KEY (topic_id) REFERENCES topics (id),
    CONSTRAINT fk_grammar_exercises_grammars FOREIGN KEY (grammar_id) REFERENCES grammars (id)
);
COMMENT ON TABLE grammar_exercises IS 'Lưu trữ các câu hỏi bài tập cho từng điểm ngữ pháp.';
COMMENT ON COLUMN grammar_exercises.id IS 'ID định danh duy nhất cho mỗi bài tập ngữ pháp.';
COMMENT ON COLUMN grammar_exercises.question IS 'Nội dung câu hỏi.';
COMMENT ON COLUMN grammar_exercises.answer IS 'Đáp án đúng.';
COMMENT ON COLUMN grammar_exercises.level IS 'Cấp độ câu hỏi (EASY - A1,A2, MEDIUM - B1,B2, HARD - C1, C2).';
COMMENT ON COLUMN grammar_exercises.extension IS 'Phần mở rộng, thêm thông tin cho câu hỏi.';
COMMENT ON COLUMN grammar_exercises.explanation IS 'Giải thích chi tiết cho đáp án.';
COMMENT ON COLUMN grammar_exercises.question_type IS 'Loại câu hỏi (''FILL_IN_THE_BLANK'', ''COMPLETE_THE_SENTENCE'', ''REARRANGE'', ''REWRITE_THE_SENTENCE'').';
COMMENT ON COLUMN grammar_exercises.topic_id IS 'Khóa ngoại tham chiếu đến chủ đề liên quan.';
COMMENT ON COLUMN grammar_exercises.grammar_id IS 'Khóa ngoại tham chiếu đến bài học ngữ pháp liên quan.';

-- Bài tập phát âm
CREATE TABLE IF NOT EXISTS pronunciation_exercises
(
    id               INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    question         TEXT NOT NULL,
    audio_url        VARCHAR(255),
    ipa              TEXT NOT NULL,
    meaning          TEXT NOT NULL,
    topic_id         INTEGER,
    level            exercise_level_t NOT NULL,
    type             pronunciation_exercise_type_t NOT NULL,
    pronunciation_id INTEGER,
    CONSTRAINT fk_pronunciation_exercises_topics FOREIGN KEY (topic_id) REFERENCES topics (id),
    CONSTRAINT fk_pronunciation_exercises_pronunciations FOREIGN KEY (pronunciation_id) REFERENCES pronunciations (id)
);
COMMENT ON TABLE pronunciation_exercises IS 'Lưu trữ các bài tập liên quan đến phát âm.';
COMMENT ON COLUMN pronunciation_exercises.id IS 'ID định danh duy nhất cho mỗi bài tập phát âm.';
COMMENT ON COLUMN pronunciation_exercises.question IS 'Nội dung câu hỏi (Là 1 từ, 1 câu hoặc 1 đoạn văn).';
COMMENT ON COLUMN pronunciation_exercises.audio_url IS 'URL âm thanh cho câu hỏi/đáp án.';
COMMENT ON COLUMN pronunciation_exercises.level IS 'Cấp độ câu hỏi (EASY - A1,A2, MEDIUM - B1,B2, HARD - C1, C2).';
COMMENT ON COLUMN pronunciation_exercises.ipa IS 'Phiên âm của từ/câu/đoạn văn trong bài tập.';
COMMENT ON COLUMN pronunciation_exercises.topic_id IS 'Chủ đề câu hỏi.';
COMMENT ON COLUMN pronunciation_exercises.meaning IS 'Nghĩa của từ/câu/đoạn văn trong bài tập.';
COMMENT ON COLUMN pronunciation_exercises.type IS 'Loại bài tập (luyện từ - WORD, luyện câu - SENTENCE, luyện đoạn văn - PARAGRAPH).';
COMMENT ON COLUMN pronunciation_exercises.pronunciation_id IS 'Khóa ngoại tham chiếu đến bài học phát âm liên quan.';


-- Bài tập nghe(FILL_IN_THE_BLANK, DICTATION)
CREATE TABLE IF NOT EXISTS listening_exercises
(
    id            INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    audio_url     VARCHAR(255),
    transcript    TEXT NOT NULL,
    question      TEXT, -- NULL nếu là câu DICTATION
    answer        TEXT,
    level         exercise_level_t NOT NULL,
    topic_id      INTEGER,
    question_type listening_exercises_type_t NOT NULL,
    CONSTRAINT fk_listening_exercises_topics FOREIGN KEY (topic_id) REFERENCES topics (id)
);
COMMENT ON TABLE listening_exercises IS 'Lưu các bài tập nghe ngắn, độc lập.';
COMMENT ON COLUMN listening_exercises.id IS 'ID định danh duy nhất cho mỗi bài tập nghe.';
COMMENT ON COLUMN listening_exercises.audio_url IS 'URL đến file âm thanh của bài nghe.';
COMMENT ON COLUMN listening_exercises.transcript IS 'Nội dung văn bản của bài nghe.';
COMMENT ON COLUMN listening_exercises.question IS 'Câu hỏi cần hoàn thành';
COMMENT ON COLUMN listening_exercises.answer IS 'Đáp án.';
COMMENT ON COLUMN listening_exercises.level IS 'Cấp độ câu hỏi (EASY - A1,A2, MEDIUM - B1,B2, HARD - C1, C2).';
COMMENT ON COLUMN listening_exercises.topic_id IS 'Chủ đề câu hỏi.';
COMMENT ON COLUMN listening_exercises.question_type IS 'Loại câu hỏi (FILL_IN_THE_BLANK, DICTATION).';

-- Lịch sử học từ vựng
CREATE TABLE IF NOT EXISTS learn_vocabulary_histories
(
    id            INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    learner_id    INTEGER NOT NULL,
    learned_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    next_review_at     TIMESTAMP,
    vocabulary_id INTEGER NOT NULL,
    CONSTRAINT fk_learn_vocab_histories_users FOREIGN KEY (learner_id) REFERENCES users (id),
    CONSTRAINT fk_learn_vocab_histories_vocabularies FOREIGN KEY (vocabulary_id) REFERENCES vocabularies (id)
);
COMMENT ON TABLE learn_vocabulary_histories IS 'Lưu lại lịch sử học từ vựng của người dùng.';
COMMENT ON COLUMN learn_vocabulary_histories.id IS 'ID định danh duy nhất cho mỗi lượt học.';
COMMENT ON COLUMN learn_vocabulary_histories.learner_id IS 'ID của người học.';
COMMENT ON COLUMN learn_vocabulary_histories.learned_at IS 'Thời điểm học.';
COMMENT ON COLUMN learn_vocabulary_histories.next_review_at IS 'Thời điểm cần ôn tập lại.';
COMMENT ON COLUMN learn_vocabulary_histories.vocabulary_id IS 'ID của từ vựng đã học.';

-- Lịch sử học ngữ pháp
CREATE TABLE IF NOT EXISTS learn_grammar_histories
(
    id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    learner_id INTEGER NOT NULL,
    learned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    next_review_at  TIMESTAMP,
    grammar_id INTEGER NOT NULL,
    CONSTRAINT fk_learn_grammar_histories_users FOREIGN KEY (learner_id) REFERENCES users (id),
    CONSTRAINT fk_learn_grammar_histories_grammars FOREIGN KEY (grammar_id) REFERENCES grammars (id)
);
COMMENT ON TABLE learn_grammar_histories IS 'Lưu lại lịch sử học ngữ pháp của người dùng.';
COMMENT ON COLUMN learn_grammar_histories.id IS 'ID định danh duy nhất cho mỗi lượt học.';
COMMENT ON COLUMN learn_grammar_histories.learner_id IS 'ID của người học.';
COMMENT ON COLUMN learn_grammar_histories.learned_at IS 'Thời điểm học.';
COMMENT ON COLUMN learn_grammar_histories.next_review_at IS 'Thời điểm cần ôn tập lại.';
COMMENT ON COLUMN learn_grammar_histories.grammar_id IS 'ID của điểm ngữ pháp đã học.';


-- Lịch sử học phát âm
CREATE TABLE IF NOT EXISTS learn_pronunciation_histories
(
    id               INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    learner_id       INTEGER NOT NULL,
    learned_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    next_review_at        TIMESTAMP,
    pronunciation_id INTEGER NOT NULL,
    CONSTRAINT fk_learn_pron_histories_users FOREIGN KEY (learner_id) REFERENCES users (id),
    CONSTRAINT fk_learn_pron_histories_pronunciations FOREIGN KEY (pronunciation_id) REFERENCES pronunciations (id)
);
COMMENT ON TABLE learn_pronunciation_histories IS 'Lưu lại lịch sử học phát âm của người dùng.';
COMMENT ON COLUMN learn_pronunciation_histories.id IS 'ID định danh duy nhất cho mỗi lượt học.';
COMMENT ON COLUMN learn_pronunciation_histories.learner_id IS 'ID của người học.';
COMMENT ON COLUMN learn_pronunciation_histories.learned_at IS 'Thời điểm học.';
COMMENT ON COLUMN learn_pronunciation_histories.next_review_at IS 'Thời điểm cần ôn tập lại.';
COMMENT ON COLUMN learn_pronunciation_histories.pronunciation_id IS 'ID của bài học phát âm đã học.';


-- Lịch sử làm bài tập nghe
CREATE TABLE IF NOT EXISTS listening_exercise_histories
(
    id                    INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    learner_id            INTEGER NOT NULL,
    learned_at            TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_answer           TEXT,
    listening_exercise_id INTEGER NOT NULL,
    CONSTRAINT fk_listening_ex_histories_users FOREIGN KEY (learner_id) REFERENCES users (id),
    CONSTRAINT fk_listening_ex_histories_exercise FOREIGN KEY (listening_exercise_id) REFERENCES listening_exercises (id)
);
COMMENT ON TABLE listening_exercise_histories IS 'Lưu lại lịch sử làm bài tập nghe của người dùng.';
COMMENT ON COLUMN listening_exercise_histories.id IS 'ID định danh duy nhất cho mỗi lượt làm bài.';
COMMENT ON COLUMN listening_exercise_histories.learner_id IS 'ID của người làm bài.';
COMMENT ON COLUMN listening_exercise_histories.learned_at IS 'Thời điểm làm bài.';
COMMENT ON COLUMN listening_exercise_histories.user_answer IS 'Đáp án của người dùng.';
COMMENT ON COLUMN listening_exercise_histories.listening_exercise_id IS 'ID khóa ngoại tới câu hỏi bài tập.';


-- Lịch sử làm bài tập ngữ pháp
CREATE TABLE IF NOT EXISTS grammar_exercise_histories
(
    id                  INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    learner_id          INTEGER NOT NULL,
    learned_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_answer         VARCHAR(255),
    grammar_exercise_id INTEGER NOT NULL,
    CONSTRAINT fk_grammar_ex_histories_users FOREIGN KEY (learner_id) REFERENCES users (id),
    CONSTRAINT fk_grammar_ex_histories_grammars FOREIGN KEY (grammar_exercise_id) REFERENCES grammar_exercises (id)
);
COMMENT ON TABLE grammar_exercise_histories IS 'Lưu lại lịch sử làm bài tập ngữ pháp của người dùng.';
COMMENT ON COLUMN grammar_exercise_histories.id IS 'ID định danh duy nhất cho mỗi lượt làm bài.';
COMMENT ON COLUMN grammar_exercise_histories.learner_id IS 'ID của người làm bài.';
COMMENT ON COLUMN grammar_exercise_histories.learned_at IS 'Thời điểm làm bài.';
COMMENT ON COLUMN grammar_exercise_histories.grammar_exercise_id IS 'ID của điểm ngữ pháp liên quan.';


-- Lịch sử làm bài tập phát âm
CREATE TABLE IF NOT EXISTS pronunciation_exercise_histories
(
    id                        INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    learner_id                INTEGER   NOT NULL,
    learned_at                TIMESTAMP NOT NULL,
    user_answer_transcript    TEXT,
    user_answer_audio_url     VARCHAR(255),
    score                     NUMERIC(5, 2),
    review                    TEXT,
    pronunciation_exercise_id INTEGER NOT NULL,
    CONSTRAINT fk_pron_ex_histories_users FOREIGN KEY (learner_id) REFERENCES users (id),
    CONSTRAINT fk_pron_ex_histories_pronunciations FOREIGN KEY (pronunciation_exercise_id) REFERENCES pronunciation_exercises (id)
);
COMMENT ON TABLE pronunciation_exercise_histories IS 'Lưu lại lịch sử làm bài tập phát âm của người dùng.';
COMMENT ON COLUMN pronunciation_exercise_histories.id IS 'ID định danh duy nhất cho mỗi lượt làm bài.';
COMMENT ON COLUMN pronunciation_exercise_histories.learner_id IS 'ID của người làm bài.';
COMMENT ON COLUMN pronunciation_exercise_histories.learned_at IS 'Thời điểm làm bài.';
COMMENT ON COLUMN pronunciation_exercise_histories.user_answer_transcript IS 'Transcript đáp án người dùng.';
COMMENT ON COLUMN pronunciation_exercise_histories.score IS '% tỉ lệ giữa transcript đáp án người dùng và câu hỏi.';
COMMENT ON COLUMN pronunciation_exercise_histories.user_answer_audio_url IS 'URL chứa âm thanh kết quả của người dùng.';
COMMENT ON COLUMN pronunciation_exercise_histories.review IS 'Review bởi AI về điểm mạnh và điểm yếu.';
COMMENT ON COLUMN pronunciation_exercise_histories.pronunciation_exercise_id IS 'ID của bài học phát âm.';


-- ================================================================================= --
-- SECTION 6: VSTEP TEST STRUCTURE & HISTORIES
-- Các bảng định nghĩa cấu trúc của một bài thi VSTEP và lịch sử làm bài của người dùng.
-- ================================================================================= --

-- Một section trong bài thi VSTEP (Listening, Reading, Writing, Speaking)
CREATE TABLE IF NOT EXISTS vstep_sections
(
    id               INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    duration_minutes INTEGER NOT NULL,
    name             VARCHAR(255),
    attempt_count    INTEGER DEFAULT 0,
    skill            vstep_test_part_skill_t NOT NULL,
    test_id          INTEGER NOT NULL,
    CONSTRAINT uq_vstep_sections_test UNIQUE(skill, test_id),
    CONSTRAINT fk_vstep_sections_tests FOREIGN KEY (test_id) REFERENCES tests (id)
);
COMMENT ON TABLE vstep_sections IS 'Định nghĩa một phần thi (kỹ năng) trong một đề VSTEP.';
COMMENT ON COLUMN vstep_sections.id IS 'ID định danh duy nhất cho mỗi phần thi.';
COMMENT ON COLUMN vstep_sections.duration_minutes IS 'Thời gian làm bài cho phần này (tính bằng phút).';
COMMENT ON COLUMN vstep_sections.name IS 'Tên của phần thi (ví dụ: "Listening Section").';
COMMENT ON COLUMN vstep_sections.attempt_count IS 'Tổng số lượt làm phần thi này.';
COMMENT ON COLUMN vstep_sections.skill IS 'Kỹ năng được kiểm tra trong phần này (S, L, R, W).';
COMMENT ON COLUMN vstep_sections.test_id IS 'ID của đề thi VSTEP chứa phần thi này.';


-- Chi tiết một phần thi Nói (Speaking) của VSTEP
CREATE TABLE IF NOT EXISTS vstep_speaking_parts
(
    id                INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    part_number       VARCHAR(10),
    name              VARCHAR(255),
    description       TEXT NOT NULL,
    audio_sample_url  VARCHAR(255),
    transcript_sample TEXT NOT NULL,
    topic_id          INTEGER NOT NULL,
    section_id        INTEGER NOT NULL,
    CONSTRAINT fk_vstep_speaking_parts_sections FOREIGN KEY (section_id) REFERENCES vstep_sections (id),
    CONSTRAINT fk_vstep_speaking_parts_topics FOREIGN KEY (topic_id) REFERENCES topics (id)
);
COMMENT ON TABLE vstep_speaking_parts IS 'Lưu trữ cấu trúc chi tiết cho một phần trong bài thi Nói VSTEP.';
COMMENT ON COLUMN vstep_speaking_parts.id IS 'ID định danh duy nhất.';
COMMENT ON COLUMN vstep_speaking_parts.part_number IS 'Số thứ tự của phần (ví dụ: "Part 1", "Part 2").';
COMMENT ON COLUMN vstep_speaking_parts.name IS 'Tên của phần (ví dụ: "Social Interaction").';
COMMENT ON COLUMN vstep_speaking_parts.description IS 'Mô tả yêu cầu của phần thi nói.';
COMMENT ON COLUMN vstep_speaking_parts.audio_sample_url IS 'URL đến file âm thanh mẫu (nếu có).';
COMMENT ON COLUMN vstep_speaking_parts.transcript_sample IS 'Nội dung văn bản của âm thanh mẫu.';
COMMENT ON COLUMN vstep_speaking_parts.topic_id IS 'Chủ đề của phần thi nói.';
COMMENT ON COLUMN vstep_speaking_parts.section_id IS 'ID của section Nói chứa phần này.';


-- Chi tiết một phần thi Viết (Writing) của VSTEP
CREATE TABLE IF NOT EXISTS vstep_writing_parts
(
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    part_number VARCHAR(10),
    description TEXT NOT NULL,
    sample      TEXT NOT NULL,
    topic_id    INTEGER NOT NULL,
    section_id  INTEGER NOT NULL,
    CONSTRAINT fk_vstep_writing_parts_sections FOREIGN KEY (section_id) REFERENCES vstep_sections (id),
    CONSTRAINT fk_vstep_writing_parts_topics FOREIGN KEY (topic_id) REFERENCES topics (id)
);
COMMENT ON TABLE vstep_writing_parts IS 'Lưu trữ cấu trúc chi tiết cho một phần trong bài thi Viết VSTEP.';
COMMENT ON COLUMN vstep_writing_parts.id IS 'ID định danh duy nhất.';
COMMENT ON COLUMN vstep_writing_parts.part_number IS 'Số thứ tự của phần (ví dụ: "Part 1").';
COMMENT ON COLUMN vstep_writing_parts.description IS 'Mô tả yêu cầu của phần thi viết.';
COMMENT ON COLUMN vstep_writing_parts.sample IS 'Bài viết mẫu.';
COMMENT ON COLUMN vstep_writing_parts.topic_id IS 'Chủ đề của phần thi viết.';
COMMENT ON COLUMN vstep_writing_parts.section_id IS 'ID của section Viết chứa phần này.';


-- Chi tiết một phần thi Đọc (Reading) của VSTEP
CREATE TABLE IF NOT EXISTS vstep_reading_parts
(
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    part_number VARCHAR(10),
    topic       VARCHAR(255) NOT NULL,
    passage     TEXT         NOT NULL,
    section_id  INTEGER      NOT NULL,
    CONSTRAINT fk_vstep_reading_parts_sections FOREIGN KEY (section_id) REFERENCES vstep_sections (id)
);
COMMENT ON TABLE vstep_reading_parts IS 'Lưu trữ cấu trúc chi tiết cho một phần trong bài thi Đọc VSTEP.';
COMMENT ON COLUMN vstep_reading_parts.id IS 'ID định danh duy nhất.';
COMMENT ON COLUMN vstep_reading_parts.part_number IS 'Số thứ tự của phần (ví dụ: "Passage 1").';
COMMENT ON COLUMN vstep_reading_parts.topic IS 'Chủ đề của đoạn văn.';
COMMENT ON COLUMN vstep_reading_parts.passage IS 'Nội dung của đoạn văn.';
COMMENT ON COLUMN vstep_reading_parts.section_id IS 'ID của section Đọc chứa phần này.';

CREATE TABLE IF NOT EXISTS vstep_listening_part_transcript
(
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    topic VARCHAR(255),
    transcript TEXT
);
COMMENT ON TABLE vstep_listening_part_transcript IS 'Kho lưu trữ nội dung văn bản (Transcript) cho các phần thi nghe VSTEP.';
COMMENT ON COLUMN vstep_listening_part_transcript.id IS 'ID định danh duy nhất.';
COMMENT ON COLUMN vstep_listening_part_transcript.topic IS 'Chủ đề chính của đoạn hội thoại hoặc bài nói.';
COMMENT ON COLUMN vstep_listening_part_transcript.transcript IS 'Nội dung chữ đầy đủ của bài nghe dùng để đối soát hoặc hiển thị giải thích.';

-- Chi tiết một phần thi Nghe (Listening) của VSTEP
CREATE TABLE IF NOT EXISTS vstep_listening_parts
(
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    audio_url   VARCHAR(255),
    transcript  TEXT,
    part_number VARCHAR(10),
    paragraph1  INTEGER,
    paragraph2  INTEGER,
    paragraph3  INTEGER,
    section_id  INTEGER NOT NULL,
    CONSTRAINT fk_vstep_listening_parts_transcript1 FOREIGN KEY (paragraph1) REFERENCES vstep_listening_part_transcript (id),
    CONSTRAINT fk_vstep_listening_parts_transcript2 FOREIGN KEY (paragraph2) REFERENCES vstep_listening_part_transcript (id),
    CONSTRAINT fk_vstep_listening_parts_transcript3 FOREIGN KEY (paragraph3) REFERENCES vstep_listening_part_transcript (id),
    CONSTRAINT fk_vstep_listening_parts_sections FOREIGN KEY (section_id) REFERENCES vstep_sections (id)
);
COMMENT ON TABLE vstep_listening_parts IS 'Lưu trữ cấu trúc chi tiết cho một phần trong bài thi Nghe VSTEP.';
COMMENT ON COLUMN vstep_listening_parts.id IS 'ID định danh duy nhất.';
COMMENT ON COLUMN vstep_listening_parts.audio_url IS 'URL đến file âm thanh của bài nghe.';
COMMENT ON COLUMN vstep_listening_parts.transcript IS 'Nội dung văn bản của bài nghe.';
COMMENT ON COLUMN vstep_listening_parts.part_number IS 'Số thứ tự của phần (ví dụ: "Part 1").';
COMMENT ON COLUMN vstep_listening_parts.paragraph1 IS 'ID của đoạn hội thoại/bài nói thứ nhất.';
COMMENT ON COLUMN vstep_listening_parts.paragraph2 IS 'ID của đoạn hội thoại/bài nói thứ hai.';
COMMENT ON COLUMN vstep_listening_parts.paragraph3 IS 'ID của đoạn hội thoại/bài nói thứ ba.';
COMMENT ON COLUMN vstep_listening_parts.section_id IS 'ID của section Nghe chứa phần này.';

-- Bảng câu hỏi trắc nghiệm (Multiple Choice Questions) cho VSTEP
CREATE TABLE IF NOT EXISTS multiple_choice_questions
(
    id              INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    question        TEXT          NOT NULL,
    option_a        VARCHAR(1000) NOT NULL,
    option_b        VARCHAR(1000) NOT NULL,
    option_c        VARCHAR(1000) NOT NULL,
    option_d        VARCHAR(1000) NOT NULL,
    correct_answer  mcq_answer_t,
    explanation     TEXT,
    question_number INTEGER       NOT NULL,
    type            mcq_type_t    NOT NULL,
    topic_id        INTEGER,
    part_id         INTEGER       NOT NULL,
    CONSTRAINT fk_mcq_topics FOREIGN KEY (topic_id) REFERENCES topics (id)
);
COMMENT ON TABLE multiple_choice_questions IS 'Lưu trữ các câu hỏi trắc nghiệm cho phần Nghe và Đọc của VSTEP.';
COMMENT ON COLUMN multiple_choice_questions.id IS 'ID định danh duy nhất cho mỗi câu hỏi.';
COMMENT ON COLUMN multiple_choice_questions.question IS 'Nội dung câu hỏi.';
COMMENT ON COLUMN multiple_choice_questions.option_a IS 'Lựa chọn A.';
COMMENT ON COLUMN multiple_choice_questions.option_b IS 'Lựa chọn B.';
COMMENT ON COLUMN multiple_choice_questions.option_c IS 'Lựa chọn C.';
COMMENT ON COLUMN multiple_choice_questions.option_d IS 'Lựa chọn D.';
COMMENT ON COLUMN multiple_choice_questions.correct_answer IS 'Đáp án đúng (A, B, C, hoặc D).';
COMMENT ON COLUMN multiple_choice_questions.explanation IS 'Giải thích cho đáp án đúng.';
COMMENT ON COLUMN multiple_choice_questions.question_number IS 'Số thứ tự của câu hỏi trong một phần thi.';
COMMENT ON COLUMN multiple_choice_questions.type IS 'Loại câu hỏi (L cho Listening, R cho Reading).';
COMMENT ON COLUMN multiple_choice_questions.topic_id IS 'Chủ đề của câu hỏi (tùy chọn).';
COMMENT ON COLUMN multiple_choice_questions.part_id IS 'ID của phần thi (vstep_listening_parts hoặc vstep_reading_parts) mà câu hỏi này thuộc về. Logic join cần được xử lý ở application-level.';

-- Lịch sử làm một bài thi VSTEP đầy đủ
CREATE TABLE IF NOT EXISTS full_vstep_test_histories
(
    id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    start_time TIMESTAMP NOT NULL,
    end_time   TIMESTAMP NOT NULL,
    score      NUMERIC,
    review     TEXT,
    status     test_status_t NOT NULL,
    user_id    INTEGER NOT NULL,
    test_id    INTEGER NOT NULL,
    CONSTRAINT fk_full_vstep_test_histories_users FOREIGN KEY (user_id) REFERENCES users (id),
    CONSTRAINT fk_full_vstep_test_histories_tests FOREIGN KEY (test_id) REFERENCES tests (id)
);
COMMENT ON TABLE full_vstep_test_histories IS 'Lưu lại lịch sử làm một bài thi VSTEP đầy đủ của người dùng.';
COMMENT ON COLUMN full_vstep_test_histories.id IS 'ID định danh duy nhất cho mỗi lượt làm bài thi đầy đủ.';
COMMENT ON COLUMN full_vstep_test_histories.start_time IS 'Thời điểm bắt đầu.';
COMMENT ON COLUMN full_vstep_test_histories.end_time IS 'Thời điểm kết thúc.';
COMMENT ON COLUMN full_vstep_test_histories.score IS 'Tổng điểm của bài thi.';
COMMENT ON COLUMN full_vstep_test_histories.review IS 'Kết quả đạt được đánh giá chi tiết bởi AI.';
COMMENT ON COLUMN full_vstep_test_histories.status IS 'Trạng thái bài thi.';
COMMENT ON COLUMN full_vstep_test_histories.user_id IS 'ID của người làm bài.';
COMMENT ON COLUMN full_vstep_test_histories.test_id IS 'ID của đề thi đã làm.';

-- Lịch sử làm một phần thi VSTEP của người dùng
CREATE TABLE IF NOT EXISTS vstep_section_histories
(
    id                   INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    start_time           TIMESTAMP NOT NULL,
    end_time             TIMESTAMP NOT NULL,
    score                NUMERIC(5, 2),
    review               TEXT,
    status               test_status_t NOT NULL,
    user_id              INTEGER NOT NULL,
    section_id           INTEGER NOT NULL,
    full_test_history_id INTEGER,
    CONSTRAINT fk_vstep_section_histories_users FOREIGN KEY (user_id) REFERENCES users (id),
    CONSTRAINT fk_vstep_section_histories_sections FOREIGN KEY (section_id) REFERENCES vstep_sections (id),
    CONSTRAINT fk_vstep_section_histories_full_test FOREIGN KEY (full_test_history_id) REFERENCES full_vstep_test_histories (id)
);
COMMENT ON TABLE vstep_section_histories IS 'Lưu lại lịch sử các lần làm một phần thi VSTEP của người dùng.';
COMMENT ON COLUMN vstep_section_histories.id IS 'ID định danh duy nhất cho mỗi lượt làm bài.';
COMMENT ON COLUMN vstep_section_histories.start_time IS 'Thời điểm bắt đầu làm bài.';
COMMENT ON COLUMN vstep_section_histories.end_time IS 'Thời điểm kết thúc/nộp bài.';
COMMENT ON COLUMN vstep_section_histories.score IS 'Điểm số đạt được.';
COMMENT ON COLUMN vstep_section_histories.review IS 'Kết quả đạt được đánh giá chi tiết bởi AI.';
COMMENT ON COLUMN vstep_section_histories.status IS 'Trạng thái bài làm (Đang làm, Đã hoàn thành, Đã hủy).';
COMMENT ON COLUMN vstep_section_histories.user_id IS 'ID của người làm bài.';
COMMENT ON COLUMN vstep_section_histories.section_id IS 'ID của phần thi VSTEP đã làm.';
COMMENT ON COLUMN vstep_section_histories.full_test_history_id IS 'ID của đề thi VSTEP đã làm.';


-- Câu trả lời của người dùng cho một phần thi VSTEP
CREATE TABLE IF NOT EXISTS user_vstep_part_answers
(
    id              INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    answer          TEXT,
    score           NUMERIC(5, 2),
    review          TEXT,
    type            vstep_test_part_skill_t,
    part_history_id INTEGER NOT NULL,
    CONSTRAINT fk_user_answers_vstep_section_histories FOREIGN KEY (part_history_id) REFERENCES vstep_section_histories (id)
);
COMMENT ON TABLE user_vstep_part_answers IS 'Lưu các câu trả lời chi tiết của người dùng cho một lượt làm bài thi VSTEP.';
COMMENT ON COLUMN user_vstep_part_answers.id IS 'ID định danh duy nhất cho mỗi câu trả lời.';
COMMENT ON COLUMN user_vstep_part_answers.answer IS 'Nội dung câu trả lời của người dùng (có thể là JSON, text,...).';
COMMENT ON COLUMN user_vstep_part_answers.score IS 'Kết quả đạt được với câu trả lời này(thang điểm 10).';
COMMENT ON COLUMN user_vstep_part_answers.review IS 'Kết quả đạt được đánh giá chi tiết bởi AI.';
COMMENT ON COLUMN user_vstep_part_answers.type IS 'Part này thuộc phần kỹ năng nào (S, L, R, W).';
COMMENT ON COLUMN user_vstep_part_answers.part_history_id IS 'ID của lượt làm bài mà câu trả lời này thuộc về.';

-- ================================================================================= --
-- SECTION 7: FLYER TEST STRUCTURE & HISTORIES
-- Các bảng định nghĩa cấu trúc của một bài thi Flyer và lịch sử làm bài của người dùng.
-- ================================================================================= --

-- Một section trong bài thi Flyer
CREATE TABLE IF NOT EXISTS flyer_sections
(
    id               INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    duration_minutes INTEGER NOT NULL,
    name             VARCHAR(255) NOT NULL,
    attempt_count    INTEGER DEFAULT 0,
    skill            flyer_test_part_skill_t NOT NULL,
    test_id          INTEGER,
    CONSTRAINT uq_section_test UNIQUE(skill, test_id),
    CONSTRAINT fk_flyer_sections_tests FOREIGN KEY (test_id) REFERENCES tests (id)
);
COMMENT ON TABLE flyer_sections IS 'Định nghĩa một phần thi trong một đề Flyer.';
COMMENT ON COLUMN flyer_sections.id IS 'ID định danh duy nhất cho mỗi phần thi Flyer.';
COMMENT ON COLUMN flyer_sections.duration_minutes IS 'Thời gian làm bài cho phần này (phút).';
COMMENT ON COLUMN flyer_sections.name IS 'Tên của phần thi (ví dụ "Flyer test số 1").';
COMMENT ON COLUMN flyer_sections.attempt_count IS 'Tổng số lượt làm phần thi này(S, L, RW).';
COMMENT ON COLUMN flyer_sections.skill IS 'Kỹ năng được kiểm tra.';
COMMENT ON COLUMN flyer_sections.test_id IS 'ID của đề thi Flyer chứa phần thi này.';


-- Chi tiết phần Đọc & Viết của Flyer
CREATE TABLE IF NOT EXISTS flyer_reading_writing_parts
(
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    part_number VARCHAR(10),
    content     TEXT,
    image_url   VARCHAR(255),
    topic_id    INTEGER,
    section_id  INTEGER NOT NULL,
    CONSTRAINT fk_flyer_rw_parts_sections FOREIGN KEY (section_id) REFERENCES flyer_sections (id),
    CONSTRAINT fk_flyer_rw_parts_topics FOREIGN KEY (topic_id) REFERENCES topics (id)
);
COMMENT ON TABLE flyer_reading_writing_parts IS 'Lưu trữ nội dung chi tiết (1-1) cho một part của phần thi Đọc & Viết của Flyer.';
COMMENT ON COLUMN flyer_reading_writing_parts.id IS 'ID tham chiếu đến flyer_sections (quan hệ 1-1).';
COMMENT ON COLUMN flyer_reading_writing_parts.part_number IS 'Số thứ tự của phần thi (ví dụ "Part 1").';
COMMENT ON COLUMN flyer_reading_writing_parts.content IS 'Nội dung văn bản, câu chuyện hoặc mô tả cho phần thi.';
COMMENT ON COLUMN flyer_reading_writing_parts.image_url IS 'URL đến hình ảnh liên quan đến bài đọc.';
COMMENT ON COLUMN flyer_reading_writing_parts.topic_id IS 'Chủ đề chính của phần thi.';
COMMENT ON COLUMN flyer_reading_writing_parts.section_id IS 'ID của section chứa phần này.';


-- Chi tiết phần Nghe của Flyer
CREATE TABLE IF NOT EXISTS flyer_listening_parts
(
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    part_number VARCHAR(10),
    audio_url   VARCHAR(255),
    content     TEXT,
    transcript  TEXT,
    image_url   VARCHAR(255),
    section_id  INTEGER NOT NULL,
    CONSTRAINT fk_flyer_listening_parts_sections FOREIGN KEY (section_id) REFERENCES flyer_sections (id)
);
COMMENT ON TABLE flyer_listening_parts IS 'Lưu trữ nội dung chi tiết (1-1) cho một phần của phần thi Nghe của Flyer.';
COMMENT ON COLUMN flyer_listening_parts.id IS 'ID tham chiếu đến flyer_sections (quan hệ 1-1).';
COMMENT ON COLUMN flyer_listening_parts.part_number IS 'Số thứ tự của phần thi (ví dụ "Part 1").';
COMMENT ON COLUMN flyer_listening_parts.audio_url IS 'URL đến file âm thanh của bài nghe.';
COMMENT ON COLUMN flyer_listening_parts.content IS 'Chứa nội dung của phần.';
COMMENT ON COLUMN flyer_listening_parts.transcript IS 'Nội dung văn bản của bài nghe.';
COMMENT ON COLUMN flyer_listening_parts.image_url IS 'URL đến hình ảnh liên quan đến bài nghe.';
COMMENT ON COLUMN flyer_listening_parts.section_id IS 'ID của section chứa phần này.';

-- Chi tiết phần Nói của Flyer
CREATE TABLE IF NOT EXISTS flyer_speaking_parts
(
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    part_number VARCHAR(10),
    audio_url   VARCHAR(255),
    transcript  TEXT,
    image_url   VARCHAR(255),
    section_id  INTEGER NOT NULL,
    CONSTRAINT fk_flyer_speaking_parts_sections FOREIGN KEY (section_id) REFERENCES flyer_sections (id)
);
COMMENT ON TABLE flyer_speaking_parts IS 'Lưu trữ nội dung chi tiết (1-1) cho một phần của phần thi Nói của Flyer.';
COMMENT ON COLUMN flyer_speaking_parts.id IS 'ID tham chiếu đến flyer_sections.';
COMMENT ON COLUMN flyer_speaking_parts.part_number IS 'Số thứ tự của phần thi (ví dụ "Part 1").';
COMMENT ON COLUMN flyer_speaking_parts.audio_url IS 'URL đến file âm thanh của bài nói.';
COMMENT ON COLUMN flyer_speaking_parts.transcript IS 'Nội dung văn bản của bài nói.';
COMMENT ON COLUMN flyer_speaking_parts.image_url IS 'URL đến hình ảnh liên quan đến bài nói.';
COMMENT ON COLUMN flyer_speaking_parts.section_id IS 'ID của section chứa phần này.';


-- Bảng câu hỏi cho bài thi Flyer
CREATE TABLE IF NOT EXISTS flyer_questions
(
    id              INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    question_text   TEXT    NOT NULL,
    explanation     TEXT,
    image_url       VARCHAR(255),
    question_number INTEGER NOT NULL,
    topic_id        INTEGER,
    type            flyer_question_type_t NOT NULL,
    part_id         INTEGER NOT NULL,
    CONSTRAINT fk_flyer_questions_topics FOREIGN KEY (topic_id) REFERENCES topics (id)
);
COMMENT ON TABLE flyer_questions IS 'Lưu trữ các câu hỏi cho các phần thi của Flyer.';
COMMENT ON COLUMN flyer_questions.id IS 'ID định danh duy nhất cho mỗi câu hỏi.';
COMMENT ON COLUMN flyer_questions.question_text IS 'Nội dung của câu hỏi.';
COMMENT ON COLUMN flyer_questions.explanation IS 'Giải thích đáp án.';
COMMENT ON COLUMN flyer_questions.image_url IS 'URL hình ảnh minh họa cho câu hỏi.';
COMMENT ON COLUMN flyer_questions.question_number IS 'Số thứ tự của câu hỏi trong phần thi.';
COMMENT ON COLUMN flyer_questions.topic_id IS 'Chủ đề của câu hỏi.';
COMMENT ON COLUMN flyer_questions.type IS 'Loại câu hỏi (S, L, RW).';
COMMENT ON COLUMN flyer_questions.part_id IS 'ID của phần thi (flyer_sections) mà câu hỏi này thuộc về.';


-- Bảng các câu trả lời/lựa chọn cho câu hỏi Flyer
CREATE TABLE IF NOT EXISTS flyer_part_answers
(
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    image_url   VARCHAR(255),
    part_id     INTEGER NOT NULL,
    content     TEXT,
    is_correct  BOOlEAN,
    type        flyer_question_type_t,
    question_id INTEGER,
    CONSTRAINT fk_flyer_part_answers_questions FOREIGN KEY (question_id) REFERENCES flyer_questions (id)
);
COMMENT ON TABLE flyer_part_answers IS 'Lưu trữ các lựa chọn trả lời, thường là hình ảnh, cho các câu hỏi Flyer.';
COMMENT ON COLUMN flyer_part_answers.id IS 'ID định danh duy nhất.';
COMMENT ON COLUMN flyer_part_answers.image_url IS 'URL hình ảnh của một lựa chọn trả lời.';
COMMENT ON COLUMN flyer_part_answers.part_id IS 'ID của phần thi chứa lựa chọn này.';
COMMENT ON COLUMN flyer_part_answers.content IS 'Nội dung của phần thi chứa lựa chọn này.';
COMMENT ON COLUMN flyer_part_answers.is_correct IS 'Là đáp án đúng cho câu hỏi mà nó thuộc về.';
COMMENT ON COLUMN flyer_part_answers.type IS 'Loại câu hỏi (S, L, RW).';
COMMENT ON COLUMN flyer_part_answers.question_id IS 'ID của câu hỏi mà lựa chọn này thuộc về (có thể null nếu áp dụng cho cả phần).';

-- Lịch sử làm một bài thi VSTEP đầy đủ
CREATE TABLE IF NOT EXISTS full_flyer_test_histories
(
    id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    start_time TIMESTAMP,
    end_time   TIMESTAMP,
    score      NUMERIC,
    review     TEXT,
    status     test_status_t,
    user_id    INTEGER NOT NULL,
    test_id    INTEGER NOT NULL,
    CONSTRAINT fk_full_flyer_test_histories_users FOREIGN KEY (user_id) REFERENCES users (id),
    CONSTRAINT fk_full_flyer_test_histories_tests FOREIGN KEY (test_id) REFERENCES tests (id)
);
COMMENT ON TABLE full_flyer_test_histories IS 'Lưu lại lịch sử làm một bài thi FLYER đầy đủ của người dùng.';
COMMENT ON COLUMN full_flyer_test_histories.id IS 'ID định danh duy nhất cho mỗi lượt làm bài thi đầy đủ.';
COMMENT ON COLUMN full_flyer_test_histories.start_time IS 'Thời điểm bắt đầu.';
COMMENT ON COLUMN full_flyer_test_histories.end_time IS 'Thời điểm kết thúc.';
COMMENT ON COLUMN full_flyer_test_histories.score IS 'Tổng điểm của bài thi.';
COMMENT ON COLUMN full_flyer_test_histories.review IS 'Kết quả đạt được đánh giá chi tiết bởi AI.';
COMMENT ON COLUMN full_flyer_test_histories.status IS 'Trạng thái bài thi.';
COMMENT ON COLUMN full_flyer_test_histories.user_id IS 'ID của người làm bài.';
COMMENT ON COLUMN full_flyer_test_histories.test_id IS 'ID của đề thi đã làm.';

-- Lịch sử làm một phần thi Flyer
CREATE TABLE IF NOT EXISTS flyer_section_histories
(
    id                   INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    start_time           TIMESTAMP,
    end_time             TIMESTAMP,
    review               TEXT,
    score                NUMERIC,
    status               test_status_t,
    user_id              INTEGER NOT NULL,
    section_id           INTEGER NOT NULL,
    full_test_history_id INTEGER,
    CONSTRAINT fk_flyer_section_histories_users FOREIGN KEY (user_id) REFERENCES users (id),
    CONSTRAINT fk_flyer_full_test_histories_users FOREIGN KEY (full_test_history_id) REFERENCES full_flyer_test_histories (id),
    CONSTRAINT fk_flyer_section_histories_sections FOREIGN KEY (section_id) REFERENCES flyer_sections (id)
);
COMMENT ON TABLE flyer_section_histories IS 'Lưu lại lịch sử làm các phần thi Flyer của người dùng.';
COMMENT ON COLUMN flyer_section_histories.id IS 'ID định danh duy nhất cho mỗi lượt làm bài.';
COMMENT ON COLUMN flyer_section_histories.start_time IS 'Thời điểm bắt đầu làm bài.';
COMMENT ON COLUMN flyer_section_histories.end_time IS 'Thời điểm nộp bài.';
COMMENT ON COLUMN flyer_section_histories.review IS 'Kết quả đạt được đánh giá chi tiết bởi AI.';
COMMENT ON COLUMN flyer_section_histories.score IS 'Điểm số đạt được.';
COMMENT ON COLUMN flyer_section_histories.status IS 'Trạng thái bài làm (ví dụ: COMPLETED).';
COMMENT ON COLUMN flyer_section_histories.user_id IS 'ID của người làm bài.';
COMMENT ON COLUMN flyer_section_histories.section_id IS 'ID của phần thi Flyer đã làm.';
COMMENT ON COLUMN flyer_section_histories.full_test_history_id IS 'ID của đề thi Flyer đã làm.';


-- Câu trả lời của người dùng cho một phần thi Flyer
CREATE TABLE IF NOT EXISTS user_flyer_part_answers
(
    id              INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    answer          TEXT,
    score           NUMERIC(5, 2),
    review          TEXT,
    type            flyer_test_part_skill_t NOT NULL,
    part_history_id INTEGER NOT NULL,
    CONSTRAINT fk_user_answers_flyer_section_histories FOREIGN KEY (part_history_id) REFERENCES flyer_section_histories (id)
);
COMMENT ON TABLE user_flyer_part_answers IS 'Lưu các câu trả lời chi tiết của người dùng cho một lượt làm bài thi Flyer.';
COMMENT ON COLUMN user_flyer_part_answers.id IS 'ID định danh duy nhất cho mỗi câu trả lời.';
COMMENT ON COLUMN user_flyer_part_answers.answer IS 'Nội dung câu trả lời của người dùng.';
COMMENT ON COLUMN user_flyer_part_answers.score IS 'Kết quả đạt được với câu trả lời này(thang điểm 10).';
COMMENT ON COLUMN user_flyer_part_answers.review IS 'Kết quả đạt được đánh giá chi tiết bởi AI.';
COMMENT ON COLUMN user_flyer_part_answers.type IS 'Part này thuộc phần kỹ năng nào (S, L, RW).';
COMMENT ON COLUMN user_flyer_part_answers.part_history_id IS 'ID của lượt làm bài mà câu trả lời này thuộc về.';

CREATE TABLE IF NOT EXISTS sync_logs (
    sync_key VARCHAR(50) PRIMARY KEY,
    last_sync_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
