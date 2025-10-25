
    -- 1. Thì Hiện Tại Đơn
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Thì Hiện Tại Đơn (Simple Present)',
           $CONTENT$
               **Công thức:**

- **Khẳng định (+):** `S + V(s/es) + O`
- **Phủ định (-):** `S + do/does + not + V(nguyên thể) + O`
- **Nghi vấn (?):** `Do/Does + S + V(nguyên thể) + O?`

**Cách dùng:**

- Diễn tả một sự thật hiển nhiên, một chân lý.
- Diễn tả một thói quen, một hành động lặp đi lặp lại ở hiện tại.
- Diễn tả lịch trình, thời gian biểu của tàu, xe, phim ảnh...
- Diễn tả suy nghĩ, cảm xúc, cảm giác tại thời điểm nói.

**Dấu hiệu nhận biết:**

- Trạng từ chỉ tần suất: `always`, `usually`, `often`, `sometimes`, `frequently`, `seldom`, `rarely`, `never`.
               - Các cụm từ: `every day/week/month/year`, `once/twice a week`, `on Mondays`...
               $CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* Water boils at 100 degrees Celsius. (Nước sôi ở 100 độ C.)
* My father reads newspapers every morning. (Bố tôi đọc báo mỗi buổi sáng.)
* The flight to Ho Chi Minh city takes off at 8:00 PM. (Chuyến bay tới TP.HCM cất cánh lúc 8 giờ tối.)
* She doesn't like coffee. (Cô ấy không thích cà phê.)
* Do you understand the question? (Bạn có hiểu câu hỏi không?)
$EXAMPLE$,
'VSTEP');

    -- 2. Thì Hiện Tại Tiếp Diễn
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Thì Hiện Tại Tiếp Diễn (Present Continuous)',
$CONTENT$
**Công thức:**

- **Khẳng định (+):** `S + am/is/are + V-ing + O`
- **Phủ định (-):** `S + am/is/are + not + V-ing + O`
- **Nghi vấn (?):** `Am/Is/Are + S + V-ing + O?`

**Cách dùng:**

- Diễn tả một hành động đang xảy ra tại thời điểm nói.
- Diễn tả một hành động đang diễn ra xung quanh thời điểm nói (không nhất thiết ngay lúc nói).
- Diễn tả một kế hoạch, dự định chắc chắn trong tương lai gần (có thời gian, địa điểm cụ thể).
- Diễn tả sự phàn nàn, bực mình về một hành động lặp đi lặp lại (thường đi với `always`, `continually`).

**Dấu hiệu nhận biết:**

- `now`, `right now`, `at the moment`, `at present`.
- Các động từ mệnh lệnh: `Look!`, `Listen!`, `Be careful!`, `Keep silent!`.
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* Look! The children are playing in the yard. (Nhìn kìa! Bọn trẻ đang chơi trong sân.)
* I am currently working on a new project. (Tôi hiện đang thực hiện một dự án mới.)
* We are having a party next Saturday. (Chúng tôi sẽ có một bữa tiệc vào thứ Bảy tới.)
* He is **always** coming to class late. (Anh ta lúc nào cũng đến lớp muộn.)
* What are you cooking? It smells so good. (Bạn đang nấu món gì vậy? Thơm quá.)
$EXAMPLE$,
'VSTEP');

    -- 3. Thì Hiện Tại Hoàn Thành
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Thì Hiện Tại Hoàn Thành (Present Perfect)',
$CONTENT$
**Công thức:**

- **Khẳng định (+):** `S + have/has + V3/ed + O`
- **Phủ định (-):** `S + have/has + not + V3/ed + O`
- **Nghi vấn (?):** `Have/Has + S + V3/ed + O?`

**Cách dùng:**

- Diễn tả một hành động bắt đầu trong quá khứ, kéo dài đến hiện tại (và có thể tiếp tục trong tương lai).
- Diễn tả một hành động đã xảy ra trong quá khứ nhưng không rõ thời gian, kết quả của nó còn ảnh hưởng đến hiện tại.
- Diễn tả kinh nghiệm, trải nghiệm.
- Diễn tả một hành động vừa mới xảy ra.

**Dấu hiệu nhận biết:**

- `just`, `recently`, `lately`.
- `already`, `yet`, `ever`, `never`.
- `since` + (mốc thời gian), `for` + (khoảng thời gian).
- `so far`, `until now`, `up to now`, `up to the present`.
- `This is the first/second/third... time...`
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* She has lived in Hanoi **for** 10 years. (Cô ấy đã sống ở Hà Nội được 10 năm rồi.)
* I have lost my wallet, so I can't buy anything now. (Tôi đã làm mất ví, nên bây giờ tôi không thể mua gì được.)
* Have you **ever** tried Vietnamese food? (Bạn đã bao giờ thử đồ ăn Việt Nam chưa?)
* He hasn't finished his assignment **yet**. (Anh ấy vẫn chưa làm xong bài tập.)
$EXAMPLE$,
'VSTEP');

    -- 4. Thì Hiện Tại Hoàn Thành Tiếp Diễn
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Thì Hiện Tại Hoàn Thành Tiếp Diễn (Present Perfect Continuous)',
$CONTENT$
**Công thức:**

- **Khẳng định (+):** `S + have/has + been + V-ing + O`
- **Phủ định (-):** `S + have/has + not + been + V-ing + O`
- **Nghi vấn (?):** `Have/Has + S + been + V-ing + O?`

**Cách dùng:**

- Nhấn mạnh tính **liên tục** của hành động bắt đầu trong quá khứ, kéo dài đến hiện tại.
- Diễn tả một hành động đã kết thúc nhưng kết quả của nó vẫn còn thấy rõ ở hiện tại.

**Dấu hiệu nhận biết:**

- `for`, `since`, `all day`, `all morning`, `all week`, `lately`, `recently`.
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* I have been waiting for the bus **for** 30 minutes. (Tôi đã đứng đợi xe buýt liên tục 30 phút rồi.)
* Your eyes are red. Have you been crying? (Mắt bạn đỏ hoe. Có phải bạn đã khóc không?)
* It has been raining **all day**. (Trời đã mưa suốt cả ngày.)
$EXAMPLE$,
'VSTEP');

    -- 5. Thì Quá Khứ Đơn
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Thì Quá Khứ Đơn (Simple Past)',
$CONTENT$
**Công thức:**

- **Khẳng định (+):** `S + V2/ed + O`
- **Phủ định (-):** `S + did + not + V(nguyên thể) + O`
- **Nghi vấn (?):** `Did + S + V(nguyên thể) + O?`

**Cách dùng:**

- Diễn tả một hành động đã xảy ra và chấm dứt hoàn toàn trong quá khứ, có thời gian xác định.
- Diễn tả một chuỗi các hành động xảy ra liên tiếp trong quá khứ.
- Diễn tả một thói quen trong quá khứ.

**Dấu hiệu nhận biết:**

- `yesterday`, `ago`, `last night/week/month/year`.
- `in + (năm trong quá khứ)` (e.g., in 1999).
- `when + mệnh đề quá khứ đơn`.
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* I visited my grandparents **last weekend**. (Tôi đã đến thăm ông bà vào cuối tuần trước.)
* He got up, brushed his teeth, and had breakfast. (Anh ấy thức dậy, đánh răng và ăn sáng.)
* She didn't attend the meeting **yesterday**. (Cô ấy đã không tham dự cuộc họp hôm qua.)
* Did you go to the cinema **last night**? (Tối qua bạn có đi xem phim không?)
$EXAMPLE$,
           'VSTEP');

-- 6. Thì Quá Khứ Tiếp Diễn
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Thì Quá Khứ Tiếp Diễn (Past Continuous)',
           $CONTENT$
               **Công thức:**

- **Khẳng định (+):** `S + was/were + V-ing + O`
- **Phủ định (-):** `S + was/were + not + V-ing + O`
- **Nghi vấn (?):** `Was/Were + S + V-ing + O?`

**Cách dùng:**

- Diễn tả một hành động đang xảy ra tại một thời điểm cụ thể trong quá khứ.
- Diễn tả một hành động đang xảy ra (quá khứ tiếp diễn) thì một hành động khác xen vào (quá khứ đơn).
- Diễn tả hai hay nhiều hành động xảy ra song song cùng một lúc trong quá khứ.

**Dấu hiệu nhận biết:**

- `at + (giờ) + (thời gian trong quá khứ)` (e.g., at 8 p.m. last night).
- `when`, `while`, `as`.
               $CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **At 10 PM yesterday**, I was watching a movie. (Vào 10 giờ tối qua, tôi đang xem phim.)
* **When** I arrived, she was cooking dinner. (Khi tôi đến, cô ấy đang nấu bữa tối.)
* **While** I was doing my homework, my brother was playing games. (Trong khi tôi đang làm bài tập, anh trai tôi đang chơi game.)
$EXAMPLE$,
           'VSTEP');

-- 7. Thì Quá Khứ Hoàn Thành
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Thì Quá Khứ Hoàn Thành (Past Perfect)',
           $CONTENT$
               **Công thức:**

- **Khẳng định (+):** `S + had + V3/ed + O`
- **Phủ định (-):** `S + had + not + V3/ed + O`
- **Nghi vấn (?):** `Had + S + V3/ed + O?`

**Cách dùng:**

- Diễn tả một hành động đã xảy ra và hoàn thành **trước** một hành động khác hoặc một thời điểm khác trong quá khứ.

**Dấu hiệu nhận biết:**

- `before`, `after`, `when`, `by the time`, `as soon as`.
               $CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **By the time** we got to the cinema, the film **had already started**. (Lúc chúng tôi đến rạp chiếu phim thì bộ phim đã bắt đầu rồi.)
* She **had finished** all her work **before** she went out. (Cô ấy đã hoàn thành tất cả công việc trước khi đi ra ngoài.)
* Had you eaten lunch **before** you came here? (Bạn đã ăn trưa trước khi bạn đến đây chưa?)
$EXAMPLE$,
           'VSTEP');

-- 8. Thì Quá Khứ Hoàn Thành Tiếp Diễn
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Thì Quá Khứ Hoàn Thành Tiếp Diễn (Past Perfect Continuous)',
           $CONTENT$
               **Công thức:**

- **Khẳng định (+):** `S + had + been + V-ing + O`
- **Phủ định (-):** `S + had + not + been + V-ing + O`
- **Nghi vấn (?):** `Had + S + been + V-ing + O?`

**Cách dùng:**

- Nhấn mạnh tính **liên tục** của một hành động đã xảy ra và kéo dài cho đến trước một hành động khác trong quá khứ.
- Diễn tả một hành động kéo dài trong quá khứ và để lại kết quả trong quá khứ.

**Dấu hiệu nhận biết:**

- `for`, `since`, `until`, `before`, `by the time`.
               $CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* He **had been working** for that company **for 10 years before** he retired. (Ông ấy đã làm việc liên tục cho công ty đó 10 năm trước khi về hưu.)
* I was very tired when I got home because I **had been jogging for over an hour**. (Tôi rất mệt khi về nhà vì tôi đã chạy bộ liên tục hơn một tiếng.)
$EXAMPLE$,
           'VSTEP');

-- 9. Thì Tương Lai Đơn
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Thì Tương Lai Đơn (Simple Future)',
           $CONTENT$
               **Công thức:**

- **Khẳng định (+):** `S + will/shall + V(nguyên thể) + O`
- **Phủ định (-):** `S + will not (won't) + V(nguyên thể) + O`
- **Nghi vấn (?):** `Will/Shall + S + V(nguyên thể) + O?`

**Cách dùng:**

- Diễn tả một quyết định được đưa ra ngay tại thời điểm nói.
- Diễn tả một dự đoán không có căn cứ.
- Diễn tả một lời hứa, lời đề nghị, yêu cầu hoặc lời đe dọa.

**Dấu hiệu nhận biết:**

- `tomorrow`, `next day/week/month/year`.
               - `in + (khoảng thời gian trong tương lai)` (e.g., in 2 days).
               - Các động từ chỉ quan điểm: `think`, `believe`, `suppose`, `promise`.
               $CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* The phone is ringing. I**'ll** get it. (Điện thoại đang reo. Tôi sẽ nghe máy.)
