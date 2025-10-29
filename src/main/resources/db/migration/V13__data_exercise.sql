-- === ID 1: /ɪ/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('sit', '/audio/word/sit.mp3', '/sɪt/', 'ngồi', 'WORD', 1),
       ('ship', '/audio/word/ship.mp3', '/ʃɪp/', 'con tàu', 'WORD', 1),
       ('kitchen', '/audio/word/kitchen.mp3', '/ˈkɪtʃɪn/', 'nhà bếp', 'WORD', 1),
       ('This is a big ship.', '/audio/sent/this_is_a_big_ship.mp3', '/ðɪs ɪz ə bɪɡ ʃɪp/', 'Đây là một con tàu lớn.',
        'SENTENCE', 1),
       ('I live in the city.', '/audio/sent/live_in_city.mp3', '/aɪ lɪv ɪn ðə ˈsɪti/', 'Tôi sống ở thành phố.',
        'SENTENCE', 1),
       ('Give him the ticket.', '/audio/sent/give_him_ticket.mp3', '/ɡɪv hɪm ðə ˈtɪkɪt/', 'Đưa anh ấy vé.', 'SENTENCE',
        1),
       ('It is a big city with millions of inhabitants. Living in the city is interesting, but it is also difficult. I miss my little village.',
        '/audio/para/city_living.mp3',
        '/ɪt ɪz ə bɪɡ ˈsɪti wɪð ˈmɪljənz əv ɪnˈhæbɪtənts. ˈlɪvɪŋ ɪn ðə ˈsɪti ɪz ˈɪntrəstɪŋ, bʌt ɪt ɪz ˈɔːlsəʊ ˈdɪfɪkəlt. aɪ mɪs maɪ ˈlɪtəl ˈvɪlɪdʒ./',
        'Đó là một thành phố lớn với hàng triệu dân. Sống ở thành phố rất thú vị, nhưng cũng rất khó khăn. Tôi nhớ ngôi làng nhỏ của mình.',
        'PARAGRAPH', 1),
       ('Tim is sitting in the kitchen. He is drinking a little bit of milk. His sister is busy with her shipping list for the big trip.',
        '/audio/para/tim_in_kitchen.mp3',
        '/tɪm ɪz ˈsɪtɪŋ ɪn ðə ˈkɪtʃɪn. hiː ɪz ˈdrɪŋkɪŋ ə ˈlɪtəl bɪt əv mɪlk. hɪz ˈsɪstər ɪz ˈbɪzi wɪð hər ˈʃɪpɪŋ lɪst fər ðə bɪɡ trɪp./',
        'Tim đang ngồi trong bếp. Anh ấy đang uống một chút sữa. Chị gái anh ấy đang bận rộn với danh sách vận chuyển cho chuyến đi lớn.',
        'PARAGRAPH', 1),
       ('Which film did you see? It was an interesting independent film. The script was brilliant and the acting was incredible. I think it will win.',
        '/audio/para/which_film.mp3',
        '/wɪtʃ fɪlm dɪd juː siː? ɪt wəz ən ˈɪntrəstɪŋ ˌɪndɪˈpendənt fɪlm. ðə skrɪpt wəz ˈbrɪljənt ænd ðiː ˈæktɪŋ wəz ɪnˈkredəbəl. aɪ θɪŋk ɪt wɪl wɪn./',
        'Bạn đã xem bộ phim nào? Đó là một bộ phim độc lập thú vị. Kịch bản rất xuất sắc và diễn xuất thật đáng kinh ngạc. Tôi nghĩ nó sẽ thắng.',
        'PARAGRAPH', 1);

-- === ID 2: /i:/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('see', '/audio/word/see.mp3', '/siː/', 'nhìn', 'WORD', 2),
       ('eat', '/audio/word/eat.mp3', '/iːt/', 'ăn', 'WORD', 2),
       ('team', '/audio/word/team.mp3', '/tiːm/', 'đội', 'WORD', 2),
       ('We need to eat.', '/audio/sent/we_need_to_eat.mp3', '/wiː niːd tuː iːt/', 'Chúng ta cần ăn.', 'SENTENCE', 2),
       ('Can you see the sea?', '/audio/sent/see_the_sea.mp3', '/kæn juː siː ðə siː/', 'Bạn có thấy biển không?',
        'SENTENCE', 2),
       ('He is the leader of the team.', '/audio/sent/leader_of_team.mp3', '/hiː ɪz ðə ˈliːdər ʌv ðə tiːm/',
        'Anh ấy là đội trưởng.', 'SENTENCE', 2),
       ('She believes we can achieve our dreams. We need to keep the team spirit high. These three green trees are beautiful.',
        '/audio/para/achieve_dreams.mp3',
        '/ʃiː bɪˈliːvz wiː kən əˈtʃiːv aʊər driːmz. wiː niːd tuː kiːp ðə tiːm ˈspɪrɪt haɪ. ðiːz θriː ɡriːn triːz ɑːr ˈbjuːtɪfəl./',
        'Cô ấy tin rằng chúng ta có thể đạt được ước mơ của mình. Chúng ta cần giữ tinh thần đồng đội cao. Ba cái cây xanh này rất đẹp.',
        'PARAGRAPH', 2),
       ('Please feel free to speak. We need to agree on the details of the meeting. Each employee will receive a free meal.',
        '/audio/para/speak_free.mp3',
        '/pliːz fiːl friː tuː spiːk. wiː niːd tuː əˈɡriː ɒn ðə ˈdiːteɪlz əv ðə ˈmiːtɪŋ. iːtʃ ˌemplɔɪˈiː wɪl rɪˈsiːv ə friː miːl./',
        'Xin cứ tự nhiên phát biểu. Chúng ta cần thống nhất chi tiết của cuộc họp. Mỗi nhân viên sẽ nhận được một bữa ăn miễn phí.',
        'PARAGRAPH', 2),
       ('He teaches English in three different schools. He seems very pleased with his students. They are keen to learn and read.',
        '/audio/para/teaches_english.mp3',
        '/hiː ˈtiːtʃɪz ˈɪŋɡlɪʃ ɪn θriː ˈdɪfrənt skuːlz. hiː siːmz ˈveri pliːzd wɪð hɪz ˈstjuːdənts. ðeɪ ɑːr kiːn tuː lɜːrn ænd riːd./',
        'Anh ấy dạy tiếng Anh ở ba trường khác nhau. Anh ấy có vẻ rất hài lòng với học sinh của mình. Các em rất ham học và đọc.',
        'PARAGRAPH', 2);

-- === ID 3: /e/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('bed', '/audio/word/bed.mp3', '/bed/', 'cái giường', 'WORD', 3),
       ('many', '/audio/word/many.mp3', '/ˈmeni/', 'nhiều', 'WORD', 3),
       ('friend', '/audio/word/friend.mp3', '/frend/', 'bạn bè', 'WORD', 3),
       ('I have many friends.', '/audio/sent/many_friends.mp3', '/aɪ hæv ˈmeni frendz/', 'Tôi có nhiều bạn.',
        'SENTENCE', 3),
       ('He went to bed early.', '/audio/sent/went_to_bed.mp3', '/hiː went tuː bed ˈɜːrli/', 'Anh ấy đi ngủ sớm.',
        'SENTENCE', 3),
       ('Let me check again.', '/audio/sent/check_again.mp3', '/let miː tʃek əˈɡen/', 'Để tôi kiểm tra lại.',
        'SENTENCE', 3),
       ('Welcome to my presentation. Today, I will present the new project. Any questions are welcome at the end.',
        '/audio/para/presentation.mp3',
        '/ˈwelkəm tuː maɪ ˌprezenˈteɪʃən. təˈdeɪ, aɪ wɪl prɪˈzent ðə njuː ˈprɒdʒekt. ˈeni ˈkwestʃənz ɑːr ˈwelkəm æt ðiː end./',
        'Chào mừng đến với bài thuyết trình của tôi. Hôm nay, tôi sẽ trình bày dự án mới. Mọi câu hỏi đều được chào đón vào cuối buổi.',
        'PARAGRAPH', 3),
       ('Ben felt stressed. He had ten letters to send. He spent the entire evening checking every detail. He needed help.',
        '/audio/para/ben_stressed.mp3',
        '/ben felt strest. hiː hæd ten ˈletərz tuː send. hiː spent ðiː ɪnˈtaɪər ˈiːvnɪŋ ˈtʃekɪŋ ˈevri ˈdiːteɪl. hiː ˈniːdɪd help./',
        'Ben cảm thấy căng thẳng. Anh ấy có mười lá thư phải gửi. Anh ấy đã dành cả buổi tối để kiểm tra từng chi tiết. Anh ấy cần sự giúp đỡ.',
        'PARAGRAPH', 3),
       ('They said the weather would be wet. Remember to get your jacket. Everyone expects the temperature to drop.',
        '/audio/para/wet_weather.mp3',
        '/ðeɪ sed ðə ˈweðər wʊd biː wet. rɪˈmembər tuː ɡet jɔːr ˈdʒækɪt. ˈevriwʌn ɪkˈspekts ðə ˈtemprətʃər tuː drɒp./',
        'Họ nói thời tiết sẽ ẩm ướt. Nhớ lấy áo khoác của bạn. Mọi người đều cho rằng nhiệt độ sẽ giảm.', 'PARAGRAPH',
        3);

-- === ID 4: /ə/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('about', '/audio/word/about.mp3', '/əˈbaʊt/', 'về', 'WORD', 4),
       ('teacher', '/audio/word/teacher.mp3', '/ˈtiːtʃər/', 'giáo viên', 'WORD', 4),
       ('today', '/audio/word/today.mp3', '/təˈdeɪ/', 'hôm nay', 'WORD', 4),
       ('Tell me about your family.', '/audio/sent/about_family.mp3', '/tel miː əˈbaʊt jɔːr ˈfæməli/',
        'Kể tôi nghe về gia đình bạn.', 'SENTENCE', 4),
       ('My teacher is very kind.', '/audio/sent/teacher_kind.mp3', '/maɪ ˈtiːtʃər ɪz ˈveri kaɪnd/',
        'Giáo viên của tôi rất tốt bụng.', 'SENTENCE', 4),
       ('I will see him today.', '/audio/sent/see_him_today.mp3', '/aɪ wɪl siː hɪm təˈdeɪ/',
        'Tôi sẽ gặp anh ấy hôm nay.', 'SENTENCE', 4),
       ('A doctor, a teacher, and a student went to the cinema. The cinema was about a kilometer away. They saw a famous actor.',
        '/audio/para/doctor_teacher.mp3',
        '/ə ˈdɒktər, ə ˈtiːtʃər, ænd ə ˈstjuːdənt went tuː ðə ˈsɪnəmə. ðə ˈsɪnəmə wəz əˈbaʊt ə kɪˈlɒmɪtər əˈweɪ. ðeɪ sɔː ə ˈfeɪməs ˈæktər./',
        'Một bác sĩ, một giáo viên và một sinh viên đã đi đến rạp chiếu phim. Rạp chiếu phim cách đó khoảng một cây số. Họ đã thấy một diễn viên nổi tiếng.',
        'PARAGRAPH', 4),
       ('A moment ago, I saw a picture of a beautiful banana. It was a photograph taken by a famous photographer. The colors were amazing.',
        '/audio/para/banana_photo.mp3',
        '/ə ˈməʊmənt əˈɡəʊ, aɪ sɔː ə ˈpɪktʃər əv ə ˈbjuːtɪfəl bəˈnɑːnə. ɪt wəz ə ˈfəʊtəɡrɑːf ˈteɪkən baɪ ə ˈfeɪməs fəˈtɒɡrəfər. ðə ˈkʌlərz wər əˈmeɪzɪŋ./',
        'Một lúc trước, tôi thấy một bức ảnh của một quả chuối đẹp. Đó là một bức ảnh được chụp bởi một nhiếp ảnh gia nổi tiếng. Màu sắc thật tuyệt vời.',
        'PARAGRAPH', 4),
       ('There is a sofa in the living room. Above the sofa, there is a painting. The painting is of a beautiful woman.',
        '/audio/para/sofa.mp3',
        '/ðər ɪz ə ˈsəʊfə ɪn ðə ˈlɪvɪŋ ruːm. əˈbʌv ðə ˈsəʊfə, ðər ɪz ə ˈpeɪntɪŋ. ðə ˈpeɪntɪŋ ɪz əv ə ˈbjuːtɪfəl ˈwʊmən./',
        'Có một cái ghế sofa trong phòng khách. Phía trên ghế sofa, có một bức tranh. Bức tranh vẽ một người phụ nữ xinh đẹp.',
        'PARAGRAPH', 4);

-- === ID 5: /ɜ:/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('bird', '/audio/word/bird.mp3', '/bɜːrd/', 'con chim', 'WORD', 5),
       ('work', '/audio/word/work.mp3', '/wɜːrk/', 'làm việc', 'WORD', 5),
       ('learn', '/audio/word/learn.mp3', '/lɜːrn/', 'học', 'WORD', 5),
       ('I saw a bird flying.', '/audio/sent/saw_a_bird.mp3', '/aɪ sɔː ə bɜːrd ˈflaɪɪŋ/',
        'Tôi thấy một con chim đang bay.', 'SENTENCE', 5),
       ('She has to work early.', '/audio/sent/work_early.mp3', '/ʃiː hæz tuː wɜːrk ˈɜːrli/',
        'Cô ấy phải làm việc sớm.', 'SENTENCE', 5),
       ('We learn new things every day.', '/audio/sent/learn_new_things.mp3', '/wiː lɜːrn njuː θɪŋz ˈevri deɪ/',
        'Chúng ta học điều mới mỗi ngày.', 'SENTENCE', 5),
       ('Her first word was "bird". She loves learning about animals. Her personal project is about the birds of Germany.',
        '/audio/para/her_first_word.mp3',
        '/hər fɜːrst wɜːrd wəz "bɜːrd". ʃiː lʌvz ˈlɜːrnɪŋ əˈbaʊt ˈænɪməlz. hər ˈpɜːrsənəl ˈprɒdʒekt ɪz əˈbaʊt ðə bɜːrdz əv ˈdʒɜːrməni./',
        'Từ đầu tiên của cô ấy là "con chim". Cô ấy thích tìm hiểu về động vật. Dự án cá nhân của cô ấy là về các loài chim của Đức.',
        'PARAGRAPH', 5),
       ('The girl with the curly hair works at the shirt factory. She prefers to work early on Thursdays.',
        '/audio/para/curly_hair_girl.mp3',
        '/ðə ɡɜːrl wɪð ðə ˈkɜːrli heər wɜːrks æt ðə ʃɜːrt ˈfæktəri. ʃiː prɪˈfɜːrz tuː wɜːrk ˈɜːrli ɒn ˈθɜːrzdeɪz./',
        'Cô gái với mái tóc xoăn làm việc tại nhà máy áo sơ mi. Cô ấy thích làm việc sớm vào các ngày thứ Năm.',
        'PARAGRAPH', 5),
       ('We were researching German verbs. It was hard work. Our teacher, Mr. Burns, certainly deserves a break.',
        '/audio/para/german_verbs.mp3',
        '/wiː wər rɪˈsɜːrtʃɪŋ ˈdʒɜːrmən vɜːrbz. ɪt wəz hɑːrd wɜːrk. aʊər ˈtiːtʃər, ˈmɪstər bɜːrnz, ˈsɜːrtənli dɪˈzɜːrvz ə breɪk./',
        'Chúng tôi đang nghiên cứu động từ tiếng Đức. Đó là công việc vất vả. Giáo viên của chúng tôi, ông Burns, chắc chắn xứng đáng được nghỉ ngơi.',
        'PARAGRAPH', 5);

-- === ID 6: /ʊ/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('book', '/audio/word/book.mp3', '/bʊk/', 'quyển sách', 'WORD', 6),
       ('look', '/audio/word/look.mp3', '/lʊk/', 'nhìn', 'WORD', 6),
       ('put', '/audio/word/put.mp3', '/pʊt/', 'đặt', 'WORD', 6),
       ('Look at this good book.', '/audio/sent/look_good_book.mp3', '/lʊk æt ðɪs ɡʊd bʊk/', 'Nhìn quyển sách hay này.',
        'SENTENCE', 6),
       ('You should put it on the cooker.', '/audio/sent/put_on_cooker.mp3', '/juː ʃʊd pʊt ɪt ɒn ðə ˈkʊkər/',
        'Bạn nên đặt nó lên bếp.', 'SENTENCE', 6),
       ('A good-looking woman.', '/audio/sent/good_looking.mp3', '/ə ɡʊd-ˈlʊkɪŋ ˈwʊmən/', 'Một người phụ nữ ưa nhìn.',
        'SENTENCE', 6),
       ('He put the book on the cushion. He took a good look at the sugar bowl. It was full of sugar cubes.',
        '/audio/para/put_book_cushion.mp3',
        '/hiː pʊt ðə bʊk ɒn ðə ˈkʊʃən. hiː tʊk ə ɡʊd lʊk æt ðə ˈʃʊɡər bəʊl. ɪt wəz fʊl əv ˈʃʊɡər kjuːbz./',
        'Anh ấy đặt cuốn sách lên đệm. Anh ấy nhìn kỹ vào bát đường. Nó đầy những viên đường.', 'PARAGRAPH', 6),
       ('The woman stood and looked. She shook her head. She would not put up with this butcher''s cooking.',
        '/audio/para/woman_stood_looked.mp3',
        '/ðə ˈwʊmən stʊd ænd lʊkt. ʃiː ʃʊk hər hed. ʃiː wʊd nɒt pʊt ʌp wɪð ðɪs ˈbʊtʃərz ˈkʊkɪŋ./',
        'Người phụ nữ đứng và nhìn. Cô ấy lắc đầu. Cô ấy sẽ không chịu đựng được cách nấu nướng của người bán thịt này.',
        'PARAGRAPH', 6),
       ('Could you look at my foot? I think I pushed it too hard when I jumped. It feels full of wool.',
        '/audio/para/look_my_foot.mp3',
        '/kʊd juː lʊk æt maɪ fʊt? aɪ θɪŋk aɪ pʊʃt ɪt tuː hɑːrd wen aɪ dʒʌmpt. ɪt fiːlz fʊl əv wʊl./',
        'Bạn có thể xem chân của tôi được không? Tôi nghĩ mình đã đẩy nó quá mạnh khi nhảy. Cảm giác như chứa đầy len.',
        'PARAGRAPH', 6);

-- === ID 7: /u:/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('blue', '/audio/word/blue.mp3', '/bluː/', 'màu xanh', 'WORD', 7),
       ('food', '/audio/word/food.mp3', '/fuːd/', 'thức ăn', 'WORD', 7),
       ('school', '/audio/word/school.mp3', '/skuːl/', 'trường học', 'WORD', 7),
       ('Do you like blue shoes?', '/audio/sent/blue_shoes.mp3', '/duː juː laɪk bluː ʃuːz/',
        'Bạn có thích giày xanh không?', 'SENTENCE', 7),
       ('What food do you choose?', '/audio/sent/food_choose.mp3', '/wɒt fuːd duː juː tʃuːz/', 'Bạn chọn món ăn nào?',
        'SENTENCE', 7),
       ('We go to school soon.', '/audio/sent/school_soon.mp3', '/wiː ɡəʊ tuː skuːl suːn/',
        'Chúng ta sẽ sớm đến trường.', 'SENTENCE', 7),
       ('Do you like Vietnamese food? I usually choose beef noodle soup. It has a beautiful blue bowl. You should try it soon.',
        '/audio/para/vietnamese_food.mp3',
        '/duː juː laɪk ˌviːetnəˈmiːz fuːd? aɪ ˈjuːʒuəli tʃuːz biːf ˈnuːdəl suːp. ɪt hæz ə ˈbjuːtɪfəl bluː bəʊl. juː ʃʊd traɪ ɪt suːn./',
        'Bạn có thích đồ ăn Việt Nam không? Tôi thường chọn phở bò. Nó có một cái bát màu xanh đẹp. Bạn nên thử nó sớm.',
        'PARAGRAPH', 7),
       ('Our group flew to a new school in the afternoon. The school pool was huge and blue. We were in a good mood.',
        '/audio/para/flew_to_school.mp3',
        '/aʊər ɡruːp fluː tuː ə njuː skuːl ɪn ðiː ˌɑːftərˈnuːn. ðə skuːl puːl wəz hjuːdʒ ænd bluː. wiː wər ɪn ə ɡʊd muːd./',
        'Nhóm của chúng tôi bay đến một ngôi trường mới vào buổi chiều. Hồ bơi của trường rất lớn và có màu xanh. Chúng tôi đang có tâm trạng tốt.',
        'PARAGRAPH', 7),
       ('Two new students joined our music group. They choose to play the flute. They produce a beautiful, smooth sound.',
        '/audio/para/two_new_students.mp3',
        '/tuː njuː ˈstjuːdənts dʒɔɪnd aʊər ˈmjuːzɪk ɡruːp. ðeɪ tʃuːz tuː pleɪ ðə fluːt. ðeɪ prəˈdjuːs ə ˈbjuːtɪfəl, smuːð saʊnd./',
        'Hai học sinh mới tham gia nhóm nhạc của chúng tôi. Họ chọn chơi sáo. Họ tạo ra một âm thanh hay, mượt mà.',
        'PARAGRAPH', 7);

-- === ID 8: /ɒ/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('box', '/audio/word/box.mp3', '/bɒks/', 'cái hộp', 'WORD', 8),
       ('hot', '/audio/word/hot.mp3', '/hɒt/', 'nóng', 'WORD', 8),
       ('job', '/audio/word/job.mp3', '/dʒɒb/', 'công việc', 'WORD', 8),
       ('This box is not hot.', '/audio/sent/box_not_hot.mp3', '/ðɪs bɒks ɪz nɒt hɒt/', 'Cái hộp này không nóng.',
        'SENTENCE', 8),
       ('He got a new job.', '/audio/sent/got_new_job.mp3', '/hiː ɡɒt ə njuː dʒɒb/', 'Anh ấy có công việc mới.',
        'SENTENCE', 8),
       ('What is in the box?', '/audio/sent/what_in_box.mp3', '/wɒt ɪz ɪn ðə bɒks/', 'Có gì trong hộp?', 'SENTENCE', 8),
       ('John wants a relaxing holiday. He does not want a stressful job. He wants to lie on a hot beach and watch the clock.',
        '/audio/para/john_holiday.mp3',
        '/dʒɒn wɒnts ə rɪˈlæksɪŋ ˈhɒlədeɪ. hiː dəz nɒt wɒnt ə ˈstresfəl dʒɒb. hiː wɒnts tuː laɪ ɒn ə hɒt biːtʃ ænd wɒtʃ ðə klɒk./',
        'John muốn một kỳ nghỉ thư giãn. Anh ấy không muốn một công việc căng thẳng. Anh ấy muốn nằm trên bãi biển nóng và nhìn đồng hồ.',
        'PARAGRAPH', 8),
       ('I bought a lot of clocks. They are in a strong box. Honestly, I do not know what to do with them.',
        '/audio/para/lot_of_clocks.mp3',
        '/aɪ bɔːt ə lɒt əv klɒks. ðeɪ ɑːr ɪn ə strɒŋ bɒks. ˈɒnɪstli, aɪ duː nɒt nəʊ wɒt tuː duː wɪð ðem./',
        'Tôi đã mua rất nhiều đồng hồ. Chúng ở trong một cái hộp chắc chắn. Thực lòng, tôi không biết phải làm gì với chúng.',
        'PARAGRAPH', 8),
       ('Tom lost his job at the shop. He was often wrong. His boss was not happy. It was a common problem.',
        '/audio/para/tom_lost_job.mp3',
        '/tɒm lɒst hɪz dʒɒb æt ðə ʃɒp. hiː wəz ˈɒfən rɒŋ. hɪz bɒs wəz nɒt ˈhæpi. ɪt wəz ə ˈkɒmən ˈprɒbləm./',
        'Tom bị mất việc ở cửa hàng. Anh ấy thường xuyên sai. Sếp của anh ấy không vui. Đó là một vấn đề phổ biến.',
        'PARAGRAPH', 8);

-- === ID 9: /ɔ:/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('all', '/audio/word/all.mp3', '/ɔːl/', 'tất cả', 'WORD', 9),
       ('ball', '/audio/word/ball.mp3', '/bɔːl/', 'quả bóng', 'WORD', 9),
       ('talk', '/audio/word/talk.mp3', '/tɔːk/', 'nói chuyện', 'WORD', 9),
       ('All balls are on the floor.', '/audio/sent/all_balls_floor.mp3', '/ɔːl bɔːlz ɑːr ɒn ðə flɔːr/',
        'Tất cả bóng đều ở trên sàn.', 'SENTENCE', 9),
       ('We talk all morning.', '/audio/sent/talk_all_morning.mp3', '/wiː tɔːk ɔːl ˈmɔːrnɪŋ/',
        'Chúng tôi nói chuyện cả sáng.', 'SENTENCE', 9),
       ('He saw a tall door.', '/audio/sent/saw_tall_door.mp3', '/hiː sɔː ə tɔːl dɔːr/',
        'Anh ấy thấy một cánh cửa cao.', 'SENTENCE', 9),
       ('Paul saw his daughter in the hall. She was drawing on the wall. He called her, "Stop drawing on the wall!"',
        '/audio/para/paul_daughter.mp3',
        '/pɔːl sɔː hɪz ˈdɔːtər ɪn ðə hɔːl. ʃiː wəz ˈdrɔːɪŋ ɒn ðə wɔːl. hiː kɔːld hɜːr, "stɒp ˈdrɔːɪŋ ɒn ðə wɔːl!"/',
        'Paul thấy con gái mình ở hành lang. Cô bé đang vẽ lên tường. Anh ấy gọi cô bé, "Dừng vẽ lên tường!"',
        'PARAGRAPH', 9),
       ('George bought a small horse. He calls it "Shorty". It''s always eating corn. He bought it at an auction.',
        '/audio/para/george_horse.mp3',
        '/dʒɔːrdʒ bɔːt ə smɔːl hɔːrs. hiː kɔːlz ɪt "ˈʃɔːrti". ɪts ˈɔːlweɪz ˈiːtɪŋ kɔːrn. hiː bɔːt ɪt æt ən ˈɔːkʃən./',
        'George đã mua một con ngựa nhỏ. Anh ấy gọi nó là "Shorty". Nó luôn ăn ngô. Anh ấy mua nó tại một buổi đấu giá.',
        'PARAGRAPH', 9),
       ('I woke up before dawn. I saw the autumn fog. It was all over the lawn. I thought I should call my boss.',
        '/audio/para/before_dawn.mp3',
        '/aɪ wəʊk ʌp bɪˈfɔːr dɔːn. aɪ sɔː ðiː ˈɔːtəm fɒɡ. ɪt wəz ɔːl ˈəʊvər ðə lɔːn. aɪ θɔːt aɪ ʃʊd kɔːl maɪ bɒs./',
        'Tôi thức dậy trước bình minh. Tôi thấy sương mù mùa thu. Nó ở khắp bãi cỏ. Tôi nghĩ mình nên gọi cho sếp.',
        'PARAGRAPH', 9);

