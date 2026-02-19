INSERT INTO settings(name, value) VALUES ('ai_provider', '{
  "gemini": true,
  "openAi": true,
  "grok": false
}'::jsonb);

INSERT INTO settings(name, value) VALUES ('default_model', '{
  "chatbot": {
    "embedding_model": "models/text-embedding-004",
    "reranker_model": "BAAI/bge-reranker-v2-m3",
    "router_model": "gemini@gemini-2.5-flash"
  },
  "flyers_speaking": {
    "task_model_name": "ten model"
  }
}'::jsonb);

INSERT INTO settings(name, value) VALUES ('fallback_model', '{
  "chatbot": {
    "embedding_model": "models/text-embedding-004",
    "reranker_model": "BAAI/bge-reranker-v2-m3",
    "router_model": "gemini@gemini-2.5-flash"
  },
  "flyers_speaking": {
    "teen nhieemj vu model": "ten model"
  }
}'::jsonb);

INSERT INTO settings(name, value) VALUES ('payment_status', '{
  "is_active": true
}'::jsonb);

INSERT INTO settings(name, value) VALUES ('gateway_payment', '{
  "stripe": true,
  "momo": true,
  "app_store": false
}'::jsonb);

INSERT INTO settings(name, value) VALUES ('authentication_method', '{
  "account": true,
  "google": false,
  "facebook": true
}'::jsonb);

INSERT INTO settings(name, value) VALUES ('application_parameters', '{
  "post_passing_threshold": 0.8,
  "init_token": 1000
}'::jsonb);

INSERT INTO feature_groups (group_code, name, description) VALUES
                                                               ('KNOWLEDGE', 'Học kiến thức', 'Tính năng học ngữ pháp, từ vựng và IPA'),
                                                               ('NOTEBOOK', 'Sổ tay', 'Tính năng sổ tay cá nhân'),
                                                               ('PRACTICE', 'Bài tập thực hành', 'Các dạng bài tập từ vựng, ngữ pháp, phát âm và luyện nghe'),
                                                               ('EXAM_PREP', 'Luyện thi VSTEP & FLYER', 'Quản lý và thực hiện các bài thi thử, chấm điểm AI'),
                                                               ('COMMUNITY', 'Diễn đàn & Tương tác', 'Hệ thống bài đăng, bình luận và bảng xếp hạng'),
                                                               ('SYSTEM_ACCOUNT', 'Tài khoản, Hệ thống & Tiền tệ', 'Quản lý tài khoản, thanh toán, cài đặt và thống kê'),
                                                               ('SMART_TOOLS', 'Tiện ích ứng dụng', 'Các công cụ hỗ trợ thông minh như RAG Chatbot, dịch ngữ cảnh'),
                                                               ('CTV_PORTAL', 'Cổng Cộng tác viên (CTV)', 'Dành cho CTV quản lý và đóng góp nội dung học tập'),
                                                               ('ADMIN_PORTAL', 'Hệ thống Quản lý (ADMIN)', 'Quản trị nội dung, người dùng, giao dịch và thống kê hệ thống');