* I **think** it **will** rain later. (Tôi nghĩ lát nữa trời sẽ mưa.)
* I **promise** I **won't** tell anyone your secret. (Tôi hứa sẽ không nói cho ai bí mật của bạn.)
* **Will** you please shut the door? (Bạn làm ơn đóng cửa lại được không?)
$EXAMPLE$,
           'VSTEP');

-- 10. Thì Tương Lai Tiếp Diễn
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Thì Tương Lai Tiếp Diễn (Future Continuous)',
           $CONTENT$
               **Công thức:**

- **Khẳng định (+):** `S + will + be + V-ing + O`
- **Phủ định (-):** `S + will not (won't) + be + V-ing + O`
- **Nghi vấn (?):** `Will + S + be + V-ing + O?`

**Cách dùng:**

- Diễn tả một hành động sẽ đang diễn ra tại một thời điểm cụ thể trong tương lai.
- Diễn tả một hành động sẽ đang diễn ra thì một hành động khác xen vào trong tương lai.

**Dấu hiệu nhận biết:**

- `at this time/moment + (thời gian trong tương lai)` (e.g., at this time tomorrow).
- `at + (giờ) + (thời gian trong tương lai)` (e.g., at 9 AM tomorrow).
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **This time next week**, I **will be lying** on the beach. (Giờ này tuần sau, tôi sẽ đang nằm trên bãi biển.)
* Don't call me between 7 and 8 PM. I **will be having** dinner then. (Đừng gọi cho tôi trong khoảng 7 đến 8 giờ tối. Lúc đó tôi sẽ đang ăn tối.)
* **When** you come **tomorrow**, they **will be playing** tennis. (Khi bạn đến vào ngày mai, họ sẽ đang chơi tennis.)
$EXAMPLE$,
'VSTEP');

    -- 11. Thì Tương Lai Hoàn Thành
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Thì Tương Lai Hoàn Thành (Future Perfect)',
$CONTENT$
**Công thức:**

- **Khẳng định (+):** `S + will + have + V3/ed + O`
- **Phủ định (-):** `S + will not (won't) + have + V3/ed + O`
- **Nghi vấn (?):** `Will + S + have + V3/ed + O?`

**Cách dùng:**

- Diễn tả một hành động sẽ hoàn thành **trước** một thời điểm hoặc một hành động khác trong tương lai.

**Dấu hiệu nhận biết:**

- `by + (thời gian trong tương lai)` (e.g., by 10 PM).
- `by the end of + (khoảng thời gian)` (e.g., by the end of this month).
- `by the time + mệnh đề hiện tại đơn`.
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* I **will have finished** my report **by the time** my boss arrives. (Tôi sẽ hoàn thành báo cáo của mình trước lúc sếp đến.)
* **By the end of this year**, she **will have visited** 10 countries. (Tính đến cuối năm nay, cô ấy sẽ đã đi thăm được 10 quốc gia.)
* They **won't have built** the bridge **by next month**. (Họ sẽ chưa xây xong cây cầu trước tháng tới đâu.)
$EXAMPLE$,
'VSTEP');

    -- 12. Thì Tương Lai Hoàn Thành Tiếp Diễn
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Thì Tương Lai Hoàn Thành Tiếp Diễn (Future Perfect Continuous)',
$CONTENT$
**Công thức:**

- **Khẳng định (+):** `S + will + have + been + V-ing + O`
- **Phủ định (-):** `S + will not (won't) + have + been + V-ing + O`
- **Nghi vấn (?):** `Will + S + have + been + V-ing + O?`

**Cách dùng:**

- Nhấn mạnh tính **liên tục** của một hành động cho đến một thời điểm cụ thể trong tương lai.

**Dấu hiệu nhận biết:**

- `by... for + (khoảng thời gian)` (e.g., by next year for ten years).
- `by the time + mệnh đề hiện tại đơn, for + (khoảng thời gian)`.
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* **By December**, I **will have been working** here **for 5 years**. (Tính đến tháng 12, tôi sẽ đã làm việc ở đây được 5 năm liên tục.)
* **By the time he turns 30**, he **will have been playing** the piano **for 25 years**. (Tính đến lúc anh ấy 30 tuổi, anh ấy sẽ đã chơi piano được 25 năm.)
$EXAMPLE$,
'VSTEP');

    -- 13. Danh từ (Noun)
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Danh từ (Noun)',
$CONTENT$
**Định nghĩa:**

Danh từ là từ dùng để gọi tên một người, một vật, một địa điểm, hoặc một khái niệm.

**Vị trí trong câu:**

- **Làm chủ ngữ:** Đứng đầu câu, trước động từ chính.
- **Làm tân ngữ:** Đứng sau động từ hoặc giới từ.
- **Sau tính từ:** `adj + N`

**Phân loại:**

- **Danh từ đếm được (Countable):** Có thể dùng với số đếm, có dạng số ít và số nhiều (e.g., `book` -> `books`).
- **Danh từ không đếm được (Uncountable):** Không thể dùng trực tiếp với số đếm, không có dạng số nhiều (e.g., `water`, `information`).
- **Danh từ chung (Common):** Tên gọi chung cho một loại (e.g., `city`, `dog`).
- **Danh từ riêng (Proper):** Tên riêng của một đối tượng cụ thể, luôn viết hoa (e.g., `Hanoi`, `John`).
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* The **teacher** works in a **school**. (Giáo viên làm việc trong một ngôi trường.)
* She bought a beautiful **dress**. (Cô ấy đã mua một chiếc váy đẹp.)
* I need some **information** about the course. (Tôi cần một vài thông tin về khóa học.)
* **Linh** is my best friend. (Linh là bạn thân nhất của tôi.)
$EXAMPLE$,
'VSTEP');

    -- 14. Đại từ (Pronoun)
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Đại từ (Pronoun)',
$CONTENT$
**Định nghĩa:**

Đại từ là từ dùng để thay thế cho danh từ hoặc cụm danh từ để tránh lặp lại từ đó.

**Phân loại chính:**

- **Đại từ nhân xưng (Personal Pronouns):** Dùng để chỉ người, vật (`I, you, he, she, it, we, they, me, him, her...`).
- **Đại từ sở hữu (Possessive Pronouns):** Chỉ sự sở hữu (`mine, yours, his, hers, ours, theirs`).
- **Đại từ phản thân (Reflexive Pronouns):** Tự chỉ về chủ thể hành động (`myself, yourself, himself, themselves...`).
- **Đại từ bất định (Indefinite Pronouns):** Chỉ người hoặc vật một cách chung chung, không xác định (`someone, anything, nobody, everyone...`).
- **Đại từ quan hệ (Relative Pronouns):** Nối mệnh đề chính và mệnh đề quan hệ (`who, whom, which, that, whose`).
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* Peter is a doctor. **He** works at a big hospital. (Peter là bác sĩ. Anh ấy làm việc ở một bệnh viện lớn.)
* This book is **mine**. (Quyển sách này là của tôi.)
* I cut **myself** while cooking. (Tôi đã tự làm đứt tay trong khi nấu ăn.)
* Does **anyone** know the answer? (Có ai biết câu trả lời không?)
* The man **who** called you is my boss. (Người đàn ông người mà đã gọi bạn là sếp của tôi.)
$EXAMPLE$,
'VSTEP');

    -- 15. Tính từ (Adjective)
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Tính từ (Adjective)',
$CONTENT$
**Định nghĩa:**

Tính từ là từ dùng để miêu tả đặc điểm, tính chất, trạng thái của danh từ hoặc đại từ.

**Vị trí trong câu:**

- **Trước danh từ:** `adj + N`.
- **Sau động từ tobe/liên kết:** `S + be/linking verb + adj`.

**Trật tự tính từ (OSASCOMP):**

`Opinion` (ý kiến) - `Size` (kích cỡ) - `Age` (tuổi) - `Shape` (hình dáng) - `Color` (màu sắc) - `Origin` (nguồn gốc) - `Material` (chất liệu) - `Purpose` (mục đích).
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* She has a **beautiful** voice. (Cô ấy có một giọng hát hay.)
* The weather is **nice** today. (Thời tiết hôm nay đẹp.)
* He seems **tired**. (Anh ấy trông có vẻ mệt mỏi.)
* It's a **lovely old red Italian** car. (Đó là một chiếc xe hơi của Ý màu đỏ, cũ và đáng yêu.)
$EXAMPLE$,
'VSTEP');

-- 16. Động từ (Verb)
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Động từ (Verb)',
           $CONTENT$
               **Định nghĩa:**

Động từ là từ diễn tả hành động hoặc trạng thái của chủ ngữ.

**Phân loại:**

- **Nội động từ (Intransitive Verbs):** Không cần tân ngữ đi kèm.
- **Ngoại động từ (Transitive Verbs):** Cần có tân ngữ đi kèm để hoàn thành ý nghĩa.
- **Động từ liên kết (Linking Verbs):** Nối chủ ngữ với một tính từ hoặc danh từ để mô tả nó (`be, seem, become, feel...`).
- **Trợ động từ (Auxiliary Verbs):** Đi kèm với động từ chính để tạo thành các thì hoặc thể (`be, do, have`).
- **Động từ khuyết thiếu (Modal Verbs):** Diễn tả khả năng, sự cho phép, nghĩa vụ... (`can, could, may, might, will, must, should...`).
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* The sun **rises** in the East. (Mặt trời mọc ở hướng Đông.)
* She **reads** a book. (Cô ấy đọc một quyển sách.)
* They **are** students. (Họ là sinh viên.)
* I **have** finished my homework. (Tôi đã làm xong bài tập.)
* You **should** listen carefully. (Bạn nên lắng nghe cẩn thận.)
$EXAMPLE$,
           'VSTEP');

-- 17. Trạng từ (Adverb)
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Trạng từ (Adverb)',
           $CONTENT$
               **Định nghĩa:**

Trạng từ là từ dùng để bổ nghĩa cho động từ, tính từ, một trạng từ khác hoặc cả câu.

**Vị trí & Phân loại:**

- **Trạng từ chỉ thể cách (Adverbs of Manner):** Bổ nghĩa cho động từ, trả lời câu hỏi 'How?'. Thường đứng sau động từ hoặc tân ngữ.
- **Trạng từ chỉ thời gian (Adverbs of Time):** Trả lời câu hỏi 'When?'. Thường đứng cuối câu hoặc đầu câu.
- **Trạng từ chỉ nơi chốn (Adverbs of Place):** Trả lời câu hỏi 'Where?'. Thường đứng sau động từ.
- **Trạng từ chỉ tần suất (Adverbs of Frequency):** Diễn tả mức độ thường xuyên. Thường đứng trước động từ thường, sau động từ tobe.
- **Trạng từ chỉ mức độ (Adverbs of Degree):** Bổ nghĩa cho tính từ/trạng từ. Đứng trước từ mà nó bổ nghĩa.
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* He drives **carefully**. (Anh ấy lái xe một cách cẩn thận.)
* They will come **tomorrow**. (Họ sẽ đến vào ngày mai.)
* The kids are playing **upstairs**. (Bọn trẻ đang chơi trên lầu.)
* She **always** gets up early. (Cô ấy luôn luôn dậy sớm.)
* This cake is **very** delicious. (Cái bánh này rất ngon.)
$EXAMPLE$,
           'VSTEP');

-- 18. Giới từ (Preposition)
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Giới từ (Preposition)',
           $CONTENT$
               **Định nghĩa:**

Giới từ là từ hoặc cụm từ được dùng trước danh từ, cụm danh từ hoặc đại từ để chỉ sự liên quan về nơi chốn, thời gian, phương hướng, nguyên nhân... giữa các từ trong câu.

**Các loại giới từ phổ biến:**

- **Giới từ chỉ thời gian:** `in` (năm, tháng, mùa), `on` (ngày, thứ), `at` (giờ), `before`, `after`, `during`, `for`, `since`...
               - **Giới từ chỉ nơi chốn:** `in` (bên trong), `on` (bên trên, tiếp xúc bề mặt), `at` (tại một điểm cụ thể), `under`, `above`, `near`, `between`...
               - **Giới từ chỉ phương hướng:** `to`, `from`, `into`, `out of`, `through`...
               $CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* The meeting is **at** 10 AM **on** Monday. (Cuộc họp diễn ra vào lúc 10 giờ sáng ngày thứ Hai.)