-- === ID 10: /ʌ/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('cup', '/audio/word/cup.mp3', '/kʌp/', 'cái cốc', 'WORD', 10),
       ('sun', '/audio/word/sun.mp3', '/sʌn/', 'mặt trời', 'WORD', 10),
       ('love', '/audio/word/love.mp3', '/lʌv/', 'yêu', 'WORD', 10),
       ('I love my mother.', '/audio/sent/love_my_mother.mp3', '/aɪ lʌv maɪ ˈmʌðər/', 'Tôi yêu mẹ tôi.', 'SENTENCE',
        10),
       ('The sun is up.', '/audio/sent/sun_is_up.mp3', '/ðə sʌn ɪz ʌp/', 'Mặt trời đã lên.', 'SENTENCE', 10),
       ('Put the cup under the bus.', '/audio/sent/cup_under_bus.mp3', '/pʊt ðə kʌp ˈʌndər ðə bʌs/',
        'Đặt cái cốc dưới xe buýt.', 'SENTENCE', 10),
       ('My mother and my brother come for lunch. They love my cooking. Today, we have curry and some nuts. It''s fun.',
        '/audio/para/mother_brother_lunch.mp3',
        '/maɪ ˈmʌðər ænd maɪ ˈbrʌðər kʌm fər lʌntʃ. ðeɪ lʌv maɪ ˈkʊkɪŋ. təˈdeɪ, wiː hæv ˈkʌri ænd səm nʌts. ɪts fʌn./',
        'Mẹ và anh trai tôi đến ăn trưa. Họ thích món tôi nấu. Hôm nay, chúng tôi có cà ri và một ít hạt. Thật là vui.',
        'PARAGRAPH', 10),
       ('I have a lovely brunch under the sun. Nothing is better. I have a cup of tea and a bun. My cousin is coming.',
        '/audio/para/lovely_brunch.mp3',
        '/aɪ hæv ə ˈlʌvli brʌntʃ ˈʌndər ðə sʌn. ˈnʌθɪŋ ɪz ˈbetər. aɪ hæv ə kʌp əv tiː ænd ə bʌn. maɪ ˈkʌzən ɪz ˈkʌmɪŋ./',
        'Tôi có một bữa nửa buổi đáng yêu dưới ánh mặt trời. Không có gì tốt hơn. Tôi có một tách trà và một cái bánh. Anh họ tôi đang đến.',
        'PARAGRAPH', 10),
       ('He won a ton of money. He is so lucky. Now he has enough money to study in London for a month.',
        '/audio/para/won_ton_of_money.mp3',
        '/hiː wʌn ə tʌn əv ˈmʌni. hiː ɪz səʊ ˈlʌki. naʊ hiː hæz ɪˈnʌf ˈmʌni tuː ˈstʌdi ɪn ˈlʌndən fər ə mʌnθ./',
        'Anh ấy đã thắng một tấn tiền. Anh ấy thật may mắn. Bây giờ anh ấy có đủ tiền để học ở London trong một tháng.',
        'PARAGRAPH', 10);

-- === ID 11: /ɑ:/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('car', '/audio/word/car.mp3', '/kɑːr/', 'xe hơi', 'WORD', 11),
       ('father', '/audio/word/father.mp3', '/ˈfɑːðər/', 'bố', 'WORD', 11),
       ('park', '/audio/word/park.mp3', '/pɑːrk/', 'công viên', 'WORD', 11),
       ('My father parks the car.', '/audio/sent/father_parks_car.mp3', '/maɪ ˈfɑːðər pɑːrks ðə kɑːr/', 'Bố tôi đỗ xe.',
        'SENTENCE', 11),
       ('It''s a large park.', '/audio/sent/large_park.mp3', '/ɪts ə lɑːrdʒ pɑːrk/', 'Đó là một công viên rộng.',
        'SENTENCE', 11),
       ('I can''t answer.', '/audio/sent/cant_answer.mp3', '/aɪ kɑːnt ˈænsər/', 'Tôi không thể trả lời.', 'SENTENCE',
        11),
       ('My father and my partner are in the garden. They are planting a large plant. It''s hard work. After that, they will go to the bar.',
        '/audio/para/father_partner_garden.mp3',
        '/maɪ ˈfɑːðər ænd maɪ ˈpɑːrtnər ɑːr ɪn ðə ˈɡɑːrdən. ðeɪ ɑːr ˈplæntɪŋ ə lɑːrdʒ plænt. ɪts hɑːrd wɜːrk. ˈæftər ðæt, ðeɪ wɪl ɡəʊ tuː ðə bɑːr./',
        'Bố tôi và cộng sự của tôi đang ở trong vườn. Họ đang trồng một cái cây lớn. Đó là công việc vất vả. Sau đó, họ sẽ đến quán bar.',
        'PARAGRAPH', 11),
       ('I can''t find my car keys. I think I left them in the staff room. It''s very dark in that part of the building.',
        '/audio/para/cant_find_keys.mp3',
        '/aɪ kɑːnt faɪnd maɪ kɑːr kiːz. aɪ θɪŋk aɪ left ðem ɪn ðə stæf ruːm. ɪts ˈveri dɑːrk ɪn ðæt pɑːrt əv ðə ˈbɪldɪŋ./',
        'Tôi không thể tìm thấy chìa khóa xe. Tôi nghĩ mình đã để chúng trong phòng nhân viên. Rất tối ở khu vực đó của tòa nhà.',
        'PARAGRAPH', 11),
       ('We are starting a new art class. My master is a smart artist. He taught us how to draw a heart.',
        '/audio/para/art_class.mp3',
        '/wiː ɑːr ˈstɑːrtɪŋ ə njuː ɑːrt klæs. maɪ ˈmæstər ɪz ə smɑːrt ˈɑːrtɪst. hiː tɔːt ʌs haʊ tuː drɔː ə hɑːrt./',
        'Chúng tôi đang bắt đầu một lớp học nghệ thuật mới. Thầy của tôi là một nghệ sĩ thông minh. Ông ấy dạy chúng tôi cách vẽ một trái tim.',
        'PARAGRAPH', 11);

-- === ID 12: /æ/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('cat', '/audio/word/cat.mp3', '/kæt/', 'con mèo', 'WORD', 12),
       ('hat', '/audio/word/hat.mp3', '/hæt/', 'cái mũ', 'WORD', 12),
       ('apple', '/audio/word/apple.mp3', '/ˈæpəl/', 'quả táo', 'WORD', 12),
       ('The fat cat sat on the mat.', '/audio/sent/fat_cat_mat.mp3', '/ðə fæt kæt sæt ɒn ðə mæt/',
        'Con mèo béo ngồi trên thảm.', 'SENTENCE', 12),
       ('I have a black bag.', '/audio/sent/black_bag.mp3', '/aɪ hæv ə blæk bæɡ/', 'Tôi có một cái túi đen.',
        'SENTENCE', 12),
       ('That''s a bad plan.', '/audio/sent/bad_plan.mp3', '/ðæts ə bæd plæn/', 'Đó là một kế hoạch tồi.', 'SENTENCE',
        12),
       ('Dan has a black cat. The cat is very fat. It sat on his hat. Dan was not happy about that.',
        '/audio/para/dan_black_cat.mp3',
        '/dæn hæz ə blæk kæt. ðə kæt ɪz ˈveri fæt. ɪt sæt ɒn hɪz hæt. dæn wəz nɒt ˈhæpi əˈbaʊt ðæt./',
        'Dan có một con mèo đen. Con mèo rất béo. Nó ngồi lên mũ của anh ấy. Dan không vui về điều đó.', 'PARAGRAPH',
        12),
       ('I am planning to travel. I have packed my bag. I have a map and a camera. I am ready for an adventure.',
        '/audio/para/planning_travel.mp3',
        '/aɪ æm ˈplænɪŋ tuː ˈtrævəl. aɪ hæv pækt maɪ bæɡ. aɪ hæv ə mæp ænd ə ˈkæmərə. aɪ æm ˈredi fər ən ædˈventʃər./',
        'Tôi đang lên kế hoạch đi du lịch. Tôi đã đóng gói túi của mình. Tôi có một bản đồ và một máy ảnh. Tôi đã sẵn sàng cho một cuộc phiêu lưu.',
        'PARAGRAPH', 12),
       ('The man ran after the taxi. He was carrying a heavy bag. He looked very sad. He had a map in his hand.',
        '/audio/para/man_ran_taxi.mp3',
        '/ðə mæn ræn ˈæftər ðə ˈtæksi. hiː wəz ˈkæriɪŋ ə ˈhevi bæɡ. hiː lʊkt ˈveri sæd. hiː hæd ə mæp ɪn hɪz hænd./',
        'Người đàn ông chạy theo taxi. Anh ta đang mang một cái túi nặng. Anh ta trông rất buồn. Anh ta có một bản đồ trong tay.',
        'PARAGRAPH', 12);

-- === ID 13: /ɪə/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('here', '/audio/word/here.mp3', '/hɪər/', 'ở đây', 'WORD', 13),
       ('near', '/audio/word/near.mp3', '/nɪər/', 'gần', 'WORD', 13),
       ('year', '/audio/word/year.mp3', '/jɪər/', 'năm', 'WORD', 13),
       ('Are we near the theater?', '/audio/sent/near_theater.mp3', '/ɑːr wiː nɪər ðə ˈθɪətər/',
        'Chúng ta có gần rạp hát không?', 'SENTENCE', 13),
       ('He is here for a year.', '/audio/sent/here_for_year.mp3', '/hiː ɪz hɪər fɔːr ə jɪər/', 'Anh ấy ở đây một năm.',
        'SENTENCE', 13),
       ('I fear I can''t hear clearly.', '/audio/sent/fear_hear_clearly.mp3', '/aɪ fɪər aɪ kɑːnt hɪər ˈklɪərli/',
        'Tôi e là tôi không thể nghe rõ.', 'SENTENCE', 13),
       ('We are here, near the pier. It is clear that the atmosphere here is great. We come here every year.',
        '/audio/para/here_near_pier.mp3',
        '/wiː ɑːr hɪər, nɪər ðə pɪər. ɪt ɪz klɪər ðæt ðiː ˈætməsfɪər hɪər ɪz ɡreɪt. wiː kʌm hɪər ˈevri jɪər./',
        'Chúng tôi ở đây, gần bến tàu. Rõ ràng là không khí ở đây rất tuyệt. Chúng tôi đến đây hàng năm.', 'PARAGRAPH',
        13),
       ('My dear friend, I fear I have bad news. The engineer who lives near here has disappeared.',
        '/audio/para/dear_friend_fear.mp3',
        '/maɪ dɪər frend, aɪ fɪər aɪ hæv bæd njuːz. ðiː ˌendʒɪˈnɪər huː lɪvz nɪər hɪər hæz ˌdɪsəˈpɪərd./',
        'Bạn thân mến, tôi e là tôi có tin xấu. Vị kỹ sư sống gần đây đã biến mất.', 'PARAGRAPH', 13),
       ('Here is a glass of beer. Cheers to the new year! We really need to be more sincere.',
        '/audio/para/beer_cheers_year.mp3',
        '/hɪər ɪz ə ɡlɑːs əv bɪər. tʃɪərz tuː ðə njuː jɪər! wiː ˈriːəli niːd tuː biː mɔːr sɪnˈsɪər./',
        'Đây là một cốc bia. Chúc mừng năm mới! Chúng ta thực sự cần phải chân thành hơn.', 'PARAGRAPH', 13);

-- === ID 14: /eə/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('where', '/audio/word/where.mp3', '/weər/', 'ở đâu', 'WORD', 14),
       ('air', '/audio/word/air.mp3', '/eər/', 'không khí', 'WORD', 14),
       ('chair', '/audio/word/chair.mp3', '/tʃeər/', 'cái ghế', 'WORD', 14),
       ('Where is my hairbrush?', '/audio/sent/where_hairbrush.mp3', '/weər ɪz maɪ ˈheərbrʌʃ/', 'Lược của tôi đâu?',
        'SENTENCE', 14),
       ('Look at the airplane in the air.', '/audio/sent/airplane_air.mp3', '/lʊk æt ðə ˈeərpleɪn ɪn ðiː eər/',
        'Nhìn máy bay trên trời kìa.', 'SENTENCE', 14),
       ('Please take care of the chair.', '/audio/sent/care_of_chair.mp3', '/pliːz teɪk keər ʌv ðə tʃeər/',
        'Xin hãy giữ gìn cái ghế.', 'SENTENCE', 14),
       ('Mary, where is your hairbrush? It''s over there, on the chair. Be careful, don''t drop it.',
        '/audio/para/mary_hairbrush.mp3',
        '/ˈmeəri, weər ɪz jɔːr ˈheərbrʌʃ? ɪts ˈəʊvər ðeər, ɒn ðə tʃeər. biː ˈkeərfəl, dəʊnt drɒp ɪt./',
        'Mary, lược của bạn đâu? Nó ở đằng kia, trên ghế. Cẩn thận, đừng làm rơi nó.', 'PARAGRAPH', 14),
       ('They share the air. They don''t care about the pair of bears staring at them.',
        '/audio/para/share_air_bears.mp3',
        '/ðeɪ ʃeər ðiː eər. ðeɪ dəʊnt keər əˈbaʊt ðə peər əv beərz ˈsteərɪŋ æt ðem./',
        'Họ hít thở chung không khí. Họ không quan tâm đến cặp gấu đang nhìn chằm chằm vào họ.', 'PARAGRAPH', 14),
       ('The fair-haired man repaired the broken chair. He is a careful repairman. He wears a pair of gloves.',
        '/audio/para/fair_haired_repairman.mp3',
        '/ðə feər-heərd mæn rɪˈpeərd ðə ˈbrəʊkən tʃeər. hiː ɪz ə ˈkeərfəl rɪˈpeərmæn. hiː weərz ə peər əv ɡlʌvz./',
        'Người đàn ông tóc vàng đã sửa chiếc ghế bị hỏng. Anh ấy là một thợ sửa chữa cẩn thận. Anh ấy đeo một đôi găng tay.',
        'PARAGRAPH', 14);

-- === ID 15: /eɪ/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('day', '/audio/word/day.mp3', '/deɪ/', 'ngày', 'WORD', 15),
       ('rain', '/audio/word/rain.mp3', '/reɪn/', 'mưa', 'WORD', 15),
       ('great', '/audio/word/great.mp3', '/ɡreɪt/', 'tuyệt vời', 'WORD', 15),
       ('It''s a great day today.', '/audio/sent/great_day_today.mp3', '/ɪts ə ɡreɪt deɪ təˈdeɪ/',
        'Hôm nay là một ngày tuyệt vời.', 'SENTENCE', 15),
       ('The rain in Spain stays mainly in the plain.', '/audio/sent/rain_in_spain.mp3',
        '/ðə reɪn ɪn speɪn steɪz ˈmeɪnli ɪn ðə pleɪn/', 'Mưa ở Tây Ban Nha chủ yếu ở đồng bằng.', 'SENTENCE', 15),
       ('They came late for the train.', '/audio/sent/came_late_train.mp3', '/ðeɪ keɪm leɪt fɔːr ðə treɪn/',
        'Họ đến muộn tàu.', 'SENTENCE', 15),
       ('Today is a great day. We are planning to play a game. We will wait for the rain to stop. We came to the station late.',
        '/audio/para/great_day_game.mp3',
        '/təˈdeɪ ɪz ə ɡreɪt deɪ. wiː ɑːr ˈplænɪŋ tuː pleɪ ə ɡeɪm. wiː wɪl weɪt fər ðə reɪn tuː stɒp. wiː keɪm tuː ðə ˈsteɪʃən leɪt./',
        'Hôm nay là một ngày tuyệt vời. Chúng tôi đang lên kế hoạch chơi một trò chơi. Chúng tôi sẽ đợi mưa tạnh. Chúng tôi đã đến ga muộn.',
        'PARAGRAPH', 15),
       ('Jane came late. She missed the train. Her face was pale. She explained the delay. It was the same explanation as yesterday.',
        '/audio/para/jane_came_late.mp3',
        '/dʒeɪn keɪm leɪt. ʃiː mɪst ðə treɪn. hər feɪs wəz peɪl. ʃiː ɪkˈspleɪnd ðə dɪˈleɪ. ɪt wəz ðə seɪm ˌekspləˈneɪʃən æz ˈjestərdeɪ./',
        'Jane đến muộn. Cô ấy bị lỡ tàu. Mặt cô ấy tái nhợt. Cô ấy đã giải thích sự chậm trễ. Đó cũng là lời giải thích tương tự như ngày hôm qua.',
        'PARAGRAPH', 15),
       ('The main aim is to make a change. We cannot stay the same. We must break the chains and change our fate.',
        '/audio/para/main_aim_change.mp3',
        '/ðə meɪn eɪm ɪz tuː meɪk ə tʃeɪndʒ. wiː ˈkænɒt steɪ ðə seɪm. wiː mʌst breɪk ðə tʃeɪnz ænd tʃeɪndʒ aʊər feɪt./',
        'Mục tiêu chính là tạo ra sự thay đổi. Chúng ta không thể giữ nguyên. Chúng ta phải phá vỡ xiềng xích và thay đổi số phận của mình.',
        'PARAGRAPH', 15);

-- === ID 16: /ɔɪ/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('boy', '/audio/word/boy.mp3', '/bɔɪ/', 'cậu bé', 'WORD', 16),
       ('toy', '/audio/word/toy.mp3', '/tɔɪ/', 'đồ chơi', 'WORD', 16),
       ('voice', '/audio/word/voice.mp3', '/vɔɪs/', 'giọng nói', 'WORD', 16),
       ('The boy''s voice is noisy.', '/audio/sent/boy_voice_noisy.mp3', '/ðə bɔɪz vɔɪs ɪz ˈnɔɪzi/',
        'Giọng của cậu bé ồn ào.', 'SENTENCE', 16),
       ('He enjoys playing with toys.', '/audio/sent/enjoys_playing_toys.mp3', '/hiː ɪnˈdʒɔɪz ˈpleɪɪŋ wɪð tɔɪz/',
        'Anh ấy thích chơi với đồ chơi.', 'SENTENCE', 16),
       ('The coin is made of alloy.', '/audio/sent/coin_alloy.mp3', '/ðə kɔɪn ɪz meɪd ʌv ˈælɔɪ/',
        'Đồng xu được làm bằng hợp kim.', 'SENTENCE', 16),
       ('The noisy boy enjoys his new toy. It''s a toy soldier. He pointed his finger and shouted with joy.',
        '/audio/para/noisy_boy_toy.mp3',
        '/ðə ˈnɔɪzi bɔɪ ɪnˈdʒɔɪz hɪz njuː tɔɪ. ɪts ə tɔɪ ˈsəʊldʒər. hiː ˈpɔɪntɪd hɪz ˈfɪŋɡər ænd ˈʃaʊtɪd wɪð dʒɔɪ./',
        'Cậu bé ồn ào thích món đồ chơi mới của mình. Đó là một người lính đồ chơi. Cậu bé chỉ tay và reo hò vui sướng.',
        'PARAGRAPH', 16),
       ('I have no choice but to use my voice. The boiling oil is making a terrible noise. Please avoid it.',
        '/audio/para/choice_voice_noise.mp3',
        '/aɪ hæv nəʊ tʃɔɪs bʌt tuː juːz maɪ vɔɪs. ðə ˈbɔɪlɪŋ ɔɪl ɪz ˈmeɪkɪŋ ə ˈterəbəl nɔɪz. pliːz əˈvɔɪd ɪt./',
        'Tôi không có lựa chọn nào khác ngoài việc sử dụng giọng nói của mình. Dầu sôi đang tạo ra tiếng ồn khủng khiếp. Xin hãy tránh xa nó.',
        'PARAGRAPH', 16),
       ('The royal convoy was appointed to join the voyage. The boy with the loyal dog was overjoyed.',
        '/audio/para/royal_voyage.mp3',
        '/ðə ˈrɔɪəl ˈkɒnvɔɪ wəz əˈpɔɪntɪd tuː dʒɔɪn ðə ˈvɔɪɪdʒ. ðə bɔɪ wɪð ðə ˈlɔɪəl dɒɡ wəz ˌəʊvərˈdʒɔɪd./',
        'Đoàn xe hoàng gia được chỉ định tham gia chuyến hải trình. Cậu bé với con chó trung thành đã vô cùng vui sướng.',
        'PARAGRAPH', 16);

-- === ID 17: /aɪ/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('my', '/audio/word/my.mp3', '/maɪ/', 'của tôi', 'WORD', 17),
       ('time', '/audio/word/time.mp3', '/taɪm/', 'thời gian', 'WORD', 17),
       ('high', '/audio/word/high.mp3', '/haɪ/', 'cao', 'WORD', 17),
       ('My new bike is white.', '/audio/sent/my_bike_white.mp3', '/maɪ njuː baɪk ɪz waɪt/',
        'Chiếc xe đạp mới của tôi màu trắng.', 'SENTENCE', 17),
       ('I like to fly high in the sky.', '/audio/sent/fly_high_sky.mp3', '/aɪ laɪk tuː flaɪ haɪ ɪn ðə skaɪ/',
        'Tôi thích bay cao trên trời.', 'SENTENCE', 17),
       ('It''s time to say goodbye.', '/audio/sent/time_say_goodbye.mp3', '/ɪts taɪm tuː seɪ ɡʊdˈbaɪ/',
        'Đã đến lúc nói lời tạm biệt.', 'SENTENCE', 17),
       ('I like to ride my bike at night. The sky is bright with moonlight. It''s my favorite time.',
        '/audio/para/ride_bike_night.mp3',
        '/aɪ laɪk tuː raɪd maɪ baɪk æt naɪt. ðə skaɪ ɪz braɪt wɪð ˈmuːnlaɪt. ɪts maɪ ˈfeɪvərɪt taɪm./',
        'Tôi thích đạp xe vào ban đêm. Bầu trời sáng dưới ánh trăng. Đó là thời gian yêu thích của tôi.', 'PARAGRAPH',
        17),
       ('Why don''t you try to find the right size? I think this one is fine. It''s high quality and the price is nice.',
        '/audio/para/try_find_right_size.mp3',
        '/waɪ dəʊnt juː traɪ tuː faɪnd ðə raɪt saɪz? aɪ θɪŋk ðɪs wʌn ɪz faɪn. ɪts haɪ ˈkwɒləti ænd ðə praɪs ɪz naɪs./',
        'Tại sao bạn không thử tìm kích cỡ phù hợp? Tôi nghĩ cái này ổn. Nó chất lượng cao và giá cả phải chăng.',
        'PARAGRAPH', 17),
       ('My client arrived on time. He is a nice guy. He likes to drink white wine and eat apple pie.',
        '/audio/para/client_arrived_time.mp3',
        '/maɪ ˈklaɪənt əˈraɪvd ɒn taɪm. hiː ɪz ə naɪs ɡaɪ. hiː laɪks tuː drɪŋk waɪt waɪn ænd iːt ˈæpəl paɪ./',
        'Khách hàng của tôi đến đúng giờ. Anh ấy là một chàng trai tốt. Anh ấy thích uống rượu vang trắng và ăn bánh táo.',
        'PARAGRAPH', 17);

-- === ID 18: /əʊ/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('go', '/audio/word/go.mp3', '/ɡəʊ/', 'đi', 'WORD', 18),
       ('home', '/audio/word/home.mp3', '/həʊm/', 'nhà', 'WORD', 18),
       ('slow', '/audio/word/slow.mp3', '/sləʊ/', 'chậm', 'WORD', 18),
       ('I don''t know where to go.', '/audio/sent/dont_know_where_go.mp3', '/aɪ dəʊnt nəʊ weər tuː ɡəʊ/',
        'Tôi không biết đi đâu.', 'SENTENCE', 18),
       ('He spoke in a low, slow voice.', '/audio/sent/low_slow_voice.mp3', '/hiː spəʊk ɪn ə ləʊ sləʊ vɔɪs/',
        'Anh ấy nói bằng giọng trầm, chậm.', 'SENTENCE', 18),
       ('My home has old windows.', '/audio/sent/home_old_windows.mp3', '/maɪ həʊm hæz əʊld ˈwɪndəʊz/',
        'Nhà tôi có cửa sổ cũ.', 'SENTENCE', 18),
       ('I don''t know where to go. I want to go home. The road is full of snow. I have to go slow.',
        '/audio/para/go_home_snow_slow.mp3',
        '/aɪ dəʊnt nəʊ weər tuː ɡəʊ. aɪ wɒnt tuː ɡəʊ həʊm. ðə rəʊd ɪz fʊl əv snəʊ. aɪ hæv tuː ɡəʊ sləʊ./',
        'Tôi không biết đi đâu. Tôi muốn về nhà. Đường đầy tuyết. Tôi phải đi chậm.', 'PARAGRAPH', 18),
       ('Joe has a broken bone in his toe. He is lying on the sofa. He hopes the pain will go.',
        '/audio/para/joe_broken_bone.mp3',
        '/dʒəʊ hæz ə ˈbrəʊkən bəʊn ɪn hɪz təʊ. hiː ɪz ˈlaɪɪŋ ɒn ðə ˈsəʊfə. hiː həʊps ðə peɪn wɪl ɡəʊ./',
        'Joe bị gãy xương ngón chân. Anh ấy đang nằm trên ghế sofa. Anh ấy hy vọng cơn đau sẽ qua đi.', 'PARAGRAPH',
        18),
       ('Don''t go so fast. The boat is old and slow. We need to row over the ocean. I hope you know.',
        '/audio/para/dont_go_so_fast.mp3',
        '/dəʊnt ɡəʊ səʊ fæst. ðə bəʊt ɪz əʊld ænd sləʊ. wiː niːd tuː rəʊ ˈəʊvər ðiː ˈəʊʃən. aɪ həʊp juː nəʊ./',
        'Đừng đi nhanh quá. Con thuyền cũ và chậm. Chúng ta cần chèo qua đại dương. Tôi hy vọng bạn biết.', 'PARAGRAPH',
        18);

-- === ID 19: /aʊ/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('now', '/audio/word/now.mp3', '/naʊ/', 'bây giờ', 'WORD', 19),
       ('how', '/audio/word/how.mp3', '/haʊ/', 'như thế nào', 'WORD', 19),
       ('down', '/audio/word/down.mp3', '/daʊn/', 'xuống', 'WORD', 19),
       ('How is the weather now?', '/audio/sent/how_weather_now.mp3', '/haʊ ɪz ðə ˈweðər naʊ/',
        'Thời tiết bây giờ thế nào?', 'SENTENCE', 19),
       ('The brown cow is sitting down.', '/audio/sent/brown_cow_down.mp3', '/ðə braʊn kaʊ ɪz ˈsɪtɪŋ daʊn/',
        'Con bò nâu đang ngồi.', 'SENTENCE', 19),
       ('I found my mouse.', '/audio/sent/found_my_mouse.mp3', '/aɪ faʊnd maɪ maʊs/',
        'Tôi đã tìm thấy con chuột của mình.', 'SENTENCE', 19),
       ('How can we go downtown now? The town is crowded. There are people all around.',
        '/audio/para/how_go_downtown_now.mp3',
        '/haʊ kæn wiː ɡəʊ ˈdaʊntaʊn naʊ? ðə taʊn ɪz ˈkraʊdɪd. ðər ɑːr ˈpiːpəl ɔːl əˈraʊnd./',
        'Làm thế nào chúng ta có thể xuống trung tâm thành phố bây giờ? Thị trấn đông đúc. Có mọi người ở khắp mọi nơi.',
        'PARAGRAPH', 19),
       ('The brown mouse ran around the house. We found it under the couch. Now it''s out.',
        '/audio/para/brown_mouse_around_house.mp3',
        '/ðə braʊn maʊs ræn əˈraʊnd ðə haʊs. wiː faʊnd ɪt ˈʌndər ðə kaʊtʃ. naʊ ɪts aʊt./',
        'Con chuột nâu chạy quanh nhà. Chúng tôi tìm thấy nó dưới ghế sofa. Bây giờ nó đã ra ngoài.', 'PARAGRAPH', 19),
       ('Our house is down the south road. Around the house, there are beautiful flowers. We are so proud of our house.',
        '/audio/para/our_house_down_south.mp3',
        '/aʊər haʊs ɪz daʊn ðə saʊθ rəʊd. əˈraʊnd ðə haʊs, ðər ɑːr ˈbjuːtɪfəl ˈflaʊərz. wiː ɑːr səʊ praʊd əv aʊər haʊs./',
        'Nhà của chúng tôi ở cuối con đường phía nam. Xung quanh nhà có rất nhiều hoa đẹp. Chúng tôi rất tự hào về ngôi nhà của mình.',
        'PARAGRAPH', 19);