INSERT INTO feature_list (code, group_code, name, description, role, is_plus) VALUES
-- I. NHÓM TÍNH NĂNG NGƯỜI DÙNG (USER)
-- 1. Học kiến thức & Sổ tay
('VIEW_GRAMMAR_LIST', 'KNOWLEDGE', 'Xem danh sách ngữ pháp', 'Hiển thị tên, trạng thái học, thời gian xem lại và khóa bài chưa học', 'USER', false),
('VIEW_GRAMMAR_DETAIL', 'KNOWLEDGE', 'Xem chi tiết ngữ pháp', 'Hiển thị nội dung, ví dụ, dẫn tới bài tập và nút hoàn thành', 'USER', false),
('SUGGEST_GRAMMAR_TODAY', 'KNOWLEDGE', 'Gợi ý ngữ pháp hôm nay', 'Hệ thống tự động đưa ra 2-3 cấu trúc cần học tiếp theo', 'USER', false),
('LEARN_VOCAB_TOPIC', 'KNOWLEDGE', 'Học từ vựng theo chủ đề', 'Chọn Level/Chủ đề, hiển thị danh sách từ và trạng thái khóa', 'USER', false),
('VIEW_VOCAB_DETAIL', 'KNOWLEDGE', 'Xem chi tiết từ vựng', 'Hiển thị loại từ, nghĩa, phiên âm, audio, ảnh, ví dụ', 'USER', false),
('SUGGEST_VOCAB_TODAY', 'KNOWLEDGE', 'Gợi ý từ vựng hôm nay', 'Tự động đưa ra danh sách từ vựng cần học tiếp theo', 'USER', false),
('IPA_CHART', 'KNOWLEDGE', 'Bảng phiên âm IPA', 'Hiển thị đầy đủ 44 âm tiết trong bảng IPA', 'USER', false),
('IPA_MEDIA_DETAIL', 'KNOWLEDGE', 'Chi tiết phiên âm', 'Hướng dẫn phát âm qua video/audio và các lỗi dễ nhầm lẫn', 'USER', false),
('AI_PRONUNCIATION_CHECK', 'KNOWLEDGE', 'Ghi âm kiểm tra phát âm (AI)', 'Thu âm và nhận xét từ AI (điểm số hoặc chuyển text)', 'USER', false),
('VOCAB_NOTEBOOK', 'NOTEBOOK', 'Sổ tay từ vựng', 'Xem danh sách đã lưu, thêm (thủ công/AI) và xóa từ', 'USER', false),
('GRAMMAR_NOTEBOOK', 'NOTEBOOK', 'Sổ tay ngữ pháp', 'Xem danh sách, thêm cấu trúc từ tiện ích bôi đen và xóa', 'USER', false),
('AI_GEN_EXAMPLE_KNOWLEDGE', 'KNOWLEDGE', 'AI sinh ví dụ mẫu', 'Sử dụng AI để sinh ví dụ mẫu dễ hiểu cho kiến thức', 'USER', true),

-- 2. Bài tập thực hành
('SELECT_VOCAB_SOURCE', 'PRACTICE', 'Chọn bộ từ vựng luyện tập', 'Lựa chọn nguồn từ đã học hoặc sổ tay để làm bài tập', 'USER', false),
('VOCAB_REWRITE_EX', 'PRACTICE', 'Bài tập viết lại từ', 'Gõ lại từ vựng dựa trên nghĩa hoặc định nghĩa cung cấp', 'USER', false),
('MATCHING_EX', 'PRACTICE', 'Bài tập nối cột', 'Ghép đôi nội dung lộn xộn giữa 2 cột', 'USER', false),
('QUIZ_EX', 'PRACTICE', 'Bài tập trắc nghiệm', 'Luyện tập với tùy chọn đếm hoặc không đếm thời gian', 'USER', false),
('VOCAB_RESULT_ANALYZE', 'PRACTICE', 'Phân tích kết quả từ vựng', 'Xem số lượt thực hiện cho mỗi từ cho đến khi trả lời đúng', 'USER', false),
('FILL_BLANK_EX', 'PRACTICE', 'Bài tập hoàn thành câu', 'Điền từ chính xác vào chỗ khuyết trong câu', 'USER', false),
('SENTENCE_REWRITE_EX', 'PRACTICE', 'Bài tập viết lại câu', 'Hoàn thành câu từ từ trọng tâm hoặc sắp xếp từ', 'USER', false),
('MANUAL_GRAMMAR_PRACTICE', 'PRACTICE', 'Luyện tập ngữ pháp tự chọn', 'Chọn cụ thể 1 hoặc nhiều ngữ pháp muốn luyện', 'USER', false),
('AI_GEN_GRAMMAR_EX', 'PRACTICE', 'AI sinh bài tập ngữ pháp', 'Dùng LLM tạo câu hỏi/đáp án dựa trên cấu trúc đã chọn', 'USER', true),
('PRONUNCIATION_LEVEL_EX', 'PRACTICE', 'Luyện phát âm theo cấp độ', 'Chọn luyện theo từ, câu hoặc đoạn văn', 'USER', false),
('AI_PRONUNCIATION_DEEP', 'PRACTICE', 'AI nhận xét phát âm chuyên sâu', 'Sử dụng AI để đánh giá chi tiết bản thu âm', 'USER', true),
('AI_GEN_PRONUNCIATION_EX', 'PRACTICE', 'AI tạo thêm bài tập phát âm', 'Tự động sinh thêm bài luyện tập phát âm và lưu DB', 'USER', true),
('LISTENING_FILL_BLANK', 'PRACTICE', 'Luyện nghe điền khuyết', 'Nghe và điền từ vào các khoảng trống quan trọng', 'USER', false),
('DICTATION_EX', 'PRACTICE', 'Luyện nghe chép chính tả', 'Nghe và ghi lại từng câu (audio tự động dừng)', 'USER', false),
('AI_GEN_LISTENING_EX', 'PRACTICE', 'AI tạo bài tập nghe', 'Tự động tạo transcript và audio luyện tập mới', 'USER', true),