* The cat is sleeping **on** the sofa. (Con mèo đang ngủ trên ghế sofa.)
* He lives **in** London. (Anh ấy sống ở London.)
* She walked **across** the street. (Cô ấy đi bộ qua đường.)
$EXAMPLE$,
           'VSTEP');

-- 19. Liên từ (Conjunction)
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Liên từ (Conjunction)',
           $CONTENT$
               **Định nghĩa:**

Liên từ là từ dùng để kết nối các từ, cụm từ hoặc mệnh đề lại với nhau.

**Phân loại:**

- **Liên từ kết hợp (Coordinating Conjunctions):** Nối các thành phần ngang hàng nhau. Gồm 7 từ được viết tắt là `FANBOYS`:
- `For` (vì), `And` (và), `Nor` (cũng không), `But` (nhưng), `Or` (hoặc), `Yet` (tuy nhiên), `So` (vì vậy).
               - **Liên từ phụ thuộc (Subordinating Conjunctions):** Nối mệnh đề phụ với mệnh đề chính.
- `because`, `since`, `as` (vì); `although`, `though`, `even though` (mặc dù); `if`, `unless` (nếu, trừ khi); `when`, `while`, `before`, `after` (khi, trong khi, trước, sau).
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* I like tea **and** coffee. (Tôi thích trà và cà phê.)
* He tried his best, **but** he failed. (Anh ấy đã cố gắng hết sức nhưng anh ấy đã thất bại.)
* She stayed at home **because** it was raining. (Cô ấy ở nhà vì trời đang mưa.)
* **Although** he is rich, he is not happy. (Mặc dù anh ấy giàu, anh ấy không hạnh phúc.)
$EXAMPLE$,
'VSTEP');

    -- 20. Mạo từ (Article)
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Mạo từ (Article)',
           $CONTENT$
               **Định nghĩa:**

Mạo từ là một loại từ hạn định, đứng trước danh từ và cho biết danh từ đó đang đề cập đến một đối tượng xác định hay không xác định.

**Phân loại:**

- **Mạo từ không xác định (Indefinite Article): `a` / `an`**
- Dùng trước danh từ đếm được số ít. `a` đứng trước phụ âm, `an` đứng trước nguyên âm (u, e, o, a, i).
- Dùng khi đối tượng được nhắc đến lần đầu tiên hoặc mang tính chung chung.
- **Mạo từ xác định (Definite Article): `the`**
- Dùng khi đối tượng đã được nhắc đến trước đó hoặc được cả người nói và người nghe biết rõ.
- Dùng với những vật thể là duy nhất (`the sun`, `the moon`).
- **Mạo từ zero (Zero Article):** Không dùng mạo từ.
- Trước danh từ không đếm được hoặc danh từ số nhiều mang nghĩa chung chung.
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* I saw **a** cat in the garden. **The** cat was black. (Tôi đã thấy một con mèo trong vườn. Con mèo đó màu đen.)
* She is **an** honest person. (Cô ấy là một người trung thực.)
* **The Earth** moves around **the Sun**. (Trái Đất quay quanh Mặt Trời.)
* I don't like **milk**. (Tôi không thích sữa.)
$EXAMPLE$,
'VSTEP');

    -- 21. Mệnh đề quan hệ xác định
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Mệnh đề quan hệ xác định (Defining Relative Clauses)',
$CONTENT$
**Định nghĩa:**

- Là mệnh đề được dùng để cung cấp thông tin thiết yếu, giúp xác định danh từ đứng trước nó là ai, là cái gì.
- Nếu không có mệnh đề này, câu sẽ không rõ nghĩa.

**Cách dùng:**

- Mệnh đề quan hệ xác định được nối với mệnh đề chính bằng các đại từ quan hệ (`who, whom, which, that, whose`) hoặc trạng từ quan hệ (`when, where, why`).
- **Không dùng dấu phẩy** để tách mệnh đề này ra khỏi mệnh đề chính.
- Có thể dùng `that` thay cho `who, whom, which`.
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* The man **who lives next door** is a doctor. (Người đàn ông sống ở nhà bên cạnh là một bác sĩ.)
* I'm looking for the keys **that I lost yesterday**. (Tôi đang tìm chùm chìa khóa mà tôi đã làm mất hôm qua.)
* This is the book **which I like best**. (Đây là cuốn sách mà tôi thích nhất.)
$EXAMPLE$,
           'VSTEP');

-- 22. Mệnh đề quan hệ không xác định
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Mệnh đề quan hệ không xác định (Non-defining Relative Clauses)',
           $CONTENT$
               **Định nghĩa:**

- Là mệnh đề chỉ cung cấp thêm thông tin, không có tính chất quyết định ý nghĩa cho danh từ đứng trước nó. Danh từ này thường đã được xác định rõ (là tên riêng, hoặc có các từ như `my, his, this, that`...).
- Nếu bỏ mệnh đề này đi, câu vẫn rõ nghĩa.

**Cách dùng:**

- **Luôn dùng dấu phẩy** (`,`) để tách mệnh đề này ra khỏi mệnh đề chính.
- **Không được dùng `that`** trong mệnh đề quan hệ không xác định.
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* Mr. Nam, **who is a famous teacher**, is my neighbor. (Ông Nam, người là một giáo viên nổi tiếng, là hàng xóm của tôi.)
           * My favorite city is Hanoi, **which is the capital of Vietnam**. (Thành phố yêu thích của tôi là Hà Nội, nơi là thủ đô của Việt Nam.)
* My father, **whom you met yesterday**, is very strict. (Bố tôi, người mà bạn đã gặp hôm qua, rất nghiêm khắc.)
           $EXAMPLE$,
           'VSTEP');

-- 23. Các Đại từ quan hệ
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Các Đại từ quan hệ (Relative Pronouns)',
           $CONTENT$
               **Who:**

- Dùng để thay thế cho danh từ chỉ người, làm chủ ngữ trong mệnh đề quan hệ.
- `...N(người) + who + V + O`

**Whom:**

- Dùng để thay thế cho danh từ chỉ người, làm tân ngữ trong mệnh đề quan hệ.
- `...N(người) + whom + S + V`

**Which:**

- Dùng để thay thế cho danh từ chỉ vật, sự vật, làm cả chủ ngữ và tân ngữ.
- `...N(vật) + which + V + O` hoặc `...N(vật) + which + S + V`

**That:**

- Dùng để thay thế cho `who`, `whom`, `which` trong mệnh đề quan hệ **xác định**. Không dùng trong mệnh đề không xác định.

**Whose:**

- Dùng để chỉ sự sở hữu cho cả người và vật. Theo sau `whose` luôn là một danh từ.
- `...N(người/vật) + whose + N + ...`
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **Who:** The girl **who** is singing is my sister. (Cô gái đang hát là chị của tôi.)
* **Whom:** The woman **whom** I saw yesterday was Ms. Lan. (Người phụ nữ tôi gặp hôm qua là cô Lan.)
* **Which:** This is the computer **which** was bought last month. (Đây là cái máy tính đã được mua tháng trước.)
* **That:** The boy **that** is playing football is my son. (Cậu bé đang chơi đá bóng là con trai tôi.)
* **Whose:** I know a boy **whose** father is a famous actor. (Tôi biết một cậu bé có bố là diễn viên nổi tiếng.)
$EXAMPLE$,
           'VSTEP');

-- 24. Các Trạng từ quan hệ
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Các Trạng từ quan hệ (Relative Adverbs)',
           $CONTENT$
               **When:**

- Dùng để chỉ thời gian, thay thế cho `on/in/at + which`.
- `...N(thời gian) + when + S + V`

**Where:**

- Dùng để chỉ nơi chốn, thay thế cho `at/in/on + which`.
- `...N(nơi chốn) + where + S + V`

**Why:**

- Dùng để chỉ lý do, thường đi sau `the reason`. Thay thế cho `for which`.
- `...the reason + why + S + V`
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **When:** Do you remember the day **when** we first met? (Bạn có nhớ ngày mà chúng ta gặp nhau lần đầu không?)
* **Where:** This is the house **where** I was born. (Đây là ngôi nhà nơi tôi được sinh ra.)
* **Why:** That is the reason **why** he didn't come. (Đó là lý do tại sao anh ấy không đến.)
$EXAMPLE$,
'VSTEP');

    -- 25. Rút gọn Mệnh đề quan hệ
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Rút gọn Mệnh đề quan hệ (Reduced Relative Clauses)',
$CONTENT$
**Khi mệnh đề quan hệ là chủ động (Active):**

- Lược bỏ đại từ quan hệ và trợ động từ (nếu có), đưa động từ chính về dạng `V-ing`.

**Khi mệnh đề quan hệ là bị động (Passive):**

- Lược bỏ đại từ quan hệ và động từ `tobe`, giữ lại `V3/ed`.

**Khi mệnh đề quan hệ chứa động từ `tobe` và theo sau là cụm danh từ/cụm giới từ:**

- Lược bỏ đại từ quan hệ và động từ `tobe`.

**Khi danh từ đứng trước có các từ như `the first`, `the second`, `the last`, `the only` hoặc dạng so sánh nhất:**

- Lược bỏ đại từ quan hệ, chuyển động từ chính về dạng `to + V(nguyên thể)`.
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* **Chủ động:** The man who is sitting over there is my uncle.
➔ The man **sitting** over there is my uncle.

* **Bị động:** The book which was written by To Hoai is very famous.
➔ The book **written** by To Hoai is very famous.

* **Cụm giới từ:** The box which is on the table is mine.
➔ The box **on the table** is mine.

* **`to V`:** He was the last person who left the room.
➔ He was the last person **to leave** the room.
$EXAMPLE$,
'VSTEP');

    -- 26. Mệnh đề trạng ngữ chỉ thời gian
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Mệnh đề trạng ngữ chỉ thời gian (Adverbial Clause of Time)',
$CONTENT$
**Định nghĩa:**

Là mệnh đề phụ được dùng để chỉ thời gian mà hành động trong mệnh đề chính diễn ra. Mệnh đề này trả lời cho câu hỏi *Khi nào? (When?)*.

**Các liên từ thường gặp:**

- **when:** khi
- **while, as:** trong khi
- **as soon as:** ngay khi
- **since:** từ khi
- **before, after:** trước khi, sau khi
- **until/till:** cho đến khi
- **by the time:** vào lúc

**Lưu ý quan trọng:**

- Không sử dụng các thì tương lai (`will`, `be going to`) trong mệnh đề trạng ngữ chỉ thời gian. Thay vào đó, hãy dùng thì hiện tại đơn.
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* **When** the rain stops, we will go out. (Khi trời tạnh mưa, chúng tôi sẽ ra ngoài.)
* She read a book **while** she was waiting for the train. (Cô ấy đọc sách trong khi đang chờ tàu.)
* **As soon as** he arrives, we will start the meeting. (Ngay khi anh ấy đến, chúng ta sẽ bắt đầu cuộc họp.)
* I haven't met him **since** he moved to the city. (Tôi đã không gặp anh ấy từ khi anh ấy chuyển đến thành phố.)
$EXAMPLE$,
           'VSTEP');

-- 27. Mệnh đề trạng ngữ chỉ nơi chốn
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Mệnh đề trạng ngữ chỉ nơi chốn (Adverbial Clause of Place)',
           $CONTENT$
               **Định nghĩa:**

Là mệnh đề phụ được dùng để chỉ nơi chốn, vị trí của hành động trong mệnh đề chính. Mệnh đề này trả lời cho câu hỏi *Ở đâu? (Where?)*.

**Các liên từ thường gặp:**

- **where:** ở nơi mà
- **wherever:** ở bất cứ nơi nào
- **anywhere:** bất cứ đâu
- **everywhere:** mọi nơi
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* He lives **where** the road ends. (Anh ấy sống ở nơi con đường kết thúc.)
* You can sit **wherever** you want. (Bạn có thể ngồi ở bất cứ đâu bạn muốn.)
* I will follow you **wherever** you go. (Em sẽ theo anh tới bất cứ nơi nào anh đi.)
$EXAMPLE$,
           'VSTEP');

-- 28. Mệnh đề trạng ngữ chỉ nguyên nhân
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Mệnh đề trạng ngữ chỉ nguyên nhân (Adverbial Clause of Reason)',
           $CONTENT$
               **Định nghĩa:**