-- === ID 20: /ʊə/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('tour', '/audio/word/tour.mp3', '/tʊər/', 'chuyến du lịch', 'WORD', 20),
       ('poor', '/audio/word/poor.mp3', '/pʊər/', 'nghèo', 'WORD', 20),
       ('sure', '/audio/word/sure.mp3', '/ʃʊər/', 'chắc chắn', 'WORD', 20),
       ('Are you sure he is a tourist?', '/audio/sent/sure_he_is_tourist.mp3', '/ɑːr juː ʃʊər hiː ɪz ə ˈtʊərɪst/',
        'Bạn có chắc anh ấy là khách du lịch không?', 'SENTENCE', 20),
       ('The poor man is on a tour.', '/audio/sent/poor_man_on_tour.mp3', '/ðə pʊər mæn ɪz ɒn ə tʊər/',
        'Người đàn ông tội nghiệp đang đi du lịch.', 'SENTENCE', 20),
       ('We need to cure the patient.', '/audio/sent/need_to_cure.mp3', '/wiː niːd tuː kjʊər ðə ˈpeɪʃənt/',
        'Chúng ta cần chữa bệnh cho bệnh nhân.', 'SENTENCE', 20),
       ('The tourist is not sure about the tour. He is looking for the brochure. He seems poor.',
        '/audio/para/tourist_not_sure.mp3',
        '/ðə ˈtʊərɪst ɪz nɒt ʃʊər əˈbaʊt ðə tʊər. hiː ɪz ˈlʊkɪŋ fər ðə ˈbrəʊʃər. hiː siːmz pʊər./',
        'Du khách không chắc chắn về chuyến tham quan. Anh ta đang tìm tờ rơi. Anh ta có vẻ nghèo.', 'PARAGRAPH', 20),
       ('During the tour, we saw a moor. The guide was not very good, to be sure. It was a poor experience.',
        '/audio/para/during_the_tour.mp3',
        '/ˈdjʊərɪŋ ðə tʊər, wiː sɔː ə mʊər. ðə ɡaɪd wəz nɒt ˈveri ɡʊd, tuː biː ʃʊər. ɪt wəz ə pʊər ɪkˈspɪəriəns./',
        'Trong suốt chuyến tham quan, chúng tôi đã thấy một đồng hoang. Người hướng dẫn không giỏi lắm, chắc chắn là vậy. Đó là một trải nghiệm tồi tệ.',
        'PARAGRAPH', 20),
       ('He is a curious tourist. He is looking for a cure. He is sure he will find it in Europe.',
        '/audio/para/curious_tourist_cure.mp3',
        '/hiː ɪz ə ˈkjʊəriəs ˈtʊərɪst. hiː ɪz ˈlʊkɪŋ fər ə kjʊər. hiː ɪz ʃʊər hiː wɪl faɪnd ɪt ɪn ˈjʊərəp./',
        'Anh ấy là một du khách tò mò. Anh ấy đang tìm kiếm một phương pháp chữa bệnh. Anh ấy chắc chắn mình sẽ tìm thấy nó ở châu Âu.',
        'PARAGRAPH', 20);

-- === ID 21: /p/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('pen', '/audio/word/pen.mp3', '/pen/', 'cái bút', 'WORD', 21),
       ('paper', '/audio/word/paper.mp3', '/ˈpeɪpər/', 'giấy', 'WORD', 21),
       ('stop', '/audio/word/stop.mp3', '/stɒp/', 'dừng lại', 'WORD', 21),
       ('Please stop playing.', '/audio/sent/please_stop_playing.mp3', '/pliːz stɒp ˈpleɪɪŋ/', 'Làm ơn dừng chơi.',
        'SENTENCE', 21),
       ('Put the pen on the paper.', '/audio/sent/pen_on_paper.mp3', '/pʊt ðə pen ɒn ðə ˈpeɪpər/', 'Đặt bút lên giấy.',
        'SENTENCE', 21),
       ('Peter picked a pack of pickled peppers.', '/audio/sent/peter_picked_peppers.mp3',
        '/ˈpiːtər pɪkt ə pæk ʌv ˈpɪkəld ˈpepərz/', 'Peter đã nhặt một gói ớt ngâm.', 'SENTENCE', 21),
       ('Peter, please stop. Put the pen on the paper. We need to prepare a proper plan for the party.',
        '/audio/para/peter_stop_pen_paper.mp3',
        '/ˈpiːtər, pliːz stɒp. pʊt ðə pen ɒn ðə ˈpeɪpər. wiː niːd tuː prɪˈpeər ə ˈprɒpər plæn fər ðə ˈpɑːrti./',
        'Peter, làm ơn dừng lại. Đặt bút lên giấy. Chúng ta cần chuẩn bị một kế hoạch phù hợp cho bữa tiệc.',
        'PARAGRAPH', 21),
       ('I have a big problem. My passport is missing. Perhaps I dropped it at the stop. I need to report it.',
        '/audio/para/problem_passport_dropped.mp3',
        '/aɪ hæv ə bɪɡ ˈprɒbləm. maɪ ˈpɑːspɔːrt ɪz ˈmɪsɪŋ. pərˈhæps aɪ drɒpt ɪt æt ðə stɒp. aɪ niːd tuː rɪˈpɔːrt ɪt./',
        'Tôi có một vấn đề lớn. Hộ chiếu của tôi bị mất. Có lẽ tôi đã làm rơi nó ở trạm dừng. Tôi cần phải báo cáo nó.',
        'PARAGRAPH', 21),
       ('People prefer to park their private property here. It''s a popular spot. Please pay before you park.',
        '/audio/para/people_prefer_park.mp3',
        '/ˈpiːpəl prɪˈfɜːr tuː pɑːrk ðeər ˈpraɪvət ˈprɒpərti hɪər. ɪts ə ˈpɒpjələr spɒt. pliːz peɪ bɪˈfɔːr juː pɑːrk./',
        'Mọi người thích đỗ tài sản riêng của họ ở đây. Đó là một điểm phổ biến. Vui lòng thanh toán trước khi bạn đỗ xe.',
        'PARAGRAPH', 21);

-- === ID 22: /b/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('book', '/audio/word/book.mp3', '/bʊk/', 'quyển sách', 'WORD', 22),
       ('boy', '/audio/word/boy.mp3', '/bɔɪ/', 'cậu bé', 'WORD', 22),
       ('big', '/audio/word/big.mp3', '/bɪɡ/', 'to', 'WORD', 22),
       ('The big boy bought a book.', '/audio/sent/big_boy_bought_book.mp3', '/ðə bɪɡ bɔɪ bɔːt ə bʊk/',
        'Cậu bé lớn đã mua một cuốn sách.', 'SENTENCE', 22),
       ('Bob has a big blue ball.', '/audio/sent/bob_big_blue_ball.mp3', '/bɒb hæz ə bɪɡ bluː bɔːl/',
        'Bob có một quả bóng xanh lớn.', 'SENTENCE', 22),
       ('Bring the black bag.', '/audio/sent/bring_black_bag.mp3', '/brɪŋ ðə blæk bæɡ/', 'Mang cái túi đen.',
        'SENTENCE', 22),
       ('Bob bought a big book about bears. He is a brave boy. He loves big, black bears.',
        '/audio/para/bob_bought_big_book.mp3',
        '/bɒb bɔːt ə bɪɡ bʊk əˈbaʊt beərz. hiː ɪz ə breɪv bɔɪ. hiː lʌvz bɪɡ, blæk beərz./',
        'Bob đã mua một cuốn sách lớn về loài gấu. Anh ấy là một cậu bé dũng cảm. Anh ấy yêu những con gấu đen, to lớn.',
        'PARAGRAPH', 22),
       ('The baby is bouncing the blue ball. His big brother, Bill, is building a tower with blocks.',
        '/audio/para/baby_bouncing_ball.mp3',
        '/ðə ˈbeɪbi ɪz ˈbaʊnsɪŋ ðə bluː bɔːl. hɪz bɪɡ ˈbrʌðər, bɪl, ɪz ˈbɪldɪŋ ə ˈtaʊər wɪð blɒks./',
        'Em bé đang tung quả bóng xanh. Anh trai của bé, Bill, đang xây một tòa tháp bằng các khối.', 'PARAGRAPH', 22),
       ('Barbara baked brown bread for breakfast. Her brother brought back some butter. It was a big, beautiful breakfast.',
        '/audio/para/barbara_baked_bread.mp3',
        '/ˈbɑːrbərə beɪkt braʊn bred fər ˈbrekfəst. hər ˈbrʌðər brɔːt bæk səm ˈbʌtər. ɪt wəz ə bɪɡ, ˈbjuːtɪfəl ˈbrekfəst./',
        'Barbara đã nướng bánh mì nâu cho bữa sáng. Anh trai cô ấy mang về một ít bơ. Đó là một bữa sáng lớn, tuyệt đẹp.',
        'PARAGRAPH', 22);

-- === ID 23: /t/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('tea', '/audio/word/tea.mp3', '/tiː/', 'trà', 'WORD', 23),
       ('table', '/audio/word/table.mp3', '/ˈteɪbəl/', 'cái bàn', 'WORD', 23),
       ('cat', '/audio/word/cat.mp3', '/kæt/', 'con mèo', 'WORD', 23),
       ('The cat is on the table.', '/audio/sent/cat_on_table.mp3', '/ðə kæt ɪz ɒn ðə ˈteɪbəl/', 'Con mèo ở trên bàn.',
        'SENTENCE', 23),
       ('Tim took the ten o''clock train.', '/audio/sent/tim_took_ten_train.mp3', '/tɪm tʊk ðə ten əˈklɒk treɪn/',
        'Tim đã đi chuyến tàu lúc mười giờ.', 'SENTENCE', 23),
       ('What time is it?', '/audio/sent/what_time_is_it.mp3', '/wɒt taɪm ɪz ɪt/', 'Mấy giờ rồi?', 'SENTENCE', 23),
       ('Tim wants to drink tea. He is sitting at the table. His cat is trying to steal his toast.',
        '/audio/para/tim_wants_tea.mp3',
        '/tɪm wɒnts tuː drɪŋk tiː. hiː ɪz ˈsɪtɪŋ æt ðə ˈteɪbəl. hɪz kæt ɪz ˈtraɪɪŋ tuː stiːl hɪz təʊst./',
        'Tim muốn uống trà. Anh ấy đang ngồi ở bàn. Con mèo của anh ấy đang cố ăn trộm miếng bánh mì nướng của anh ấy.',
        'PARAGRAPH', 23),
       ('The teacher told the students to take their time. The test is difficult. They have to try their best.',
        '/audio/para/teacher_told_students.mp3',
        '/ðə ˈtiːtʃər təʊld ðə ˈstjuːdənts tuː teɪk ðeər taɪm. ðə test ɪz ˈdɪfɪkəlt. ðeɪ hæv tuː traɪ ðeər best./',
        'Giáo viên bảo học sinh cứ từ từ. Bài kiểm tra rất khó. Họ phải cố gắng hết sức.', 'PARAGRAPH', 23),
       ('I want to travel to Turkey. I need to get a ticket for the ten o''clock train tomorrow.',
        '/audio/para/travel_to_turkey.mp3',
        '/aɪ wɒnt tuː ˈtrævəl tuː ˈtɜːrki. aɪ niːd tuː ɡet ə ˈtɪkɪt fər ðə ten əˈklɒk treɪn təˈmɒrəʊ./',
        'Tôi muốn đi du lịch đến Thổ Nhĩ Kỳ. Tôi cần mua vé cho chuyến tàu mười giờ ngày mai.', 'PARAGRAPH', 23);

-- === ID 24: /d/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('dog', '/audio/word/dog.mp3', '/dɒɡ/', 'con chó', 'WORD', 24),
       ('day', '/audio/word/day.mp3', '/deɪ/', 'ngày', 'WORD', 24),
       ('bad', '/audio/word/bad.mp3', '/bæd/', 'tồi tệ', 'WORD', 24),
       ('The dog had a bad day.', '/audio/sent/dog_had_bad_day.mp3', '/ðə dɒɡ hæd ə bæd deɪ/',
        'Con chó đã có một ngày tồi tệ.', 'SENTENCE', 24),
       ('David did a good deed.', '/audio/sent/david_did_good_deed.mp3', '/ˈdeɪvɪd dɪd ə ɡʊd diːd/',
        'David đã làm một việc tốt.', 'SENTENCE', 24),
       ('Don''t be sad.', '/audio/sent/dont_be_sad.mp3', '/dəʊnt biː sæd/', 'Đừng buồn.', 'SENTENCE', 24),
       ('David''s dog is dark brown. He had a bad day. He dug a deep hole in the garden. David''s dad was mad.',
        '/audio/para/david_dog_dark.mp3',
        '/ˈdeɪvɪdz dɒɡ ɪz dɑːrk braʊn. hiː hæd ə bæd deɪ. hiː dʌɡ ə diːp həʊl ɪn ðə ˈɡɑːrdən. ˈdeɪvɪdz dæd wəz mæd./',
        'Con chó của David có màu nâu sẫm. Nó đã có một ngày tồi tệ. Nó đã đào một cái hố sâu trong vườn. Bố của David đã rất tức giận.',
        'PARAGRAPH', 24),
       ('Diana decided to dance all day. She is a dedicated dancer. She dreams of dancing in Madrid.',
        '/audio/para/diana_decided_dance.mp3',
        '/daɪˈænə dɪˈsaɪdɪd tuː dæns ɔːl deɪ. ʃiː ɪz ə ˈdedɪkeɪtɪd ˈdænsər. ʃiː driːmz əv ˈdænsɪŋ ɪn məˈdrɪd./',
        'Diana đã quyết định khiêu vũ cả ngày. Cô ấy là một vũ công tận tâm. Cô ấy mơ ước được khiêu vũ ở Madrid.',
        'PARAGRAPH', 24),
       ('What did you do today? I studied hard for my degree. It was a difficult day. I need a bed.',
        '/audio/para/what_did_you_do.mp3',
        '/wɒt dɪd juː duː təˈdeɪ? aɪ ˈstʌdɪd hɑːrd fər maɪ dɪˈɡriː. ɪt wəz ə ˈdɪfɪkəlt deɪ. aɪ niːd ə bed./',
        'Hôm nay bạn đã làm gì? Tôi đã học hành chăm chỉ để lấy bằng. Đó là một ngày khó khăn. Tôi cần một cái giường.',
        'PARAGRAPH', 24);

-- === ID 25: /t∫/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('chair', '/audio/word/chair.mp3', '/tʃeər/', 'cái ghế', 'WORD', 25),
       ('teacher', '/audio/word/teacher.mp3', '/ˈtiːtʃər/', 'giáo viên', 'WORD', 25),
       ('watch', '/audio/word/watch.mp3', '/wɒtʃ/', 'xem', 'WORD', 25),
       ('The teacher is sitting on the chair.', '/audio/sent/teacher_sitting_chair.mp3',
        '/ðə ˈtiːtʃər ɪz ˈsɪtɪŋ ɒn ðə tʃeər/', 'Giáo viên đang ngồi trên ghế.', 'SENTENCE', 25),
       ('I will watch the match.', '/audio/sent/watch_the_match.mp3', '/aɪ wɪl wɒtʃ ðə mætʃ/', 'Tôi sẽ xem trận đấu.',
        'SENTENCE', 25),
       ('Which chair do you choose?', '/audio/sent/which_chair_choose.mp3', '/wɪtʃ tʃeər duː juː tʃuːz/',
        'Bạn chọn cái ghế nào?', 'SENTENCE', 25),
       ('The teacher is in the kitchen. He is checking the children''s lunch. Each child has a sandwich and a cherry.',
        '/audio/para/teacher_kitchen_children.mp3',
        '/ðə ˈtiːtʃər ɪz ɪn ðə ˈkɪtʃɪn. hiː ɪz ˈtʃekɪŋ ðə ˈtʃɪldrənz lʌntʃ. iːtʃ tʃaɪld hæz ə ˈsænwɪdʒ ænd ə ˈtʃeri./',
        'Thầy giáo đang ở trong bếp. Thầy đang kiểm tra bữa trưa của bọn trẻ. Mỗi đứa trẻ có một cái bánh sandwich và một quả anh đào.',
        'PARAGRAPH', 25),
       ('Which watch do you choose? I choose the cheap one. The expensive one is too much.',
        '/audio/para/which_watch_choose.mp3',
        '/wɪtʃ wɒtʃ duː juː tʃuːz? aɪ tʃuːz ðə tʃiːp wʌn. ðiː ɪkˈspensɪv wʌn ɪz tuː mʌtʃ./',
        'Bạn chọn cái đồng hồ nào? Tôi chọn cái rẻ tiền. Cái đắt tiền thì quá đắt.', 'PARAGRAPH', 25),
       ('Charlie is a future champion. He practices chess matches every chance he gets. His coach is teaching him.',
        '/audio/para/charlie_future_champion.mp3',
        '/ˈtʃɑːrli ɪz ə ˈfjuːtʃər ˈtʃæmpiən. hiː ˈpræktɪsɪz tʃes ˈmætʃɪz ˈevri tʃæns hiː ɡets. hɪz kəʊtʃ ɪz ˈtiːtʃɪŋ hɪm./',
        'Charlie là một nhà vô địch tương lai. Cậu ấy luyện tập các trận cờ vua mỗi khi có cơ hội. Huấn luyện viên của cậu ấy đang dạy cậu ấy.',
        'PARAGRAPH', 25);

-- === ID 26: /dʒ/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('job', '/audio/word/job.mp3', '/dʒɒb/', 'công việc', 'WORD', 26),
       ('juice', '/audio/word/juice.mp3', '/dʒuːs/', 'nước ép', 'WORD', 26),
       ('large', '/audio/word/large.mp3', '/lɑːrdʒ/', 'rộng lớn', 'WORD', 26),
       ('He has a new job.', '/audio/sent/he_has_new_job.mp3', '/hiː hæz ə njuː dʒɒb/', 'Anh ấy có công việc mới.',
        'SENTENCE', 26),
       ('I like orange juice.', '/audio/sent/i_like_orange_juice.mp3', '/aɪ laɪk ˈɒrɪndʒ dʒuːs/',
        'Tôi thích nước cam ép.', 'SENTENCE', 26),
       ('George has a large, gentle dog.', '/audio/sent/george_large_gentle_dog.mp3',
        '/dʒɔːrdʒ hæz ə lɑːrdʒ ˈdʒentəl dɒɡ/', 'George có một con chó lớn, hiền lành.', 'SENTENCE', 26),
       ('George has a new job as a judge. It''s a challenging job. He often drinks orange juice in his large office.',
        '/audio/para/george_new_job_judge.mp3',
        '/dʒɔːrdʒ hæz ə njuː dʒɒb æz ə dʒʌdʒ. ɪts ə ˈtʃælɪndʒɪŋ dʒɒb. hiː ˈɒfən drɪŋks ˈɒrɪndʒ dʒuːs ɪn hɪz lɑːrdʒ ˈɒfɪs./',
        'George có một công việc mới là thẩm phán. Đó là một công việc đầy thách thức. Ông thường uống nước cam trong văn phòng rộng lớn của mình.',
        'PARAGRAPH', 26),
       ('The major danger is the large bridge. It''s a fragile structure. We need a new strategy.',
        '/audio/para/major_danger_large_bridge.mp3',
        '/ðə ˈmeɪdʒər ˈdeɪndʒər ɪz ðə lɑːrdʒ brɪdʒ. ɪts ə ˈfrædʒaɪl ˈstrʌktʃər. wiː niːd ə njuː ˈstrætədʒi./',
        'Mối nguy hiểm chính là cây cầu lớn. Đó là một cấu trúc mỏng manh. Chúng ta cần một chiến lược mới.',
        'PARAGRAPH', 26),
       ('Jim is a biologist. He is studying a large, strange bird in the jungle. He is wearing a jacket and jeans.',
        '/audio/para/jim_biologist_jungle.mp3',
        '/dʒɪm ɪz ə baɪˈɒlədʒɪst. hiː ɪz ˈstʌdiɪŋ ə lɑːrdʒ, streɪndʒ bɜːrd ɪn ðə ˈdʒʌŋɡəl. hiː ɪz ˈweərɪŋ ə ˈdʒækɪt ænd dʒiːnz./',
        'Jim là một nhà sinh vật học. Anh ấy đang nghiên cứu một loài chim lớn, kỳ lạ trong rừng. Anh ấy đang mặc áo khoác và quần jean.',
        'PARAGRAPH', 26);

-- === ID 27: /k/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('cat', '/audio/word/cat.mp3', '/kæt/', 'con mèo', 'WORD', 27),
       ('key', '/audio/word/key.mp3', '/kiː/', 'chìa khóa', 'WORD', 27),
       ('music', '/audio/word/music.mp3', '/ˈmjuːzɪk/', 'âm nhạc', 'WORD', 27),
       ('The cat is playing with the key.', '/audio/sent/cat_playing_with_key.mp3', '/ðə kæt ɪz ˈpleɪɪŋ wɪð ðə kiː/',
        'Con mèo đang chơi với chìa khóa.', 'SENTENCE', 27),
       ('I like classical music.', '/audio/sent/like_classical_music.mp3', '/aɪ laɪk ˈklæsɪkəl ˈmjuːzɪk/',
        'Tôi thích nhạc cổ điển.', 'SENTENCE', 27),
       ('Keep the key in your pocket.', '/audio/sent/keep_key_in_pocket.mp3', '/kiːp ðə kiː ɪn jɔːr ˈpɒkɪt/',
        'Giữ chìa khóa trong túi của bạn.', 'SENTENCE', 27),
       ('Kate''s black cat is quick. It caught a mouse in the kitchen. Kate is cooking a cake.',
        '/audio/para/kates_black_cat.mp3',
        '/keɪts blæk kæt ɪz kwɪk. ɪt kɔːt ə maʊs ɪn ðə ˈkɪtʃɪn. keɪt ɪz ˈkʊkɪŋ ə keɪk./',
        'Con mèo đen của Kate rất nhanh. Nó đã bắt được một con chuột trong bếp. Kate đang nấu một cái bánh.',
        'PARAGRAPH', 27),
       ('I like to listen to classical music. It keeps me calm. My work is chaotic. I need a break.',
        '/audio/para/like_classical_music_calm.mp3',
        '/aɪ laɪk tuː ˈlɪsən tuː ˈklæsɪkəl ˈmjuːzɪk. ɪt kiːps miː kɑːm. maɪ wɜːrk ɪz keɪˈɒtɪk. aɪ niːd ə breɪk./',
        'Tôi thích nghe nhạc cổ điển. Nó giữ cho tôi bình tĩnh. Công việc của tôi hỗn loạn. Tôi cần nghỉ ngơi.',
        'PARAGRAPH', 27),
       ('Can you keep a secret? I broke the key to the back door. I need to call a locksmith quickly.',
        '/audio/para/keep_secret_broke_key.mp3',
        '/kæn juː kiːp ə ˈsiːkrət? aɪ brəʊk ðə kiː tuː ðə bæk dɔːr. aɪ niːd tuː kɔːl ə ˈlɒksmɪθ ˈkwɪkli./',
        'Bạn có thể giữ bí mật không? Tôi đã làm gãy chìa khóa cửa sau. Tôi cần gọi thợ khóa nhanh chóng.', 'PARAGRAPH',
        27);

-- === ID 28: /g/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('go', '/audio/word/go.mp3', '/ɡəʊ/', 'đi', 'WORD', 28),
       ('green', '/audio/word/green.mp3', '/ɡriːn/', 'màu xanh lá', 'WORD', 28),
       ('big', '/audio/word/big.mp3', '/bɪɡ/', 'to', 'WORD', 28),
       ('Let''s go to the big, green garden.', '/audio/sent/go_to_big_green_garden.mp3',
        '/lets ɡəʊ tuː ðə bɪɡ ɡriːn ˈɡɑːrdən/', 'Hãy đến khu vườn lớn, xanh mướt.', 'SENTENCE', 28),
       ('The dog is digging a big hole.', '/audio/sent/dog_digging_big_hole.mp3', '/ðə dɒɡ ɪz ˈdɪɡɪŋ ə bɪɡ həʊl/',
        'Con chó đang đào một cái hố lớn.', 'SENTENCE', 28),
       ('Don''t forget the gift.', '/audio/sent/dont_forget_gift.mp3', '/dəʊnt fərˈɡet ðə ɡɪft/', 'Đừng quên món quà.',
        'SENTENCE', 28),
       ('Gary is going to the garden. He has a big, green bag. He is going to grow some garlic.',
        '/audio/para/gary_going_garden.mp3',
        '/ˈɡæri ɪz ˈɡəʊɪŋ tuː ðə ˈɡɑːrdən. hiː hæz ə bɪɡ, ɡriːn bæɡ. hiː ɪz ˈɡəʊɪŋ tuː ɡrəʊ səm ˈɡɑːrlɪk./',
        'Gary đang đi ra vườn. Anh ấy có một cái túi lớn màu xanh. Anh ấy sẽ trồng một ít tỏi.', 'PARAGRAPH', 28),
       ('The game is getting good. Our group is arguing. We need a good strategy to win the game.',
        '/audio/para/game_getting_good_group.mp3',
        '/ðə ɡeɪm ɪz ˈɡetɪŋ ɡʊd. aʊər ɡruːp ɪz ˈɑːrɡjuɪŋ. wiː niːd ə ɡʊd ˈstrætədʒi tuː wɪn ðə ɡeɪm./',
        'Trò chơi đang trở nên hay. Nhóm của chúng ta đang tranh cãi. Chúng ta cần một chiến lược tốt để thắng trò chơi.',
        'PARAGRAPH', 28),
       ('The green grass is growing. The goat is eating the grass. It''s a big, grey goat.',
        '/audio/para/green_grass_growing_goat.mp3',
        '/ðə ɡriːn ɡrɑːs ɪz ˈɡrəʊɪŋ. ðə ɡəʊt ɪz ˈiːtɪŋ ðə ɡrɑːs. ɪts ə bɪɡ, ɡreɪ ɡəʊt./',
        'Cỏ xanh đang mọc. Con dê đang ăn cỏ. Đó là một con dê lớn màu xám.', 'PARAGRAPH', 28);

-- === ID 29: /f/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('fish', '/audio/word/fish.mp3', '/fɪʃ/', 'con cá', 'WORD', 29),
       ('four', '/audio/word/four.mp3', '/fɔːr/', 'số bốn', 'WORD', 29),
       ('life', '/audio/word/life.mp3', '/laɪf/', 'cuộc sống', 'WORD', 29),
       ('I have four fish.', '/audio/sent/i_have_four_fish.mp3', '/aɪ hæv fɔːr fɪʃ/', 'Tôi có bốn con cá.', 'SENTENCE',
        29),
       ('Life is beautiful.', '/audio/sent/life_is_beautiful.mp3', '/laɪf ɪz ˈbjuːtɪfəl/', 'Cuộc sống thật tươi đẹp.',
        'SENTENCE', 29),
       ('Freddie feels fine.', '/audio/sent/freddie_feels_fine.mp3', '/ˈfredi fiːlz faɪn/', 'Freddie cảm thấy ổn.',
        'SENTENCE', 29),
       ('Frank has four or five fish. He feeds them different food. His wife, Fiona, finds them fantastic.',
        '/audio/para/frank_four_five_fish.mp3',
        '/fræŋk hæz fɔːr ɔːr faɪv fɪʃ. hiː fiːdz ðem ˈdɪfrənt fuːd. hɪz waɪf, fiˈəʊnə, faɪndz ðem fænˈtæstɪk./',
        'Frank có bốn hoặc năm con cá. Anh ấy cho chúng ăn thức ăn khác nhau. Vợ anh ấy, Fiona, thấy chúng thật tuyệt vời.',
        'PARAGRAPH', 29),
       ('Life is full of difficult phases. We often have to fight for our future. We must not be afraid.',
        '/audio/para/life_full_difficult_phases.mp3',
        '/laɪf ɪz fʊl əv ˈdɪfɪkəlt ˈfeɪzɪz. wiː ˈɒfən hæv tuː faɪt fər aʊər ˈfjuːtʃər. wiː mʌst nɒt biː əˈfreɪd./',
        'Cuộc sống đầy những giai đoạn khó khăn. Chúng ta thường phải chiến đấu cho tương lai của mình. Chúng ta không được sợ hãi.',
        'PARAGRAPH', 29),
       ('If you feel stressed, try to laugh. Find something funny. It''s good for your health and your life.',
        '/audio/para/feel_stressed_laugh_funny.mp3',
        '/ɪf juː fiːl strest, traɪ tuː lɑːf. faɪnd ˈsʌmθɪŋ ˈfʌni. ɪts ɡʊd fər jɔːr helθ ænd jɔːr laɪf./',
        'Nếu bạn cảm thấy căng thẳng, hãy cố gắng cười. Tìm điều gì đó vui nhộn. Nó tốt cho sức khỏe và cuộc sống của bạn.',
        'PARAGRAPH', 29);

