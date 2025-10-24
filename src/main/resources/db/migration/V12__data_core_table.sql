-- Flyway migration script để chèn dữ liệu chính sách ban đầu
-- Tên tệp ví dụ: V2__Insert_Initial_Policies.sql

INSERT INTO policies (policy_type, content, created_at, updated_at)
VALUES (
           'Điều khoản dịch vụ',
           $$Chào mừng bạn đến với Nền tảng học Tiếng Anh của chúng tôi.

        Bằng cách truy cập hoặc sử dụng Dịch vụ của chúng tôi (bao gồm ứng dụng, trang web, nội dung học thuật về từ vựng, ngữ pháp, phát âm, các khóa luyện thi VSTEP, Flyer và Diễn đàn cộng đồng), bạn đồng ý bị ràng buộc bởi các Điều khoản dịch vụ ("Điều khoản") này.

        1. Tài khoản Người dùng
        - Bạn phải cung cấp thông tin chính xác và đầy đủ khi tạo tài khoản.
        - Bạn chịu trách nhiệm hoàn toàn về việc bảo mật mật khẩu và mọi hoạt động diễn ra dưới tài khoản của mình.

        2. Quyền sở hữu trí tuệ
        - Tất cả nội dung được cung cấp trên nền tảng, bao gồm các bài giảng, bộ từ vựng, bài tập ngữ pháp, đề thi thử VSTEP và Flyer, ("Nội dung") là tài sản độc quyền của chúng tôi hoặc các bên cấp phép của chúng tôi.
               - Bạn được cấp phép sử dụng cá nhân, phi thương mại. Bạn không được phép sao chép, phân phối, sửa đổi hoặc tạo ra các tác phẩm phái sinh từ Nội dung mà không có sự cho phép rõ ràng bằng văn bản.

        3. Sử dụng Diễn đàn
        - Bạn chịu trách nhiệm về nội dung bạn đăng tải.
        - Bạn không được đăng tải nội dung bất hợp pháp, vi phạm bản quyền, bôi nhọ, đe dọa, hoặc có tính chất thù địch.
        - Chúng tôi có quyền (nhưng không có nghĩa vụ) xóa bỏ nội dung hoặc đình chỉ tài khoản vi phạm mà không cần báo trước.

        4. Từ chối bảo đảm
        - Dịch vụ được cung cấp "NGUYÊN TRẠNG". Chúng tôi không đảm bảo rằng việc sử dụng nền tảng sẽ giúp bạn đạt được điểm số cụ thể trong các kỳ thi VSTEP hay Flyer, hoặc việc học tập sẽ không bị gián đoạn.

        5. Chấm dứt
        - Chúng tôi có quyền đình chỉ hoặc chấm dứt quyền truy cập của bạn vào Dịch vụ nếu bạn vi phạm nghiêm trọng các Điều khoản này.

        Chúng tôi có thể cập nhật các Điều khoản này theo thời gian. Việc bạn tiếp tục sử dụng Dịch vụ sau khi các thay đổi có hiệu lực đồng nghĩa với việc bạn chấp nhận các Điều khoản mới.$$,
           '2025-10-24 09:00:00',
           NULL
       ),
       (
           'Chính sách bảo mật',
           $$Chính sách bảo mật này mô tả cách chúng tôi thu thập, sử dụng và bảo vệ thông tin cá nhân của bạn khi bạn sử dụng nền tảng của chúng tôi.

        1. Thông tin chúng tôi thu thập
        - Thông tin bạn cung cấp: Tên, email, mật khẩu (đã mã hóa) khi bạn đăng ký.
        - Dữ liệu học tập: Tiến độ học từ vựng, ngữ pháp, phát âm; kết quả các bài kiểm tra và bài thi thử VSTEP, Flyer; thời gian học tập.
        - Dữ liệu hoạt động: Các bài đăng, bình luận, và lượt thích của bạn trên Diễn đàn.
        - Dữ liệu kỹ thuật: Địa chỉ IP, loại thiết bị, hệ điều hành, và cookie để cải thiện trải nghiệm người dùng.

        2. Cách chúng tôi sử dụng thông tin
        - Để cung cấp và cá nhân hóa Dịch vụ: Theo dõi tiến độ của bạn, đề xuất các bài học phù hợp.
        - Để quản lý Diễn đàn: Đảm bảo tuân thủ các quy tắc cộng đồng.
        - Để liên lạc: Gửi thông báo về cập nhật khóa học, bảo trì hệ thống, hoặc các vấn đề liên quan đến tài khoản.
        - Để phân tích và cải tiến: Hiểu cách người dùng tương tác với nền tảng để cải thiện tính năng và nội dung.

        3. Chia sẻ thông tin
        - Chúng tôi không bán, cho thuê hoặc chia sẻ thông tin cá nhân của bạn với bên thứ ba cho mục đích tiếp thị.
        - Chúng tôi có thể chia sẻ dữ liệu ẩn danh, tổng hợp (không thể định danh cá nhân) cho mục đích nghiên cứu hoặc thống kê.

        4. Bảo mật dữ liệu
        - Chúng tôi áp dụng các biện pháp kỹ thuật và tổ chức (như mã hóa SSL, mã hóa mật khẩu) để bảo vệ dữ liệu của bạn khỏi bị truy cập, thay đổi hoặc phá hủy trái phép.

        5. Quyền của bạn
        - Bạn có quyền truy cập, sửa đổi hoặc yêu cầu xóa thông tin cá nhân của mình bằng cách liên hệ với chúng tôi.

        Chính sách này có thể được cập nhật. Chúng tôi sẽ thông báo cho bạn về bất kỳ thay đổi quan trọng nào.$$,
        '2025-10-24 09:00:00',
        NULL
    ),
    (
        'Quy tắc cộng đồng',
        $$Diễn đàn của chúng tôi là nơi để kết nối, chia sẻ kiến thức và hỗ trợ lẫn nhau trong hành trình chinh phục tiếng Anh, VSTEP và Flyer. Để duy trì một môi trường học tập tích cực và tôn trọng, tất cả các thành viên phải tuân thủ các quy tắc sau:

        1. Tôn trọng và Lịch sự
        - Không chấp nhận các hành vi tấn công cá nhân, bắt nạt, quấy rối, hoặc sử dụng ngôn ngữ thù địch, phân biệt đối xử dưới mọi hình thức.
        - Hãy góp ý một cách xây dựng. Tôn trọng các ý kiến và trình độ khác nhau.

        2. Giữ nội dung liên quan
        - Các bài đăng và bình luận phải liên quan đến việc học tiếng Anh (Từ vựng, Ngữ pháp, Phát âm), luyện thi (VSTEP, Flyer), hoặc các chủ đề liên quan trực tiếp đến việc sử dụng nền tảng.
        - Các chủ đề không liên quan (ví dụ: chính trị, tôn giáo) sẽ bị xóa.

        3. Không Spam hoặc Quảng cáo
        - Cấm tuyệt đối việc đăng tải spam, quảng cáo dịch vụ, sản phẩm, hoặc các liên kết tiếp thị liên kết (affiliate links) không được phép.
        - Việc tự quảng bá (ví dụ: kênh YouTube cá nhân) chỉ được phép nếu nó mang lại giá trị thực sự và không mang tính thương mại.

        4. Tôn trọng Bản quyền
        - Không đăng tải nội dung (ví dụ: tài liệu PDF, video) mà bạn không sở hữu quyền hoặc không có sự cho phép của chủ sở hữu.
        - Khi chia sẻ tài liệu, hãy đảm bảo đó là tài liệu được phép chia sẻ công khai hoặc trích dẫn nguồn rõ ràng.

        5. Báo cáo vi phạm
        - Nếu bạn thấy một bài đăng hoặc bình luận vi phạm các quy tắc này, vui lòng sử dụng chức năng "Báo cáo" thay vì công khai đối chất với thành viên đó. Đội ngũ quản trị viên sẽ xem xét và xử lý.

        Vi phạm nhiều lần hoặc nghiêm trọng các quy tắc này có thể dẫn đến việc tài khoản bị đình chỉ tạm thời hoặc vĩnh viễn khỏi Diễn đàn.$$,
        '2025-10-24 09:00:00',
        NULL
    );