Là mệnh đề phụ được dùng để nêu lên lý do hoặc nguyên nhân cho hành động trong mệnh đề chính. Mệnh đề này trả lời cho câu hỏi *Tại sao? (Why?)*.

**Các liên từ thường gặp:**

- **because:** bởi vì
- **since:** bởi vì (thường khi lý do đã được biết đến)
- **as:** bởi vì (thường đứng đầu câu)
- **seeing that:** xét thấy rằng

**Lưu ý:** Không dùng `because` đi với `because of/due to`.

- `Because + S + V` (Bởi vì)
- `Because of + N/V-ing` (Bởi vì)
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* She couldn't attend the party **because** she was sick. (Cô ấy không thể tham dự bữa tiệc vì cô ấy bị ốm.)
* **As** it is raining heavily, we should cancel the picnic. (Bởi vì trời đang mưa to, chúng ta nên hủy chuyến dã ngoại.)
* **Since** you are not interested, I won't tell you about it. (Vì bạn không hứng thú nên tôi sẽ không kể cho bạn về nó nữa.)
$EXAMPLE$,
           'VSTEP');

-- 29. Mệnh đề trạng ngữ chỉ kết quả
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Mệnh đề trạng ngữ chỉ kết quả (Adverbial Clause of Result)',
           $CONTENT$
               **Định nghĩa:**

Là mệnh đề phụ được dùng để chỉ kết quả do hành động, sự việc trong mệnh đề chính gây ra.

**Các cấu trúc thường gặp:**

- **so... that...:** quá... đến nỗi mà
`S + V + so + adj/adv + that + S + V`
- **such... that...:** quá... đến nỗi mà
`S + V + such + (a/an) + adj + N + that + S + V`

**Lưu ý:**

- Dùng `so` với tính từ và trạng từ.
- Dùng `such` với danh từ hoặc cụm danh từ.
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* The weather was **so** cold **that** we decided to stay indoors. (Thời tiết quá lạnh đến nỗi chúng tôi quyết định ở trong nhà.)
* He spoke **so** quickly **that** I couldn't understand him. (Anh ấy nói quá nhanh đến nỗi tôi không thể hiểu được anh ấy.)
* It was **such** a good movie **that** I watched it twice. (Đó là một bộ phim hay đến nỗi tôi đã xem nó hai lần.)
$EXAMPLE$,
'VSTEP');

    -- 30. Mệnh đề trạng ngữ chỉ mục đích
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Mệnh đề trạng ngữ chỉ mục đích (Adverbial Clause of Purpose)',
$CONTENT$
**Định nghĩa:**

Là mệnh đề phụ được dùng để chỉ mục đích của hành động trong mệnh đề chính. Mệnh đề này trả lời cho câu hỏi *Để làm gì? (What for?)*.

**Các liên từ thường gặp:**

- **so that**
- **in order that**

**Cấu trúc:**

`Mệnh đề chính + so that/in order that + S + can/could/will/would + V`

**Lưu ý:** Phân biệt với cụm từ chỉ mục đích.

- `so that + S + V` (để mà)
- `so as (not) to + V` (để (không) làm gì)
- `in order (not) to + V` (để (không) làm gì)
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* I am studying hard **so that** I can pass the final exam. (Tôi đang học chăm chỉ để tôi có thể vượt qua kỳ thi cuối kỳ.)
* She wore a hat **in order that** the sun wouldn't be too bright for her eyes. (Cô ấy đội mũ để mà ánh nắng không quá chói mắt.)
$EXAMPLE$,
           'VSTEP');

-- 31. Mệnh đề trạng ngữ chỉ sự nhượng bộ
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Mệnh đề trạng ngữ chỉ sự nhượng bộ (Adverbial Clause of Concession)',
           $CONTENT$
               **Định nghĩa:**

Là mệnh đề phụ dùng để diễn tả sự tương phản, đối lập, bất ngờ so với những gì được nêu trong mệnh đề chính.

**Các liên từ thường gặp:**

- **although / even though / though:** mặc dù
- **while / whereas:** trong khi (dùng để so sánh, đối chiếu)

**Lưu ý:** Không dùng `although` đi với `but` trong cùng một câu.

- `Although + S + V` (Mặc dù)
- `In spite of / Despite + N/V-ing` (Mặc cho)
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **Although** it rained a lot, they enjoyed their holiday. (Mặc dù trời mưa nhiều, họ vẫn tận hưởng kỳ nghỉ của mình.)
* He failed the exam **even though** he studied very hard. (Anh ấy trượt kỳ thi mặc dù đã học rất chăm chỉ.)
* My brother likes action movies, **whereas** I prefer comedies. (Anh trai tôi thích phim hành động, trong khi tôi lại thích phim hài hơn.)
$EXAMPLE$,
           'VSTEP');

-- 32. Rút gọn Mệnh đề trạng ngữ
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Rút gọn Mệnh đề trạng ngữ',
           $CONTENT$
               **Điều kiện rút gọn:**

Chủ ngữ của mệnh đề trạng ngữ và mệnh đề chính phải là một.

**Các cách rút gọn:**

- **Khi mệnh đề là chủ động:** Bỏ liên từ (hoặc giữ lại), bỏ chủ ngữ và chuyển động từ sang dạng `V-ing`.
- **Khi mệnh đề là bị động:** Bỏ liên từ (hoặc giữ lại), bỏ chủ ngữ và `tobe`, chỉ giữ lại `V3/ed`.

**Lưu ý đặc biệt:**

- Với liên từ `before`, `after`, `since`, ta có thể rút gọn bằng cách dùng `V-ing` ngay cả khi hai chủ ngữ khác nhau trong một số trường hợp. Thường dùng `After/Before + V-ing`.
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **Chủ động:** When I was walking to school, I saw an accident.
               ➔ (When) **Walking** to school, I saw an accident.
* **Bị động:** Because he was punished by his teacher, he was very sad.
               ➔ (Because) **Punished** by his teacher, he was very sad.
* **Rút gọn với after/before:** After she finished her homework, she went to bed.
               ➔ After **finishing** her homework, she went to bed.
$EXAMPLE$,
           'VSTEP');

-- 33. So sánh bằng
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'So sánh bằng (Equal Comparison)',
           $CONTENT$
               **Định nghĩa:**

So sánh bằng được dùng để so sánh hai người, hai sự vật, hoặc hai sự việc có tính chất, đặc điểm tương đương nhau.

**Cấu trúc:**

- **Với Tính từ (adj) và Trạng từ (adv):**
`S + V + as + adj/adv + as + Noun/Pronoun`

- **Với Danh từ (N):**
`S + V + as + many/much + N(s) + as + Noun/Pronoun`
(`many` dùng với danh từ đếm được, `much` dùng với danh từ không đếm được)

- **Thể phủ định (So sánh không bằng):**
`S + V + not + so/as + adj/adv + as + Noun/Pronoun`
(Trong câu phủ định, `so` thường được ưa dùng hơn `as`)
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **Tính từ:** She is **as tall as** her brother. (Cô ấy cao bằng anh trai cô ấy.)
* **Trạng từ:** He drives **as carefully as** my father. (Anh ấy lái xe cẩn thận như bố tôi.)
* **Danh từ:** Jane has **as many** books **as** I do. (Jane có nhiều sách bằng tôi.)
* **Phủ định:** This hotel is **not so expensive as** the other one. (Khách sạn này không đắt bằng khách sạn kia.)
$EXAMPLE$,
           'VSTEP');

-- 34. So sánh hơn
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'So sánh hơn (Comparative)',
           $CONTENT$
               **Định nghĩa:**

So sánh hơn được dùng để so sánh hai người, hai sự vật, hoặc hai sự việc, trong đó một đối tượng vượt trội hơn đối tượng còn lại về một tính chất nào đó.

**Cấu trúc:**

- **Với Tính từ/Trạng từ ngắn (1 âm tiết):**
`S + V + adj/adv-er + than + Noun/Pronoun`

- **Với Tính từ/Trạng từ dài (2 âm tiết trở lên):**
`S + V + more + adj/adv + than + Noun/Pronoun`
(Lưu ý: Tính từ 2 âm tiết kết thúc bằng `-y, -le, -ow, -er, -et` được xem là tính từ ngắn, e.g., `happy -> happier`, `simple -> simpler`).

- **Các trường hợp bất quy tắc:**
- `good/well -> better`
- `bad/badly -> worse`
- `many/much -> more`
- `little -> less`
- `far -> farther` (khoảng cách) / `further` (khoảng cách hoặc mức độ)
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **Tính từ ngắn:** My house is **bigger than** yours. (Nhà tôi to hơn nhà bạn.)
* **Tính từ dài:** This exercise is **more difficult than** that one. (Bài tập này khó hơn bài tập kia.)
* **Trạng từ:** He runs **faster than** me. (Anh ấy chạy nhanh hơn tôi.)
* **Bất quy tắc:** The weather today is **better than** it was yesterday. (Thời tiết hôm nay tốt hơn hôm qua.)
* **Nhấn mạnh:** A car is **much more expensive than** a motorbike. (Một chiếc ô tô thì đắt hơn một chiếc xe máy rất nhiều.)
$EXAMPLE$,
           'VSTEP');

-- 35. So sánh nhất
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'So sánh nhất (Superlative)',
           $CONTENT$
               **Định nghĩa:**

So sánh nhất được dùng để so sánh một đối tượng với tất cả các đối tượng còn lại trong một nhóm (từ 3 đối tượng trở lên), nhằm nêu bật sự vượt trội nhất về một tính chất nào đó.

**Cấu trúc:**

- **Với Tính từ/Trạng từ ngắn:**
`S + V + the + adj/adv-est + in/of + ...`

- **Với Tính từ/Trạng từ dài:**
`S + V + the + most + adj/adv + in/of + ...`

- **Giới từ đi kèm:**
- `in`: dùng với nơi chốn hoặc một nhóm người/tổ chức (e.g., `in the world`, `in my class`).
- `of`: dùng với một khoảng thời gian (e.g., `of my life`, `of all time`).

- **Các trường hợp bất quy tắc:**
- `good/well -> the best`
- `bad/badly -> the worst`
- `many/much -> the most`
- `little -> the least`
- `far -> the farthest / the furthest`
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **Tính từ ngắn:** John is **the tallest** boy **in** my class. (John là cậu bé cao nhất trong lớp tôi.)
* **Tính từ dài:** She is **the most intelligent** student I have ever met. (Cô ấy là học sinh thông minh nhất mà tôi từng gặp.)
* **Bất quy tắc:** This is **the worst** movie I have ever seen. (Đây là bộ phim tệ nhất tôi từng xem.)
* **Trạng từ:** He runs **the fastest** of all. (Anh ấy chạy nhanh nhất trong tất cả.)
$EXAMPLE$,
           'VSTEP');

-- 36. So sánh kép
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'So sánh kép (Double Comparison)',
           $CONTENT$
               **Định nghĩa:**

So sánh kép (hay so sánh đồng tiến) là cấu trúc được dùng để diễn tả sự thay đổi về chất lượng, số lượng của hai sự vật, hiện tượng song song với nhau.

**Cấu trúc:**

- **Càng... càng... (The more... the more...)**
`The + comparative + S + V, the + comparative + S + V`
(Mô tả mối quan hệ nguyên nhân - kết quả. Một vế thay đổi kéo theo vế còn lại thay đổi tương ứng.)

- **Ngày càng... (more and more / less and less)**
- Với tính từ/trạng từ ngắn: `S + V + adj/adv-er + and + adj/adv-er`
- Với tính từ/trạng từ dài: `S + V + more and more / less and less + adj/adv`
(Mô tả sự thay đổi, phát triển của chính một sự vật, hiện tượng theo thời gian.)
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **Càng... càng...:** **The hotter** it gets, **the more tired** I feel. (Trời càng nóng, tôi càng cảm thấy mệt.)
* **Càng... càng...:** **The more** you practice, **the better** your English will become. (Bạn càng luyện tập nhiều, tiếng Anh của bạn sẽ càng trở nên tốt hơn.)
* **Ngày càng...:** It is getting **darker and darker**. (Trời đang ngày càng tối hơn.)
* **Ngày càng...:** She becomes **more and more beautiful**. (Cô ấy ngày càng trở nên xinh đẹp.)
$EXAMPLE$,
           'VSTEP');