-- === ID 30: /v/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('very', '/audio/word/very.mp3', '/ˈveri/', 'rất', 'WORD', 30),
       ('voice', '/audio/word/voice.mp3', '/vɔɪs/', 'giọng nói', 'WORD', 30),
       ('live', '/audio/word/live.mp3', '/lɪv/', 'sống', 'WORD', 30),
       ('He has a very deep voice.', '/audio/sent/very_deep_voice.mp3', '/hiː hæz ə ˈveri diːp vɔɪs/',
        'Anh ấy có giọng nói rất trầm.', 'SENTENCE', 30),
       ('Where do you live?', '/audio/sent/where_do_you_live.mp3', '/weər duː juː lɪv/', 'Bạn sống ở đâu?', 'SENTENCE',
        30),
       ('I love visiting various villages.', '/audio/sent/love_visiting_various_villages.mp3',
        '/aɪ lʌv ˈvɪzɪtɪŋ ˈveəriəs ˈvɪlɪdʒɪz/', 'Tôi thích thăm các ngôi làng khác nhau.', 'SENTENCE', 30),
       ('I live in a small village. It''s very quiet. We have a beautiful view of the valley.',
        '/audio/para/live_in_small_village.mp3',
        '/aɪ lɪv ɪn ə smɔːl ˈvɪlɪdʒ. ɪts ˈveri ˈkwaɪət. wiː hæv ə ˈbjuːtɪfəl vjuː ʌv ðə ˈvæli./',
        'Tôi sống ở một ngôi làng nhỏ. Nó rất yên tĩnh. Chúng tôi có một tầm nhìn đẹp ra thung lũng.', 'PARAGRAPH', 30),
       ('Victor is a very active person. He loves to travel. He has visited various countries in Europe.',
        '/audio/para/victor_very_active.mp3',
        '/ˈvɪktər ɪz ə ˈveri ˈæktɪv ˈpɜːrsən. hiː lʌvz tuː ˈtrævəl. hiː hæz ˈvɪzɪtɪd ˈveəriəs ˈkʌntriz ɪn ˈjʊərəp./',
        'Victor là một người rất năng động. Anh ấy thích đi du lịch. Anh ấy đã đến thăm nhiều quốc gia khác nhau ở châu Âu.',
        'PARAGRAPH', 30),
       ('Valerie has a lovely voice. She is singing a very old song. She will perform live on TV.',
        '/audio/para/valerie_lovely_voice.mp3',
        '/ˈvæləri hæz ə ˈlʌvli vɔɪs. ʃiː ɪz ˈsɪŋɪŋ ə ˈveri əʊld sɒŋ. ʃiː wɪl pərˈfɔːrm laɪv ɒn ˌtiːˈviː./',
        'Valerie có một giọng hát đáng yêu. Cô ấy đang hát một bài hát rất cũ. Cô ấy sẽ biểu diễn trực tiếp trên TV.',
        'PARAGRAPH', 30);

-- === ID 31: /ð/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('this', '/audio/word/this.mp3', '/ðɪs/', 'cái này', 'WORD', 31),
       ('that', '/audio/word/that.mp3', '/ðæt/', 'cái kia', 'WORD', 31),
       ('with', '/audio/word/with.mp3', '/wɪð/', 'với', 'WORD', 31),
       ('I like this, not that.', '/audio/sent/i_like_this_not_that.mp3', '/aɪ laɪk ðɪs nɒt ðæt/',
        'Tôi thích cái này, không phải cái kia.', 'SENTENCE', 31),
       ('He is with his brother.', '/audio/sent/he_is_with_his_brother.mp3', '/hiː ɪz wɪð hɪz ˈbrʌðər/',
        'Anh ấy đang ở với anh trai mình.', 'SENTENCE', 31),
       ('This is their father.', '/audio/sent/this_is_their_father.mp3', '/ðɪs ɪz ðeər ˈfɑːðər/', 'Đây là cha của họ.',
        'SENTENCE', 31),
       ('This is my brother. That is his wife. They live together in this house.', '/audio/para/this_is_my_brother.mp3',
        '/ðɪs ɪz maɪ ˈbrʌðər. ðæt ɪz hɪz waɪf. ðeɪ lɪv təˈɡeðər ɪn ðɪs haʊs./',
        'Đây là anh trai tôi. Kia là vợ anh ấy. Họ sống cùng nhau trong ngôi nhà này.', 'PARAGRAPH', 31),
       ('Breathe the fresh air. This is the life. They are walking together, hand in hand.',
        '/audio/para/breathe_fresh_air.mp3',
        '/briːð ðə freʃ eər. ðɪs ɪz ðə laɪf. ðeɪ ɑːr ˈwɔːkɪŋ təˈɡeðər, hænd ɪn hænd./',
        'Hãy hít thở không khí trong lành. Đây mới là cuộc sống. Họ đang đi dạo cùng nhau, tay trong tay.', 'PARAGRAPH',
        31),
       ('What is this? This is a feather. What is that? That is a leather bag. My mother bought them.',
        '/audio/para/what_is_this_feather.mp3',
        '/wɒt ɪz ðɪs? ðɪs ɪz ə ˈfeðər. wɒt ɪz ðæt? ðæt ɪz ə ˈleðər bæɡ. maɪ ˈmʌðər bɔːt ðem./',
        'Cái gì đây? Đây là một cái lông vũ. Cái gì kia? Đó là một cái túi da. Mẹ tôi đã mua chúng.', 'PARAGRAPH', 31);

-- === ID 32: /θ/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('think', '/audio/word/think.mp3', '/θɪŋk/', 'nghĩ', 'WORD', 32),
       ('three', '/audio/word/three.mp3', '/θriː/', 'số ba', 'WORD', 32),
       ('both', '/audio/word/both.mp3', '/bəʊθ/', 'cả hai', 'WORD', 32),
       ('I think I have three books.', '/audio/sent/i_think_i_have_three_books.mp3', '/aɪ θɪŋk aɪ hæv θriː bʊks/',
        'Tôi nghĩ tôi có ba cuốn sách.', 'SENTENCE', 32),
       ('Both of them are thin.', '/audio/sent/both_of_them_are_thin.mp3', '/bəʊθ ʌv ðem ɑːr θɪn/',
        'Cả hai bọn họ đều gầy.', 'SENTENCE', 32),
       ('Thank you for everything.', '/audio/sent/thank_you_for_everything.mp3', '/θæŋk juː fɔːr ˈevriθɪŋ/',
        'Cảm ơn bạn vì mọi thứ.', 'SENTENCE', 32),
       ('I think I have three thousand dollars. I need to thank my author. He is a healthy and wealthy man.',
        '/audio/para/think_three_thousand.mp3',
        '/aɪ θɪŋk aɪ hæv θriː ˈθaʊzənd ˈdɒlərz. aɪ niːd tuː θæŋk maɪ ˈɔːθər. hiː ɪz ə ˈhelθi ænd ˈwelθi mæn./',
        'Tôi nghĩ tôi có ba nghìn đô la. Tôi cần cảm ơn tác giả của mình. Ông ấy là một người đàn ông khỏe mạnh và giàu có.',
        'PARAGRAPH', 32),
       ('Thelma is turning thirty today. Her birthday is on Thursday. I think I will get her a bath towel.',
        '/audio/para/thelma_thirty_thursday.mp3',
        '/ˈθelmə ɪz ˈtɜːrnɪŋ ˈθɜːrti təˈdeɪ. hɜːr ˈbɜːrθdeɪ ɪz ɒn ˈθɜːrzdeɪ. aɪ θɪŋk aɪ wɪl ɡet hɜːr ə bæθ ˈtaʊəl./',
        'Thelma hôm nay tròn ba mươi tuổi. Sinh nhật cô ấy là vào thứ Năm. Tôi nghĩ mình sẽ tặng cô ấy một chiếc khăn tắm.',
        'PARAGRAPH', 32),
       ('My thumb hurts. I think I hit it on something. The pain is throbbing. It''s a terrible feeling.',
        '/audio/para/my_thumb_hurts.mp3',
        '/maɪ θʌm hɜːrts. aɪ θɪŋk aɪ hɪt ɪt ɒn ˈsʌmθɪŋ. ðə peɪn ɪz ˈθrɒbɪŋ. ɪts ə ˈterəbəl ˈfiːlɪŋ./',
        'Ngón tay cái của tôi bị đau. Tôi nghĩ mình đã đập nó vào thứ gì đó. Cơn đau đang nhói lên. Đó là một cảm giác tồi tệ.',
        'PARAGRAPH', 32);

-- === ID 33: /s/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('see', '/audio/word/see.mp3', '/siː/', 'nhìn', 'WORD', 33),
       ('sun', '/audio/word/sun.mp3', '/sʌn/', 'mặt trời', 'WORD', 33),
       ('bus', '/audio/word/bus.mp3', '/bʌs/', 'xe buýt', 'WORD', 33),
       ('I see the sun.', '/audio/sent/i_see_the_sun.mp3', '/aɪ siː ðə sʌn/', 'Tôi thấy mặt trời.', 'SENTENCE', 33),
       ('The bus is stopping.', '/audio/sent/bus_is_stopping.mp3', '/ðə bʌs ɪz ˈstɒpɪŋ/', 'Xe buýt đang dừng lại.',
        'SENTENCE', 33),
       ('Sue sits in the sixth seat.', '/audio/sent/sue_sits_sixth_seat.mp3', '/suː sɪts ɪn ðə sɪksθ siːt/',
        'Sue ngồi ở ghế thứ sáu.', 'SENTENCE', 33),
       ('I see the sun rising. It''s a beautiful sight. I am sitting on the bus. I am going to the city.',
        '/audio/para/see_sun_rising_bus.mp3',
        '/aɪ siː ðə sʌn ˈraɪzɪŋ. ɪts ə ˈbjuːtɪfəl saɪt. aɪ æm ˈsɪtɪŋ ɒn ðə bʌs. aɪ æm ˈɡəʊɪŋ tuː ðə ˈsɪti./',
        'Tôi thấy mặt trời mọc. Đó là một cảnh đẹp. Tôi đang ngồi trên xe buýt. Tôi đang đi đến thành phố.',
        'PARAGRAPH', 33),
       ('Sue is a student. She studies science. She is very serious about her studies. She wants to be a scientist.',
        '/audio/para/sue_student_studies_science.mp3',
        '/suː ɪz ə ˈstjuːdənt. ʃiː ˈstʌdiz ˈsaɪəns. ʃiː ɪz ˈveri ˈsɪəriəs əˈbaʊt hɜːr ˈstʌdiz. ʃiː wɒnts tuː biː ə ˈsaɪəntɪst./',
        'Sue là một sinh viên. Cô ấy học khoa học. Cô ấy rất nghiêm túc trong việc học. Cô ấy muốn trở thành một nhà khoa học.',
        'PARAGRAPH', 33),
       ('This city is famous for its silk. You can see many shops selling silk scarves. The prices are reasonable.',
        '/audio/para/city_famous_for_silk.mp3',
        '/ðɪs ˈsɪti ɪz ˈfeɪməs fɔːr ɪts sɪlk. juː kæn siː ˈmeni ʃɒps ˈselɪŋ sɪlk skɑːrvz. ðə ˈpraɪsɪz ɑːr ˈriːzənəbəl./',
        'Thành phố này nổi tiếng với lụa. Bạn có thể thấy nhiều cửa hàng bán khăn lụa. Giá cả hợp lý.', 'PARAGRAPH',
        33);

-- === ID 34: /z/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('zoo', '/audio/word/zoo.mp3', '/zuː/', 'sở thú', 'WORD', 34),
       ('lazy', '/audio/word/lazy.mp3', '/ˈleɪzi/', 'lười biếng', 'WORD', 34),
       ('has', '/audio/word/has.mp3', '/hæz/', 'có', 'WORD', 34),
       ('The lazy zebra is at the zoo.', '/audio/sent/lazy_zebra_at_zoo.mp3', '/ðə ˈleɪzi ˈzebrə ɪz æt ðə zuː/',
        'Con ngựa vằn lười biếng ở sở thú.', 'SENTENCE', 34),
       ('He has many prizes.', '/audio/sent/he_has_many_prizes.mp3', '/hiː hæz ˈmeni ˈpraɪzɪz/',
        'Anh ấy có nhiều giải thưởng.', 'SENTENCE', 34),
       ('These roses are beautiful.', '/audio/sent/these_roses_are_beautiful.mp3', '/ðiːz ˈrəʊzɪz ɑːr ˈbjuːtɪfəl/',
        'Những bông hồng này thật đẹp.', 'SENTENCE', 34),
       ('Zoe is visiting the zoo. She loves zebras and monkeys. The monkeys are very noisy. The zebras are lazy.',
        '/audio/para/zoe_visiting_zoo_zebras.mp3',
        '/ˈzəʊi ɪz ˈvɪzɪtɪŋ ðə zuː. ʃiː lʌvz ˈzebrəz ænd ˈmʌŋkiz. ðə ˈmʌŋkiz ɑːr ˈveri ˈnɔɪzi. ðə ˈzebrəz ɑːr ˈleɪzi./',
        'Zoe đang đến thăm sở thú. Cô ấy yêu ngựa vằn và khỉ. Những con khỉ rất ồn ào. Những con ngựa vằn thì lười biếng.',
        'PARAGRAPH', 34),
       ('My cousin has zero interest in his exams. He is very lazy. His reasons are always the same.',
        '/audio/para/cousin_zero_interest_lazy.mp3',
        '/maɪ ˈkʌzən hæz ˈzɪərəʊ ˈɪntrəst ɪn hɪz ɪɡˈzæmz. hiː ɪz ˈveri ˈleɪzi. hɪz ˈriːzənz ɑːr ˈɔːlweɪz ðə seɪm./',
        'Anh họ tôi không có hứng thú gì với các kỳ thi của mình. Anh ấy rất lười biếng. Lý do của anh ấy luôn giống nhau.',
        'PARAGRAPH', 34),
       ('These days, business is crazy. The prices are rising. It''s amazing how things change.',
        '/audio/para/these_days_business_crazy.mp3',
        '/ðiːz deɪz, ˈbɪznəs ɪz ˈkreɪzi. ðə ˈpraɪsɪz ɑːr ˈraɪzɪŋ. ɪts əˈmeɪzɪŋ haʊ θɪŋz tʃeɪndʒ./',
        'Dạo này, kinh doanh thật điên rồ. Giá cả đang tăng. Thật đáng kinh ngạc mọi thứ thay đổi như thế nào.',
        'PARAGRAPH', 34);

-- === ID 35: /ʃ/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('she', '/audio/word/she.mp3', '/ʃiː/', 'cô ấy', 'WORD', 35),
       ('ship', '/audio/word/ship.mp3', '/ʃɪp/', 'con tàu', 'WORD', 35),
       ('fish', '/audio/word/fish.mp3', '/fɪʃ/', 'con cá', 'WORD', 35),
       ('She sells seashells by the seashore.', '/audio/sent/she_sells_seashells.mp3',
        '/ʃiː selz ˈsiːʃelz baɪ ðə ˈsiːʃɔːr/', 'Cô ấy bán vỏ sò bên bờ biển.', 'SENTENCE', 35),
       ('The ship is in the ocean.', '/audio/sent/ship_in_ocean.mp3', '/ðə ʃɪp ɪz ɪn ðiː ˈəʊʃən/',
        'Con tàu ở trên đại dương.', 'SENTENCE', 35),
       ('I wish I had a fish.', '/audio/sent/i_wish_i_had_a_fish.mp3', '/aɪ wɪʃ aɪ hæd ə fɪʃ/',
        'Tôi ước tôi có một con cá.', 'SENTENCE', 35),
       ('She is a special chef. She cooks fresh fish. Her specialty is a shrimp dish. It''s delicious.',
        '/audio/para/she_special_chef_fish.mp3',
        '/ʃiː ɪz ə ˈspeʃəl ʃef. ʃiː kʊks freʃ fɪʃ. hɜːr ˈspeʃəlti ɪz ə ʃrɪmp dɪʃ. ɪts dɪˈlɪʃəs./',
        'Cô ấy là một đầu bếp đặc biệt. Cô ấy nấu cá tươi. Món đặc sản của cô ấy là món tôm. Nó rất ngon.', 'PARAGRAPH',
        35),
       ('I need to wash my shirt. It has a stain. I should not have rushed. I should be more careful.',
        '/audio/para/wash_my_shirt_rushed.mp3',
        '/aɪ niːd tuː wɒʃ maɪ ʃɜːrt. ɪt hæz ə steɪn. aɪ ʃʊd nɒt hæv rʌʃt. aɪ ʃʊd biː mɔːr ˈkerfəl./',
        'Tôi cần giặt áo sơ mi. Nó có một vết bẩn. Lẽ ra tôi không nên vội vàng. Tôi nên cẩn thận hơn.', 'PARAGRAPH',
        35),
       ('She is shopping for new shoes. She is checking the fashion magazines. She wants a stylish pair.',
        '/audio/para/shopping_for_shoes_fashion.mp3',
        '/ʃiː ɪz ˈʃɒpɪŋ fɔːr njuː ʃuːz. ʃiː ɪz ˈtʃekɪŋ ðə ˈfæʃən ˌmæɡəˈziːnz. ʃiː wɒnts ə ˈstaɪlɪʃ per./',
        'Cô ấy đang mua sắm giày mới. Cô ấy đang xem các tạp chí thời trang. Cô ấy muốn một đôi thật sành điệu.',
        'PARAGRAPH', 35);

-- === ID 36: /ʒ/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('vision', '/audio/word/vision.mp3', '/ˈvɪʒən/', 'tầm nhìn', 'WORD', 36),
       ('pleasure', '/audio/word/pleasure.mp3', '/ˈpleʒər/', 'niềm vui', 'WORD', 36),
       ('usual', '/audio/word/usual.mp3', '/ˈjuːʒuəl/', 'thông thường', 'WORD', 36),
       ('It''s a pleasure to meet you.', '/audio/sent/pleasure_to_meet_you.mp3', '/ɪts ə ˈpleʒər tuː miːt juː/',
        'Rất vui được gặp bạn.', 'SENTENCE', 36),
       ('What is your vision for the future?', '/audio/sent/vision_for_the_future.mp3',
        '/wɒt ɪz jɔːr ˈvɪʒən fɔːr ðə ˈfjuːtʃər/', 'Tầm nhìn của bạn cho tương lai là gì?', 'SENTENCE', 36),
       ('This is the usual procedure.', '/audio/sent/usual_procedure.mp3', '/ðɪs ɪz ðə ˈjuːʒuəl prəˈsiːdʒər/',
        'Đây là thủ tục thông thường.', 'SENTENCE', 36),
       ('It is my pleasure to present this new television. It has a high-resolution display for a better vision.',
        '/audio/para/pleasure_present_television_vision.mp3',
        '/ɪt ɪz maɪ ˈpleʒər tuː prɪˈzent ðɪs njuː ˈteləvɪʒən. ɪt hæz ə haɪ-ˌrezəˈluːʃən dɪˈspleɪ fɔːr ə ˈbetər ˈvɪʒən./',
        'Tôi rất vinh dự được giới thiệu chiếc tivi mới này. Nó có màn hình độ phân giải cao cho tầm nhìn tốt hơn.',
        'PARAGRAPH', 36),
       ('As usual, he measured the treasure with great pleasure. It was a visual delight.',
        '/audio/para/usual_measured_treasure_pleasure.mp3',
        '/æz ˈjuːʒuəl, hiː ˈmeʒərd ðə ˈtreʒər wɪð ɡreɪt ˈpleʒər. ɪt wɒz ə ˈvɪʒuəl dɪˈlaɪt./',
        'Như thường lệ, anh ta đo kho báu với niềm vui lớn. Đó là một sự thích thú về mặt thị giác.', 'PARAGRAPH', 36),
       ('The explosion caused confusion. The decision to evacuate was made quickly. It was an unusual measure.',
        '/audio/para/explosion_confusion_decision.mp3',
        '/ðiː ɪkˈspləʊʒən kɔːzd kənˈfjuːʒən. ðə dɪˈsɪʒən tuː ɪˈvækjueɪt wɒz meɪd ˈkwɪkli. ɪt wɒz ən ʌnˈjuːʒuəl ˈmeʒər./',
        'Vụ nổ gây ra sự hỗn loạn. Quyết định sơ tán đã được đưa ra nhanh chóng. Đó là một biện pháp bất thường.',
        'PARAGRAPH', 36);

-- === ID 37: /m/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('me', '/audio/word/me.mp3', '/miː/', 'tôi', 'WORD', 37),
       ('my', '/audio/word/my.mp3', '/maɪ/', 'của tôi', 'WORD', 37),
       ('name', '/audio/word/name.mp3', '/neɪm/', 'tên', 'WORD', 37),
       ('My name is Tom.', '/audio/sent/my_name_is_tom.mp3', '/maɪ neɪm ɪz tɒm/', 'Tên tôi là Tom.', 'SENTENCE', 37),
       ('Give me some more time.', '/audio/sent/give_me_some_more_time.mp3', '/ɡɪv miː səm mɔːr taɪm/',
        'Cho tôi thêm chút thời gian.', 'SENTENCE', 37),
       ('Mom is coming home.', '/audio/sent/mom_is_coming_home.mp3', '/mɒm ɪz ˈkʌmɪŋ həʊm/', 'Mẹ đang về nhà.',
        'SENTENCE', 37),
       ('My name is Tim. My mom is coming home. She promised to make me some homemade jam.',
        '/audio/para/my_name_is_tim_mom.mp3',
        '/maɪ neɪm ɪz tɪm. maɪ mɒm ɪz ˈkʌmɪŋ həʊm. ʃiː ˈprɒmɪst tuː meɪk miː səm ˈhəʊmˈmeɪd dʒæm./',
        'Tên tôi là Tim. Mẹ tôi đang về nhà. Mẹ đã hứa sẽ làm cho tôi một ít mứt nhà làm.', 'PARAGRAPH', 37),
       ('Many men dream of fame. They want to make more money. But money is not everything.',
        '/audio/para/many_men_dream_fame.mp3',
        '/ˈmeni men driːm ʌv feɪm. ðeɪ wɒnt tuː meɪk mɔːr ˈmʌni. bʌt ˈmʌni ɪz nɒt ˈevriθɪŋ./',
        'Nhiều người đàn ông mơ về danh vọng. Họ muốn kiếm nhiều tiền hơn. Nhưng tiền không phải là tất cả.',
        'PARAGRAPH', 37),
       ('Summer is my favorite time. The weather is warm. I can swim in the morning. It''s amazing.',
        '/audio/para/summer_my_favorite_time.mp3',
        '/ˈsʌmər ɪz maɪ ˈfeɪvərɪt taɪm. ðə ˈweðər ɪz wɔːrm. aɪ kæn swɪm ɪn ðə ˈmɔːrnɪŋ. ɪts əˈmeɪzɪŋ./',
        'Mùa hè là thời gian yêu thích của tôi. Thời tiết ấm áp. Tôi có thể bơi vào buổi sáng. Thật tuyệt vời.',
        'PARAGRAPH', 37);

-- === ID 38: /n/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('no', '/audio/word/no.mp3', '/nəʊ/', 'không', 'WORD', 38),
       ('not', '/audio/word/not.mp3', '/nɒt/', 'không', 'WORD', 38),
       ('name', '/audio/word/name.mp3', '/neɪm/', 'tên', 'WORD', 38),
       ('I have no new news.', '/audio/sent/i_have_no_new_news.mp3', '/aɪ hæv nəʊ njuː njuːz/',
        'Tôi không có tin tức gì mới.', 'SENTENCE', 38),
       ('My name is not John.', '/audio/sent/my_name_is_not_john.mp3', '/maɪ neɪm ɪz nɒt dʒɒn/',
        'Tên tôi không phải là John.', 'SENTENCE', 38),
       ('Nine new students are coming.', '/audio/sent/nine_new_students.mp3', '/naɪn njuː ˈstjuːdənts ɑːr ˈkʌmɪŋ/',
        'Chín sinh viên mới đang đến.', 'SENTENCE', 38),
       ('I have no new news. I know nothing. Anna, my new neighbor, is a nice person. She is a nurse.',
        '/audio/para/no_new_news_anna.mp3',
        '/aɪ hæv nəʊ njuː njuːz. aɪ nəʊ ˈnʌθɪŋ. ˈænə, maɪ njuː ˈneɪbər, ɪz ə naɪs ˈpɜːrsən. ʃiː ɪz ə nɜːrs./',
        'Tôi không có tin gì mới. Tôi không biết gì cả. Anna, hàng xóm mới của tôi, là một người tốt. Cô ấy là một y tá.',
        'PARAGRAPH', 38),
       ('Nine men are running in the rain. They are in a competition. The winner will win a new phone.',
        '/audio/para/nine_men_running_rain.mp3',
        '/naɪn men ɑːr ˈrʌnɪŋ ɪn ðə reɪn. ðeɪ ɑːr ɪn ə ˌkɒmpəˈtɪʃən. ðə ˈwɪnər wɪl wɪn ə njuː fəʊn./',
        'Chín người đàn ông đang chạy dưới mưa. Họ đang trong một cuộc thi. Người chiến thắng sẽ giành được một chiếc điện thoại mới.',
        'PARAGRAPH', 38),
       ('It''s not funny. I cannot find my pen. I need it for my exam. Now I am in trouble.',
        '/audio/para/not_funny_cannot_find_pen.mp3',
        '/ɪts nɒt ˈfʌni. aɪ ˈkænɒt faɪnd maɪ pen. aɪ niːd ɪt fɔːr maɪ ɪɡˈzæm. naʊ aɪ æm ɪn ˈtrʌbəl./',
        'Không vui chút nào. Tôi không thể tìm thấy bút của mình. Tôi cần nó cho kỳ thi của mình. Bây giờ tôi đang gặp rắc rối.',
        'PARAGRAPH', 38);

-- === ID 39: /ŋ/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('sing', '/audio/word/sing.mp3', '/sɪŋ/', 'hát', 'WORD', 39),
       ('song', '/audio/word/song.mp3', '/sɒŋ/', 'bài hát', 'WORD', 39),
       ('long', '/audio/word/long.mp3', '/lɒŋ/', 'dài', 'WORD', 39),
       ('I am singing a long song.', '/audio/sent/singing_a_long_song.mp3', '/aɪ æm ˈsɪŋɪŋ ə lɒŋ sɒŋ/',
        'Tôi đang hát một bài hát dài.', 'SENTENCE', 39),
       ('Something is wrong.', '/audio/sent/something_is_wrong.mp3', '/ˈsʌmθɪŋ ɪz rɒŋ/', 'Có gì đó không ổn.',
        'SENTENCE', 39),
       ('Bring the strong string.', '/audio/sent/bring_strong_string.mp3', '/brɪŋ ðə strɒŋ strɪŋ/',
        'Mang sợi dây chắc chắn.', 'SENTENCE', 39),
       ('I am singing a long song. It''s a song about a strong king. I have been practicing for a long time.',
        '/audio/para/singing_long_song_strong_king.mp3',
        '/aɪ æm ˈsɪŋɪŋ ə lɒŋ sɒŋ. ɪts ə sɒŋ əˈbaʊt ə strɒŋ kɪŋ. aɪ hæv bɪn ˈpræktɪsɪŋ fɔːr ə lɒŋ taɪm./',
        'Tôi đang hát một bài hát dài. Đó là một bài hát về một vị vua mạnh mẽ. Tôi đã luyện tập trong một thời gian dài.',
        'PARAGRAPH', 39),
       ('Something is wrong with the engine. It''s making a strange ringing sound. I think I need to bring it in.',
        '/audio/para/something_wrong_engine_ringing.mp3',
        '/ˈsʌmθɪŋ ɪz rɒŋ wɪð ðiː ˈendʒɪn. ɪts ˈmeɪkɪŋ ə streɪndʒ ˈrɪŋɪŋ saʊnd. aɪ θɪŋk aɪ niːd tuː brɪŋ ɪt ɪn./',
        'Có gì đó không ổn với động cơ. Nó đang tạo ra một âm thanh reo kỳ lạ. Tôi nghĩ tôi cần phải mang nó đi sửa.',
        'PARAGRAPH', 39),
       ('The young monkey is hanging from a long branch. He is swinging back and forth. He is having fun.',
        '/audio/para/young_monkey_hanging_long.mp3',
        '/ðə jʌŋ ˈmʌŋki ɪz ˈhæŋɪŋ frɒm ə lɒŋ bræntʃ. hiː ɪz ˈswɪŋɪŋ bæk ænd fɔːrθ. hiː ɪz ˈhævɪŋ fʌn./',
        'Con khỉ con đang treo mình trên một cành cây dài. Nó đang đu đưa qua lại. Nó đang vui đùa.', 'PARAGRAPH', 39);