-- 3. Luyện thi VSTEP & FLYER
('EXAM_LIST_MANAGE', 'EXAM_PREP', 'Quản lý đề thi (User)', 'Xem danh sách và chi tiết đề (số người làm, các phần)', 'USER', false),
('PARTIAL_PRACTICE', 'EXAM_PREP', 'Luyện từng phần', 'Luyện riêng lẻ từng Part (Listening/Reading/Writing/Speaking)', 'USER', false),
('SUGGEST_WRITING', 'EXAM_PREP', 'Gợi ý làm bài writing', 'Dùng AI để gợi ý trong quá trình làm writing', 'USER', true),
('SUGGEST_IMPROVE_RESULT', 'EXAM_PREP', 'Gợi ý cải thiện kết quả', 'Gợi ý cách để cải thiện kết quả làm bài', 'USER', true),
('FULL_TEST_PRACTICE', 'EXAM_PREP', 'Luyện Full test', 'Làm bài thi đầy đủ trong thời gian thực như thi thật', 'USER', false),
('SCORING_RESULT', 'EXAM_PREP', 'Chấm điểm & Kết quả', 'Xem điểm tổng, số câu đúng/sai cho từng kỹ năng', 'USER', false),
('DETAIL_RESULT_VIEW', 'EXAM_PREP', 'Xem kết quả chi tiết', 'Nghe lại audio, xem transcript và giải thích chi tiết', 'USER', false),
('REDO_EXAM_HISTORY', 'EXAM_PREP', 'Làm lại & Lịch sử đề', 'Thực hiện luyện lại đề và lưu lịch sử từng lần làm', 'USER', false),
('AI_WRITING_EVAL', 'EXAM_PREP', 'AI đánh giá Writing', 'Nhận xét lỗi ngữ pháp, dùng từ và đề xuất cách viết', 'USER', true),
('AI_SPEAKING_EVAL', 'EXAM_PREP', 'AI đánh giá Speaking', 'Nhận xét chi tiết bài nói theo các phần thi', 'USER', true),
('SAMPLE_ANSWER_VIEW', 'EXAM_PREP', 'Xem đáp án mẫu', 'Hiển thị bài mẫu chuẩn cho các phần thi viết và nói', 'USER', false),
('FLYER_SPECIAL_EX', 'EXAM_PREP', 'Luyện thi Flyer đặc thù', 'Các dạng nối hình, tô màu, viết story theo tranh', 'USER', false),
('MOCK_TEST_TOTAL', 'EXAM_PREP', 'Thi thử tổng hợp', 'Làm full 4 kỹ năng, nhận điểm và gợi ý lộ trình', 'USER', false),