-- 37. Câu Tường Thuật - Các quy tắc chung
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Câu Tường Thuật - Các quy tắc chung',
           $CONTENT$
               **Định nghĩa:**

Câu tường thuật (còn gọi là câu gián tiếp) là cách thuật lại lời nói của một người khác. Khi chuyển từ câu trực tiếp sang câu gián tiếp, cần có những thay đổi về thì, đại từ, và các trạng từ chỉ thời gian/nơi chốn.

**1. Quy tắc lùi thì (Backshift of Tenses):**

| Thì trong câu trực tiếp | Thì trong câu gián tiếp |
| :--- | :--- |
| Hiện tại đơn | Quá khứ đơn |
| Hiện tại tiếp diễn | Quá khứ tiếp diễn |
| Hiện tại hoàn thành | Quá khứ hoàn thành |
| Quá khứ đơn | Quá khứ hoàn thành |
| Tương lai đơn (`will`) | `would` |
| `can`/`may` | `could`/`might` |
| `must` | `had to` |

*Lưu ý: Quá khứ hoàn thành và Quá khứ hoàn thành tiếp diễn không lùi thì.*

**2. Quy tắc đổi đại từ và tính từ sở hữu:**

- Ngôi thứ nhất (`I`, `we`, `me`, `us`, `my`, `our`) đổi theo chủ ngữ của mệnh đề chính.
- Ngôi thứ hai (`you`, `your`) đổi theo tân ngữ của mệnh đề chính.
- Ngôi thứ ba (`he`, `she`, `it`, `they`...) giữ nguyên.

**3. Quy tắc đổi trạng từ chỉ thời gian và nơi chốn:**

| Trực tiếp | Gián tiếp |
| :--- | :--- |
| `now` | `then` |
| `today` | `that day` |
| `tonight` | `that night` |
| `yesterday` | `the day before` / `the previous day` |
| `tomorrow` | `the next day` / `the following day` |
| `ago` | `before` |
| `this` / `these` | `that` / `those` |
| `here` | `there` |
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **Trực tiếp:** He said, 'I will go to the cinema with my friends tomorrow.'
               * **Gián tiếp:** He said that he would go to the cinema with his friends the next day.
$EXAMPLE$,
           'VSTEP');

-- 38. Câu tường thuật dạng câu kể
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Câu tường thuật dạng câu kể (Statements)',
           $CONTENT$
               **Định nghĩa:**

Dùng để thuật lại một câu nói thông thường (câu khẳng định hoặc phủ định).

**Cấu trúc:**

`S + said + (that) + S + V(lùi thì)`
`S + told + O + (that) + S + V(lùi thì)`

**Lưu ý:**

- **`say`**: Không có tân ngữ chỉ người đi theo sau. (`He said that...`)
- **`tell`**: Bắt buộc phải có tân ngữ chỉ người đi theo sau. (`He told me that...`)
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **Trực tiếp:** She said, 'I am very tired today.'
               * **Gián tiếp:** She said (that) she was very tired that day.

* **Trực tiếp:** Tom said to me, 'I don't like this movie.'
* **Gián tiếp:** Tom told me (that) he didn't like that movie.
$EXAMPLE$,
           'VSTEP');

-- 39. Câu tường thuật dạng câu hỏi Yes/No
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Câu tường thuật dạng câu hỏi Yes/No',
           $CONTENT$
               **Định nghĩa:**

Dùng để thuật lại một câu hỏi mà câu trả lời là Có (Yes) hoặc Không (No).

**Cấu trúc:**

`S + asked (+ O) / wanted to know / wondered + if/whether + S + V(lùi thì)`

**Lưu ý:**

- Dùng `if` hoặc `whether` ngay sau động từ tường thuật.
- Chuyển câu hỏi về dạng khẳng định (S + V), không còn đảo ngữ.
- Bỏ dấu chấm hỏi (?).
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **Trực tiếp:** He asked me, 'Do you like pop music?'
               * **Gián tiếp:** He asked me **if** I liked pop music.

* **Trực tiếp:** 'Are you a student?', she asked.
* **Gián tiếp:** She wanted to know **whether** I was a student.
$EXAMPLE$,
           'VSTEP');

-- 40. Câu tường thuật dạng câu hỏi Wh-
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Câu tường thuật dạng câu hỏi Wh-',
           $CONTENT$
               **Định nghĩa:**

Dùng để thuật lại câu hỏi có các từ để hỏi như `What, Where, When, Why, Who, How...`

**Cấu trúc:**

`S + asked (+ O) / wanted to know / wondered + Wh-word + S + V(lùi thì)`

**Lưu ý:**

- Giữ lại từ để hỏi `Wh-word` sau động từ tường thuật.
- Chuyển câu hỏi về dạng khẳng định (S + V), không còn đảo ngữ.
- Bỏ dấu chấm hỏi (?).
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **Trực tiếp:** 'What are you doing now?', my mom asked.
* **Gián tiếp:** My mom asked me **what** I was doing then.

* **Trực tiếp:** He said to her, 'Where did you go yesterday?'
               * **Gián tiếp:** He asked her **where** she had gone the day before.
$EXAMPLE$,
           'VSTEP');

-- 41. Câu tường thuật dạng mệnh lệnh, yêu cầu, lời khuyên
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Câu tường thuật dạng mệnh lệnh, yêu cầu, lời khuyên',
           $CONTENT$
               **Định nghĩa:**

Dùng để thuật lại một câu mệnh lệnh, yêu cầu, lời khuyên, lời mời...

**Cấu trúc:**

Sử dụng động từ tường thuật phù hợp + tân ngữ + động từ nguyên mẫu có `to`.

- **Yêu cầu / Mệnh lệnh:** `ask / tell / order / command + O + (not) to V`
- **Lời khuyên:** `advise + O + (not) to V`
- **Lời mời:** `invite + O + to V`
- **Lời nhắc nhở:** `remind + O + to V`
- **Lời động viên:** `encourage + O + to V`
- **Lời cảnh báo:** `warn + O + (not) to V`

**Lưu ý:**

- Dùng `to V` cho câu khẳng định.
- Dùng `not to V` cho câu phủ định.
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **Trực tiếp:** 'Please open the window.', he said.
* **Gián tiếp (Yêu cầu):** He **asked** me **to open** the window.

* **Trực tiếp:** 'Don't make noise in class.', the teacher said.
* **Gián tiếp (Mệnh lệnh):** The teacher **told** us **not to make** noise in class.

* **Trực tiếp:** 'You should study harder for the exam.', my father said.
* **Gián tiếp (Lời khuyên):** My father **advised** me **to study** harder for the exam.
$EXAMPLE$,
'VSTEP');

    -- 42. Câu Bị Động - Khái niệm & Cách chuyển đổi
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Câu Bị Động - Khái niệm & Cách chuyển đổi',
$CONTENT$
**Khái niệm:**

- Câu bị động là câu trong đó chủ ngữ (`S`) là người hoặc vật **bị tác động** bởi hành động, chứ không phải là người/vật thực hiện hành động.
- Được sử dụng khi muốn nhấn mạnh vào đối tượng bị tác động của hành động.
- Được sử dụng khi người thực hiện hành động không rõ, không quan trọng, hoặc người nói muốn che giấu.

**Công thức chung:**

`S + be + V3/ed + (by O)`

**Các bước chuyển từ câu chủ động sang bị động:**

- **Bước 1:** Lấy tân ngữ (`O`) của câu chủ động làm chủ ngữ (`S`) của câu bị động.
- **Bước 2:** Chuyển động từ chính (`V`) của câu chủ động thành dạng bị động (`be + V3/ed`). Động từ `be` phải được chia theo thì của động từ chính trong câu chủ động và theo ngôi của chủ ngữ mới.
- **Bước 3:** Lấy chủ ngữ (`S`) của câu chủ động làm tân ngữ (`O`) trong câu bị động, đặt sau giới từ `by`. (Có thể bỏ qua phần `by + O` nếu chủ ngữ là `they, people, someone, everyone...` hoặc không quan trọng).
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* **Chủ động:** My father planted this tree last year. (Bố tôi đã trồng cái cây này năm ngoái.)
* **Bị động:** This tree **was planted** by my father last year. (Cái cây này được trồng bởi bố tôi vào năm ngoái.)

* **Chủ động:** Someone has stolen my bicycle. (Ai đó đã lấy trộm xe đạp của tôi.)
* **Bị động:** My bicycle **has been stolen**. (Xe đạp của tôi đã bị lấy trộm.)
$EXAMPLE$,
'VSTEP');

    -- 43. Câu Bị Động - Công thức theo các thì
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Câu Bị Động - Công thức theo các thì',
$CONTENT$
**Bảng chuyển đổi câu bị động theo các thì và động từ khuyết thiếu:**

| Tên thì / Loại động từ | Công thức câu chủ động | Công thức câu bị động |
| :--- | :--- | :--- |
| **Hiện tại đơn** | `S + V(s/es) + O` | `S + am/is/are + V3/ed` |
| **Hiện tại tiếp diễn** | `S + am/is/are + V-ing + O` | `S + am/is/are + being + V3/ed` |
| **Hiện tại hoàn thành** | `S + have/has + V3/ed + O` | `S + have/has + been + V3/ed` |
| **Quá khứ đơn** | `S + V2/ed + O` | `S + was/were + V3/ed` |
| **Quá khứ tiếp diễn** | `S + was/were + V-ing + O` | `S + was/were + being + V3/ed` |
| **Quá khứ hoàn thành**| `S + had + V3/ed + O` | `S + had + been + V3/ed` |
| **Tương lai đơn** | `S + will + V + O` | `S + will + be + V3/ed` |
| **Tương lai gần** | `S + is/am/are going to + V + O` | `S + is/am/are going to + be + V3/ed`|
| **Động từ khuyết thiếu**| `S + modal verb + V + O`| `S + modal verb + be + V3/ed` |
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* **HTĐ:** English **is spoken** all over the world. (Tiếng Anh được nói trên toàn thế giới.)
* **HTTD:** My car **is being repaired**. (Xe của tôi đang được sửa chữa.)
* **HTHT:** This issue **has been discussed**. (Vấn đề này đã được thảo luận.)
* **QKĐ:** The telephone **was invented** by Alexander Graham Bell. (Điện thoại được phát minh bởi...)
* **QKTD:** The house **was being built** when I came. (Ngôi nhà đang được xây thì tôi đến.)
* **QKHT:** All the exercises **had been finished** before the teacher arrived. (Tất cả bài tập đã được làm xong trước khi giáo viên tới.)
* **TLĐ:** A new hospital **will be built** here next year. (Một bệnh viện mới sẽ được xây ở đây vào năm tới.)
* **TLG:** A presentation **is going to be given** by our team. (Một bài thuyết trình sẽ được trình bày bởi đội của chúng tôi.)
* **Modal Verb:** This work **must be done** immediately. (Công việc này phải được làm ngay lập tức.)
$EXAMPLE$,
'VSTEP');

    -- 44. Câu Bị Động - Các trường hợp đặc biệt
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Câu Bị Động - Các trường hợp đặc biệt',
$CONTENT$
**Động từ có 2 tân ngữ**

- Các động từ như `give`, `send`, `tell`, `show`, `buy`, `bring`... có thể có hai câu bị động. Ưu tiên tân ngữ chỉ người (`O` người) làm chủ ngữ.
- Cấu trúc: `S(người) + be + V3/ed + O(vật)` hoặc `S(vật) + be + V3/ed + to/for + O(người)`

**Động từ tường thuật (Reporting verbs)**

- Các động từ `say`, `think`, `believe`, `report`, `know`... có 2 cách chuyển:
- **Cách 1:** `It + be + V3/ed + that + mệnh đề`
- **Cách 2:** `S(chủ ngữ mệnh đề phụ) + be + V3/ed + to + V(nguyên thể)/ to have V3/ed`

**Cấu trúc nhờ vả (Causative form)**

- **Chủ động:** `S + have + someone + V(nguyên thể) + something`
- **Bị động:** `S + have + something + V3/ed + (by someone)`
- **Chủ động:** `S + get + someone + to V + something`
- **Bị động:** `S + get + something + V3/ed + (by someone)`
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* **Hai tân ngữ:**
- He gave me a present.
- ➔ I **was given** a present. (Ưu tiên hơn)
- ➔ A present **was given** to me.