-- === ID 40: /h/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('hat', '/audio/word/hat.mp3', '/hæt/', 'cái mũ', 'WORD', 40),
       ('home', '/audio/word/home.mp3', '/həʊm/', 'nhà', 'WORD', 40),
       ('help', '/audio/word/help.mp3', '/help/', 'giúp đỡ', 'WORD', 40),
       ('He is wearing a big hat.', '/audio/sent/he_is_wearing_big_hat.mp3', '/hiː ɪz ˈweərɪŋ ə bɪɡ hæt/',
        'Anh ấy đang đội một cái mũ lớn.', 'SENTENCE', 40),
       ('I am happy to be home.', '/audio/sent/happy_to_be_home.mp3', '/aɪ æm ˈhæpi tuː biː həʊm/',
        'Tôi rất vui khi được ở nhà.', 'SENTENCE', 40),
       ('Can you help him?', '/audio/sent/can_you_help_him.mp3', '/kæn juː help hɪm/', 'Bạn có thể giúp anh ấy không?',
        'SENTENCE', 40),
       ('Harry is happy. He is at home. He is helping his mom. His house is on a high hill.',
        '/audio/para/harry_happy_home_helping.mp3',
        '/ˈhæri ɪz ˈhæpi. hiː ɪz æt həʊm. hiː ɪz ˈhelpɪŋ hɪz mɒm. hɪz haʊs ɪz ɒn ə haɪ hɪl./',
        'Harry rất vui. Anh ấy đang ở nhà. Anh ấy đang giúp mẹ. Ngôi nhà của anh ấy ở trên một ngọn đồi cao.',
        'PARAGRAPH', 40),
       ('How happy I am! I have a new hat. My husband bought it for me. He is a handsome man.',
        '/audio/para/how_happy_have_hat.mp3',
        '/haʊ ˈhæpi aɪ æm! aɪ hæv ə njuː hæt. maɪ ˈhʌzbənd bɔːt ɪt fɔːr miː. hiː ɪz ə ˈhænsəm mæn./',
        'Tôi thật hạnh phúc! Tôi có một cái mũ mới. Chồng tôi đã mua nó cho tôi. Anh ấy là một người đàn ông đẹp trai.',
        'PARAGRAPH', 40),
       ('Perhaps he is hiding behind the high hedge. I hope he is okay. Who can help me find him?',
        '/audio/para/perhaps_hiding_behind_hedge.mp3',
        '/pərˈhæps hiː ɪz ˈhaɪdɪŋ bɪˈhaɪnd ðə haɪ hedʒ. aɪ həʊp hiː ɪz əʊˈkeɪ. huː kæn help miː faɪnd hɪm?/',
        'Có lẽ anh ấy đang trốn sau hàng rào cao. Tôi hy vọng anh ấy ổn. Ai có thể giúp tôi tìm anh ấy?', 'PARAGRAPH',
        40);

-- === ID 41: /l/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('love', '/audio/word/love.mp3', '/lʌv/', 'yêu', 'WORD', 41),
       ('like', '/audio/word/like.mp3', '/laɪk/', 'thích', 'WORD', 41),
       ('life', '/audio/word/life.mp3', '/laɪf/', 'cuộc sống', 'WORD', 41),
       ('I love my life.', '/audio/sent/i_love_my_life.mp3', '/aɪ lʌv maɪ laɪf/', 'Tôi yêu cuộc sống của tôi.',
        'SENTENCE', 41),
       ('I like to look at the blue sky.', '/audio/sent/like_to_look_blue_sky.mp3', '/aɪ laɪk tuː lʊk æt ðə bluː skaɪ/',
        'Tôi thích nhìn bầu trời xanh.', 'SENTENCE', 41),
       ('Please call me later.', '/audio/sent/please_call_me_later.mp3', '/pliːz kɔːl miː ˈleɪtər/',
        'Vui lòng gọi cho tôi sau.', 'SENTENCE', 41),
       ('Lily loves her little black cat. The cat likes to play with a yellow ball. It''s a lovely animal.',
        '/audio/para/lily_loves_little_black_cat.mp3',
        '/ˈlɪli lʌvz hɜːr ˈlɪtəl blæk kæt. ðə kæt laɪks tuː pleɪ wɪð ə ˈjeləʊ bɔːl. ɪts ə ˈlʌvli ˈænɪməl./',
        'Lily yêu con mèo đen nhỏ của mình. Con mèo thích chơi với quả bóng màu vàng. Đó là một con vật đáng yêu.',
        'PARAGRAPH', 41),
       ('I will call you later. I am feeling a little ill. I will lie down for a while. Life is complicated.',
        '/audio/para/call_you_later_feeling_ill.mp3',
        '/aɪ wɪl kɔːl juː ˈleɪtər. aɪ æm ˈfiːlɪŋ ə ˈlɪtəl ɪl. aɪ wɪl laɪ daʊn fɔːr ə waɪl. laɪf ɪz ˈkɒmplɪkeɪtɪd./',
        'Tôi sẽ gọi cho bạn sau. Tôi đang cảm thấy hơi ốm. Tôi sẽ nằm xuống một lát. Cuộc sống thật phức tạp.',
        'PARAGRAPH', 41),
       ('Please listen carefully. The lecture is about legal issues. It will be long and detailed.',
        '/audio/para/please_listen_legal_lecture.mp3',
        '/pliːz ˈlɪsən ˈkerfəli. ðə ˈlektʃər ɪz əˈbaʊt ˈliːɡəl ˈɪʃuːz. ɪt wɪl biː lɒŋ ænd ˈdiːteɪld./',
        'Vui lòng lắng nghe cẩn thận. Bài giảng nói về các vấn đề pháp lý. Nó sẽ dài và chi tiết.', 'PARAGRAPH', 41);

-- === ID 42: /r/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('right', '/audio/word/right.mp3', '/raɪt/', 'đúng, bên phải', 'WORD', 42),
       ('run', '/audio/word/run.mp3', '/rʌn/', 'chạy', 'WORD', 42),
       ('car', '/audio/word/car.mp3', '/kɑːr/', 'xe hơi', 'WORD', 42),
       ('Turn right at the corner.', '/audio/sent/turn_right_at_corner.mp3', '/tɜːrn raɪt æt ðə ˈkɔːrnər/',
        'Rẽ phải ở góc.', 'SENTENCE', 42),
       ('The red car is running fast.', '/audio/sent/red_car_running_fast.mp3', '/ðə red kɑːr ɪz ˈrʌnɪŋ fæst/',
        'Chiếc xe màu đỏ đang chạy nhanh.', 'SENTENCE', 42),
       ('Are you ready to order?', '/audio/sent/are_you_ready_to_order.mp3', '/ɑːr juː ˈredi tuː ˈɔːrdər/',
        'Bạn đã sẵn sàng gọi món chưa?', 'SENTENCE', 42),
       ('Robert is driving his red car. He is in a real hurry. He has to reach the airport on time.',
        '/audio/para/robert_driving_red_car.mp3',
        '/ˈrɒbərt ɪz ˈdraɪvɪŋ hɪz red kɑːr. hiː ɪz ɪn ə riːəl ˈhʌri. hiː hæz tuː riːtʃ ðiː ˈerpɔːrt ɒn taɪm./',
        'Robert đang lái chiếc xe màu đỏ của mình. Anh ấy đang thực sự vội. Anh ấy phải đến sân bay đúng giờ.',
        'PARAGRAPH', 42),
       ('Mary is reading a very interesting story. It''s about a brave prince and a beautiful princess.',
        '/audio/para/mary_reading_interesting_story.mp3',
        '/ˈmeri ɪz ˈriːdɪŋ ə ˈveri ˈɪntrəstɪŋ ˈstɔːri. ɪts əˈbaʊt ə breɪv prɪns ænd ə ˈbjuːtɪfəl ˈprɪnses./',
        'Mary đang đọc một câu chuyện rất thú vị. Đó là về một hoàng tử dũng cảm và một nàng công chúa xinh đẹp.',
        'PARAGRAPH', 42),
       ('The train is arriving. Please be ready. Remember to bring your travel documents.',
        '/audio/para/train_arriving_ready.mp3',
        '/ðə treɪn ɪz əˈraɪvɪŋ. pliːz biː ˈredi. rɪˈmembər tuː brɪŋ jɔːr ˈtrævəl ˈdɒkjəmənts./',
        'Tàu đang đến. Xin hãy sẵn sàng. Nhớ mang theo giấy tờ du lịch của bạn.', 'PARAGRAPH', 42);

-- === ID 43: /w/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('we', '/audio/word/we.mp3', '/wiː/', 'chúng ta', 'WORD', 43),
       ('what', '/audio/word/what.mp3', '/wɒt/', 'cái gì', 'WORD', 43),
       ('where', '/audio/word/where.mp3', '/weər/', 'ở đâu', 'WORD', 43),
       ('What are we doing?', '/audio/sent/what_are_we_doing.mp3', '/wɒt ɑːr wiː ˈduːɪŋ/', 'Chúng ta đang làm gì?',
        'SENTENCE', 43),
       ('Where are we going?', '/audio/sent/where_are_we_going.mp3', '/weər ɑːr wiː ˈɡəʊɪŋ/', 'Chúng ta đang đi đâu?',
        'SENTENCE', 43),
       ('We will win the game.', '/audio/sent/we_will_win_game.mp3', '/wiː wɪl wɪn ðə ɡeɪm/',
        'Chúng ta sẽ thắng trò chơi.', 'SENTENCE', 43),
       ('What are we doing? We are waiting for the rain to stop. We want to go for a walk.',
        '/audio/para/what_are_we_doing_waiting.mp3',
        '/wɒt ɑːr wiː ˈduːɪŋ? wiː ɑːr ˈweɪtɪŋ fɔːr ðə reɪn tuː stɒp. wiː wɒnt tuː ɡəʊ fɔːr ə wɔːk./',
        'Chúng ta đang làm gì? Chúng ta đang đợi mưa tạnh. Chúng ta muốn đi dạo.', 'PARAGRAPH', 43),
       ('Where is the white wine? I want to have a glass. It''s a warm evening.', '/audio/para/where_is_white_wine.mp3',
        '/weər ɪz ðə waɪt waɪn? aɪ wɒnt tuː hæv ə ɡlæs. ɪts ə wɔːrm ˈiːvnɪŋ./',
        'Rượu vang trắng ở đâu? Tôi muốn uống một ly. Đó là một buổi tối ấm áp.', 'PARAGRAPH', 43),
       ('We went to Wales last week. The weather was wonderful. We walked everywhere.',
        '/audio/para/we_went_to_wales_week.mp3',
        '/wiː went tuː weɪlz læst wiːk. ðə ˈweðər wɒz ˈwʌndərfəl. wiː wɔːkt ˈevriwer./',
        'Chúng tôi đã đến xứ Wales tuần trước. Thời tiết thật tuyệt vời. Chúng tôi đã đi bộ khắp mọi nơi.', 'PARAGRAPH',
        43);

-- === ID 44: /j/ ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('yes', '/audio/word/yes.mp3', '/jes/', 'vâng', 'WORD', 44),
       ('you', '/audio/word/you.mp3', '/juː/', 'bạn', 'WORD', 44),
       ('year', '/audio/word/year.mp3', '/jɪər/', 'năm', 'WORD', 44),
       ('Yes, I know you.', '/audio/sent/yes_i_know_you.mp3', '/jes aɪ nəʊ juː/', 'Vâng, tôi biết bạn.', 'SENTENCE',
        44),
       ('Happy New Year!', '/audio/sent/happy_new_year.mp3', '/ˈhæpi njuː jɪər/', 'Chúc mừng năm mới!', 'SENTENCE', 44),
       ('What is your opinion?', '/audio/sent/what_is_your_opinion.mp3', '/wɒt ɪz jɔːr əˈpɪnjən/',
        'Ý kiến của bạn là gì?', 'SENTENCE', 44),
       ('Yes, you are right. The new student is from York. He is studying law at the university.',
        '/audio/para/yes_you_are_right_student.mp3',
        '/jes, juː ɑːr raɪt. ðə njuː ˈstjuːdənt ɪz frɒm jɔːrk. hiː ɪz ˈstʌdiɪŋ lɔː æt ðə ˌjuːnɪˈvɜːrsəti./',
        'Vâng, bạn nói đúng. Sinh viên mới đến từ York. Cậu ấy đang học luật tại trường đại học.', 'PARAGRAPH', 44),
       ('What is your opinion about this new project? Yes, I think it''s a brilliant idea. We should start next year.',
        '/audio/para/your_opinion_new_project_year.mp3',
        '/wɒt ɪz jɔːr əˈpɪnjən əˈbaʊt ðɪs njuː ˈprɒdʒekt? jes, aɪ θɪŋk ɪts ə ˈbrɪliənt aɪˈdiːə. wiː ʃʊd stɑːrt nekst jɪər./',
        'Ý kiến của bạn về dự án mới này là gì? Vâng, tôi nghĩ đó là một ý tưởng tuyệt vời. Chúng ta nên bắt đầu vào năm tới.',
        'PARAGRAPH', 44),
       ('The young student is playing the yellow violin. He is practicing for his exam. He is very talented.',
        '/audio/para/young_student_yellow_violin.mp3',
        '/ðə jʌŋ ˈstjuːdənt ɪz ˈpleɪɪŋ ðə ˈjeləʊ ˌvaɪəˈlɪn. hiː ɪz ˈpræktɪsɪŋ fɔːr hɪz ɪɡˈzæm. hiː ɪz ˈveri ˈtæləntɪd./',
        'Cậu sinh viên trẻ đang chơi vĩ cầm màu vàng. Cậu ấy đang luyện tập cho kỳ thi của mình. Cậu ấy rất tài năng.',
        'PARAGRAPH', 44);

-- === LOẠI: WORD (Luyện từ) - 50 bản ghi ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('apple', '/audio/word/apple.mp3', '/ˈæpəl/', 'quả táo', 'WORD', NULL),
       ('world', '/audio/word/world.mp3', '/wɜːrld/', 'thế giới', 'WORD', NULL),
       ('computer', '/audio/word/computer.mp3', '/kəmˈpjuːtər/', 'máy vi tính', 'WORD', NULL),
       ('language', '/audio/word/language.mp3', '/ˈlæŋɡwɪdʒ/', 'ngôn ngữ', 'WORD', NULL),
       ('water', '/audio/word/water.mp3', '/ˈwɔːtər/', 'nước', 'WORD', NULL),
       ('beautiful', '/audio/word/beautiful.mp3', '/ˈbjuːtɪfəl/', 'xinh đẹp', 'WORD', NULL),
       ('knowledge', '/audio/word/knowledge.mp3', '/ˈnɒlɪdʒ/', 'kiến thức', 'WORD', NULL),
       ('friend', '/audio/word/friend.mp3', '/frɛnd/', 'bạn bè', 'WORD', NULL),
       ('family', '/audio/word/family.mp3', '/ˈfæməli/', 'gia đình', 'WORD', NULL),
       ('love', '/audio/word/love.mp3', '/lʌv/', 'tình yêu', 'WORD', NULL),
       ('happy', '/audio/word/happy.mp3', '/ˈhæpi/', 'hạnh phúc', 'WORD', NULL),
       ('success', '/audio/word/success.mp3', '/səkˈsɛs/', 'thành công', 'WORD', NULL),
       ('difficult', '/audio/word/difficult.mp3', '/ˈdɪfɪkəlt/', 'khó khăn', 'WORD', NULL),
       ('easy', '/audio/word/easy.mp3', '/ˈiːzi/', 'dễ dàng', 'WORD', NULL),
       ('important', '/audio/word/important.mp3', '/ɪmˈpɔːrtənt/', 'quan trọng', 'WORD', NULL),
       ('information', '/audio/word/information.mp3', '/ˌɪnfərˈmeɪʃən/', 'thông tin', 'WORD', NULL),
       ('international', '/audio/word/international.mp3', '/ˌɪntərˈnæʃənəl/', 'quốc tế', 'WORD', NULL),
       ('opportunity', '/audio/word/opportunity.mp3', '/ˌɒpərˈtjuːnəti/', 'cơ hội', 'WORD', NULL),
       ('pronunciation', '/audio/word/pronunciation.mp3', '/prəˌnʌnsiˈeɪʃən/', 'phát âm', 'WORD', NULL),
       ('vocabulary', '/audio/word/vocabulary.mp3', '/vəˈkæbjələri/', 'từ vựng', 'WORD', NULL),
       ('environment', '/audio/word/environment.mp3', '/ɪnˈvaɪrənmənt/', 'môi trường', 'WORD', NULL),
       ('government', '/audio/word/government.mp3', '/ˈɡʌvərnmənt/', 'chính phủ', 'WORD', NULL),
       ('challenge', '/audio/word/challenge.mp3', '/ˈtʃælɪndʒ/', 'thách thức', 'WORD', NULL),
       ('solution', '/audio/word/solution.mp3', '/səˈluːʃən/', 'giải pháp', 'WORD', NULL),
       ('culture', '/audio/word/culture.mp3', '/ˈkʌltʃər/', 'văn hóa', 'WORD', NULL),
       ('technology', '/audio/word/technology.mp3', '/tɛkˈnɒlədʒi/', 'công nghệ', 'WORD', NULL),
       ('education', '/audio/word/education.mp3', '/ˌɛdʒuˈkeɪʃən/', 'giáo dục', 'WORD', NULL),
       ('health', '/audio/word/health.mp3', '/hɛlθ/', 'sức khỏe', 'WORD', NULL),
       ('communication', '/audio/word/communication.mp3', '/kəˌmjuːnɪˈkeɪʃən/', 'giao tiếp', 'WORD', NULL),
       ('experience', '/audio/word/experience.mp3', '/ɪkˈspɪəriəns/', 'kinh nghiệm', 'WORD', NULL),
       ('believe', '/audio/word/believe.mp3', '/bɪˈliːv/', 'tin tưởng', 'WORD', NULL),
       ('develop', '/audio/word/develop.mp3', '/dɪˈvɛləp/', 'phát triển', 'WORD', NULL),
       ('understand', '/audio/word/understand.mp3', '/ˌʌndərˈstænd/', 'hiểu', 'WORD', NULL),
       ('achieve', '/audio/word/achieve.mp3', '/əˈtʃiːv/', 'đạt được', 'WORD', NULL),
       ('support', '/audio/word/support.mp3', '/səˈpɔːrt/', 'hỗ trợ', 'WORD', NULL),
       ('community', '/audio/word/community.mp3', '/kəˈmjuːnəti/', 'cộng đồng', 'WORD', NULL),
       ('activity', '/audio/word/activity.mp3', '/ækˈtɪvəti/', 'hoạt động', 'WORD', NULL),
       ('remember', '/audio/word/remember.mp3', '/rɪˈmɛmbər/', 'nhớ', 'WORD', NULL),
       ('forget', '/audio/word/forget.mp3', '/fərˈɡɛt/', 'quên', 'WORD', NULL),
       ('question', '/audio/word/question.mp3', '/ˈkwɛstʃən/', 'câu hỏi', 'WORD', NULL),
       ('answer', '/audio/word/answer.mp3', '/ˈænsər/', 'câu trả lời', 'WORD', NULL),
       ('problem', '/audio/word/problem.mp3', '/ˈprɒbləm/', 'vấn đề', 'WORD', NULL),
       ('necessary', '/audio/word/necessary.mp3', '/ˈnɛsəsɛri/', 'cần thiết', 'WORD', NULL),
       ('available', '/audio/word/available.mp3', '/əˈveɪləbəl/', 'có sẵn', 'WORD', NULL),
       ('different', '/audio/word/different.mp3', '/ˈdɪfərənt/', 'khác biệt', 'WORD', NULL),
       ('similar', '/audio/word/similar.mp3', '/ˈsɪmələr/', 'tương tự', 'WORD', NULL),
       ('popular', '/audio/word/popular.mp3', '/ˈpɒpjələr/', 'phổ biến', 'WORD', NULL),
       ('interesting', '/audio/word/interesting.mp3', '/ˈɪntrəstɪŋ/', 'thú vị', 'WORD', NULL),
       ('boring', '/audio/word/boring.mp3', '/ˈbɔːrɪŋ/', 'nhàm chán', 'WORD', NULL),
       ('future', '/audio/word/future.mp3', '/ˈfjuːtʃər/', 'tương lai', 'WORD', NULL);

-- === LOẠI: SENTENCE (Luyện câu) - 50 bản ghi ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('How are you?', '/audio/sentence/how_are_you.mp3', '/haʊ ɑːr juː/', 'Bạn có khỏe không?', 'SENTENCE', NULL),
       ('What is your name?', '/audio/sentence/what_is_your_name.mp3', '/wɒt ɪz jɔːr neɪm/', 'Tên của bạn là gì?',
        'SENTENCE', NULL),
       ('I love learning English.', '/audio/sentence/i_love_learning.mp3', '/aɪ lʌv ˈlɜːrnɪŋ ˈɪŋɡlɪʃ/',
        'Tôi thích học tiếng Anh.', 'SENTENCE', NULL),
       ('This is a wonderful opportunity.', '/audio/sentence/wonderful_opportunity.mp3',
        '/ðɪs ɪz ə ˈwʌndərfəl ˌɒpərˈtjuːnəti/', 'Đây là một cơ hội tuyệt vời.', 'SENTENCE', NULL),
       ('Practice makes perfect.', '/audio/sentence/practice_perfect.mp3', '/ˈpræktɪs meɪks ˈpɜːrfɪkt/',
        'Có công mài sắt có ngày nên kim.', 'SENTENCE', NULL),
       ('Can you help me, please?', '/audio/sentence/can_you_help_me.mp3', '/kæn juː hɛlp miː pliːz/',
        'Bạn có thể giúp tôi được không?', 'SENTENCE', NULL),
       ('Where is the nearest restaurant?', '/audio/sentence/nearest_restaurant.mp3',
        '/wɛər ɪz ðə ˈnɪərɪst ˈrɛstərɒnt/', 'Nhà hàng gần nhất ở đâu?', 'SENTENCE', NULL),
       ('I don''t understand.', '/audio/sentence/i_dont_understand.mp3', '/aɪ doʊnt ˌʌndərˈstænd/', 'Tôi không hiểu.',
        'SENTENCE', NULL),
       ('Could you speak slower?', '/audio/sentence/speak_slower.mp3', '/kʊd juː spiːk ˈsloʊər/',
        'Bạn có thể nói chậm hơn được không?', 'SENTENCE', NULL),
       ('Have a nice day!', '/audio/sentence/nice_day.mp3', '/hæv ə naɪs deɪ/', 'Chúc bạn một ngày tốt lành!',
        'SENTENCE', NULL),
       ('The weather is beautiful today.', '/audio/sentence/weather_beautiful.mp3', '/ðə ˈwɛðər ɪz ˈbjuːtɪfəl təˈdeɪ/',
        'Thời tiết hôm nay thật đẹp.', 'SENTENCE', NULL),
       ('I need to buy some groceries.', '/audio/sentence/buy_groceries.mp3', '/aɪ niːd tuː baɪ səm ˈɡroʊsəriz/',
        'Tôi cần mua một ít hàng tạp hóa.', 'SENTENCE', NULL),
       ('What time is it?', '/audio/sentence/what_time.mp3', '/wɒt taɪm ɪz ɪt/', 'Bây giờ là mấy giờ?', 'SENTENCE',
        NULL),
       ('My flight departs at 10 AM.', '/audio/sentence/flight_departs.mp3', '/maɪ flaɪt dɪˈpɑːrts æt 10 eɪ.ɛm/',
        'Chuyến bay của tôi khởi hành lúc 10 giờ sáng.', 'SENTENCE', NULL),
       ('She is a very talented singer.', '/audio/sentence/talented_singer.mp3', '/ʃiː ɪz ə ˈvɛri ˈtæləntɪd ˈsɪŋər/',
        'Cô ấy là một ca sĩ rất tài năng.', 'SENTENCE', NULL),
       ('He works as a software engineer.', '/audio/sentence/software_engineer.mp3',
        '/hiː wɜːrks æz ə ˈsɒftweər ˌɛndʒɪˈnɪər/', 'Anh ấy làm kỹ sư phần mềm.', 'SENTENCE', NULL),
       ('They are planning a trip to Japan.', '/audio/sentence/trip_to_japan.mp3',
        '/ðeɪ ɑːr ˈplænɪŋ ə trɪp tuː dʒəˈpæn/', 'Họ đang lên kế hoạch cho chuyến đi đến Nhật Bản.', 'SENTENCE', NULL),
       ('Actions speak louder than words.', '/audio/sentence/actions_speak.mp3', '/ˈækʃənz spiːk ˈlaʊdər ðæn wɜːrdz/',
        'Hành động nói lên nhiều hơn lời nói.', 'SENTENCE', NULL),
       ('What do you do for a living?', '/audio/sentence/for_a_living.mp3', '/wɒt duː juː duː fɔːr ə ˈlɪvɪŋ/',
        'Bạn làm nghề gì?', 'SENTENCE', NULL),
       ('Honesty is the best policy.', '/audio/sentence/honesty_policy.mp3', '/ˈɒnəsti ɪz ðə bɛst ˈpɒləsi/',
        'Trung thực là chính sách tốt nhất.', 'SENTENCE', NULL),
       ('I need a cup of coffee.', '/audio/sentence/cup_of_coffee.mp3', '/aɪ niːd ə kʌp ʌv ˈkɔːfi/',
        'Tôi cần một tách cà phê.', 'SENTENCE', NULL),
       ('The early bird catches the worm.', '/audio/sentence/early_bird.mp3', '/ðiː ˈɜːrli bɜːrd ˈkætʃɪz ðə wɜːrm/',
        'Trâu chậm uống nước đục.', 'SENTENCE', NULL),
       ('Education is key to success.', '/audio/sentence/education_key.mp3', '/ˌɛdʒuˈkeɪʃən ɪz kiː tuː səkˈsɛs/',
        'Giáo dục là chìa khóa thành công.', 'SENTENCE', NULL),
       ('I''m looking forward to the weekend.', '/audio/sentence/looking_forward.mp3',
        '/aɪm ˈlʊkɪŋ ˈfɔːrwərd tuː ðə ˈwiːkɛnd/', 'Tôi đang mong chờ cuối tuần.', 'SENTENCE', NULL),
       ('It''s raining cats and dogs.', '/audio/sentence/raining_cats_dogs.mp3', '/ɪts ˈreɪnɪŋ kæts ænd dɔːɡz/',
        'Trời đang mưa tầm tã.', 'SENTENCE', NULL),
       ('Where did you grow up?', '/audio/sentence/grow_up.mp3', '/wɛər dɪd juː ɡroʊ ʌp/', 'Bạn lớn lên ở đâu?',
        'SENTENCE', NULL),
       ('Knowledge is power.', '/audio/sentence/knowledge_power.mp3', '/ˈnɒlɪdʒ ɪz ˈpaʊər/', 'Kiến thức là sức mạnh.',
        'SENTENCE', NULL),
       ('I agree with you.', '/audio/sentence/agree_with_you.mp3', '/aɪ əˈɡriː wɪð juː/', 'Tôi đồng ý với bạn.',
        'SENTENCE', NULL),
       ('I disagree with you.', '/audio/sentence/disagree_with_you.mp3', '/aɪ ˌdɪsəˈɡriː wɪð juː/',
        'Tôi không đồng ý với bạn.', 'SENTENCE', NULL),
       ('That''s a great idea.', '/audio/sentence/great_idea.mp3', '/ðæts ə ɡreɪt aɪˈdiːə/', 'Đó là một ý kiến hay.',
        'SENTENCE', NULL),
       ('Can I have the bill, please?', '/audio/sentence/have_the_bill.mp3', '/kæn aɪ hæv ðə bɪl pliːz/',
        'Làm ơn cho tôi hóa đơn.', 'SENTENCE', NULL),
       ('It''s nice to meet you.', '/audio/sentence/nice_to_meet_you.mp3', '/ɪts naɪs tuː miːt juː/',
        'Rất vui được gặp bạn.', 'SENTENCE', NULL),
       ('See you later.', '/audio/sentence/see_you_later.mp3', '/siː juː ˈleɪtər/', 'Hẹn gặp lại bạn sau.', 'SENTENCE',
        NULL),
       ('Good morning!', '/audio/sentence/good_morning.mp3', '/ɡʊd ˈmɔːrnɪŋ/', 'Chào buổi sáng!', 'SENTENCE', NULL),
       ('Good evening!', '/audio/sentence/good_evening.mp3', '/ɡʊd ˈiːvnɪŋ/', 'Chào buổi tối!', 'SENTENCE', NULL),
       ('Good night!', '/audio/sentence/good_night.mp3', '/ɡʊd naɪt/', 'Chúc ngủ ngon!', 'SENTENCE', NULL),
       ('Thank you very much.', '/audio/sentence/thank_you.mp3', '/θæŋk juː ˈvɛri mʌtʃ/', 'Cảm ơn bạn rất nhiều.',
        'SENTENCE', NULL),
       ('You''re welcome.', '/audio/sentence/youre_welcome.mp3', '/jʊər ˈwɛlkəm/', 'Không có gì.', 'SENTENCE', NULL),
       ('Excuse me.', '/audio/sentence/excuse_me.mp3', '/ɪkˈskjuːs miː/', 'Xin lỗi (khi làm phiền).', 'SENTENCE', NULL),
       ('I''m sorry.', '/audio/sentence/im_sorry.mp3', '/aɪm ˈsɔːri/', 'Tôi xin lỗi.', 'SENTENCE', NULL),
       ('How much does it cost?', '/audio/sentence/how_much.mp3', '/haʊ mʌtʃ dʌz ɪt kɔːst/', 'Cái này giá bao nhiêu?',
        'SENTENCE', NULL),
       ('I''d like to make a reservation.', '/audio/sentence/reservation.mp3', '/aɪd laɪk tuː meɪk ə ˌrɛzərˈveɪʃən/',
        'Tôi muốn đặt chỗ.', 'SENTENCE', NULL),
       ('The book is on the table.', '/audio/sentence/book_on_table.mp3', '/ðə bʊk ɪz ɒn ðə ˈteɪbəl/',
        'Quyển sách ở trên bàn.', 'SENTENCE', NULL),
       ('She sings beautifully.', '/audio/sentence/sings_beautifully.mp3', '/ʃiː sɪŋz ˈbjuːtɪfəli/',
        'Cô ấy hát rất hay.', 'SENTENCE', NULL),
       ('He runs very fast.', '/audio/sentence/runs_fast.mp3', '/hiː rʌnz ˈvɛri fæst/', 'Anh ấy chạy rất nhanh.',
        'SENTENCE', NULL),
       ('We are learning about history.', '/audio/sentence/learning_history.mp3', '/wiː ɑːr ˈlɜːrnɪŋ əˈbaʊt ˈhɪstəri/',
        'Chúng tôi đang học về lịch sử.', 'SENTENCE', NULL),
       ('Never give up.', '/audio/sentence/never_give_up.mp3', '/ˈnɛvər ɡɪv ʌp/', 'Đừng bao giờ bỏ cuộc.', 'SENTENCE',
        NULL),
       ('Follow your dreams.', '/audio/sentence/follow_dreams.mp3', '/ˈfɒloʊ jɔːr driːmz/', 'Theo đuổi ước mơ của bạn.',
        'SENTENCE', NULL),
       ('Time is money.', '/audio/sentence/time_is_money.mp3', '/taɪm ɪz ˈmʌni/', 'Thời gian là tiền bạc.', 'SENTENCE',
        NULL);