-- 4. Diễn đàn & Tương tác
('FORUM_POST_LIST', 'COMMUNITY', 'Danh sách bài đăng & Chủ đề', 'Xem tin theo chủ đề, lọc bài nổi bật hoặc mới nhất', 'USER', false),
('FORUM_POST_DETAIL', 'COMMUNITY', 'Chi tiết & Comment', 'Xem nội dung bài đăng và load bình luận dạng modal', 'USER', false),
('CREATE_FORUM_POST', 'COMMUNITY', 'Tạo bài đăng', 'Soạn thảo text, chọn chủ đề và đính kèm ảnh', 'USER', false),
('AI_AUTO_MODERATION', 'COMMUNITY', 'AI duyệt bài tự động', 'Kiểm tra nội dung bài đăng theo tiêu chí tự động', 'USER', false),
('COMMENT_MANAGEMENT', 'COMMUNITY', 'Hệ thống bình luận', 'Viết, trả lời (reply), sửa và xóa bình luận (xóa mềm)', 'USER', false),
('COMMENT_FILTER', 'COMMUNITY', 'Lọc bình luận', 'Sắp xếp theo tương tác cao nhất hoặc thời gian', 'USER', false),
('REACTION_SYSTEM', 'COMMUNITY', 'Tương tác cảm xúc', 'Thả icon cho cả bài đăng và bình luận', 'USER', false),
('REPORT_VIOLATION', 'COMMUNITY', 'Báo cáo vi phạm', 'Gửi báo cáo cho bài đăng hoặc bình luận không phù hợp', 'USER', false),
('LEADERBOARD_RANK', 'COMMUNITY', 'Bảng xếp hạng (BXH)', 'Tính điểm tương tác để xếp hạng người dùng', 'USER', false),
('MY_POSTS_MANAGE', 'COMMUNITY', 'Quản lý bài đăng cá nhân', 'Xem lịch sử, sửa bài và xem lại lịch sử chỉnh sửa', 'USER', false),

-- 5. Tài khoản, Hệ thống & Tiền tệ
('AUTHENTICATION', 'SYSTEM_ACCOUNT', 'Xác thực', 'Đăng nhập, đăng ký và lấy lại mật khẩu', 'USER', false),
('PROFILE_MANAGEMENT', 'SYSTEM_ACCOUNT', 'Quản lý thông tin cá nhân', 'Sửa email, mật khẩu và thông tin cơ bản', 'USER', false),
('PAYMENT_DEPOSIT', 'SYSTEM_ACCOUNT', 'Nạp tiền & Thanh toán', 'Chọn hình thức và thực hiện thanh toán', 'USER', false),
('TRANSACTION_HISTORY', 'SYSTEM_ACCOUNT', 'Lịch sử giao dịch', 'Xem danh sách, chi tiết và lọc giao dịch', 'USER', false),
('STUDY_EXAM_HISTORY', 'SYSTEM_ACCOUNT', 'Lịch sử học tập & Luyện đề', 'Xem danh sách tổng quát và chi tiết kết quả', 'USER', false),
('ADVANCED_SETTING', 'SYSTEM_ACCOUNT', 'Cài đặt tính năng nâng cao', 'Quản lý tính năng mua bằng kim cương, bật/tắt', 'USER', false),
('USER_STATISTICS', 'SYSTEM_ACCOUNT', 'Thống kê người dùng', 'Biểu đồ chăm chỉ, nạp tiền, sử dụng kim cương', 'USER', false),
('STUDY_REMINDER', 'SYSTEM_ACCOUNT', 'Nhắc nhở học tập', 'Cài đặt khung giờ, thông báo App/Email và Streak', 'USER', false),
('NOTIFICATION_CENTER', 'SYSTEM_ACCOUNT', 'Quản lý thông báo', 'Xem danh sách, lọc loại thông báo hệ thống/diễn đàn', 'USER', false),
('ACTIVITY_LOG', 'SYSTEM_ACCOUNT', 'Nhật ký hoạt động', 'Xem danh sách/chi tiết lịch sử thao tác tài khoản', 'USER', false),
('STREAK_SYSTEM', 'SYSTEM_ACCOUNT', 'Chuỗi học tập (Streak)', 'Xem chuỗi hiện tại, cao nhất và mốc nhận quà', 'USER', false),

-- 6. Tiện ích ứng dụng (Smart Tools)
('AI_CHATBOT_RAG', 'SMART_TOOLS', 'Chatbot AI (RAG)', 'Chat hỏi đáp dựa trên nội dung file vector hóa', 'USER', true),
('CONTEXT_TRANSLATION', 'SMART_TOOLS', 'Dịch từ vựng ngữ cảnh', 'Bôi đen từ để xem nghĩa và thêm nhanh vào sổ tay', 'USER', true),
('STRUCTURE_CHECKER', 'SMART_TOOLS', 'Kiểm tra cấu trúc câu', 'Bôi đen đoạn văn để xem cấu trúc và giải thích', 'USER', true),