* **Động từ tường thuật:**
- People believe that he is a talented actor.
- ➔ It **is believed** that he is a talented actor.
- ➔ He **is believed to be** a talented actor.

* **Cấu trúc nhờ vả:**
- I had him fix my motorbike. (Chủ động)
- ➔ I **had** my motorbike **fixed** by him. (Bị động)
- She will get a tailor to make her dress. (Chủ động)
- ➔ She **will get** her dress **made** by a tailor. (Bị động)
$EXAMPLE$,
'VSTEP');

    -- 45. Câu chẻ - Khái niệm
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Câu chẻ - Khái niệm',
$CONTENT$
**Định nghĩa:**

Câu chẻ là một cấu trúc ngữ pháp được sử dụng để **nhấn mạnh** vào một thành phần cụ thể của câu (chủ ngữ, tân ngữ, trạng ngữ...). Câu gốc được 'chẻ' ra làm hai mệnh đề để làm nổi bật thông tin cần nhấn mạnh.

**Mục đích:**

- Làm cho người nghe hoặc người đọc tập trung vào thông tin quan trọng nhất.
- Thường được sử dụng trong văn nói hoặc văn viết để tăng tính biểu cảm.

**Các loại câu chẻ phổ biến:**

- Câu chẻ với `It` (It-cleft).
- Câu chẻ với `What` (What-cleft / Pseudo-cleft).
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* **Câu gốc:** John broke the window yesterday. (John đã làm vỡ cửa sổ ngày hôm qua.)
* **Nhấn mạnh chủ ngữ:** It was **John** that broke the window yesterday. (Chính John là người đã làm vỡ cửa sổ ngày hôm qua.)
* **Nhấn mạnh tân ngữ:** It was **the window** that John broke yesterday. (Chính cái cửa sổ là thứ mà John đã làm vỡ ngày hôm qua.)
$EXAMPLE$,
'VSTEP');

    -- 46. Câu chẻ nhấn mạnh Chủ ngữ
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Câu chẻ nhấn mạnh Chủ ngữ (Subject Focus)',
$CONTENT$
**Công thức:**

`It + is/was + S + that/who + V + O`

**Cách dùng:**

- Dùng để nhấn mạnh vào chủ ngữ, người hoặc vật thực hiện hành động trong câu.
- Dùng `who` khi chủ ngữ được nhấn mạnh là người.
- Dùng `that` khi chủ ngữ được nhấn mạnh là người hoặc vật.

**Lưu ý:**

- Thì của động từ `tobe` (`is/was`) phụ thuộc vào thì của động từ trong câu gốc.
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* **Câu gốc:** My mother bought me this dress.
* **Câu chẻ:** It was **my mother** who/that bought me this dress. (Chính mẹ tôi là người đã mua cho tôi chiếc váy này.)

* **Câu gốc:** The dog is barking loudly.
* **Câu chẻ:** It is **the dog** that is barking loudly. (Chính con chó là con đang sủa ầm ĩ.)
$EXAMPLE$,
'VSTEP');

    -- 47. Câu chẻ nhấn mạnh Tân ngữ
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Câu chẻ nhấn mạnh Tân ngữ (Object Focus)',
$CONTENT$
**Công thức:**

`It + is/was + O + that/which + S + V`

**Cách dùng:**

- Dùng để nhấn mạnh vào tân ngữ, đối tượng bị hành động tác động lên.
- Dùng `that` hoặc `which` để nối với mệnh đề phía sau. Trong văn nói, `that` phổ biến hơn.

**Lưu ý:**

- Đại từ quan hệ `that/which` có thể được lược bỏ trong nhiều trường hợp, đặc biệt là trong văn nói thân mật.
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* **Câu gốc:** The boy hit the ball.
* **Câu chẻ:** It was **the ball** that the boy hit. (Chính quả bóng là thứ mà cậu bé đã đá.)

* **Câu gốc:** She loves romantic movies.
* **Câu chẻ:** It is **romantic movies** that she loves. (Chính phim lãng mạn là thể loại cô ấy yêu thích.)
$EXAMPLE$,
'VSTEP');

    -- 48. Câu chẻ nhấn mạnh Trạng ngữ
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Câu chẻ nhấn mạnh Trạng ngữ (Adverbial Focus)',
$CONTENT$
**Công thức:**

`It + is/was + Adverbial Phrase + that + S + V`

**Cách dùng:**

- Dùng để nhấn mạnh vào các cụm trạng ngữ chỉ thời gian, nơi chốn, lý do, cách thức...

**Các loại trạng ngữ có thể nhấn mạnh:**

- **Thời gian:** `in the morning`, `last night`, `on Sunday`...
- **Nơi chốn:** `in this room`, `at the park`, `on the table`...
- **Lý do:** `because...`
- **Cách thức:** `by bus`, `with a knife`...

**Lưu ý:**

- Luôn dùng `that` sau cụm trạng ngữ được nhấn mạnh.
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* **Câu gốc:** We first met in Paris.
* **Nhấn mạnh nơi chốn:** It was **in Paris** that we first met. (Chính tại Paris là nơi chúng ta gặp nhau lần đầu.)

* **Câu gốc:** He came home late last night.
* **Nhấn mạnh thời gian:** It was **last night** that he came home late. (Chính tối qua là lúc anh ấy về nhà muộn.)

* **Câu gốc:** She failed the exam because she was lazy.
* **Nhấn mạnh lý do:** It was **because she was lazy** that she failed the exam. (Chính vì lười biếng nên cô ấy mới trượt kỳ thi.)
$EXAMPLE$,
'VSTEP');

    -- 49. Câu chẻ với What
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Câu chẻ với What (What-cleft)',
$CONTENT$
**Định nghĩa:**

Loại câu chẻ này dùng `What` để nhấn mạnh vào hành động hoặc toàn bộ một sự việc, chứ không phải một danh từ hay trạng ngữ riêng lẻ.

**Công thức:**

- **Nhấn mạnh hành động/sự việc:**
`What + S + V + is/was + ...`

- **Nhấn mạnh một tân ngữ (tương tự `It-cleft`):**
`What + S + V + is/was + O`

**Cách dùng:**

- Mệnh đề bắt đầu bằng `What` đóng vai trò như một chủ ngữ của câu.
- Động từ `tobe` (`is/was`) phải hòa hợp với đối tượng được nhấn mạnh ở phía sau.
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* **Câu gốc:** I need a cup of coffee.
* **Câu chẻ:** **What I need** is a cup of coffee. (Thứ mà tôi cần là một tách cà phê.)

* **Câu gốc:** He broke the vase.
* **Câu chẻ:** **What he did** was (to) break the vase. (Điều mà anh ta đã làm là làm vỡ cái bình.)

* **Câu gốc:** She worries most about his health.
* **Câu chẻ:** **What she worries most about** is his health. (Điều mà cô ấy lo lắng nhất là sức khỏe của anh ấy.)
$EXAMPLE$,
'VSTEP');

    -- 50. Câu Điều Kiện Loại 0
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Câu Điều Kiện Loại 0',
$CONTENT$
**Công thức:**

`If + S + V(hiện tại đơn), S + V(hiện tại đơn)`

**Cách dùng:**

- Dùng để diễn tả một sự thật hiển nhiên, một chân lý, hoặc một quy luật khoa học.
- Dùng để diễn tả một thói quen hoặc hành động thường xảy ra khi điều kiện được đáp ứng.

**Lưu ý:**

- Có thể thay `If` bằng `When` mà không làm thay đổi ý nghĩa.
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* **If** you heat ice, it melts. (Nếu bạn đun nóng đá, nó sẽ tan chảy.)
* **When** the sun goes down, it gets dark. (Khi mặt trời lặn, trời sẽ tối.)
* **If** I drink too much coffee, I can't sleep at night. (Nếu tôi uống quá nhiều cà phê, tôi không thể ngủ vào ban đêm.)
$EXAMPLE$,
           'VSTEP');

-- 51. Câu Điều Kiện Loại 1
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Câu Điều Kiện Loại 1',
           $CONTENT$
               **Công thức:**

`If + S + V(hiện tại đơn), S + will/can/may... + V(nguyên thể)`

**Cách dùng:**

- Dùng để diễn tả một hành động, sự việc có thể xảy ra ở hiện tại hoặc tương lai nếu điều kiện được thỏa mãn.
- Đây là câu điều kiện có thật, hành động có khả năng xảy ra.

**Lưu ý:**

- Mệnh đề `If` đứng trước thì có dấu phẩy, đứng sau thì không có dấu phẩy.
- Ngoài `will`, có thể dùng các động từ khuyết thiếu khác như `can`, `may`, `must`, `should`... trong mệnh đề chính.
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **If** it rains, we **will** stay at home. (Nếu trời mưa, chúng tôi sẽ ở nhà.)
* She **will pass** the exam **if** she studies hard. (Cô ấy sẽ vượt qua kỳ thi nếu cô ấy học chăm chỉ.)
* **If** you feel sick, you **should** see a doctor. (Nếu bạn cảm thấy mệt, bạn nên đi gặp bác sĩ.)
* You **can** call me **if** you need any help. (Bạn có thể gọi tôi nếu bạn cần bất kỳ sự giúp đỡ nào.)
$EXAMPLE$,
           'VSTEP');

-- 52. Câu Điều Kiện Loại 2
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Câu Điều Kiện Loại 2',
           $CONTENT$
               **Công thức:**

`If + S + V2/ed, S + would/could/should... + V(nguyên thể)`

**Cách dùng:**

- Dùng để diễn tả một hành động, sự việc **không có thật ở hiện tại**, trái với thực tế hiện tại.
- Dùng để đưa ra lời khuyên (thường với cấu trúc `If I were you...`).

**Lưu ý:**

- Trong mệnh đề `If`, động từ `tobe` luôn được chia là `were` cho tất cả các ngôi. Tuy nhiên, trong văn nói thân mật, `was` đôi khi được sử dụng.
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **If** I **had** a million dollars, I **would travel** around the world. (Nếu tôi có một triệu đô la, tôi sẽ đi du lịch vòng quanh thế giới.)
* **If I were you**, I **would accept** the job offer. (Nếu tôi là bạn, tôi sẽ chấp nhận lời mời làm việc đó.)
* He **could get** better grades **if** he **studied** more. (Anh ấy có thể đạt điểm cao hơn nếu anh ấy học nhiều hơn.)
$EXAMPLE$,
           'VSTEP');

-- 53. Câu Điều Kiện Loại 3
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Câu Điều Kiện Loại 3',
           $CONTENT$
               **Công thức:**

`If + S + had + V3/ed, S + would/could/should... + have + V3/ed`

**Cách dùng:**

- Dùng để diễn tả một hành động, sự việc **không có thật trong quá khứ**, trái với thực tế đã xảy ra trong quá khứ.
- Thường được dùng để thể hiện sự nuối tiếc về một điều gì đó.
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **If** I **had studied** harder, I **would have passed** the exam. (Nếu tôi đã học chăm chỉ hơn, tôi đã vượt qua kỳ thi rồi.)
* She **wouldn't have missed** the bus **if** she **had woken** up earlier. (Cô ấy đã không bị lỡ chuyến xe buýt nếu cô ấy thức dậy sớm hơn.)
* **If** they **had invited** me, I **would have come**. (Nếu họ đã mời tôi, tôi đã đến rồi.)
$EXAMPLE$,
'VSTEP');

    -- 54. Câu Điều Kiện Hỗn Hợp
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Câu Điều Kiện Hỗn Hợp',
$CONTENT$
**Công thức và Cách dùng:**

Câu điều kiện hỗn hợp là sự kết hợp giữa các loại câu điều kiện, thường là loại 2 và 3.

- **Loại 1: Hỗn hợp 3 & 2 (Giả định trái với quá khứ, kết quả trái với hiện tại)**
`If + S + had + V3/ed, S + would/could + V(nguyên thể)`