-- === LOẠI: PARAGRAPH (Luyện đoạn) - 50 bản ghi ===
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id)
VALUES ('Hello, my name is Alex. I am learning English because I want to travel the world. I practice speaking every day with my friends. It is difficult, but I enjoy it.',
        '/audio/paragraph/intro_alex.mp3',
        '/həˈloʊ maɪ neɪm ɪz ˈælɛks. aɪ æm ˈlɜrnɪŋ ˈɪŋɡlɪʃ bɪˈkɒz aɪ wɑːnt tə ˈtrævəl ðə wɜːrld. aɪ ˈpræktɪs ˈspiːkɪŋ ˈɛvri deɪ wɪð maɪ frɛndz. ɪt ɪz ˈdɪfɪkəlt, bət aɪ ɪnˈdʒɔɪ ɪt./',
        'Xin chào, tên tôi là Alex. Tôi đang học tiếng Anh vì tôi muốn đi du lịch vòng quanh thế giới. Tôi luyện nói mỗi ngày với bạn bè. Điều đó khó, nhưng tôi thích nó.',
        'PARAGRAPH', NULL),
       ('Reading books is one of my favorite hobbies. It helps me relax and learn new things. I especially love fantasy novels. They transport me to magical worlds.',
        '/audio/paragraph/hobbies_reading.mp3',
        '/ˈriːdɪŋ bʊks ɪz wʌn əv maɪ ˈfeɪvərɪt ˈhɒbiz. ɪt hɛlps miː rɪˈlæks ənd lɜːrn nuː θɪŋz. aɪ ɪˈspɛʃəli lʌv ˈfæntəsi ˈnɒvəlz. ðeɪ trænspɔːrt miː tuː ˈmædʒɪkəl wɜːrldz./',
        'Đọc sách là một trong những sở thích của tôi. Nó giúp tôi thư giãn và học hỏi điều mới. Tôi đặc biệt yêu thích tiểu thuyết giả tưởng. Chúng đưa tôi đến những thế giới kỳ diệu.',
        'PARAGRAPH', NULL),
       ('Technology has changed our lives in many ways. We can now connect with people from all over the globe. The internet provides access to vast amounts of information. However, it''s important to use it wisely.',
        '/audio/paragraph/technology.mp3',
        '/tɛkˈnɒlədʒi hæz tʃeɪn[d]ʒd ˈaʊər laɪvz ɪn ˈmɛni weɪz. wi kæn naʊ kəˈnɛkt wɪð ˈpiːpəl frəm ɔːl ˈoʊvər ðə globe. ði ˈɪntərnɛt prəˈvaɪdz ˈækˌsɛs tuː væst əˈmaʊnts əv ˌɪnfərˈmeɪʃən. ˈhaʊˌɛvə, ɪts ɪmˈpɔːrtənt tə juːz ɪt ˈwaɪzli./',
        'Công nghệ đã thay đổi cuộc sống của chúng ta theo nhiều cách. Giờ đây chúng ta có thể kết nối với mọi người từ khắp nơi trên thế giới. Internet cung cấp quyền truy cập vào lượng thông tin khổng lồ. Tuy nhiên, điều quan trọng là phải sử dụng nó một cách khôn ngoan.',
        'PARAGRAPH', NULL),
       ('Climate change is a significant global challenge. Rising temperatures and extreme weather events are becoming more common. We all need to take action to reduce our carbon footprint and protect the planet.',
        '/audio/paragraph/climate_change.mp3',
        '/ˈklaɪmət tʃeɪndʒ ɪz ə sɪɡˈnɪfɪkənt ˈɡloʊbəl ˈtʃælɪndʒ. ˈraɪzɪŋ ˈtɛmpərətʃərz ənd ɪkˈstriːm ˈwɛðər ɪˈvɛnts ɑːr bɪˈkʌmɪŋ mɔːr ˈkɒmən. wi ɔːl niːd tə teɪk ˈækʃən tə rɪˈdjuːs aʊər ˈkɑːrbən ˈfʊtprɪnt ənd prəˈtɛkt ðə ˈplænɪt./',
        'Biến đổi khí hậu là một thách thức toàn cầu đáng kể. Nhiệt độ tăng và các hiện tượng thời tiết khắc nghiệt đang trở nên phổ biến hơn. Tất cả chúng ta cần hành động để giảm lượng khí thải carbon và bảo vệ hành tinh.',
        'PARAGRAPH', NULL),
       ('A healthy lifestyle includes a balanced diet and regular exercise. Eating fruits and vegetables is important. Physical activity helps keep your body strong and your mind clear. Remember to also get enough sleep.',
        '/audio/paragraph/healthy_lifestyle.mp3',
        '/ə ˈhɛlθi ˈlaɪfstaɪl ɪnˈkluːdz ə ˈbælənst ˈdaɪət ənd ˈrɛɡjʊlər ˈɛksərsaɪz. ˈiːtɪŋ fruːts ənd ˈvɛdʒtəbəlz ɪz ɪmˈpɔːrtənt. ˈfɪzɪkəl ækˈtɪvɪti hɛlps kiːp jɔːr ˈbɒdi strɔŋ ənd jɔːr maɪnd klɪər. rɪˈmɛmbər tə ˈɔːlsoʊ ɡɛt ɪˈnʌf sliːp./',
        'Một lối sống lành mạnh bao gồm chế độ ăn uống cân bằng và tập thể dục thường xuyên. Ăn trái cây và rau quả là quan trọng. Hoạt động thể chất giúp giữ cho cơ thể bạn khỏe mạnh và tinh thần minh mẫn. Hãy nhớ ngủ đủ giấc nữa nhé.',
        'PARAGRAPH', NULL),
       ('Learning a new language opens up many doors. It can improve your career prospects and help you understand other cultures. While it requires dedication, the rewards are immense. Don''t be afraid to make mistakes.',
        '/audio/paragraph/learning_language.mp3',
        '/ˈlɜːrnɪŋ ə nuː ˈlæŋɡwɪdʒ ˈoʊpənz ʌp ˈmɛni dɔːrz. ɪt kən ɪmˈpruːv jɔːr kəˈrɪər ˈprɒspɛkts ənd hɛlp juː ˌʌndərˈstænd ˈʌðər ˈkʌltʃərz. waɪl ɪt rɪˈkwaɪərz ˌdɛdɪˈkeɪʃən, ðə rɪˈwɔːrdz ɑːr ɪˈmɛns. doʊnt biː əˈfreɪd tə meɪk mɪˈsteɪks./',
        'Học một ngôn ngữ mới mở ra nhiều cánh cửa. Nó có thể cải thiện triển vọng nghề nghiệp của bạn và giúp bạn hiểu các nền văn hóa khác. Mặc dù đòi hỏi sự cống hiến, phần thưởng là vô cùng to lớn. Đừng ngại mắc lỗi.',
        'PARAGRAPH', NULL),
       ('Public transportation is a great way to reduce traffic congestion and pollution. Taking the bus or train is often cheaper and less stressful than driving. Many cities are investing in improving their public transit systems.',
        '/audio/paragraph/public_transport.mp3',
        '/ˈpʌblɪk ˌtrænspərˈteɪʃən ɪz ə ɡreɪt weɪ tə rɪˈdjuːs ˈtræfɪk kənˈdʒɛstʃən ənd pəˈluːʃən. ˈteɪkɪŋ ðə bʌs ɔːr treɪn ɪz ˈɒfən ˈtʃiːpər ənd lɛs ˈstrɛsfəl ðæn ˈdraɪvɪŋ. ˈmɛni ˈsɪtiz ɑːr ɪnˈvɛstɪŋ ɪn ɪmˈpruːvɪŋ ðɛər ˈpʌblɪk ˈtrænzɪt ˈsɪstəmz./',
        'Phương tiện giao thông công cộng là một cách tuyệt vời để giảm tắc nghẽn giao thông và ô nhiễm. Đi xe buýt hoặc tàu hỏa thường rẻ hơn và ít căng thẳng hơn so với lái xe. Nhiều thành phố đang đầu tư cải thiện hệ thống giao thông công cộng của họ.',
        'PARAGRAPH', NULL),
       ('Volunteering in your community is a rewarding experience. It allows you to give back and help those in need. You can also meet new people and learn valuable skills. Many organizations are looking for volunteers.',
        '/audio/paragraph/volunteering.mp3',
        '/ˌvɒlənˈtɪərɪŋ ɪn jɔːr kəˈmjuːnəti ɪz ə rɪˈwɔːrdɪŋ ɪkˈspɪəriəns. ɪt əˈlaʊz juː tə ɡɪv bæk ənd hɛlp ðoʊz ɪn niːd. juː kæn ˈɔːlsoʊ miːt nuː ˈpiːpəl ənd lɜːrn ˈvæljʊəbəl skɪlz. ˈmɛni ˌɔːɡənaɪˈzeɪʃənz ɑːr ˈlʊkɪŋ fɔːr ˌvɒlənˈtɪərz./',
        'Tình nguyện trong cộng đồng của bạn là một trải nghiệm bổ ích. Nó cho phép bạn đền đáp và giúp đỡ những người gặp khó khăn. Bạn cũng có thể gặp gỡ những người mới và học hỏi các kỹ năng quý giá. Nhiều tổ chức đang tìm kiếm tình nguyện viên.',
        'PARAGRAPH', NULL),
       ('The solar system is a fascinating place. Our planet, Earth, is one of eight planets orbiting the Sun. Scientists use telescopes and space probes to study distant worlds and search for signs of life.',
        '/audio/paragraph/solar_system.mp3',
        '/ðə ˈsoʊlər ˈsɪstəm ɪz ə ˈfæsɪneɪtɪŋ pleɪs. ˈaʊər ˈplænɪt ɜːrθ ɪz wʌn əv eɪt ˈplænɪts ˈɔːrbɪtɪŋ ðə sʌn. ˈsaɪəntɪsts juːz ˈtɛlɪˌskoʊps ənd speɪs proʊbz tə ˈstʌdi ˈdɪstənt wɜːrldz ənd sɜːrtʃ fər saɪnz əv laɪf./',
        'Hệ mặt trời là một nơi hấp dẫn. Hành tinh của chúng ta, Trái Đất, là một trong tám hành tinh quay quanh Mặt trời. Các nhà khoa học sử dụng kính thiên văn và tàu vũ trụ để nghiên cứu các thế giới xa xôi và tìm kiếm dấu hiệu của sự sống.',
        'PARAGRAPH', NULL),
       ('Music is a universal language. It can express emotions that words cannot. Different cultures have their own unique musical styles. Whether you play an instrument or just listen, music enriches our lives.',
        '/audio/paragraph/music.mp3',
        '/ˈmjuːzɪk ɪz ə ˌjuːnɪˈvɜːrsəl ˈlæŋɡwɪdʒ. ɪt kæn ɪkˈsprɛs ɪˈmoʊʃənz ðət wɜːrdz ˈkænɒt. ˈdɪfrənt ˈkʌltʃərz hæv ðɛər oʊn juːˈniːk ˈmjuːzɪkəl staɪlz. ˈwɛðər juː pleɪ ən ˈɪnstrəmənt ɔːr dʒʌst ˈlɪsən, ˈmjuːzɪk ɪnˈrɪtʃɪz aʊər laɪvz./',
        'Âm nhạc là một ngôn ngữ toàn cầu. Nó có thể diễn tả những cảm xúc mà lời nói không thể. Các nền văn hóa khác nhau có phong cách âm nhạc độc đáo của riêng họ. Dù bạn chơi một nhạc cụ hay chỉ lắng nghe, âm nhạc làm phong phú thêm cuộc sống của chúng ta.',
        'PARAGRAPH', NULL),
       ('Cooking at home can be both fun and healthy. You have complete control over the ingredients. You can try new recipes from around the world. It''s also a great way to save money compared to eating out.',
        '/audio/paragraph/cooking.mp3',
        '/ˈkʊkɪŋ æt hoʊm kæn biː boʊθ fʌn ənd ˈhɛlθi. juː hæv kəmˈpliːt kənˈtroʊl ˈoʊvər ði ɪnˈgriːdiənts. juː kæn traɪ nuː ˈrɛsɪpiz frəm əˈraʊnd ðə wɜːrld. ɪts ˈɔːlsoʊ ə ɡreɪt weɪ tə seɪv ˈmʌni kəmˈpɛrd tə ˈiːtɪŋ aʊt./',
        'Nấu ăn tại nhà có thể vừa vui vừa tốt cho sức khỏe. Bạn hoàn toàn kiểm soát được các thành phần. Bạn có thể thử các công thức nấu ăn mới từ khắp nơi trên thế giới. Đó cũng là một cách tuyệt vời để tiết kiệm tiền so với việc đi ăn ngoài.',
        'PARAGRAPH', NULL),
       ('The internet is a powerful tool for education. Online courses and tutorials are available on almost any subject. Students can learn at their own pace. However, it is important to find reliable and accurate sources of information.',
        '/audio/paragraph/internet_education.mp3',
        '/ði ˈɪntərnɛt ɪz ə ˈpaʊərfəl tuːl fə ˌɛdʒuˈkeɪʃən. ˈɒnlaɪn ˈkɔːrsɪz ənd tjuːˈtɔːriəlz ər əˈveɪləbəl ɒn ˈɔːlməʊst ˈɛni ˈsʌbdʒɛkt. ˈstjuːdənts kæn lɜːrn æt ðɛər oʊn peɪs. ˈhaʊˌɛvə, ɪt ɪz ɪmˈpɔːrtənt tə faɪnd rɪˈlaɪəbl ənd ˈækjʊrət ˈsɔːrsɪz əv ˌɪnfərˈmeɪʃən./',
        'Internet là một công cụ giáo dục mạnh mẽ. Các khóa học và hướng dẫn trực tuyến có sẵn về hầu hết mọi chủ đề. Học sinh có thể học theo tốc độ của riêng mình. Tuy nhiên, điều quan trọng là phải tìm được các nguồn thông tin đáng tin cậy và chính xác.',
        'PARAGRAPH', NULL),
       ('Maintaining good mental health is as important as physical health. Activities like meditation, spending time in nature, and talking to friends can help reduce stress. Don''t hesitate to seek professional help if you feel overwhelmed.',
        '/audio/paragraph/mental_health.mp3',
        '/meɪnˈteɪnɪŋ ɡʊd ˈmɛntl hɛlθ ɪz əz ɪmˈpɔːrtənt æz ˈfɪzɪkəl hɛlθ. ækˈtɪvɪtiz laɪk ˌmɛdɪˈteɪʃən, ˈspɛndɪŋ taɪm ɪn ˈneɪtʃər, ənd ˈtɔːkɪŋ tə frɛndz kæn hɛlp rɪˈdjuːs strɛs. doʊnt ˈhɛzɪteɪt tə siːk prəˈfɛʃənəl hɛlp ɪf juː fiːl ˌoʊvərˈwɛlmd./',
        'Duy trì sức khỏe tinh thần tốt cũng quan trọng như sức khỏe thể chất. Các hoạt động như thiền, dành thời gian cho thiên nhiên và nói chuyện với bạn bè có thể giúp giảm căng thẳng. Đừng ngần ngại tìm sự giúp đỡ chuyên nghiệp nếu bạn cảm thấy quá tải.',
        'PARAGRAPH', NULL),
       ('Artificial intelligence (AI) is rapidly advancing. It is being used in fields from medicine to transportation. AI has the potential to solve complex problems, but it also raises important ethical questions that society must address.',
        '/audio/paragraph/ai.mp3',
        '/ˌɑːrtɪˈfɪʃəl ɪnˈtɛlɪdʒəns ɪz ˈræpɪdli ədˈvɑːnsɪŋ. ɪt ɪz ˈbiːɪŋ juːzd ɪn fiːldz frəm ˈmɛdɪsən tuː ˌtrænspərˈteɪʃən. eɪ.aɪ hæz ðə pəˈtɛnʃəl tə sɒlv kəmˈplɛks ˈprɒbləmz, bət ɪt ˈɔːlsoʊ ˈreɪzɪz ɪmˈpɔːrtənt ˈɛθɪkəl ˈkwɛs.tʃənz ðət səˈsaɪəti məst əˈdrɛs./',
        'Trí tuệ nhân tạo (AI) đang phát triển nhanh chóng. Nó đang được sử dụng trong các lĩnh vực từ y học đến giao thông vận tải. AI có tiềm năng giải quyết các vấn đề phức tạp, nhưng nó cũng đặt ra các câu hỏi đạo đức quan trọng mà xã hội phải giải quyết.',
        'PARAGRAPH', NULL),
       ('Travel exposes us to new perspectives. Experiencing different customs and traditions broadens our understanding of the world. It challenges our assumptions and encourages us to be more open-minded. Every journey is a learning opportunity.',
        '/audio/paragraph/travel.mp3',
        '/ˈtrævəl ɪkˈspoʊzɪz ʌs tə nuː pərˈspɛktɪvz. ɪkˈspɪəriənsɪŋ ˈdɪfrənt ˈkʌstəmz ənd trəˈdɪʃənz ˈbrɔːdənz aʊər ˌʌndərˈstændɪŋ əv ðə wɜːrld. ɪt ˈtʃælɪndʒɪz aʊər əˈsʌmpʃənz ənd ɪnˈkʌrɪdʒɪz ʌs tə biː mɔːr ˈoʊpən ˈmaɪndɪd. ˈɛvri ˈdʒɜːrni ɪz ə ˈlɜːrnɪŋ ˌɒpərˈtjuːnəti./',
        'Du lịch cho chúng ta tiếp xúc với những quan điểm mới. Trải nghiệm các phong tục và truyền thống khác nhau giúp mở rộng hiểu biết của chúng ta về thế giới. Nó thách thức các giả định của chúng ta và khuyến khích chúng ta cởi mở hơn. Mỗi cuộc hành trình là một cơ hội học hỏi.',
        'PARAGRAPH', NULL),
       ('History teaches us valuable lessons from the past. By studying the successes and failures of previous generations, we can make better decisions for the future. Museums and historical sites help preserve this important knowledge.',
        '/audio/paragraph/history.mp3',
        '/ˈhɪstəri ˈtiːtʃɪz ʌs ˈvæljʊəbəl ˈlɛsənz frəm ðə pæst. baɪ ˈstʌdiɪŋ ðə ˈsʌksɛsɪz ənd ˈfeɪljərz əv ˈpriːviəs ˌdʒɛnəˈreɪʃənz, wi kæn meɪk ˈbɛtər dɪˈsɪʒənz fər ðə ˈfjuːtʃər. mjuːˈziːəmz ənd hɪˈstɒrɪkəl saɪts hɛlp prɪˈzɜːrv ðɪs ɪmˈpɔːrtənt ˈnɒlɪdʒ./',
        'Lịch sử dạy chúng ta những bài học quý giá từ quá khứ. Bằng cách nghiên cứu những thành công và thất bại của các thế hệ trước, chúng ta có thể đưa ra quyết định tốt hơn cho tương lai. Các bảo tàng và di tích lịch sử giúp bảo tồn kiến thức quan trọng này.',
        'PARAGRAPH', NULL),
       ('My favorite season is autumn. The weather is cool and comfortable. The leaves on the trees turn beautiful shades of red, orange, and yellow. It''s the perfect time for hiking and drinking hot chocolate.',
        '/audio/paragraph/autumn.mp3',
        '/maɪ ˈfeɪvərɪt ˈsiːzən ɪz ˈɔːtəm. ðə ˈwɛðər ɪz kuːl ənd ˈkʌmfərtəbəl. ðə liːvz ɒn ðə triːz tɜːrn ˈbjuːtəfəl ʃeɪdz əv rɛd, ˈɒrɪndʒ, ənd ˈjɛloʊ. ɪts ðə ˈpɜːrfɪkt taɪm fər ˈhaɪkɪŋ ənd ˈdrɪŋkɪŋ hɒt ˈtʃɒklət./',
        'Mùa yêu thích của tôi là mùa thu. Thời tiết mát mẻ và dễ chịu. Lá trên cây chuyển sang các sắc thái đỏ, cam và vàng tuyệt đẹp. Đó là thời điểm hoàn hảo để đi bộ đường dài và uống sô cô la nóng.',
        'PARAGRAPH', NULL),
       ('Setting personal goals is important for growth. Having a clear objective helps you stay motivated. Break down large goals into smaller, manageable steps. Celebrate your progress along the way.',
        '/audio/paragraph/goals.mp3',
        '/ˈsɛtɪŋ ˈpɜːrsənəl ɡoʊlz ɪz ɪmˈpɔːrtənt fər ɡroʊθ. ˈhævɪŋ ə klɪər əbˈdʒɛktɪv hɛlps juː steɪ ˈmoʊtɪveɪtɪd. breɪk daʊn lɑːrdʒ ɡoʊlz ˈɪntuː ˈsmɔːlər, ˈmænɪdʒəbəl stɛps. ˈsɛləˌbreɪt jɔːr ˈprəʊɡrɛs əˈlɒŋ ðə weɪ./',
        'Đặt mục tiêu cá nhân là quan trọng cho sự phát triển. Có mục tiêu rõ ràng giúp bạn duy trì động lực. Hãy chia các mục tiêu lớn thành các bước nhỏ hơn, có thể quản lý được. Hãy ăn mừng sự tiến bộ của bạn trên đường đi.',
        'PARAGRAPH', NULL),
       ('Working from home has become increasingly common. It offers flexibility but also requires self-discipline. It''s important to have a dedicated workspace and maintain a regular schedule to stay productive.',
        '/audio/paragraph/work_from_home.mp3',
        '/ˈwɜːrkɪŋ frəm hoʊm hæz bɪˈkʌm ɪnˈkriːsɪŋli ˈkɒmən. ɪt ˈɒfərz flɛksəˈbɪləti bət ˈɔːlsoʊ rɪˈkwaɪərz sɛlfˈdɪsəplɪn. ɪts ɪmˈpɔːrtənt tə hæv ə ˈdɛdɪkeɪtɪd ˈwɜːrkˌspeɪs ənd meɪnˈteɪn ə ˈrɛɡjələr ˈskɛdjuːl tə steɪ prəˈdʌktɪv./',
        'Làm việc tại nhà ngày càng trở nên phổ biến. Nó mang lại sự linh hoạt nhưng cũng đòi hỏi tính tự giác. Điều quan trọng là phải có một không gian làm việc riêng và duy trì lịch trình đều đặn để duy trì năng suất.',
        'PARAGRAPH', NULL),
       ('The city is bustling with activity. People are rushing to work, cars are stuck in traffic, and cafes are full. In contrast, the countryside is quiet and peaceful. Both offer very different lifestyles.',
        '/audio/paragraph/city_vs_country.mp3',
        '/ðə ˈsɪti ɪz ˈbʌsəlɪŋ wɪð ækˈtɪvɪti. ˈpiːpəl ɑːr ˈrʌʃɪŋ tə wɜːrk, kɑːrz ər stʌk ɪn ˈtræfɪk, ənd ˈkæfeɪz ɑːr fʊl. ɪn ˈkɒntræst, ðə ˈkʌntrɪsaɪd ɪz ˈkwaɪət ənd ˈpiːsfəl. boʊθ ˈɒfər ˈvɛri ˈdɪfrənt ˈlaɪfstaɪlz./',
        'Thành phố nhộn nhịp hoạt động. Mọi người đang vội vã đi làm, xe cộ kẹt cứng, và các quán cà phê chật cứng. Ngược lại, vùng quê yên tĩnh và thanh bình. Cả hai đều cung cấp lối sống rất khác nhau.',
        'PARAGRAPH', NULL),
       ('Regular exercise has many benefits. It improves physical strength, boosts your immune system, and reduces stress. Even a short 30-minute walk each day can make a big difference to your overall health.',
        '/audio/paragraph/exercise_benefits.mp3',
        '/ˈrɛɡjələr ˈɛksərsaɪz hæz ˈmɛni ˈbɛnɪfɪts. ɪt ɪmˈpruːvz ˈfɪzɪkəl strɛŋθ, buːsts jɔːr ɪˈmjuːn ˈsɪstəm, ənd rɪˈdjuːsɪz strɛs. ˈiːvən ə ʃɔːrt ˈθɜːrti ˈmɪnɪt wɔːk iːtʃ deɪ kæn meɪk ə bɪɡ ˈdɪfrəns tə jɔːr ˈoʊvərɔːl hɛlθ./',
        'Tập thể dục thường xuyên có nhiều lợi ích. Nó cải thiện sức mạnh thể chất, tăng cường hệ thống miễn dịch và giảm căng thẳng. Ngay cả việc đi bộ 30 phút mỗi ngày cũng có thể tạo ra sự khác biệt lớn cho sức khỏe tổng thể của bạn.',
        'PARAGRAPH', NULL),
       ('There are many different types of art. Painting, sculpture, music, and dance are just a few examples. Art allows people to express their creativity and emotions. It is an important part of human culture.',
        '/audio/paragraph/art.mp3',
        '/ðɛər ɑːr ˈmɛni ˈdɪfrənt taɪps əv ɑːrt. ˈpeɪntɪŋ, ˈskʌlptʃər, ˈmjuːzɪk, ənd dæns ɑːr dʒʌst ə fjuː ɪɡˈzæmpəlz. ɑːrt əˈlaʊz ˈpiːpəl tə ɪkˈsprɛs ðɛər kriːeɪˈtɪvɪti ənd ɪˈmoʊʃənz. ɪt ɪz ən ɪmˈpɔːrtənt pɑːrt əv ˈhjuːmən ˈkʌltʃər./',
        'Có rất nhiều loại hình nghệ thuật khác nhau. Hội họa, điêu khắc, âm nhạc và khiêu vũ chỉ là một vài ví dụ. Nghệ thuật cho phép con người thể hiện sự sáng tạo và cảm xúc của mình. Nó là một phần quan trọng của văn hóa nhân loại.',
        'PARAGRAPH', NULL),
       ('A good night''s sleep is essential for health. It allows your body and mind to recharge. Most adults need 7-8 hours of sleep per night. Lack of sleep can affect your mood and concentration.',
        '/audio/paragraph/sleep.mp3',
        '/ə ɡʊd naɪts sliːp ɪz ɪˈsɛnʃəl fər hɛlθ. ɪt əˈlaʊz jɔːr ˈbɒdi ənd maɪnd tə ˌriːˈtʃɑːrdʒ. moʊst əˈdʌlts niːd ˈsɛvən tuː eɪt ˈaʊərz əv sliːp pɜːr naɪt. læk əv sliːp kæn əˈfɛkt jɔːr muːd ənd ˌkɒnsənˈtreɪʃən./',
        'Một giấc ngủ ngon là điều cần thiết cho sức khỏe. Nó cho phép cơ thể và tâm trí của bạn nạp lại năng lượng. Hầu hết người trưởng thành cần ngủ 7-8 giờ mỗi đêm. Thiếu ngủ có thể ảnh hưởng đến tâm trạng và sự tập trung của bạn.',
        'PARAGRAPH', NULL),
       ('Effective communication is a vital skill. It involves not only speaking clearly but also listening actively. Misunderstandings can often be avoided by paying close attention to what the other person is saying.',
        '/audio/paragraph/communication.mp3',
        '/ɪˈfɛktɪv kəˌmjuːnɪˈkeɪʃən ɪz ə ˈvaɪtəl skɪl. ɪt ɪnˈvɒlvz nɒt ˈoʊnli ˈspiːkɪŋ ˈklɪərli bət ˈɔːlsoʊ ˈlɪsənɪŋ ˈæktɪvli. ˌmɪsʌndərˈstændɪŋz kæn ˈɒfən biː əˈvɔɪdɪd baɪ ˈpeɪɪŋ kloʊs əˈtɛnʃən tə wɒt ði ˈʌðər ˈpɜːrsən ɪz ˈseɪɪŋ./',
        'Giao tiếp hiệu quả là một kỹ năng sống còn. Nó không chỉ bao gồm việc nói rõ ràng mà còn cả việc lắng nghe tích cực. Những hiểu lầm thường có thể được tránh bằng cách chú ý kỹ đến những gì người khác đang nói.',
        'PARAGRAPH', NULL),
       ('Financial literacy is the ability to understand and manage your money. This includes budgeting, saving, and investing. Learning these skills early can help you achieve long-term financial security.',
        '/audio/paragraph/financial_literacy.mp3',
        '/fəˈnænʃəl ˈlɪtərəsi ɪz ði əˈbɪlɪti tə ˌʌndərˈstænd ənd ˈmænɪdʒ jɔːr ˈmʌni. ðɪs ɪnˈkluːdz ˈbʌdʒɪtɪŋ, ˈseɪvɪŋ, ənd ɪnˈvɛstɪŋ. ˈlɜːrnɪŋ ðiːz skɪlz ˈɜːrli kæn hɛlp juː əˈtʃiːv lɒŋˈtɜːrm fəˈnænʃəl sɪˈkjʊərɪti./',
        'Hiểu biết về tài chính là khả năng hiểu và quản lý tiền của bạn. Điều này bao gồm lập ngân sách, tiết kiệm và đầu tư. Học những kỹ năng này sớm có thể giúp bạn đạt được an ninh tài chính lâu dài.',
        'PARAGRAPH', NULL),
       ('Space exploration pushes the boundaries of human knowledge. We send probes to other planets and build telescopes to see distant galaxies. This research helps us understand our place in the universe.',
        '/audio/paragraph/space_exploration.mp3',
        '/speɪs ˌɛkspləˈreɪʃən pʊʃɪz ðə ˈbaʊndəriz əv ˈhjuːmən ˈnɒlɪdʒ. wi sɛnd proʊbz tə ˈʌðər ˈplænɪts ənd bɪld ˈtɛlɪˌskoʊps tə siː ˈdɪstənt ˈɡæləksiz. ðɪs rɪˈsɜːrtʃ hɛlps ʌs ˌʌndərˈstænd aʊər pleɪs ɪn ðə ˈjuːnɪvɜːrs./',
        'Khám phá không gian đẩy lùi ranh giới của tri thức nhân loại. Chúng ta gửi tàu thăm dò đến các hành tinh khác và chế tạo kính thiên văn để nhìn thấy các thiên hà xa xôi. Nghiên cứu này giúp chúng ta hiểu vị trí của mình trong vũ trụ.',
        'PARAGRAPH', NULL),
       ('Social media connects people, but it also has downsides. It can be a source of misinformation and can negatively impact mental health. It is important to use these platforms mindfully and take regular breaks.',
        '/audio/paragraph/social_media.mp3',
        '/ˈsoʊʃəl ˈmiːdiə kəˈnɛkts ˈpiːpəl, bət ɪt ˈɔːlsoʊ hæz ˈdaʊnˌsaɪdz. ɪt kæn biː ə sɔːrs əv ˌmɪsɪnfərˈmeɪʃən ənd kæn ˈnɛɡətɪvli ˈɪmpækt ˈmɛntl hɛlθ. ɪt ɪz ɪmˈpɔːrtənt tə juːz ðiːz ˈplætfɔːrmz ˈmaɪndfəli ənd teɪk ˈrɛɡjələr breɪks./',
        'Mạng xã hội kết nối mọi người, nhưng nó cũng có mặt trái. Nó có thể là nguồn thông tin sai lệch và có thể tác động tiêu cực đến sức khỏe tâm thần. Điều quan trọng là sử dụng các nền tảng này một cách có ý thức và nghỉ ngơi thường xuyên.',
        'PARAGRAPH', NULL),
       ('Learning to code is a valuable skill in the modern world. It teaches you problem-solving and logical thinking. There are many free resources online to help you get started with programming.',
        '/audio/paragraph/coding.mp3',
        '/ˈlɜːrnɪŋ tə koʊd ɪz ə ˈvæljʊəbəl skɪl ɪn ðə ˈmɒdərn wɜːrld. ɪt ˈtiːtʃɪz juː ˈprɒbləmˌsɒlvɪŋ ənd ˈlɒdʒɪkəl ˈθɪŋkɪŋ. ðɛər ɑːr ˈmɛni friː rɪˈsɔːrsɪz ɒnˈlaɪn tə hɛlp juː ɡɛt ˈstɑːrtɪd wɪð ˈproʊɡræmɪŋ./',
        'Học lập trình là một kỹ năng quý giá trong thế giới hiện đại. Nó dạy bạn cách giải quyết vấn đề và tư duy logic. Có rất nhiều tài nguyên trực tuyến miễn phí để giúp bạn bắt đầu với lập trình.',
        'PARAGRAPH', NULL),
       ('Wildlife conservation is crucial for protecting endangered species. Human activities like deforestation and pollution threaten many animals. By supporting conservation efforts, we can help preserve biodiversity for future generations.',
        '/audio/paragraph/conservation.mp3',
        '/ˈwaɪldlaɪf ˌkɒnsərˈveɪʃən ɪz ˈkruːʃəl fər prəˈtɛktɪŋ ɪnˈdeɪndʒərd ˈspiːʃiːz. ˈhjuːmən ækˈtɪvɪtiz laɪk ˌdɛfərɪˈsteɪʃən ənd pəˈluːʃən ˈθrɛtn ˈmɛni ˈænɪməlz. baɪ səˈpɔːrtɪŋ ˌkɒnsərˈveɪʃən ˈɛfərts, wi kæn hɛlp prɪˈzɜːrv ˌbaɪəʊdaɪˈvɜːrsɪti fər ˈfjuːtʃər ˌdʒɛnəˈreɪʃənz./',
        'Bảo tồn động vật hoang dã là rất quan trọng để bảo vệ các loài có nguy cơ tuyệt chủng. Các hoạt động của con người như phá rừng và ô nhiễm đe dọa nhiều loài động vật. Bằng cách hỗ trợ các nỗ lực bảo tồn, chúng ta có thể giúp bảo tồn đa dạng sinh học cho các thế hệ tương lai.',
        'PARAGRAPH', NULL),
       ('The importance of family cannot be overstated. Your family provides a support system and a sense of belonging. Spending quality time with loved ones strengthens these bonds and creates lasting memories.',
        '/audio/paragraph/family.mp3',
        '/ði ɪmˈpɔːrtəns əv ˈfæməli kənˈnɒt biː ˌoʊvərˈsteɪtɪd. jɔːr ˈfæməli prəˈvaɪdz ə səˈpɔːrt ˈsɪstəm ənd ə sɛns əv bɪˈlɒŋɪŋ. ˈspɛndɪŋ ˈkwɒlɪti taɪm wɪð lʌvd wʌnz ˈstrɛŋθənz ðiz bɒndz ənd kriːˈeɪts ˈlɑːstɪŋ ˈmɛməriz./',
        'Tầm quan trọng của gia đình là không thể phóng đại. Gia đình bạn cung cấp một hệ thống hỗ trợ và cảm giác thân thuộc. Dành thời gian chất lượng với những người thân yêu sẽ củng cố những mối quan hệ này và tạo ra những kỷ niệm lâu dài.',
        'PARAGRAPH', NULL),
       ('Renewable energy sources like solar and wind power are key to fighting climate change. They do not produce greenhouse gases. Governments are investing in these technologies to build a sustainable future.',
        '/audio/paragraph/renewable_energy.mp3',
        '/rɪˈnjuːəbl ˈɛnərdʒi ˈsɔːsɪz laɪk ˈsoʊlər ənd wɪnd ˈpaʊər ɑːr kiː tə ˈfaɪtɪŋ ˈklaɪmət tʃeɪndʒ. ðeɪ duː nɒt prəˈdjuːs ˈgriːnhaʊs ˈɡæsɪz. ˈɡʌvənmənts ɑːr ɪnˈvɛstɪŋ ɪn ðiz tɛkˈnɒlədʒiz tə bɪld ə səˈsteɪnəbəl ˈfjuːtʃər./',
        'Các nguồn năng lượng tái tạo như năng lượng mặt trời và gió là chìa khóa để chống biến đổi khí hậu. Chúng không tạo ra khí nhà kính. Các chính phủ đang đầu tư vào những công nghệ này để xây dựng một tương lai bền vững.',
        'PARAGRAPH', NULL),
       ('Globalization has connected the world through trade and culture. You can buy products from anywhere and communicate instantly. However, it also presents challenges, such as economic inequality and the loss of local traditions.',
        '/audio/paragraph/globalization.mp3',
        '/ˌɡloʊbəlaɪˈzeɪʃən hæz kəˈnɛktɪd ðə wɜːrld θruː treɪd ənd ˈkʌltʃər. juː kæn baɪ ˈprɒdʌkts frəm ˈɛnɪwɛər ənd kəˈmjuːnɪkeɪt ˈɪnstəntli. ˈhaʊˌɛvə, ɪt ˈɔːlsoʊ prɪˈzɛnts ˈtʃælɪndʒɪz sʌtʃ æz ˌiːkəˈnɒmɪk ˌɪnɪˈkwɒlɪti ənd ðə lɒs əv ˈloʊkəl trəˈdɪʃənz./',
        'Toàn cầu hóa đã kết nối thế giới thông qua thương mại và văn hóa. Bạn có thể mua sản phẩm từ bất cứ đâu và giao tiếp ngay lập tức. Tuy nhiên, nó cũng đặt ra những thách thức, chẳng hạn như bất bình đẳng kinh tế và mất đi các truyền thống địa phương.',
        'PARAGRAPH', NULL),
       ('Pets can bring great joy to our lives. A dog or a cat can be a wonderful companion. They teach us responsibility and provide unconditional love. Taking care of a pet is a big commitment, but it is very rewarding.',
        '/audio/paragraph/pets.mp3',
        '/pɛts kæn brɪŋ ɡreɪt dʒɔɪ tə aʊər laɪvz. ə dɒɡ ɔːr ə kæt kæn biː ə ˈwʌndərfəl kəmˈpænjən. ðeɪ tiːtʃ ʌs rɪˌspɒnsəˈbɪləti ənd prəˈvaɪd ˌʌnkənˈdɪʃənəl lʌv. ˈteɪkɪŋ keər əv ə pɛt ɪz ə bɪɡ kəˈmɪtmənt, bət ɪt ɪz ˈvɛri rɪˈwɔːrdɪŋ./',
        'Thú cưng có thể mang lại niềm vui lớn cho cuộc sống của chúng ta. Một con chó hay một con mèo có thể là một người bạn đồng hành tuyệt vời. Chúng dạy chúng ta trách nhiệm và cung cấp tình yêu vô điều kiện. Chăm sóc thú cưng là một cam kết lớn, nhưng nó rất xứng đáng.',
        'PARAGRAPH', NULL),
       ('Food is an important part of every culture. Traditional recipes are passed down through generations. Trying new foods is a great way to experience a different culture when you travel.',
        '/audio/paragraph/food_culture.mp3',
        '/fuːd ɪz ən ɪmˈpɔːrtənt pɑːrt əv ˈɛvri ˈkʌltʃər. trəˈdɪʃənəl ˈrɛsɪpiz ɑːr pɑːst daʊn θruː ˌdʒɛnəˈreɪʃənz. ˈtraɪɪŋ nuː fuːdz ɪz ə ɡreɪt weɪ tə ɪkˈspɪəriəns ə ˈdɪfrənt ˈkʌltʃər wɛn juː ˈtrævəl./',
        'Ẩm thực là một phần quan trọng của mọi nền văn hóa. Các công thức nấu ăn truyền thống được truyền qua nhiều thế hệ. Thử các món ăn mới là một cách tuyệt vời để trải nghiệm một nền văn hóa khác khi bạn đi du lịch.',
        'PARAGRAPH', NULL),
       ('The scientific method is a process for understanding the world. It involves making observations, forming a hypothesis, conducting experiments, and analyzing the results. It is the foundation of modern science.',
        '/audio/paragraph/scientific_method.mp3',
        '/ðə ˌsaɪənˈtɪfɪk ˈmɛθəd ɪz ə ˈprəʊsɛs fər ˌʌndərˈstændɪŋ ðə wɜːrld. ɪt ɪnˈvɒlvz ˈmeɪkɪŋ ˌɒbzərˈveɪʃənz, ˈfɔːmɪŋ ə haɪˈpɒθəsɪs, kənˈdʌktɪŋ ɪkˈspɛrɪmənts, ənd əˈnælɪzaɪŋ ðə rɪˈzʌlts. ɪt ɪz ðə faʊnˈdeɪʃən əv ˈmɒdən ˈsaɪəns./',
        'Phương pháp khoa học là một quá trình để hiểu thế giới. Nó bao gồm việc quan sát, hình thành giả thuyết, tiến hành thí nghiệm và phân tích kết quả. Đó là nền tảng của khoa học hiện đại.',
        'PARAGRAPH', NULL),
       ('Finding a job you love is important for happiness. Many people spend a large part of their lives at work. It''s worth taking the time to explore different careers and find one that matches your passions and skills.',
        '/audio/paragraph/job_satisfaction.mp3',
        '/ˈfaɪndɪŋ ə dʒɒb juː lʌv ɪz ɪmˈpɔːrtənt fər ˈhæpinəs. ˈmɛni ˈpiːpəl spɛnd ə lɑːrdʒ pɑːrt əv ðɛər laɪvz æt wɜːrk. ɪts wɜːrθ ˈteɪkɪŋ ðə taɪm tə ɪkˈsplɔːr ˈdɪfrənt kəˈrɪərz ənd faɪnd wʌn ðət ˈmæʧɪz jɔːr ˈpæʃənz ənd skɪlz./',
        'Tìm một công việc bạn yêu thích là quan trọng để có được hạnh phúc. Nhiều người dành phần lớn cuộc đời mình cho công việc. Bạn nên dành thời gian để khám phá các nghề nghiệp khác nhau và tìm một nghề phù hợp với đam mê và kỹ năng của mình.',
        'PARAGRAPH', NULL),
       ('Kindness is a simple act that can make a big impact. A small gesture, like holding a door open or giving a compliment, can brighten someone''s day. It costs nothing but can mean everything.',
        '/audio/paragraph/kindness.mp3',
        '/ˈkaɪndnəs ɪz ə ˈsɪmpəl ækt ðət kæn meɪk ə bɪɡ ˈɪmpækt. ə smɔːl ˈdʒɛstʃər, laɪk ˈhoʊldɪŋ ə dɔːr ˈoʊpən ɔːr ˈɡɪvɪŋ ə ˈkɒmplɪmənt, kæn ˈbraɪtn̩ ˈsʌmwʌnz deɪ. ɪt kɒsts ˈnʌθɪŋ bət kæn miːn ˈɛvrɪθɪŋ./',
        'Lòng tốt là một hành động đơn giản có thể tạo ra tác động lớn. Một cử chỉ nhỏ, như giữ cửa mở hoặc đưa ra lời khen, có thể làm bừng sáng một ngày của ai đó. Nó không tốn gì cả nhưng có thể có ý nghĩa là tất cả.',
        'PARAGRAPH', NULL),
       ('The digital age has revolutionized how we access information. With a smartphone, you have the world''s knowledge at your fingertips. This has transformed education, business, and entertainment.',
        '/audio/paragraph/digital_age.mp3',
        '/ðə ˈdɪdʒɪtəl eɪdʒ hæz ˌrɛvəˈluːʃənaɪzd haʊ wi ˈækˌsɛs ˌɪnfərˈmeɪʃən. wɪð ə ˈsmɑːrtfoʊn, juː hæv ðə wɜːrldz ˈnɒlɪdʒ æt jɔːr ˈfɪŋɡərˌtɪps. ðɪs hæz trænsˈfɔːrmd ˌɛdʒuˈkeɪʃən, ˈbɪznəs, ənd ˌɛntərˈteɪnmənt./',
        'Thời đại kỹ thuật số đã cách mạng hóa cách chúng ta truy cập thông tin. Với một chiếc điện thoại thông minh, bạn có kiến thức của thế giới trong tầm tay. Điều này đã làm thay đổi giáo dục, kinh doanh và giải trí.',
        'PARAGRAPH', NULL),
       ('Cities are growing larger every year. This urbanization brings economic opportunities but also challenges like overcrowding and pollution. City planners work to create sustainable urban environments with green spaces and efficient public transport.',
        '/audio/paragraph/urbanization.mp3',
        '/ˈsɪtiz ɑːr ˈɡroʊɪŋ ˈlɑːrdʒər ˈɛvri jɪər. ðɪs ˌɜːrbənaɪˈzeɪʃən brɪŋz ˌiːkəˈnɒmɪk ˌɒpərˈtjuːnətiz bət ˈɔːlsoʊ ˈtʃælɪndʒɪz laɪk ˌəʊvərkˈkraʊdɪŋ ənd pəˈluːʃən. ˈsɪti ˈplænərz wɜːrk tə kriːˈeɪt səˈsteɪnəbəl ˈɜːrbən ɪnˈvaɪrənmənts wɪð ɡriːn speɪsɪz ənd ɪˈfɪʃənt ˈpʌblɪk ˈtrænsˌpɔːrt./',
        'Các thành phố đang ngày càng lớn hơn mỗi năm. Quá trình đô thị hóa này mang lại cơ hội kinh tế nhưng cũng có những thách thức như quá tải và ô nhiễm. Các nhà quy hoạch thành phố làm việc để tạo ra môi trường đô thị bền vững với không gian xanh và giao thông công cộng hiệu quả.',
        'PARAGRAPH', NULL),
       ('Learning from failure is a critical part of success. Every mistake is an opportunity to learn and improve. Instead of giving up, analyze what went wrong and try a different approach.',
        '/audio/paragraph/failure.mp3',
        '/ˈlɜːrnɪŋ frəm ˈfeɪljər ɪz ə ˈkrɪtɪkəl pɑːrt əv səkˈsɛs. ˈɛvri mɪˈsteɪk ɪz ən ˌɒpərˈtjuːnəti tə lɜːrn ənd ɪmˈpruːv. ɪnˈstɛd əv ˈɡɪvɪŋ ʌp, ˈænəlaɪz wɒt wɛnt rɒŋ ənd traɪ ə ˈdɪfrənt əˈproʊtʃ./',
        'Học hỏi từ thất bại là một phần quan trọng của thành công. Mỗi sai lầm là một cơ hội để học hỏi và cải thiện. Thay vì từ bỏ, hãy phân tích những gì đã sai và thử một cách tiếp cận khác.',
        'PARAGRAPH', NULL),
       ('Democracy is a system of government where citizens have the power to vote. It is built on principles of freedom, equality, and human rights. Protecting these values is the responsibility of every citizen.',
        '/audio/paragraph/democracy.mp3',
        '/dɪˈmɒkrəsi ɪz ə ˈsɪstəm əv ˈɡʌvənmənt wɛər ˈsɪtɪzənz hæv ðə ˈpaʊər tə voʊt. ɪt ɪz bɪlt ɒn ˈprɪnsəplz əv ˈfriːdəm, iːˈkwɒlɪti, ənd ˈhjuːmən raɪts. prəˈtɛktɪŋ ðiz ˈvæljuz ɪz ðə rɪˌspɒnsəˈbɪlɪti əv ˈɛvri ˈsɪtɪzən./',
        'Dân chủ là một hệ thống chính phủ nơi công dân có quyền bỏ phiếu. Nó được xây dựng trên các nguyên tắc tự do, bình đẳng và quyền con người. Bảo vệ những giá trị này là trách nhiệm của mỗi công dân.',
        'PARAGRAPH', NULL),
       ('The ocean is vast and mysterious. It covers more than 70% of our planet. We rely on it for food, transportation, and regulating the climate. It is vital to protect our oceans from pollution.',
        '/audio/paragraph/ocean.mp3',
        '/ði ˈoʊʃən ɪz væst ənd mɪˈstɪəriəs. ɪt ˈkʌvərz mɔːr ðən ˈsɛvnti pərˈsɛnt əv aʊər ˈplænɪt. wi rɪˈlaɪ ɒn ɪt fər fuːd, ˌtrænspərˈteɪʃən, ənd ˈrɛɡjʊleɪtɪŋ ðə ˈklaɪmət. ɪt ɪz ˈvaɪtəl tə prəˈtɛkt aʊər ˈoʊʃənz frəm pəˈluːʃən./',
        'Đại dương bao la và bí ẩn. Nó bao phủ hơn 70% hành tinh của chúng ta. Chúng ta dựa vào nó để lấy thức ăn, vận chuyển và điều hòa khí hậu. Điều quan trọng là phải bảo vệ đại dương của chúng ta khỏi ô nhiễm.',
        'PARAGRAPH', NULL),
       ('Photography is a way to capture moments in time. A single picture can tell a powerful story. With modern cameras and phones, it''s easier than ever for anyone to become a photographer.',
        '/audio/paragraph/photography.mp3',
        '/fəˈtɒɡrəfi ɪz ə weɪ tə ˈkæptʃər ˈmoʊmənts ɪn taɪm. ə ˈsɪŋɡəl ˈpɪktʃər kæn tɛl ə ˈpaʊərfəl ˈstɔːri. wɪð ˈmɒdərn ˈkæmərəz ənd foʊnz, ɪts ˈiːziər ðæn ˈɛvər fər ˈɛniwʌn tə bɪˈkʌm ə fəˈtɒɡrəfər./',
        'Nhiếp ảnh là một cách để ghi lại những khoảnh khắc. Một bức ảnh duy nhất có thể kể một câu chuyện mạnh mẽ. Với máy ảnh và điện thoại hiện đại, bất kỳ ai cũng có thể trở thành nhiếp ảnh gia dễ dàng hơn bao giờ hết.',
        'PARAGRAPH', NULL),
       ('Agriculture provides the food we eat every day. Farmers work hard to grow crops and raise animals. Modern farming uses technology to increase yield, but sustainable practices are needed to protect the soil.',
        '/audio/paragraph/agriculture.mp3',
        '/ˈæɡrɪkʌltʃər prəˈvaɪdz ðə fuːd wi iːt ˈɛvri deɪ. ˈfɑːrmərz wɜːrk hɑːrd tə ɡroʊ krɒps ənd reɪz ˈænɪməlz. ˈmɒdərn ˈfɑːrmɪŋ juːzɪz tɛkˈnɒlədʒi tə ɪnˈkriːs jiːld, bət səˈsteɪnəbəl ˈpræktɪsɪz ər ˈniːdɪd tə prəˈtɛkt ðə sɔɪl./',
        'Nông nghiệp cung cấp thực phẩm chúng ta ăn hàng ngày. Nông dân làm việc chăm chỉ để trồng trọt và chăn nuôi. Nông nghiệp hiện đại sử dụng công nghệ để tăng năng suất, nhưng cần có các biện pháp bền vững để bảo vệ đất đai.',
        'PARAGRAPH', NULL),
       ('Reading to children is important for their development. It builds their vocabulary and sparks their imagination. It''s also a wonderful way to bond as a family. Make it a part of your daily routine.',
        '/audio/paragraph/reading_to_children.mp3',
        '/ˈriːdɪŋ tə ˈtʃɪldrən ɪz ɪmˈpɔːrtənt fər ðɛər dɪˈvɛləpmənt. ɪt bɪldz ðɛər vəˈkæbjʊləri ənd spɑːrks ðɛər ɪmædʒɪˈneɪʃən. ɪts ˈɔːlsoʊ ə ˈwʌndərfəl weɪ tə bɒnd æz ə ˈfæmɪli. meɪk ɪt ə pɑːrt əv jɔːr ˈdeɪli ruːˈtiːn./',
        'Đọc sách cho trẻ em rất quan trọng cho sự phát triển của chúng. Nó xây dựng vốn từ vựng và khơi dậy trí tưởng tượng của trẻ. Đó cũng là một cách tuyệt vời để gắn kết gia đình. Hãy biến nó thành một phần thói quen hàng ngày của bạn.',
        'PARAGRAPH', NULL),
       ('The economy affects everyone. It is the system of how money, goods, and services are produced and exchanged. When the economy is strong, there are more jobs. When it is weak, people face financial difficulties.',
        '/audio/paragraph/economy.mp3',
        '/ðə ɪˈkɒnəmi əˈfɛkts ˈɛvrɪwʌn. ɪt ɪz ðə ˈsɪstəm əv haʊ ˈmʌni, ɡʊdz, ənd ˈsɜːrvɪsɪz ɑːr prəˈdjuːst ənd ɪksˈtʃeɪndʒd. wɛn ði ɪˈkɒnəmi ɪz strɒŋ, ðɛər ɑːr mɔːr dʒɒbz. wɛn ɪt ɪz wiːk, ˈpiːpəl feɪs faɪˈnænʃəl ˈdɪfɪkəltiz./',
        'Nền kinh tế ảnh hưởng đến tất cả mọi người. Đó là hệ thống cách thức tiền bạc, hàng hóa và dịch vụ được sản xuất và trao đổi. Khi nền kinh tế mạnh, có nhiều việc làm hơn. Khi nó yếu, mọi người phải đối mặt với khó khăn tài chính.',
        'PARAGRAPH', NULL),
       ('Critical thinking is the skill of analyzing information objectively. It helps you make logical decisions and solve problems effectively. It involves questioning assumptions and evaluating evidence.',
        '/audio/paragraph/critical_thinking.mp3',
        '/ˈkrɪtɪkəl ˈθɪŋkɪŋ ɪz ðə skɪl əv ˈænəlaɪzɪŋ ˌɪnfərˈmeɪʃən əbˈdʒɛktɪvli. ɪt hɛlps juː meɪk ˈlɒdʒɪkəl dɪˈsɪʒənz ənd sɒlv ˈprɒbləmz ɪˈfɛktɪvli. ɪt ɪnˈvɒlvz ˈkwɛstʃənɪŋ əˈsʌmpʃənz ənd ɪˈvæljueɪtɪŋ ˈɛvɪdəns./',
        'Tư duy phản biện là kỹ năng phân tích thông tin một cách khách quan. Nó giúp bạn đưa ra quyết định logic và giải quyết vấn đề hiệu quả. Nó bao gồm việc đặt câu hỏi về các giả định và đánh giá bằng chứng.',
        'PARAGRAPH', NULL),
       ('Movies are a popular form of entertainment. They can make us laugh, cry, or think. The film industry is a global business that employs millions of people, from actors to technicians.',
        '/audio/paragraph/movies.mp3',
        '/ˈmuːviz ɑːr ə ˈpɒpjʊlər fɔːrm əv ˌɛntərˈteɪnmənt. ðeɪ kæn meɪk ʌs læf, kraɪ, ɔːr θɪŋk. ðə fɪlm ˈɪndəstri ɪz ə ˈɡloʊbəl ˈbɪznəs ðət ɪmˈplɔɪz ˈmɪljənz əv ˈpiːpəl, frəm ˈæktərz tə tɛkˈnɪʃənz./',
        'Phim ảnh là một hình thức giải trí phổ biến. Chúng có thể khiến chúng ta cười, khóc hoặc suy nghĩ. Ngành công nghiệp điện ảnh là một ngành kinh doanh toàn cầu tuyển dụng hàng triệu người, từ diễn viên đến kỹ thuật viên.',
        'PARAGRAPH', NULL),
       ('Every person has a unique talent. Some are good at sports, others at music, and some at math. The key is to discover what you are passionate about and dedicate time to developing that skill.',
        '/audio/paragraph/talent.mp3',
        '/ˈɛvri ˈpɜːrsən hæz ə juːˈniːk ˈtælənt. sʌm ɑːr ɡʊd æt spɔːrts, ˈʌðərz æt ˈmjuːzɪk, ənd sʌm æt mæθ. ðə kiː ɪz tə dɪsˈkʌvər wɒt juː ɑːr ˈpæʃənət əˈbaʊt ənd ˈdɛdɪkeɪt taɪm tə dɪˈvɛləp ðæt skɪl./',
        'Mỗi người đều có một tài năng riêng. Một số giỏi thể thao, một số khác giỏi âm nhạc, và một số giỏi toán. Điều quan trọng là khám phá ra điều bạn đam mê và dành thời gian để phát triển kỹ năng đó.',
        'PARAGRAPH', NULL),
       ('Change is the only constant in life. Resisting it can cause stress, while embracing it can lead to new opportunities. Being adaptable and open-minded helps you navigate life''s challenges successfully.',
        '/audio/paragraph/change.mp3',
        '/tʃeɪndʒ ɪz ði ˈoʊnli ˈkɒnstənt ɪn laɪf. rɪˈzɪstɪŋ ɪt kæn kɔːz strɛs, waɪl ɪmˈbreɪsɪŋ ɪt kæn liːd tə nuː ˌɒpərˈtjuːnətiz. biːɪŋ əˈdæptəbəl ənd ˈoʊpən ˈmaɪndɪd hɛlps juː ˈnævɪɡeɪt laɪfs ˈtʃælɪndʒɪz səkˈsɛsfəli./',
        'Thay đổi là hằng số duy nhất trong cuộc đời. Chống lại nó có thể gây căng thẳng, trong khi đón nhận nó có thể dẫn đến những cơ hội mới. Việc thích nghi và cởi mở giúp bạn vượt qua những thách thức của cuộc sống một cách thành công.',
        'PARAGRAPH', NULL);