-- II. NHÓM TÍNH NĂNG CỘNG TÁC VIÊN (COLLABORATOR)
('CTV_ADD_CONTENT', 'CTV_PORTAL', 'Thêm nội dung học mới', 'Nhập liệu đề thi, từ vựng, ngữ pháp theo form', 'COLLABORATOR', false),
('CTV_MANAGE_CONTENT', 'CTV_PORTAL', 'Quản lý nội dung cá nhân', 'Sửa hoặc xóa các nội dung chưa được duyệt', 'COLLABORATOR', false),

-- III. NHÓM TÍNH NĂNG QUẢN LÝ (ADMIN)
('ADMIN_REVIEW_CTV', 'ADMIN_PORTAL', 'Duyệt nội dung CTV', 'Sử dụng AI review và đưa ra quyết định duyệt/từ chối', 'ADMIN', false),
('ADMIN_DIRECT_EDIT', 'ADMIN_PORTAL', 'Thay đổi nội dung trực tiếp', 'ADMIN có quyền thêm, sửa hoặc xóa ẩn trực tiếp nội dung', 'ADMIN', false),
('ADMIN_MANAGE_CTV_LIST', 'ADMIN_PORTAL', 'Quản lý danh sách CTV', 'Duyệt hoặc xóa tài khoản CTV', 'ADMIN', false),
('ADMIN_FORUM_MOD', 'ADMIN_PORTAL', 'Điều phối bài đăng/Bình luận', 'Thay đổi trạng thái hiển thị hoặc duyệt bài AI chặn', 'ADMIN', false),
('ADMIN_TOPIC_MANAGE', 'ADMIN_PORTAL', 'Quản lý chủ đề', 'Thêm, sửa, xóa các chủ đề diễn đàn', 'ADMIN', false),
('ADMIN_RANKING_SETTING', 'ADMIN_PORTAL', 'Cài đặt BXH', 'Thiết lập thời gian tổng kết và quy định kim cương thưởng', 'ADMIN', false),
('ADMIN_USER_MANAGE', 'ADMIN_PORTAL', 'Quản lý tài khoản người dùng', 'Xem danh sách, thông tin và cập nhật trạng thái account', 'ADMIN', false),
('ADMIN_TRANS_MONITOR', 'ADMIN_PORTAL', 'Giám sát giao dịch', 'Xem lịch sử giao dịch toàn bộ hệ thống', 'ADMIN', false),
('ADMIN_SYSTEM_CONFIG', 'ADMIN_PORTAL', 'Cấu hình hệ thống', 'Bật/Tắt các tính năng hiển thị trong ứng dụng', 'ADMIN', false),
('ADMIN_SEND_NOTI', 'ADMIN_PORTAL', 'Gửi thông báo', 'Tạo và gửi thông báo tới nhóm đối tượng cụ thể', 'ADMIN', false),
('ADMIN_POLICY_MANAGE', 'ADMIN_PORTAL', 'Quản lý chính sách', 'Quản lý bảng giá kim cương, nội quy và chính sách', 'ADMIN', false),
('ADMIN_SYSTEM_STATS', 'ADMIN_PORTAL', 'Thống kê hệ thống', 'Báo cáo truy cập, hiệu quả đề thi và tương tác', 'ADMIN', false),
('ADMIN_REVENUE_STATS', 'ADMIN_PORTAL', 'Thống kê doanh thu', 'Theo dõi doanh thu và sử dụng tính năng trả phí', 'ADMIN', false),
('ADMIN_STAFF_MANAGE', 'ADMIN_PORTAL', 'Quản trị ADMIN', 'Thêm, xóa, sửa và xem lịch sử hoạt động của các ADMIN', 'ADMIN', false),
('ADMIN_PERMISSION_CONFIG', 'ADMIN_PORTAL', 'Phân quyền', 'Cấu hình quyền hạn cho các loại người dùng', 'ADMIN', false);