- **Loại 2: Hỗn hợp 2 & 3 (Giả định trái với hiện tại, kết quả trái với quá khứ)**
`If + S + V2/ed, S + would/could + have + V3/ed`
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* **Hỗn hợp 3 & 2:** **If** I **had taken** his advice, I **would be** rich now. (Nếu tôi đã nghe theo lời khuyên của anh ấy, thì bây giờ tôi đã giàu rồi.)
* **Hỗn hợp 2 & 3:** **If** I **were** a good cook, I **would have invited** them to dinner. (Nếu tôi là một người nấu ăn giỏi, tôi đã mời họ đến ăn tối rồi.)
$EXAMPLE$,
'VSTEP');

    -- 55. Câu Điều Kiện - Biến thể & Đảo ngữ
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Câu Điều Kiện - Biến thể & Đảo ngữ',
$CONTENT$
**Unless (Trừ khi, nếu...không)**

- `Unless` = `If ... not`
- Mệnh đề theo sau `Unless` luôn ở thể khẳng định.

**Đảo ngữ câu điều kiện:**

- **Loại 1:** `Should + S + V(nguyên thể), S + will + V`
- **Loại 2:** `Were + S + (to V)..., S + would + V`
- **Loại 3:** `Had + S + V3/ed, S + would + have + V3/ed`
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* **Unless:** You will fail the exam **unless** you study harder. (Bạn sẽ trượt kỳ thi trừ khi bạn học chăm hơn.)
* **Đảo ngữ loại 1:** **Should** you need any help, just call me. (Nếu bạn cần giúp đỡ, cứ gọi tôi.)
* **Đảo ngữ loại 2:** **Were** I you, I would not do that. (Nếu tôi là bạn, tôi sẽ không làm vậy.)
* **Đảo ngữ loại 3:** **Had** she known about the meeting, she would have come. (Nếu cô ấy biết về cuộc họp, cô ấy đã đến rồi.)
$EXAMPLE$,
'VSTEP');

    -- 56. Câu hỏi đuôi - Quy tắc cơ bản
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Câu hỏi đuôi - Quy tắc cơ bản',
$CONTENT$
**Định nghĩa:**

Câu hỏi đuôi là một câu hỏi ngắn được thêm vào cuối một câu trần thuật (câu kể), nhằm mục đích xác nhận thông tin hoặc hỏi sự đồng tình.

**Quy tắc nền tảng:**

- **Mệnh đề chính khẳng định (+), phần đuôi phủ định (-).**
- **Mệnh đề chính phủ định (-), phần đuôi khẳng định (+).**

**Cấu trúc:**

- **Động từ trong phần đuôi** phải tương ứng với trợ động từ hoặc động từ khuyết thiếu trong mệnh đề chính.
- Nếu mệnh đề chính không có trợ động từ (thì hiện tại đơn, quá khứ đơn), ta phải mượn trợ động từ `do/does/did`.
- **Chủ ngữ trong phần đuôi** phải là một đại từ nhân xưng (`I, you, he, she, it, we, they`).
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* **Mệnh đề (+), đuôi (-):**
- She **is** a doctor, **isn't she**? (Cô ấy là bác sĩ, phải không?)
- They **will** come, **won't they**? (Họ sẽ đến, phải không?)
- You **like** coffee, **don't you**? (Bạn thích cà phê, phải không?)

* **Mệnh đề (-), đuôi (+):**
- He **isn't** tired, **is he**? (Anh ấy không mệt, phải không?)
- They **didn't** study, **did they**? (Họ đã không học bài, phải không?)
$EXAMPLE$,
           'VSTEP');

-- 57. Câu hỏi đuôi - Các trường hợp động từ đặc biệt
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Câu hỏi đuôi - Các trường hợp động từ đặc biệt',
           $CONTENT$
               **Với `I am`:**

- Mệnh đề chính là `I am`, phần đuôi là `aren't I?`

**Với câu mệnh lệnh (Imperative sentences):**

- Câu mệnh lệnh khẳng định hoặc phủ định đều có phần đuôi là `will you?`
(Dùng để yêu cầu, ra lệnh một cách lịch sự).

**Với câu đề nghị/rủ rê (Suggestions):**

- Mệnh đề chính bắt đầu bằng `Let's`, phần đuôi luôn là `shall we?`

**Với cấu trúc `I wish`:**

- Mệnh đề chính dùng `I wish` để thể hiện ao ước, phần đuôi dùng `may I?`
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **I am:** I am late, **aren't I**? (Tôi bị muộn, phải không?)
* **Câu mệnh lệnh:**
- Open the door, **will you**? (Mở cửa ra nhé?)
- Don't forget to call me, **will you**? (Đừng quên gọi cho tôi nhé?)
* **Let's:** Let's go to the cinema, **shall we**? (Chúng ta đi xem phim nhé?)
* **I wish:** I wish to have a cup of tea, **may I**? (Tôi ước có một tách trà, được không?)
$EXAMPLE$,
           'VSTEP');

-- 58. Câu hỏi đuôi - Các trường hợp chủ ngữ đặc biệt
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Câu hỏi đuôi - Các trường hợp chủ ngữ đặc biệt',
           $CONTENT$
               **Với đại từ bất định chỉ người:**

- Chủ ngữ là `everyone, everybody, someone, somebody, no one, nobody, anyone, anybody...`
- Phần đuôi dùng đại từ `they`.

**Với đại từ bất định chỉ vật:**

- Chủ ngữ là `everything, something, nothing, anything...`
- Phần đuôi dùng đại từ `it`.

**Với `This/That` và `These/Those`:**

- Chủ ngữ là `This/That`, phần đuôi dùng `it`.
- Chủ ngữ là `These/Those`, phần đuôi dùng `they`.

**Với mệnh đề danh từ:**

- Khi chủ ngữ là một mệnh đề (`That clause`, `What clause`...), phần đuôi dùng `it`.
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* **Đại từ bất định (người):** **Everyone** has arrived, **haven't they**? (Mọi người đã đến rồi, phải không?)
* **Đại từ bất định (vật):** **Nothing** is impossible, **is it**? (Không gì là không thể, phải không?)
* **This/That:** **This** is your book, **isn't it**? (Đây là sách của bạn, phải không?)
* **These/Those:** **Those** are beautiful flowers, **aren't they**? (Kia là những bông hoa đẹp, phải không?)
* **Mệnh đề danh từ:** **What you said** is not true, **is it**? (Những gì bạn nói là không đúng, phải không?)
$EXAMPLE$,
'VSTEP');

    -- 59. Câu hỏi đuôi với từ mang nghĩa phủ định
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Câu hỏi đuôi với từ mang nghĩa phủ định',
$CONTENT$
**Định nghĩa:**

Khi trong mệnh đề chính có chứa các từ mang nghĩa phủ định, mệnh đề đó được coi là mệnh đề phủ định, do đó phần hỏi đuôi phải ở dạng khẳng định.

**Các từ mang nghĩa phủ định cần lưu ý:**

- **Trạng từ:** `never` (không bao giờ), `seldom`, `rarely` (hiếm khi), `hardly`, `scarcely`, `barely` (hầu như không).
- **Đại từ/Từ hạn định:** `no one`, `nobody`, `nothing`, `neither`, `no`.
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* She **seldom** goes out at night, **does she**? (Cô ấy hiếm khi ra ngoài vào buổi tối, phải không?)
* He has **never** been to Paris, **has he**? (Anh ấy chưa bao giờ đến Paris, phải không?)
* **Nobody** called me yesterday, **did they**? (Hôm qua không có ai gọi tôi cả, phải không?)
* **Neither** of them complained, **did they**? (Không ai trong số họ phàn nàn, phải không?)
$EXAMPLE$,
'VSTEP');

    -- 60. Động từ khuyết thiếu - Khái niệm & Đặc điểm
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Động từ khuyết thiếu (Modal Verbs) - Khái niệm & Đặc điểm',
$CONTENT$
**Định nghĩa:**

Động từ khuyết thiếu là một loại trợ động từ đặc biệt, được dùng để diễn tả khả năng, sự cho phép, sự cần thiết, nghĩa vụ, sự chắc chắn, lời khuyên... của một hành động.

**Đặc điểm chung:**

- Theo sau động từ khuyết thiếu luôn là một **động từ nguyên thể không có 'to' (bare infinitive)**.
- Không thêm `-s`, `-es`, `-ing`, `-ed` vào sau động từ khuyết thiếu.
- Không cần mượn trợ động từ `do/does/did` trong câu hỏi và câu phủ định.
- Chỉ có một dạng duy nhất cho tất cả các ngôi.

**Công thức chung:**

- **Khẳng định:** `S + modal verb + V (nguyên thể)`
- **Phủ định:** `S + modal verb + not + V (nguyên thể)`
- **Nghi vấn:** `Modal verb + S + V (nguyên thể)?`
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* He **can swim** very fast. (Anh ấy có thể bơi rất nhanh.)
* You **should not stay** up too late. (Bạn không nên thức quá khuya.)
* **May I** come in? (Tôi có thể vào được không?)
* She **must** finish her homework. (Cô ấy phải hoàn thành bài tập về nhà.)
$EXAMPLE$,
'VSTEP');

    -- 61. Động từ khuyết thiếu: Chức năng (Phần 1)
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Động từ khuyết thiếu: Chức năng (Phần 1)',
$CONTENT$
**Chỉ khả năng (Ability):**

- **can:** Diễn tả khả năng ở hiện tại.
- **could:** Diễn tả khả năng trong quá khứ.
- **be able to:** Có thể dùng thay thế cho `can/could` và có thể chia ở tất cả các thì.

**Chỉ sự cho phép (Permission):**

- **can:** Dùng trong giao tiếp thân mật, thông thường.
- **could:** Lịch sự hơn `can`.
- **may:** Dùng trong bối cảnh trang trọng, lịch sự nhất.

**Chỉ sự bắt buộc / cần thiết (Obligation / Necessity):**

- **must:** Diễn tả sự bắt buộc đến từ phía người nói (chủ quan).
- **have to:** Diễn tả sự bắt buộc đến từ hoàn cảnh bên ngoài (khách quan, như luật lệ, quy định).
- **need to:** Diễn tả sự cần thiết.

**Chỉ lời khuyên (Advice):**

- **should / ought to:** Dùng để đưa ra lời khuyên, ý kiến nên làm gì.
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* **Khả năng:** When I was young, I **could** run very fast. (Khi tôi còn trẻ, tôi đã có thể chạy rất nhanh.)
* **Cho phép:** **Could** I borrow your pen, please? (Tôi có thể mượn bút của bạn được không?)
* **Bắt buộc:**
- I **must** go now, or I will be late. (Tôi phải đi ngay bây giờ, nếu không sẽ bị muộn.)
- Students **have to** wear uniforms. (Học sinh phải mặc đồng phục.)
* **Lời khuyên:** You **should** see a doctor. (Bạn nên đi khám bác sĩ.)
$EXAMPLE$,
'VSTEP');

    -- 62. Động từ khuyết thiếu: Chức năng (Phần 2)
    INSERT INTO grammars (name, content, example, grammar_label)
    VALUES (
        'Động từ khuyết thiếu: Chức năng (Phần 2)',
$CONTENT$
**Chỉ sự cấm đoán (Prohibition):**

- **must not / mustn't:** Diễn tả sự cấm đoán mạnh mẽ, thường là luật lệ, quy định.
- **cannot / can't:** Diễn tả hành động không được phép làm.

**Chỉ sự suy luận / dự đoán (Deduction / Probability):**

- **must:** Suy luận chắc chắn (90-100%) về một điều gì đó ở hiện tại.
- **may / might / could:** Suy luận không chắc chắn (khoảng 50%) ở hiện tại hoặc tương lai.
- **can't / couldn't:** Suy luận gần như chắc chắn rằng điều gì đó không thể xảy ra.
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* **Cấm đoán:** You **mustn't** smoke in the hospital. (Bạn không được phép hút thuốc trong bệnh viện.)
* **Suy luận chắc chắn:** He isn't answering his phone. He **must** be busy. (Anh ta không nghe máy. Chắc hẳn là anh ta đang bận.)
* **Suy luận không chắc chắn:** It **might** rain later. (Trời có thể sẽ mưa sau đó.)
* **Suy luận phủ định:** That story **can't** be true. (Câu chuyện đó không thể nào là sự thật được.)
$EXAMPLE$,
           'VSTEP');

-- 63. Động từ khuyết thiếu hoàn thành - Khái niệm
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Động từ khuyết thiếu hoàn thành (Perfect Modals) - Khái niệm',
           $CONTENT$
               **Định nghĩa:**