--========= grammar exercise ==============
-- =================================================================
INSERT INTO topics (name, type) VALUES
       ('Daily Routines', 'LISTENING_EXERCISE'),
       ('Weather', 'LISTENING_EXERCISE'),
       ('Food and Drinks', 'LISTENING_EXERCISE'),
       ('Travel', 'LISTENING_EXERCISE'),
       ('Shopping', 'LISTENING_EXERCISE'),
       ('School Life', 'LISTENING_EXERCISE'),
       ('Hobbies', 'LISTENING_EXERCISE'),
       ('Health', 'LISTENING_EXERCISE'),
       ('Jobs and Careers', 'LISTENING_EXERCISE'),
       ('Family', 'LISTENING_EXERCISE'),
       ('Technology', 'LISTENING_EXERCISE'),
       ('Sports', 'LISTENING_EXERCISE'),
       ('Environment', 'LISTENING_EXERCISE'),
       ('Transportation', 'LISTENING_EXERCISE'),
       ('Entertainment', 'LISTENING_EXERCISE'),
       ('Holidays', 'LISTENING_EXERCISE'),
       ('Animals', 'LISTENING_EXERCISE'),
       ('News and Media', 'LISTENING_EXERCISE'),
       ('Culture', 'LISTENING_EXERCISE'),
       ('Future Plans', 'LISTENING_EXERCISE');