-- Chèn dữ liệu cho phần STREAK
INSERT INTO token_definition (code, description, token_amount, type)
VALUES
    ('STREAK_3', 'Thưởng đạt chuỗi 3 ngày học liên tiếp', 30, 'STREAK'),
    ('STREAK_7', 'Thưởng đạt chuỗi 7 ngày học liên tiếp', 70, 'STREAK'),
    ('STREAK_14', 'Thưởng đạt chuỗi 14 ngày học liên tiếp', 140, 'STREAK'),
    ('STREAK_21', 'Thưởng đạt chuỗi 21 ngày học liên tiếp', 210, 'STREAK'),
    ('STREAK_30', 'Thưởng đạt chuỗi 30 ngày học liên tiếp', 300, 'STREAK'),
    ('STREAK_45', 'Thưởng đạt chuỗi 45 ngày học liên tiếp', 450, 'STREAK'),
    ('STREAK_60', 'Thưởng đạt chuỗi 60 ngày học liên tiếp', 600, 'STREAK'),
    ('STREAK_90', 'Thưởng đạt chuỗi 90 ngày học liên tiếp', 900, 'STREAK'),
    ('STREAK_120', 'Thưởng đạt chuỗi 120 ngày học liên tiếp', 1200, 'STREAK'),
    ('STREAK_150', 'Thưởng đạt chuỗi 150 ngày học liên tiếp', 1500, 'STREAK'),
    ('STREAK_180', 'Thưởng đạt chuỗi 180 ngày học liên tiếp', 1800, 'STREAK'),
    ('STREAK_210', 'Thưởng đạt chuỗi 210 ngày học liên tiếp', 2100, 'STREAK'),
    ('STREAK_240', 'Thưởng đạt chuỗi 240 ngày học liên tiếp', 2400, 'STREAK'),
    ('STREAK_270', 'Thưởng đạt chuỗi 270 ngày học liên tiếp', 2700, 'STREAK'),
    ('STREAK_300', 'Thưởng đạt chuỗi 300 ngày học liên tiếp', 3000, 'STREAK'),
    ('STREAK_330', 'Thưởng đạt chuỗi 330 ngày học liên tiếp', 3300, 'STREAK'),
    ('STREAK_365', 'Thưởng đạt chuỗi 365 ngày học liên tiếp (1 năm)', 3650, 'STREAK'),
    ('STREAK_450', 'Thưởng đạt chuỗi 450 ngày học liên tiếp', 4500, 'STREAK'),
    ('STREAK_540', 'Thưởng đạt chuỗi 540 ngày học liên tiếp', 5400, 'STREAK'),
    ('STREAK_630', 'Thưởng đạt chuỗi 630 ngày học liên tiếp', 6300, 'STREAK'),
    ('STREAK_730', 'Thưởng đạt chuỗi 730 ngày học liên tiếp (2 năm)', 7300, 'STREAK');

-- Chèn dữ liệu cho phần LEADERBOARD
INSERT INTO token_definition (code, description, token_amount, type)
VALUES
-- Tuần
('LEADERBOARD_WEEK_TOP1', 'Thưởng Top 1 bảng xếp hạng tuần', 100, 'LEADERBOARD'),
('LEADERBOARD_WEEK_TOP2', 'Thưởng Top 2 bảng xếp hạng tuần', 200, 'LEADERBOARD'),
('LEADERBOARD_WEEK_TOP3', 'Thưởng Top 3 bảng xếp hạng tuần', 300, 'LEADERBOARD'),
-- Tháng
('LEADERBOARD_MONTH_TOP1', 'Thưởng Top 1 bảng xếp hạng tháng', 1000, 'LEADERBOARD'),
('LEADERBOARD_MONTH_TOP2', 'Thưởng Top 2 bảng xếp hạng tháng', 2000, 'LEADERBOARD'),
('LEADERBOARD_MONTH_TOP3', 'Thưởng Top 3 bảng xếp hạng tháng', 3000, 'LEADERBOARD'),
-- Năm
('LEADERBOARD_YEAR_TOP1', 'Thưởng Top 1 bảng xếp hạng năm', 10000, 'LEADERBOARD'),
('LEADERBOARD_YEAR_TOP2', 'Thưởng Top 2 bảng xếp hạng năm', 20000, 'LEADERBOARD'),
('LEADERBOARD_YEAR_TOP3', 'Thưởng Top 3 bảng xếp hạng năm', 30000, 'LEADERBOARD');