Là cấu trúc kết hợp giữa động từ khuyết thiếu và dạng hoàn thành của động từ (`have + V3/ed`). Cấu trúc này được dùng để diễn tả các hành động, sự việc hoặc suy luận liên quan đến **quá khứ**.

**Công thức chung:**

`S + modal verb + have + V3/ed`
$CONTENT$,
           $EXAMPLE$
               **Ví dụ:**

* You **should have told** me the truth. (Lẽ ra bạn nên nói cho tôi sự thật.)
* He **must have forgotten** about the meeting. (Chắc hẳn là anh ấy đã quên cuộc họp.)
* They **might have missed** the train. (Có thể họ đã lỡ chuyến tàu rồi.)
$EXAMPLE$,
           'VSTEP');

-- 64. Động từ khuyết thiếu hoàn thành - Cách dùng
INSERT INTO grammars (name, content, example, grammar_label)
VALUES (
           'Động từ khuyết thiếu hoàn thành - Cách dùng',
           $CONTENT$
               **Suy luận về một sự việc trong quá khứ:**

- **must have + V3/ed:** Diễn tả một suy luận logic, gần như chắc chắn về một sự việc đã xảy ra.
- **may/might/could have + V3/ed:** Diễn tả một suy đoán, không chắc chắn về một sự việc trong quá khứ.
- **can't/couldn't have + V3/ed:** Diễn tả sự chắc chắn rằng một điều gì đó đã không thể xảy ra trong quá khứ.

**Chỉ trích hoặc thể hiện sự hối tiếc về một việc trong quá khứ:**

- **should/ought to have + V3/ed:** Lẽ ra đã nên làm gì (nhưng thực tế đã không làm).
- **shouldn't/ought not to have + V3/ed:** Lẽ ra đã không nên làm gì (nhưng thực tế đã làm).

**Nói về một khả năng trong quá khứ nhưng không xảy ra:**

- **could have + V3/ed:** Lẽ ra đã có thể làm gì (nhưng đã không làm).
$CONTENT$,
$EXAMPLE$
**Ví dụ:**

* **Suy luận chắc chắn (QK):** The ground is wet. It **must have rained** last night. (Mặt đất ẩm ướt. Chắc hẳn trời đã mưa đêm qua.)
* **Suy luận không chắc chắn (QK):** She's not here. She **might have gone** home. (Cô ấy không ở đây. Có thể cô ấy đã về nhà rồi.)
* **Chỉ trích/Hối tiếc:** I **shouldn't have eaten** so much cake. I feel sick now. (Lẽ ra tôi không nên ăn nhiều bánh như vậy. Giờ tôi thấy mệt.)
* **Khả năng không xảy ra:** You **could have passed** the exam if you had studied harder. (Bạn lẽ ra đã có thể đỗ kỳ thi nếu bạn học chăm hơn.)
$EXAMPLE$,
'VSTEP');


INSERT INTO grammars (name, content, example, grammar_label) VALUES
                                                                 ('Thì Hiện Tại Đơn (Simple Present)',
                                                                  $$**Công thức:**
- **Khẳng định (+):** `S + V(s/es) + O`
- **Phủ định (-):** `S + do/does not + V(nguyên thể) + O`
- **Nghi vấn (?):** `Do/Does + S + V(nguyên thể) + O?`

**Cách dùng:**
- Diễn tả một sự thật hiển nhiên, một chân lý.
- Diễn tả một thói quen, một hành động lặp đi lặp lại ở hiện tại.
- Diễn tả lịch trình, thời gian biểu.

**Dấu hiệu nhận biết:**
- Trạng từ chỉ tần suất: `always`, `usually`, `often`, `sometimes`, `never`.
                                                                      - Các cụm từ: `every day/week/month`, `on Mondays`, `once a week`.$$,
                                                                  $$**Ví dụ:**
* `The sun rises in the East.` (Mặt trời mọc ở hướng Đông.)
* `I usually get up at 6 AM.` (Tôi thường thức dậy lúc 6 giờ sáng.)
* `The train to Hanoi leaves at 8 o'clock.` (Chuyến tàu tới Hà Nội khởi hành lúc 8 giờ.)
* `She doesn't like fish.` (Cô ấy không thích cá.)$$,
                                                                  'FLYER'),

                                                                 ('Thì Hiện Tại Tiếp Diễn (Present Continuous)',
                                                                  $$**Công thức:**
- **Khẳng định (+):** `S + am/is/are + V-ing + O`
- **Phủ định (-):** `S + am/is/are not + V-ing + O`
- **Nghi vấn (?):** `Am/Is/Are + S + V-ing + O?`

**Cách dùng:**
- Diễn tả một hành động đang xảy ra tại thời điểm nói.
- Diễn tả một hành động đang diễn ra xung quanh thời điểm nói.

**Dấu hiệu nhận biết:**
- `now`, `right now`, `at the moment`, `at present`.
                                                                      - Các động từ mệnh lệnh: `Look!`, `Listen!`, `Be quiet!`.$$,
                                                                  $$**Ví dụ:**
* `Look! The cat is climbing the tree.` (Nhìn kìa! Con mèo đang trèo cây.)
* `What are you doing now?` (Bây giờ bạn đang làm gì?)
* `She is learning to play the piano these days.` (Dạo này cô ấy đang học chơi piano.)$$,
                                                                  'FLYER'),

                                                                 ('Thì Quá Khứ Đơn (Simple Past)',
                                                                  $$**Công thức:**
- **Khẳng định (+):** `S + V2/ed + O`
- **Phủ định (-):** `S + did not + V(nguyên thể) + O`
- **Nghi vấn (?):** `Did + S + V(nguyên thể) + O?`

**Cách dùng:**
- Diễn tả một hành động đã xảy ra và chấm dứt hoàn toàn trong quá khứ, có thời gian xác định.

**Dấu hiệu nhận biết:**
- `yesterday`, `last night/week/month/year`, `ago`.
                                                                      - `in + (năm trong quá khứ)`.$$,
                                                                  $$**Ví dụ:**
* `I went to the zoo yesterday.` (Tôi đã đi sở thú hôm qua.)
* `She watched this movie last week.` (Cô ấy đã xem bộ phim này tuần trước.)
* `They didn't come to the party.` (Họ đã không đến bữa tiệc.)$$,
                                                                  'FLYER'),

                                                                 ('Thì Quá Khứ Tiếp Diễn (Past Continuous)',
                                                                  $$**Công thức:**
- **Khẳng định (+):** `S + was/were + V-ing + O`
- **Phủ định (-):** `S + was/were not + V-ing + O`
- **Nghi vấn (?):** `Was/Were + S + V-ing + O?`

**Cách dùng:**
- Diễn tả một hành động đang xảy ra tại một thời điểm cụ thể trong quá khứ.
- Diễn tả một hành động đang xảy ra (quá khứ tiếp diễn) thì một hành động khác xen vào (quá khứ đơn).

**Dấu hiệu nhận biết:**
- `at + (giờ) + (thời gian trong quá khứ)` (e.g., at 8 p.m. last night).
- `when`, `while`.$$,
                                                                  $$**Ví dụ:**
* `I was reading a book at 9 PM last night.` (Tôi đang đọc sách vào lúc 9 giờ tối qua.)
* `When I came, he was sleeping.` (Khi tôi đến, anh ấy đang ngủ.)
* `While she was cooking, the phone rang.` (Trong khi cô ấy đang nấu ăn thì điện thoại reo.)$$,
                                                                  'FLYER'),

                                                                 ('Thì Hiện Tại Hoàn Thành (Present Perfect)',
                                                                  $$**Công thức:**
- **Khẳng định (+):** `S + have/has + V3/ed + O`
- **Phủ định (-):** `S + have/has not + V3/ed + O`
- **Nghi vấn (?):** `Have/Has + S + V3/ed + O?`

**Cách dùng:**
- Diễn tả một hành động bắt đầu trong quá khứ, kéo dài đến hiện tại.
- Diễn tả kinh nghiệm, trải nghiệm.

**Dấu hiệu nhận biết:**
- `since`, `for`, `just`, `already`, `yet`, `ever`, `never`.$$,
                                                                  $$**Ví dụ:**
* `I have lived here for 5 years.` (Tôi đã sống ở đây được 5 năm.)
* `She has never been to Japan.` (Cô ấy chưa bao giờ đến Nhật Bản.)
* `Have you finished your homework yet?` (Bạn đã làm xong bài tập về nhà chưa?)$$,
                                                                  'FLYER'),

                                                                 ('Thì Tương Lai Đơn (Simple Future with will)',
                                                                  $$**Công thức:**
- **Khẳng định (+):** `S + will + V(nguyên thể) + O`
- **Phủ định (-):** `S + will not (won''t) + V(nguyên thể) + O`
- **Nghi vấn (?):** `Will + S + V(nguyên thể) + O?`

**Cách dùng:**
- Diễn tả một quyết định được đưa ra ngay tại thời điểm nói.
- Diễn tả một dự đoán không có căn cứ chắc chắn.
- Diễn tả một lời hứa.

**Dấu hiệu nhận biết:**
- `tomorrow`, `next week/month/year`.
                                                                      - Các động từ chỉ quan điểm: `think`, `believe`, `promise`.$$,
                                                                  $$**Ví dụ:**
* `It's cold. I will close the window.` (Lạnh quá. Tôi sẽ đóng cửa sổ lại.)
* `I think it will rain.` (Tôi nghĩ trời sẽ mưa.)
* `I promise I will call you tomorrow.` (Tôi hứa sẽ gọi cho bạn vào ngày mai.)$$,
                                                                  'FLYER'),

                                                                 ('Câu Bị Động (The Passive Voice)',
                                                                  $$**Định nghĩa:**
Câu bị động được dùng khi muốn nhấn mạnh vào đối tượng chịu tác động thay vì chủ thể hành động.

**Công thức:**
`S (bị tác động) + be + V3/ed + (by + O (tác nhân))`

**Cách chuyển đổi:**
1. Lấy tân ngữ (O) của câu chủ động làm chủ ngữ (S) của câu bị động.
2. Động từ chính chuyển về dạng `be + V3/ed` (chia `be` theo thì).
3. Lấy chủ ngữ (S) của câu chủ động làm tân ngữ (O) sau giới từ `by`.$$,
                                                                  $$**Ví dụ:**
* `My mother cleans the house every day.` → `The house is cleaned by my mother every day.`
* `Someone stole my bike yesterday.` → `My bike was stolen yesterday.`$$,
                                                                  'FLYER'),

                                                                 ('Động từ khuyết thiếu (Modal Verbs)',
                                                                  $$**Định nghĩa:**
Dùng để diễn tả khả năng, sự cho phép, nghĩa vụ... Luôn đi kèm động từ nguyên thể không `to`.

**can / can''t:** khả năng, cho phép
**could / couldn''t:** khả năng trong quá khứ, yêu cầu lịch sự
**must / mustn''t:** bắt buộc / cấm đoán.$$,
                                                                  $$**Ví dụ:**
* `I can swim.`
* `Can I use your phone?`
* `I couldn't sleep last night.`
* `You must finish your homework.`
* `You mustn't walk on the grass.`$$,
                                                                  'FLYER'),

                                                                 ('Mạo từ (a / an / the)',
                                                                  $$**a / an:** mạo từ không xác định
- Dùng trước danh từ đếm được số ít.
- `a` + phụ âm, `an` + nguyên âm.
- Khi nhắc đến lần đầu tiên.

**the:** mạo từ xác định
- Khi danh từ đã được nhắc tới, hoặc là vật duy nhất.

**Không dùng mạo từ:** với danh từ không đếm được / số nhiều mang nghĩa chung.$$,
                                                                  $$**Ví dụ:**
* `I have a dog and a cat. The dog is black.`
* `She is an engineer.`
* `The sun is very hot today.`
* `I like music.`$$,
                                                                  'FLYER'),

                                                                 ('Giới từ chỉ thời gian (Prepositions of Time)',
                                                                  $$**IN:** tháng, năm, buổi, mùa
                                                                      **ON:** ngày, thứ, ngày cụ thể
**AT:** giờ, buổi trưa, ban đêm, cuối tuần.$$,
                                                                  $$**Ví dụ:**
* `My birthday is in October.`
* `The party is on Saturday.`
* `I get up at 6 AM every day.`$$,
                                                                  'FLYER');