-- =========================
-- Topic: Daily Routines (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Daily Routines' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'Weather' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'Travel' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'Shopping' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'Hobbies' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'Health' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'Family' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'Technology' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'Sports' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'Environment' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'Transportation' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'Entertainment' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'Holidays' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'Animals' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'News and Media' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'Culture' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'Future Plans' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
SELECT id INTO topic_id FROM topics WHERE name = 'Daily Routines' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I set my alarm.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She wakes up very early.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He eats a small lunch.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We clean the kitchen.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They go to bed late.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I usually feel a bit groggy when I first wake up.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She has a long list of errands to run today.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He tries to balance his work commitments and personal life.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They often feel rushed in the mornings.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I need to get my morning coffee before I can function.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The cognitive load of managing a household is often underestimated.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He finds that a consistent morning ritual is conducive to productivity.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is perpetually trying to reclaim a few moments for herself.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Their overlapping obligations require intricate logistical planning.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is finding it difficult to extricate himself from his work commitments at night.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Weather (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Weather' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I feel cold.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The sun is out.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'What a bad day!', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'It is snowing again.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I can hear thunder.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'They say a hurricane might be forming in the Atlantic.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The visibility on the highway is poor due to the mist.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The forecast calls for intermittent showers throughout the day.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I''m getting tired of this gloomy weather.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The drought has severely affected all the local farms.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'This weather anomaly is inconsistent with seasonal norms.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The orographic lift is causing precipitation on one side of the mountain range.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Meteorological models are struggling to predict the storm''s exact trajectory.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The socioeconomic consequences of this prolonged drought are severe.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Thermal inversions are trapping pollutants over the metropolitan area.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Food and Drinks (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I am making soup for lunch.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She drinks a glass of orange juice.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The bread is very fresh today.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He likes his food to be very salty.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Let''s eat pizza for dinner.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I''m trying to reduce my intake of processed foods.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She has a food intolerance to lactose.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'What are the main ingredients in this sauce?', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is marinating the chicken overnight for more flavor.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The service at that restaurant was exceptionally slow.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The gastronomic landscape of the city has changed dramatically.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'This cheese has a pungent aroma and a sharp, nutty flavor.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is studying the intricate art of charcuterie.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Her culinary repertoire includes many complex Southeast Asian dishes.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The Maillard reaction is responsible for the delicious browning of the meat.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Travel (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Travel' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'The sea is blue.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I am on a bus.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She packed her bag.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is a tourist.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We are lost.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I need to find the baggage claim area.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The hotel check-in time is three P.M.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is trying to learn some local phrases.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The travel insurance covers medical emergencies.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We booked a round-trip ticket.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The repatriation flight was arranged by the government.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is a seasoned globetrotter who has visited over fifty countries.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The travel agency specializes in bespoke adventure holidays.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Geopolitical instability in the region has deterred many tourists.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is fascinated by the anthropology of the remote tribes he visits.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Shopping (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Shopping' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I have a shopping list.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'It is on sale.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I will pay by card.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Where is the exit?', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'This bag is heavy.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'Could you please tell me where the fitting rooms are?', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I am looking for something a little less expensive.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is an expert at finding bargains in the sales.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He returned the faulty item and got a full refund.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I prefer shopping at local markets for fresh produce.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The retail landscape is being transformed by e-commerce.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Consumer confidence has dipped in recent months.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'This product comes with a comprehensive one-year warranty.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The brand is trying to appeal to a more affluent demographic.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Impulse buying can negatively affect your financial planning.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: School Life (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I am in class.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is my teacher.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is reading a book.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'My favorite subject is art.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The test is on Friday.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I need to hand in my assignment by noon.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is struggling with his physics homework.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is the valedictorian of her graduating class.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The school is holding a parent-teacher conference.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We have to memorize a lot of new vocabulary.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The university''s pedagogical approach focuses on Socratic dialogue.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He received a tenure-track position in the philosophy department.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Her dissertation presents a novel interpretation of the text.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The stringent entry requirements deter many applicants.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Extracurricular involvement is often considered in college admissions.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Hobbies (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Hobbies' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I like to paint.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He has a nice garden.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She can knit a sweater.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We play cards.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He goes fishing.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I joined a choir because I love to sing.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He finds building ship models to be very intricate work.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is taking a class on pottery.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They are learning how to scuba dive.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Birdwatching requires a lot of patience and quiet.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'His engagement in amateur dramatics is a core part of his identity.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is a skilled artisan who practices traditional weaving.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'His pursuit of mountaineering has taken him to remote peaks.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Philately, the collection of stamps, is his primary hobby.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is a polyglot who learns languages as a pastime.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Health (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Health' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I am not well.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'My arm hurts.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is at the dentist.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She needs to rest.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Take this medicine.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'You should get a check-up every year.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is trying to lower his blood pressure.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She needs to fill her prescription.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Mental health is extremely important.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I am trying to boost my immune system.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The clinical trial for the new drug is in its final phase.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is genetically predisposed to this type of illness.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Her prognosis is positive, but the recovery will be long.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Preventative care is essential for long-term wellness.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The epidemiologist is tracking the outbreak of the virus.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Jobs and Careers (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'She is a nurse.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is a farmer.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I am an engineer.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'My job is boring.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is retired.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I am looking for new career opportunities.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She has a very demanding schedule.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is a very skilled negotiator.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Good communication skills are essential in this job.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He was laid off from his job last month.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The corporation''s human resources policy is under review.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is an entrepreneur who has built her company from scratch.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The economic forecast is impacting the job market.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is analyzing the quarterly performance metrics.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Workplace ergonomics are important for employee well-being.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Family (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Family' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'He is my brother.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is my cousin.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I love my mom.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'My dad is tall.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I have one sister.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He looks a lot like his grandfather.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is taking care of her niece this afternoon.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'My in-laws are visiting from out of town.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We are having a barbecue with the whole family.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He has a very strong bond with his siblings.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The family patriarch is a respected community elder.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They are navigating the challenges of a blended family.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The concept of the nuclear family is less common now.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She has been estranged from her parents for several years.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Intergenerational wealth transfer is a complex legal issue.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Technology (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Technology' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'My tablet is old.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I like my new phone.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The screen is bright.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is on a video call.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The robot is cleaning.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I can''t connect to the Wi-Fi.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is a very talented programmer.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is downloading a large file.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We store all our documents in the cloud.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'This gadget is not very practical.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'He is an expert in quantum computing.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The company suffered a major data breach.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Augmented reality is changing the retail experience.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The firmware update fixes several security vulnerabilities.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Machine learning models require extensive training data.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Sports (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Sports' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I play golf.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She can swim.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He has a new bat.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We won the game.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The ball is white.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He is a big fan of professional basketball.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The team is celebrating their victory.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is seeing a physiotherapist for her injury.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The Olympic Games are held every four years.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He needs to improve his endurance.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The athlete''s endorsement deals are worth millions.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The team''s morale was low after the devastating loss.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is a versatile player who excels in any position.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The sports tribunal overturned the referee''s decision.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Psychological resilience is just as important as physical strength.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Environment (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Environment' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'The ocean is blue.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I see a bird.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The air is clean.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Please recycle this bottle.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The park is green.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He is an activist for environmental protection.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We need to reduce our reliance on fossil fuels.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Plastic pollution is a major threat to marine life.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is studying the impact of climate change.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The conference is about sustainable development.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The ecological balance of the region is extremely fragile.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Habitat fragmentation is a primary threat to wildlife.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The Kyoto Protocol was an international treaty on climate change.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Ocean acidification is the other carbon dioxide problem.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The irreversible loss of biodiversity is a global crisis.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Transportation (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Transportation' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'The car is fast.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I am on a boat.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He can fly a plane.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She missed the bus.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The road is busy.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He renews his bus pass every month.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The train is arriving at platform four.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is learning how to drive a manual car.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The port is full of large container ships.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'My daily commute is exhausting.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'Urban planners are trying to create more pedestrian-friendly streets.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The high-speed rail network connects all the major cities.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The airline industry is facing pressure to reduce emissions.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The adoption of ride-sharing apps has disrupted the taxi industry.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Intermodal transportation systems are more efficient.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Entertainment (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Entertainment' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I like to dance.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is at the cinema.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She reads a lot of books.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The music is too loud.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The show is starting.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The museum has a new art exhibition.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I subscribe to a music streaming service.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The band''s first album was their best.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is a very famous stand-up comedian.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The critics gave the movie a bad review.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The cinematography in that film was breathtaking.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The protagonist''s journey was deeply moving.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The film''s score was composed by a renowned artist.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The play''s ending was ambiguous and thought-provoking.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'This documentary offers a critical look at the industry.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Holidays (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Holidays' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'Happy birthday!', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I love Christmas.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We will have a picnic.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'It is a long weekend.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is going on a trip.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He is sending greeting cards to his friends.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The parade will start at ten in the morning.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is looking forward to the holidays.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The whole family gets together for Thanksgiving.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'This holiday is a time for reflection.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The jubilee will be celebrated with a series of public events.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The spring equinox is a significant cultural event in many countries.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'This observance is a syncretic blend of two different traditions.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The cultural significance of this festival has evolved over time.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Many people make a pilgrimage during this religious holiday.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Animals (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Animals' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'The pig is pink.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'A frog is green.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The lion is big.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I have a pet rabbit.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The bird can fly.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'Dolphins are known for their high intelligence.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The zoo has a new program for breeding endangered animals.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is allergic to cat fur.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is documenting the behavior of chimpanzees.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Many animals are losing their natural habitats.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The zoologist is an expert on primate evolution.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Conservation efforts are crucial for the species'' survival.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'This creature is nocturnal, hunting only in darkness.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The intricate social structure of the wolf pack is fascinating.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The amphibian population is declining rapidly worldwide.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: News and Media (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'News and Media' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I read the news online.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is listening to the radio.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is a famous movie star.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'It is a very big story.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I saw it on television.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The source of the information wishes to remain anonymous.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The media is covering the election extensively.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is filming a documentary about wildlife.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The scandal dominated the headlines for weeks.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is skeptical of the claims made in the report.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The proliferation of digital media has led to information overload.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is a war correspondent stationed in a volatile region.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The media''s fundamental role is to hold power to account.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Confirmation bias leads people to seek out news that they already agree with.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The editorial board''s endorsement of the candidate was a surprise.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Culture (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Culture' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'This is a local craft.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I like this old building.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They have a beautiful flag.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'It is a very fun tradition.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The song is very old.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The wedding ceremony was full of cultural traditions.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is fascinated by comparative mythology.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The architecture in this city is very unique.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is an expert on medieval literature.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Respecting cultural differences is very important.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The diaspora community has established a vibrant cultural enclave.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'His research focuses on the intersection of art and politics.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'This art form is an integral part of their cultural patrimony.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The film is a poignant critique of cultural assimilation.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Ethnomusicology is the study of music in its cultural context.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Future Plans (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Future Plans' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I have an idea.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She will travel very soon.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He has a big plan.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We will see what happens.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'It will be fun.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I''m setting aside some money for a rainy day.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She has applied for a grant to fund her research.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is thinking about going back to school.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They are scheduled to present their findings next week.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I intend to learn a new skill this year.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'We are finalizing the logistics for the new product launch.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'His five-year plan is incredibly ambitious and multifaceted.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The committee is slated to make its final decision tomorrow.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is laying the groundwork for a future political campaign.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They are bracing themselves for the challenges that lie ahead.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;
-- =========================
-- Topic: Daily Routines (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Daily Routines' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I wash my face.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He reads the newspaper.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She gets on the subway.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We go to the gym.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I make my bed.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He always feels tired in the middle of the afternoon.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She has a lot of meetings scheduled for today.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I need to pick up the children from school.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They walk the dog together in the evening.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She enjoys a quiet moment with a cup of tea.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'He finds it challenging to deviate from his established routine.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Her productivity hinges on the first two hours of her workday.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They implemented a system to optimize their daily workflow.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She deliberately sets aside time for unstructured relaxation.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The monotony of the daily commute can be draining.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Weather (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Weather' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'It is cloudy today.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'You should take your jacket.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'It is freezing outside.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I love the sound of the rain.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The weather is very nice.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The fog is so thick I can barely see the road.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'There is a possibility we might get a hailstorm later.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The weather forecast was completely wrong again.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'It''s supposed to clear up by the afternoon.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The changing of the seasons is beautiful here.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'Climatologists are analyzing long-term meteorological data patterns.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The anticyclone is responsible for the current stretch of clear skies.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Fluctuations in the jet stream are causing this period of instability.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The arid conditions in the region are conducive to wildfires.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'El Niño events have a profound impact on global weather systems.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Food and Drinks (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I like cheese and crackers.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He eats an apple every day.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She wants a glass of juice.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The tea is too hot to drink.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I need a fork and a knife.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'Let''s make a reservation for eight o''clock tonight.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He prefers savory snacks over sweet ones.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I am trying out a new diet this month.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The ingredients for this recipe are all locally sourced.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is a wonderful host and an amazing cook.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The culinary institute emphasizes rigorous training in classical French techniques.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'This particular vintage pairs perfectly with roasted red meats.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Molecular gastronomy explores the physical and chemical transformations of ingredients.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The degustation menu offers a comprehensive sampling of the chef''s signature dishes.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Food security and sustainable agriculture remain pressing global issues.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Travel (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Travel' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'The flight is long.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Where is my bag?', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is on a boat.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She loves the beach.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I need a map.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The train journey through the mountains was spectacular.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We had to confirm our hotel reservation.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He got lost trying to find the museum.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She prefers traveling light with only a backpack.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They went on a guided tour of the ancient ruins.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'Ecotourism is promoted as a sustainable alternative to mass travel.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The consulate issued a travel advisory for the entire region.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'His nomadic lifestyle means he rarely stays in one place for long.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She experienced profound culture shock upon her arrival.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Navigating foreign transportation systems can be daunting.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Shopping (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Shopping' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I need some help.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'It is too small.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Do you have this in blue?', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I will take it.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The shop is open.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I''d like to return this item, please.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is trying to find a bargain at the flea market.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He forgot to bring his reusable shopping bags.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The shopping cart has a broken wheel.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'This coupon expires at the end of the week.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The company''s merchandise is ethically sourced and sustainable.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Visual merchandising plays a key role in attracting customers.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is a very frugal shopper who always looks for discounts.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The store''s inventory management system is highly inefficient.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The economic downturn has affected consumer spending habits.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: School Life (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'The test was hard.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I have a new pencil.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is a smart student.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is late for class.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I like my new teacher.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I need to borrow your notes from yesterday''s lecture.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The school principal gave a speech at the assembly.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is trying to improve her grades this semester.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We have a group project due next week.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He forgot his locker combination.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The pedagogical methods used in this school are quite innovative.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He struggled with the prerequisite courses for his major.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The accreditation process for the new program is rigorous.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is contemplating a semester abroad to broaden her horizons.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'His extracurricular achievements bolstered his university application.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Hobbies (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Hobbies' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I like to draw.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He plays games.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She sings well.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We bake cakes.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'What is your hobby?', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She joined a book club to discuss novels.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is restoring an old motorcycle in his garage.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I find gardening to be a very relaxing activity.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They go camping in the mountains every summer.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is attending a pottery class.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'His avocation is philately, the study of stamps.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She finds solace in the meticulous process of origami.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'His engagement in competitive programming is more than just a hobby.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They are enthusiasts of urban exploration.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Her pursuit of astrophotography requires specialized equipment.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Health (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Health' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'My stomach hurts.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is at the hospital.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She needs medicine.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I feel dizzy.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Get well soon.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He scheduled his annual check-up with the doctor.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I am trying to boost my immune system.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is recovering from a minor operation.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He suffers from chronic back pain.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Proper nutrition is vital for good health.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The patient''s symptoms are indicative of a neurological disorder.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is genetically predisposed to cardiovascular ailments.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The efficacy of this new drug is still being evaluated.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Psychosomatic illnesses are physical conditions exacerbated by mental factors.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Cardiovascular exercise strengthens the heart and improves circulation.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Jobs and Careers (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'He is a police officer.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is an artist.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I am a student.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'My work is hard.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I need a new job.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She is preparing her resume and a cover letter.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The company offers great benefits, including health insurance.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is unhappy with his current work-life balance.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I am attending a professional development workshop.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She works remotely from her home office.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'He is contemplating a significant career transition.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The industry is facing a shortage of qualified personnel.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She successfully negotiated the terms of her employment contract.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'His entrepreneurial spirit led him to found two successful companies.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The probationary period for this position is six months.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Family (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Family' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I miss my family.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'My sister is very tall.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is a good father.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is my wife.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They are my parents.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'He takes after his father in many ways.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We are trying to resolve a family dispute.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is responsible for looking after her younger siblings.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Family traditions are very important to us.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is very proud of his family''s heritage.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The inheritance was divided equitably among the beneficiaries.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Generational trauma can be passed down in families.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The genealogical records were incomplete and difficult to decipher.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They are navigating the complexities of co-parenting after their divorce.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The family''s coat of arms dates back to the sixteenth century.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Technology (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Technology' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'The screen is broken.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I love my new camera.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He has a new laptop.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I need to check my email.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The printer needs paper.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'This software is not compatible with my operating system.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She accidentally deleted an important file.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is learning to code in Python.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We are experiencing some technical difficulties.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is subscribed to too many streaming services.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The server migration is scheduled for midnight to minimize downtime.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Quantum computing represents a paradigm shift in processing power.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The proliferation of IoT devices raises significant privacy concerns.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They are implementing a robust cybersecurity framework.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The user interface is clunky and counterintuitive.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Sports (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Sports' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'She can run fast.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He plays golf.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I like to ski.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They are a good team.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'What is the score?', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The stadium was packed with excited fans.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is recovering from a serious sports injury.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is considered a rising star in the world of tennis.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They lost the match in the final few seconds.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Physical fitness is important for everyone.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The team''s unprecedented winning streak captivated the nation.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Advanced analytics are revolutionizing how teams scout for talent.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The contract negotiations between the player and the club have stalled.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Her agility and precision are unmatched in the sport.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The investigation revealed widespread doping allegations.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Environment (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Environment' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'Turn off the lights.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I love nature.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The flower is red.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Do not litter.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The Earth is our home.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'We are running out of natural resources.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is concerned about the future of the planet.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She joined an environmental protection group.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The melting ice caps are a visible sign of global warming.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They are protesting against the new factory.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The ecological impact of this project has been severely underestimated.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'International summits are convened to address climate change.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Habitat destruction is the primary cause of extinction.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Carbon offsetting schemes are becoming more popular.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The transition to renewable energy is imperative.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Transportation (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Transportation' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I am in a taxi.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The bus is late again.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He missed the train.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is on a big boat.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The road is very long.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'We were stuck in a traffic jam for two hours.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The flight has been cancelled due to the storm.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is renewing his driver''s license.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The city needs to improve its public transport.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She prefers to cycle to work for exercise.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'Intermodal freight transport uses multiple modes of transportation.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The government is subsidizing electric vehicles to promote adoption.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Pedestrian-friendly zones are being created in the city center.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The deregulation of the airline industry led to lower fares.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The maglev train is a marvel of modern engineering.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Entertainment (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Entertainment' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I like this band.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The show was great.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is a magician.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Let''s watch a comedy.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is a star.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I prefer independent films to big-budget blockbusters.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The new art exhibition opens this Friday.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He writes reviews for a popular entertainment blog.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The audience gave the performers a standing ovation.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'This video game has incredibly realistic graphics.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The film explores existential themes with profound depth.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The actor''s nuanced performance was widely praised.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The streaming wars have fragmented the media landscape.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The screenplay''s nonlinear narrative was confusing for some.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The improvisation in the jazz performance was masterful.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Holidays (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Holidays' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'It is a fun day.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I love this holiday.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We eat special food.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The school is closed.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is going on a trip.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'She is wrapping presents for her family.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The children are hunting for Easter eggs.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The entire town participates in the festival.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is booking a flight for his vacation.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We always watch the fireworks display.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The jubilee marks the 50th anniversary of the queen''s reign.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'This observance is a blend of secular and religious traditions.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The festivities are a testament to the community''s resilience.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Many people make a pilgrimage to this sacred site.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The government has declared a public holiday.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Animals (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Animals' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'The bird is singing.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The cat is soft.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'I am afraid of spiders.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He has a pet fish.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The bear is sleeping.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The zoo has a new exhibit for the pandas.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is training his dog to obey commands.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is volunteering at an animal rescue center.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'This area is known for its diverse wildlife.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The whale is the largest mammal on Earth.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The biodiversity of the rainforest is astounding.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'This particular amphibian is critically endangered.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is a biologist specializing in invertebrate zoology.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The symbiotic relationship benefits both organisms.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Habitat fragmentation isolates populations and reduces genetic diversity.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: News and Media (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'News and Media' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'He is reading a paper.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'This is sad news.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'It is on the radio.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She writes for a blog.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'That is fake news.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'The news spread quickly on social media.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He subscribes to several online newspapers.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The broadcast was interrupted for a special report.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She works as an investigative reporter.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The headline was very misleading.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The journalist was criticized for not protecting her sources.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Objectivity and impartiality are tenets of good journalism.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The conglomerate owns multiple media outlets.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The rise of citizen journalism has changed the media landscape.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The op-ed piece sparked a heated public debate.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Culture (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Culture' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I like this painting.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'This is an old song.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The festival was fun.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He wears a traditional hat.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The food is very different.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'We are trying to preserve our cultural identity.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The castle was built in the Middle Ages.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is fascinated by ancient mythology.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The gallery features work by indigenous artists.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Globalization can be a threat to local cultures.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'The intangible cultural heritage of this community is remarkable.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Anthropologists study the complex fabric of human society.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The government has initiatives to protect endangered languages.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Intercultural communication requires empathy and open-mindedness.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The diaspora community strives to maintain its cultural traditions.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;

-- =========================
-- Topic: Future Plans (30)
-- =========================
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Future Plans' AND type = 'LISTENING_EXERCISE' LIMIT 1;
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
       (NULL, 'I have a plan.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She will be here tomorrow.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He will study medicine.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We will see what happens.', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'What will you do next?', NULL, NULL, 'EASY', topic_id, 'LISTENING_DICTATION'),
       -- MEDIUM (B1-B2) (5)
       (NULL, 'I''ve set some ambitious goals for myself this year.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'She is looking forward to graduating from university.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is not sure what he wants to do in the future.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'They are optimistic about their chances of success.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'We need to make a final decision soon.', NULL, NULL, 'MEDIUM', topic_id, 'LISTENING_DICTATION'),
       -- HARD (C1-C2) (5)
       (NULL, 'We must anticipate potential obstacles and prepare accordingly.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Her career trajectory suggests she is destined for a leadership role.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'The team is brainstorming innovative strategies for the coming year.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'He is laying the groundwork for a major international expansion.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION'),
       (NULL, 'Our strategic vision is to completely disrupt the entire industry.', NULL, NULL, 'HARD', topic_id, 'LISTENING_DICTATION');
END $$;