-- Chèn dữ liệu cho các gói nạp Token (Payment/Recharge)
INSERT INTO token_definition (code, description, token_amount, current_price, currency, type)
VALUES
    ('RECHARGE_BASIC', 'Gói nạp cơ bản - Khởi đầu hành trình', 100, 25000.00, 'VND', 'RECHARGE'),
    ('RECHARGE_STANDARD', 'Gói nạp tiêu chuẩn - Tiết kiệm 5%', 500, 115000.00, 'VND', 'RECHARGE'),
    ('RECHARGE_PRO', 'Gói nạp chuyên nghiệp - Tiết kiệm 10%', 1200, 250000.00, 'VND', 'RECHARGE'),
    ('RECHARGE_PREMIUM', 'Gói nạp Premium - Tặng thêm 20% token', 3000, 600000.00, 'VND', 'RECHARGE'),
    ('RECHARGE_ULTIMATE', 'Gói nạp Ultimate - Đặc quyền học tập không giới hạn', 1000000, 5000000.00, 'VND', 'RECHARGE');

INSERT INTO payment_transactions
(user_id, transaction_reference, amount, currency, token_amount, status, payment_method, gateway_transaction_id, gateway_message, created_at, updated_at, completed_at)
VALUES
-- GIAO DỊCH SUCCESS
(1, 'ORDER-A1B2C3-001', 115000.00, 'VND', 500, 'SUCCESS', 'PAYOS', 'po_20251025_abcd123', NULL, NOW() - INTERVAL '10 day', NOW() - INTERVAL '10 day', NOW() - INTERVAL '10 day'),
(2, 'ORDER-A1B2C3-002', 25000.00, 'VND', 100, 'SUCCESS', 'SEPAY', 'sp_xyz_789', NULL, NOW() - INTERVAL '10 day', NOW() - INTERVAL '10 day', NOW() - INTERVAL '10 day'),
(1, 'ORDER-A1B2C3-004', 250000.00, 'VND', 1200, 'SUCCESS', 'PAYOS', 'po_20251026_fghj789', NULL, NOW() - INTERVAL '9 day', NOW() - INTERVAL '9 day', NOW() - INTERVAL '9 day'),

-- GIAO DỊCH FAILED
(1, 'ORDER-FAIL-001', 250000.00, 'VND', 1200, 'FAILED', 'PAYOS', 'po_fail_001', 'Giao dịch bị hủy bởi người dùng.', NOW() - INTERVAL '9 day', NOW() - INTERVAL '9 day', NOW() - INTERVAL '9 day'),

-- GIAO DỊCH PENDING
(1, 'ORDER-PEND-001', 25000.00, 'VND', 100, 'PENDING', 'PAYOS', NULL, NULL, NOW() - INTERVAL '15 minute', NOW() - INTERVAL '15 minute', NULL);

-- Chỉ Insert những giao dịch đã SUCCESS từ bảng payment_transactions
INSERT INTO token_transactions
(receiver_id, amount, transaction_type, payment_transaction_id, balance_after, created_at)
SELECT
    pt.user_id,
    pt.token_amount,
    'REWARD'::token_transaction_type_t, -- Hoặc tạo type RECHARGE nếu cần
    pt.id,
    (u.token_amount + pt.token_amount), -- Giả định cộng vào số dư hiện tại
    pt.completed_at
FROM payment_transactions pt
         JOIN users u ON pt.user_id = u.id
WHERE pt.status = 'SUCCESS'
  AND NOT EXISTS (SELECT 1 FROM token_transactions tt WHERE tt.payment_transaction_id = pt.id);
INSERT INTO sync_logs (sync_key, last_sync_at)
VALUES ('main_ingestion_chatbot', CURRENT_TIMESTAMP)
ON CONFLICT DO NOTHING;