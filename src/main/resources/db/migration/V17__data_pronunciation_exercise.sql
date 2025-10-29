-- === 1. IPA /ɪ/ (ID 1) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('sit', NULL, '/sɪt/', 'ngồi', 'WORD', 'EASY', 1, topic_id),
('in', NULL, '/ɪn/', 'trong', 'WORD', 'EASY', 1, topic_id),
('kitchen', NULL, '/ˈkɪtʃɪn/', 'nhà bếp', 'WORD', 'MEDIUM', 1, topic_id),
('difficult', NULL, '/ˈdɪfɪkəlt/', 'khó khăn', 'WORD', 'MEDIUM', 1, topic_id),
('inhabitant', NULL, '/ɪnˈhæbɪtənt/', 'cư dân', 'WORD', 'HARD', 1, topic_id),
('diminish', NULL, '/dɪˈmɪnɪʃ/', 'giảm bớt', 'WORD', 'HARD', 1, topic_id),
-- SENTENCE
('Give him this list.', NULL, '/ɡɪv hɪm ðɪs lɪst/', 'Đưa anh ấy danh sách này.', 'SENTENCE', 'EASY', 1, topic_id),
('Tim is in the kitchen.', NULL, '/tɪm ɪz ɪn ðə ˈkɪtʃɪn/', 'Tim đang ở trong bếp.', 'SENTENCE', 'EASY', 1, topic_id),
('His sister is busy with her shipping list.', NULL, '/hɪz ˈsɪstər ɪz ˈbɪzi wɪð hər ˈʃɪpɪŋ lɪst/', 'Chị gái anh ấy bận rộn với danh sách vận chuyển của mình.', 'SENTENCE', 'MEDIUM', 1, topic_id),
('I think it''s interesting to live in this city.', NULL, '/aɪ θɪŋk ɪts ˈɪntrəstɪŋ tuː lɪv ɪn ðɪs ˈsɪti/', 'Tôi nghĩ sống ở thành phố này rất thú vị.', 'SENTENCE', 'MEDIUM', 1, topic_id),
('The city''s intricate system of bridges is difficult to navigate.', NULL, '/ðə ˈsɪtiz ˈɪntrɪkət ˈsɪstəm əv ˈbrɪdʒɪz ɪz ˈdɪfɪkəlt tuː ˈnævɪɡeɪt/', 'Hệ thống cầu cống phức tạp của thành phố rất khó để đi lại.', 'SENTENCE', 'HARD', 1, topic_id),
('His intrinsic motivation begins to diminish significantly.', NULL, '/hɪz ɪnˈtrɪnsɪk ˌməʊtɪˈveɪʃən bɪˈɡɪnz tuː dɪˈmɪnɪʃ sɪɡˈnɪfɪkəntli/', 'Động lực nội tại của anh ấy bắt đầu giảm đi đáng kể.', 'SENTENCE', 'HARD', 1, topic_id),
-- PARAGRAPH
('This is Tim. He sits in his kitchen. He drinks a little milk. His big sister is in her room.', NULL, '/ðɪs ɪz tɪm. hiː sɪts ɪn hɪz ˈkɪtʃɪn. hiː drɪŋks ə ˈlɪtəl mɪlk. hɪz bɪɡ ˈsɪstər ɪz ɪn hər ruːm./', 'Đây là Tim. Cậu ấy ngồi trong bếp. Cậu ấy uống một chút sữa. Chị gái của cậu ấy đang ở trong phòng.', 'PARAGRAPH', 'EASY', 1, topic_id),
('I live in a big city. I sit in my kitchen. It is a bit small. I miss my little village.', NULL, '/aɪ lɪv ɪn ə bɪɡ ˈsɪti. aɪ sɪt ɪn maɪ ˈkɪtʃɪn. ɪt ɪz ə bɪt smɔːl. aɪ mɪs maɪ ˈlɪtəl ˈvɪlɪdʒ./', 'Tôi sống ở một thành phố lớn. Tôi ngồi trong bếp. Nó hơi nhỏ. Tôi nhớ ngôi làng nhỏ của mình.', 'PARAGRAPH', 'EASY', 1, topic_id),
('Tim is sitting in the kitchen. He is drinking a little bit of milk. His sister is busy with her shipping list for the big trip. It is a significant task.', NULL, '/tɪm ɪz ˈsɪtɪŋ ɪn ðə ˈkɪtʃɪn. hiː ɪz ˈdrɪŋkɪŋ ə ˈlɪtəl bɪt əv mɪlk. hɪz ˈsɪstər ɪz ˈbɪzi wɪð hər ˈʃɪpɪŋ lɪst fər ðə bɪɡ trɪp. ɪt ɪz ə sɪɡˈnɪfɪkənt tɑːsk./', 'Tim đang ngồi trong bếp. Anh ấy đang uống một chút sữa. Chị gái anh ấy đang bận rộn với danh sách vận chuyển cho chuyến đi lớn. Đó là một nhiệm vụ quan trọng.', 'PARAGRAPH', 'MEDIUM', 1, topic_id),
('Living in the city is interesting, but it is also difficult. It is a big city with millions of inhabitants. I miss my little village.', NULL, '/ˈlɪvɪŋ ɪn ðə ˈsɪti ɪz ˈɪntrəstɪŋ, bʌt ɪt ɪz ˈɔːlsəʊ ˈdɪfɪkəlt. ɪt ɪz ə bɪɡ ˈsɪti wɪð ˈmɪljənz əv ɪnˈhæbɪtənts. aɪ mɪs maɪ ˈlɪtəl ˈvɪlɪdʒ./', 'Sống ở thành phố rất thú vị, nhưng cũng rất khó khăn. Đó là một thành phố lớn với hàng triệu dân. Tôi nhớ ngôi làng nhỏ của mình.', 'PARAGRAPH', 'MEDIUM', 1, topic_id),
('Which film did you see? It was an interesting independent film. The script was brilliant and the acting was incredible. I think it will win.', NULL, '/wɪtʃ fɪlm dɪd juː siː? ɪt wəz ən ˈɪntrəstɪŋ ˌɪndɪˈpendənt fɪlm. ðə skrɪpt wəz ˈbrɪljənt ænd ðiː ˈæktɪŋ wəz ɪnˈkredəbəl. aɪ θɪŋk ɪt wɪl wɪn./', 'Bạn đã xem bộ phim nào? Đó là một bộ phim độc lập thú vị. Kịch bản rất xuất sắc và diễn xuất thật đáng kinh ngạc. Tôi nghĩ nó sẽ thắng.', 'PARAGRAPH', 'HARD', 1, topic_id),
('His persistent insistence on finishing this difficult initiative is beginning to irritate his colleagues. It''s a significant issue that risks dividing the team.', NULL, '/hɪz pərˈsɪstənt ɪnˈsɪstəns ɒn ˈfɪnɪʃɪŋ ðɪs ˈdɪfɪkəlt ɪˈnɪʃətɪv ɪz bɪˈɡɪnɪŋ tuː ˈɪrɪteɪt hɪz ˈkɒliːɡz. ɪts ə sɪɡˈnɪfɪkənt ˈɪʃuː ðæt rɪsks dɪˈvaɪdɪŋ ðə tiːm./', 'Sự kiên trì dai dẳng của anh ấy trong việc hoàn thành sáng kiến khó khăn này đang bắt đầu làm đồng nghiệp của anh ấy bực mình. Đó là một vấn đề quan trọng có nguy cơ chia rẽ đội nhóm.', 'PARAGRAPH', 'HARD', 1, topic_id);
END $$;

-- === 2. IPA /i:/ (ID 2) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('see', NULL, '/siː/', 'thấy', 'WORD', 'EASY', 2, topic_id),
('three', NULL, '/θriː/', 'số ba', 'WORD', 'EASY', 2, topic_id),
('believe', NULL, '/bɪˈliːv/', 'tin tưởng', 'WORD', 'MEDIUM', 2, topic_id),
('freezing', NULL, '/ˈfriːzɪŋ/', 'đóng băng', 'WORD', 'MEDIUM', 2, topic_id),
('degrees', NULL, '/dɪˈɡriːz/', 'độ (nhiệt độ)', 'WORD', 'HARD', 2, topic_id),
('meteorologist', NULL, '/ˌmiːtiəˈrɒlədʒɪst/', 'nhà khí tượng học', 'WORD', 'HARD', 2, topic_id),
-- SENTENCE
('We need to see the trees.', NULL, '/wiː niːd tuː siː ðə triːz/', 'Chúng ta cần xem những cái cây.', 'SENTENCE', 'EASY', 2, topic_id),
('These three green trees are deep in the snow.', NULL, '/ðiːz θriː ɡriːn triːz ɑːr diːp ɪn ðə snəʊ/', 'Ba cái cây xanh này chìm sâu trong tuyết.', 'SENTENCE', 'EASY', 2, topic_id),
('Can you see the sea? It seems freezing.', NULL, '/kæn juː siː ðə siː? ɪt siːmz ˈfriːzɪŋ/', 'Bạn có thấy biển không? Trông có vẻ lạnh cóng.', 'SENTENCE', 'MEDIUM', 2, topic_id),
('I believe the breeze from the sea feels extremely cold.', NULL, '/aɪ bɪˈliːv ðə briːz frɒm ðə siː fiːlz ɪkˈstriːmli kəʊld/', 'Tôi tin rằng cơn gió nhẹ từ biển cảm thấy vô cùng lạnh.', 'SENTENCE', 'MEDIUM', 2, topic_id),
('We need to heed the extreme weather warnings from the meteorologist.', NULL, '/wiː niːd tuː hiːd ðiː ɪkˈstriːm ˈweðər ˈwɔːnɪŋz frɒm ðə ˌmiːtiəˈrɒlədʒɪst/', 'Chúng ta cần chú ý đến các cảnh báo thời tiết khắc nghiệt từ nhà khí tượng học.', 'SENTENCE', 'HARD', 2, topic_id),
('The degrees needed for freezing are zero degrees Celsius or thirty-two degrees Fahrenheit.', NULL, '/ðə dɪˈɡriːz ˈniːdɪd fər ˈfriːzɪŋ ɑːr ˈzɪərəʊ dɪˈɡriːz ˈselsiəs ɔːr ˈθɜːti-tuː dɪˈɡriːz ˈfærənhaɪt/', 'Nhiệt độ cần thiết để đóng băng là 0 độ C hoặc 32 độ F.', 'SENTENCE', 'HARD', 2, topic_id),
-- PARAGRAPH
('We see three green trees. It is deep winter. We feel the freezing breeze. We need tea.', NULL, '/wiː siː θriː ɡriːn triːz. ɪt ɪz diːp ˈwɪntər. wiː fiːl ðə ˈfriːzɪŋ briːz. wiː niːd tiː./', 'Chúng tôi thấy ba cái cây xanh. Đó là mùa đông sâu. Chúng tôi cảm thấy cơn gió lạnh buốt. Chúng tôi cần trà.', 'PARAGRAPH', 'EASY', 2, topic_id),
('He feels the need to see the sea. The sea is green and deep. He dreams of the sea.', NULL, '/hiː fiːlz ðə niːd tuː siː ðə siː. ðə siː ɪz ɡriːn ænd diːp. hiː driːmz əv ðə siː./', 'Anh ấy cảm thấy cần phải nhìn thấy biển. Biển xanh và sâu. Anh ấy mơ về biển.', 'PARAGRAPH', 'EASY', 2, topic_id),
('She believes we will see freezing weather these three weeks. We need to keep warm. The team needs to be ready for the deep freeze.', NULL, '/ʃiː bɪˈliːvz wiː wɪl siː ˈfriːzɪŋ ˈweðər ðiːz θriː wiːks. wiː niːd tuː kiːp wɔːm. ðə tiːm niːdz tuː biː ˈredi fər ðə diːp friːz./', 'Cô ấy tin rằng chúng ta sẽ thấy thời tiết lạnh cóng trong ba tuần này. Chúng ta cần giữ ấm. Đội phải sẵn sàng cho đợt rét đậm.', 'PARAGRAPH', 'MEDIUM', 2, topic_id),
('Please feel free to speak. We need to agree on the details of the weekend trip. The forecast predicts freezing rain.', NULL, '/pliːz fiːl friː tuː spiːk. wiː niːd tuː əˈɡriː ɒn ðə ˈdiːteɪlz əv ðə ˈwiːkend trɪp. ðə ˈfɔːkɑːst prɪˈdɪkts ˈfriːzɪŋ reɪn./', 'Xin cứ tự nhiên phát biểu. Chúng ta cần thống nhất chi tiết của chuyến đi cuối tuần. Dự báo dự đoán sẽ có mưa đá.', 'PARAGRAPH', 'MEDIUM', 2, topic_id),
('The meteorologist seems pleased. He believes his team''s readings are extremely precise. They predict the extreme freeze will recede within three weeks.', NULL, '/ðə ˌmiːtiəˈrɒlədʒɪst siːmz pliːzd. hiː bɪˈliːvz hɪz tiːmz ˈriːdɪŋz ɑːr ɪkˈstriːmli prɪˈsaɪs. ðeɪ prɪˈdɪkt ðiː ɪkˈstriːm friːz wɪl rɪˈsiːd wɪðˈɪn θriː wiːks./', 'Nhà khí tượng học có vẻ hài lòng. Ông tin rằng các số liệu của đội mình là vô cùng chính xác. Họ dự đoán đợt rét đậm khắc nghiệt sẽ rút đi trong vòng ba tuần.', 'PARAGRAPH', 'HARD', 2, topic_id),
('We express deep relief that the unseasonably freezing temperatures are receding. The immediate threat to these vulnerable ecosystems seems to have been needlessly exaggerated.', NULL, '/wiː ɪkˈspres diːp rɪˈliːf ðæt ðiː ʌnˈsiːzənəbli ˈfriːzɪŋ ˈtemprətʃərz ɑːr rɪˈsiːdɪŋ. ðiː ɪˈmiːdiət θret tuː ðiːz ˈvʌlnərəbəl ˈiːkəʊsɪstəmz siːmz tuː hæv biːn ˈniːdləsli ɪɡˈzædʒəreɪtɪd./', 'Chúng tôi bày tỏ sự nhẹ nhõm sâu sắc khi nhiệt độ lạnh giá trái mùa đang giảm dần. Mối đe dọa trước mắt đối với các hệ sinh thái dễ bị tổn thương này dường như đã bị cường điệu hóa một cách không cần thiết.', 'PARAGRAPH', 'HARD', 2, topic_id);
END $$;

-- === 3. IPA /e/ (ID 3) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('ten', NULL, '/ten/', 'mười', 'WORD', 'EASY', 3, topic_id),
('eggs', NULL, '/eɡz/', 'trứng', 'WORD', 'EASY', 3, topic_id),
('bread', NULL, '/bred/', 'bánh mì', 'WORD', 'MEDIUM', 3, topic_id),
('healthy', NULL, '/ˈhelθi/', 'lành mạnh', 'WORD', 'MEDIUM', 3, topic_id),
('presentation', NULL, '/ˌprezenˈteɪʃən/', 'bài thuyết trình (về món ăn)', 'WORD', 'HARD', 3, topic_id),
('excellent', NULL, '/ˈeksələnt/', 'xuất sắc', 'WORD', 'HARD', 3, topic_id),
-- SENTENCE
('Get ten fresh eggs.', NULL, '/ɡet ten freʃ eɡz/', 'Lấy mười quả trứng tươi.', 'SENTENCE', 'EASY', 3, topic_id),
('Let me check the bread.', NULL, '/let miː tʃek ðə bred/', 'Để tôi kiểm tra bánh mì.', 'SENTENCE', 'EASY', 3, topic_id),
('He said the weather is perfect for a picnic.', NULL, '/hiː sed ðə ˈweðər ɪz ˈpɜːfɪkt fər ə ˈpɪknɪk/', 'Anh ấy nói thời tiết rất hoàn hảo cho một chuyến dã ngoại.', 'SENTENCE', 'MEDIUM', 3, topic_id),
('Many experts recommend a healthy breakfast.', NULL, '/ˈmeni ˈekspɜːts ˌrekəˈmend ə ˈhelθi ˈbrekfəst/', 'Nhiều chuyên gia khuyên dùng một bữa sáng lành mạnh.', 'SENTENCE', 'MEDIUM', 3, topic_id),
('The presentation of every dish was excellent.', NULL, '/ðə ˌprezenˈteɪʃən əv ˈevri dɪʃ wəz ˈeksələnt/', 'Cách trình bày của mọi món ăn đều xuất sắc.', 'SENTENCE', 'HARD', 3, topic_id),
('The chef felt stressed, hence the extra pepper.', NULL, '/ðə ʃef felt strest, hens ðiː ˈekstrə ˈpepər/', 'Đầu bếp cảm thấy căng thẳng, do đó đã thêm hạt tiêu.', 'SENTENCE', 'HARD', 3, topic_id),
-- PARAGRAPH
('Ben wants ten eggs. He has fresh bread. He is ready for breakfast. It smells good.', NULL, '/ben wɒnts ten eɡz. hiː hæz freʃ bred. hiː ɪz ˈredi fər ˈbrekfəst. ɪt smelz ɡʊd./', 'Ben muốn mười quả trứng. Anh ấy có bánh mì tươi. Anh ấy đã sẵn sàng cho bữa sáng. Mùi thật thơm.', 'PARAGRAPH', 'EASY', 3, topic_id),
('My friend gets fresh bread. He sells eggs. He helps me get the best food. He is ten.', NULL, '/maɪ frend ɡets freʃ bred. hiː selz eɡz. hiː helps miː ɡet ðə best fuːd. hiː ɪz ten./', 'Bạn tôi lấy bánh mì tươi. Cậu ấy bán trứng. Cậu ấy giúp tôi có thức ăn ngon nhất. Cậu ấy mười tuổi.', 'PARAGRAPH', 'EASY', 3, topic_id),
('Ben felt stressed. He had ten guests. He spent the entire evening checking every element of the menu. He needed help.', NULL, '/ben felt strest. hiː hæd ten ɡests. hiː spent ðiː ɪnˈtaɪər ˈiːvnɪŋ ˈtʃekɪŋ ˈevri ˈelɪmənt əv ðə ˈmenjuː. hiː ˈniːdɪd help./', 'Ben cảm thấy căng thẳng. Anh ấy có mười vị khách. Anh ấy đã dành cả buổi tối để kiểm tra từng yếu tố của thực đơn. Anh ấy cần sự giúp đỡ.', 'PARAGRAPH', 'MEDIUM', 3, topic_id),
('Welcome to my presentation. Today, I will present the best new bread recipe. Any questions are welcome at the end.', NULL, '/ˈwelkəm tuː maɪ ˌprezenˈteɪʃən. təˈdeɪ, aɪ wɪl prɪˈzent ðə best njuː bred ˈresəpi. ˈeni ˈkwestʃənz ɑːr ˈwelkəm æt ðiː end./', 'Chào mừng đến với bài thuyết trình của tôi. Hôm nay, tôi sẽ trình bày công thức bánh mì mới tốt nhất. Mọi câu hỏi đều được chào đón vào cuối buổi.', 'PARAGRAPH', 'MEDIUM', 3, topic_id),
('The celebrated chef presented an excellent ten-course menu. Every element, from the texture to the delicate essence, was elemental perfection.', NULL, '/ðə ˈselɪbreɪtɪd ʃef prɪˈzentɪd ən ˈeksələnt ten-kɔːs ˈmenjuː. ˈevri ˈelɪmənt, frɒm ðə ˈtekstʃər tuː ðə ˈdelɪkət ˈesəns, wəz ˌelɪˈmentəl pəˈfekʃən./', 'Vị đầu bếp nổi tiếng đã trình bày một thực đơn mười món xuất sắc. Mọi yếu tố, từ kết cấu đến tinh chất tinh tế, đều là sự hoàn hảo cơ bản.', 'PARAGRAPH', 'HARD', 3, topic_id),
('They said the restaurant''s reputation was well-deserved. However, we felt let down. The expensive menu felt uninspired, and the presentation was generally mediocre.', NULL, '/ðeɪ sed ðə ˈrestrɒnts ˌrepjəˈteɪʃən wəz wel-dɪˈzɜːvd. haʊˈevər, wiː felt let daʊn. ðiː ɪkˈspensɪv ˈmenjuː felt ˌʌnɪnˈspaɪəd, ænd ðə ˌprezenˈteɪʃən wəz ˈdʒenərəli ˌmiːdiˈəʊkər./', 'Họ nói rằng danh tiếng của nhà hàng là xứng đáng. Tuy nhiên, chúng tôi cảm thấy thất vọng. Thực đơn đắt tiền cảm thấy không có gì đặc sắc, và cách trình bày nói chung là tầm thường.', 'PARAGRAPH', 'HARD', 3, topic_id);
END $$;

-- === 4. IPA /ə/ (ID 4) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('about', NULL, '/əˈbaʊt/', 'về', 'WORD', 'EASY', 4, topic_id),
('sofa', NULL, '/ˈsəʊfə/', 'ghế sofa', 'WORD', 'EASY', 4, topic_id),
('banana', NULL, '/bəˈnɑːnə/', 'quả chuối', 'WORD', 'MEDIUM', 4, topic_id),
('America', NULL, '/əˈmerɪkə/', 'Châu Mỹ / Nước Mỹ', 'WORD', 'MEDIUM', 4, topic_id),
('photography', NULL, '/fəˈtɒɡrəfi/', 'nhiếp ảnh', 'WORD', 'HARD', 4, topic_id),
('opportunity', NULL, '/ˌɒpəˈtjuːnəti/', 'cơ hội', 'WORD', 'HARD', 4, topic_id),
-- SENTENCE
('A banana is on the sofa.', NULL, '/ə bəˈnɑːnə ɪz ɒn ðə ˈsəʊfə/', 'Một quả chuối ở trên ghế sofa.', 'SENTENCE', 'EASY', 4, topic_id),
('Tell me about the sofa.', NULL, '/tel miː əˈbaʊt ðə ˈsəʊfə/', 'Kể tôi nghe về cái ghế sofa.', 'SENTENCE', 'EASY', 4, topic_id),
('A moment ago, I saw a picture of a banana.', NULL, '/ə ˈməʊmənt əˈɡəʊ, aɪ sɔː ə ˈpɪktʃər əv ə bəˈnɑːnə/', 'Một lúc trước, tôi thấy một bức ảnh của một quả chuối.', 'SENTENCE', 'MEDIUM', 4, topic_id),
('Tell me about your family''s trip to America.', NULL, '/tel miː əˈbaʊt jɔːr ˈfæməliz trɪp tuː əˈmerɪkə/', 'Kể tôi nghe về chuyến đi của gia đình bạn đến Mỹ.', 'SENTENCE', 'MEDIUM', 4, topic_id),
('A famous photographer saw a tremendous opportunity.', NULL, '/ə ˈfeɪməs fəˈtɒɡrəfər sɔː ə trəˈmendəs ˌɒpəˈtjuːnəti/', 'Một nhiếp ảnh gia nổi tiếng đã nhìn thấy một cơ hội to lớn.', 'SENTENCE', 'HARD', 4, topic_id),
('The banana photograph was a spectacular example of his talent.', NULL, '/ðə bəˈnɑːnə ˈfəʊtəɡrɑːf wəz ə spekˈtækjələr ɪɡˈzɑːmpəl əv hɪz ˈtælənt/', 'Bức ảnh quả chuối là một ví dụ ngoạn mục về tài năng của anh ấy.', 'SENTENCE', 'HARD', 4, topic_id),
-- PARAGRAPH
('I have a sofa. A man told me about a banana. The banana is yellow. It is a big banana.', NULL, '/aɪ hæv ə ˈsəʊfə. ə mæn təʊld miː əˈbaʊt ə bəˈnɑːnə. ðə bəˈnɑːnə ɪz ˈjeləʊ. ɪt ɪz ə bɪɡ bəˈnɑːnə./', 'Tôi có một cái ghế sofa. Một người đàn ông nói với tôi về một quả chuối. Quả chuối màu vàng. Đó là một quả chuối lớn.', 'PARAGRAPH', 'EASY', 4, topic_id),
('A teacher, a student, and a doctor. They saw a sofa. It was about a kilometer away.', NULL, '/ə ˈtiːtʃər, ə ˈstjuːdənt, ænd ə ˈdɒktər. ðeɪ sɔː ə ˈsəʊfə. ɪt wəz əˈbaʊt ə kɪˈlɒmɪtər əˈweɪ./', 'Một giáo viên, một học sinh và một bác sĩ. Họ thấy một cái ghế sofa. Nó cách đó khoảng một cây số.', 'PARAGRAPH', 'EASY', 4, topic_id),
('A moment ago, I saw a picture of a beautiful banana. It was a photograph taken by a famous photographer in America.', NULL, '/ə ˈməʊmənt əˈɡəʊ, aɪ sɔː ə ˈpɪktʃər əv ə ˈbjuːtɪfəl bəˈnɑːnə. ɪt wəz ə ˈfəʊtəɡrɑːf ˈteɪkən baɪ ə ˈfeɪməs fəˈtɒɡrəfər ɪn əˈmerɪkə./', 'Một lúc trước, tôi thấy một bức ảnh của một quả chuối đẹp. Đó là một bức ảnh được chụp bởi một nhiếp ảnh gia nổi tiếng ở Mỹ.', 'PARAGRAPH', 'MEDIUM', 4, topic_id),
('A doctor, a teacher, and a student went to the cinema. The cinema was about a kilometer away. They saw a famous actor.', NULL, '/ə ˈdɒktər, ə ˈtiːtʃər, ænd ə ˈstjuːdənt went tuː ðə ˈsɪnəmə. ðə ˈsɪnəmə wəz əˈbaʊt ə kɪˈlɒmɪtər əˈweɪ. ðeɪ sɔː ə ˈfeɪməs ˈæktər./', 'Một bác sĩ, một giáo viên và một sinh viên đã đi đến rạp chiếu phim. Rạp chiếu phim cách đó khoảng một cây số. Họ đã thấy một diễn viên nổi tiếng.', 'PARAGRAPH', 'MEDIUM', 4, topic_id),
('A famous photographer from America saw a spectacular opportunity. A banana, available for a moment, presented amazing colors. The resulting photograph was a testament to his talent.', NULL, '/ə ˈfeɪməs fəˈtɒɡrəfər frɒm əˈmerɪkə sɔː ə spekˈtækjələr ˌɒpəˈtjuːnəti. ə bəˈnɑːnə, əˈveɪləbəl fər ə ˈməʊmənt, prɪˈzentɪd əˈmeɪzɪŋ ˈkʌlərz. ðə rɪˈzʌltɪŋ ˈfəʊtəɡrɑːf wəz ə ˈtestəmənt tuː hɪz ˈtælənt./', 'Một nhiếp ảnh gia nổi tiếng từ Mỹ đã nhìn thấy một cơ hội ngoạn mục. Một quả chuối, xuất hiện trong chốc lát, đã thể hiện những màu sắc tuyệt vời. Bức ảnh thu được là một minh chứng cho tài năng của anh ấy.', 'PARAGRAPH', 'HARD', 4, topic_id),
('The anonymous traveler spoke about a famous sofa in China, apparently abandoned a long time ago. Photography of the sofa is forbidden, a curious decision.', NULL, '/ðiː əˈnɒnɪməs ˈtrævələr spəʊk əˈbaʊt ə ˈfeɪməs ˈsəʊfə ɪn ˈtʃaɪnə, əˈpærəntli əˈbændənd ə lɒŋ taɪm əˈɡəʊ. fəˈtɒɡrəfi əv ðə ˈsəʊfə ɪz fəˈbɪdən, ə ˈkjʊəriəs dɪˈsɪʒən./', 'Người lữ hành ẩn danh đã nói về một chiếc ghế sofa nổi tiếng ở Trung Quốc, dường như đã bị bỏ rơi từ lâu. Việc chụp ảnh chiếc ghế sofa bị cấm, một quyết định kỳ lạ.', 'PARAGRAPH', 'HARD', 4, topic_id);
END $$;

-- === 5. IPA /ɜ:/ (ID 5) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('shirt', NULL, '/ʃɜːrt/', 'áo sơ mi', 'WORD', 'EASY', 5, topic_id),
('her', NULL, '/hɜːr/', 'của cô ấy', 'WORD', 'EASY', 5, topic_id),
('purple', NULL, '/ˈpɜːrpəl/', 'màu tím', 'WORD', 'MEDIUM', 5, topic_id),
('service', NULL, '/ˈsɜːrvɪs/', 'dịch vụ', 'WORD', 'MEDIUM', 5, topic_id),
('early', NULL, '/ˈɜːrli/', 'sớm', 'WORD', 'HARD', 5, topic_id),
('purchase', NULL, '/ˈpɜːrtʃəs/', 'mua', 'WORD', 'HARD', 5, topic_id),
-- SENTENCE
('Her shirt is purple.', NULL, '/hɜːr ʃɜːrt ɪz ˈpɜːrpəl/', 'Áo sơ mi của cô ấy màu tím.', 'SENTENCE', 'EASY', 5, topic_id),
('I saw a bird on her shirt.', NULL, '/aɪ sɔː ə bɜːrd ɒn hɜːr ʃɜːrt/', 'Tôi thấy một con chim trên áo của cô ấy.', 'SENTENCE', 'EASY', 5, topic_id),
('The girl with the curly hair wants a purple shirt.', NULL, '/ðə ɡɜːrl wɪð ðə ˈkɜːrli heər wɒnts ə ˈpɜːrpəl ʃɜːrt/', 'Cô gái với mái tóc xoăn muốn một chiếc áo sơ mi màu tím.', 'SENTENCE', 'MEDIUM', 5, topic_id),
('The customer service was certainly not perfect.', NULL, '/ðə ˈkʌstəmər ˈsɜːrvɪs wəz ˈsɜːrtənli nɒt ˈpɜːrfɪkt/', 'Dịch vụ khách hàng chắc chắn không hoàn hảo.', 'SENTENCE', 'MEDIUM', 5, topic_id),
('She prefers to purchase her shirts early on Thursdays.', NULL, '/ʃiː prɪˈfɜːrz tuː ˈpɜːrtʃəs hər ʃɜːrts ˈɜːrli ɒn ˈθɜːrzdeɪz/', 'Cô ấy thích mua áo sơ mi của mình sớm vào các ngày thứ Năm.', 'SENTENCE', 'HARD', 5, topic_id),
('We were researching German shirts for work.', NULL, '/wiː wər rɪˈsɜːrtʃɪŋ ˈdʒɜːrmən ʃɜːrts fər wɜːrk/', 'Chúng tôi đang nghiên cứu áo sơ mi Đức cho công việc.', 'SENTENCE', 'HARD', 5, topic_id),
-- PARAGRAPH
('Her new shirt is purple. I saw her work. She works with birds. The birds are purple, too.', NULL, '/hɜːr njuː ʃɜːrt ɪz ˈpɜːrpəl. aɪ sɔː hər wɜːrk. ʃiː wɜːrks wɪð bɜːrdz. ðə bɜːrdz ɑːr ˈpɜːrpəl, tuː./', 'Chiếc áo mới của cô ấy màu tím. Tôi đã thấy công việc của cô ấy. Cô ấy làm việc với những con chim. Những con chim cũng màu tím.', 'PARAGRAPH', 'EASY', 5, topic_id),
('This is her bird. Her bird is purple. She learns about birds. She works hard.', NULL, '/ðɪs ɪz hər bɜːrd. hər bɜːrd ɪz ˈpɜːrpəl. ʃiː lɜːrnz əˈbaʊt bɜːrdz. ʃiː wɜːrks hɑːrd./', 'Đây là con chim của cô ấy. Con chim của cô ấy màu tím. Cô ấy học về các loài chim. Cô ấy làm việc chăm chỉ.', 'PARAGRAPH', 'EASY', 5, topic_id),
('The girl with the curly hair works at the shirt factory. She prefers to work early on Thursdays. The service there is perfect.', NULL, '/ðə ɡɜːrl wɪð ðə ˈkɜːrli heər wɜːrks æt ðə ʃɜːrt ˈfæktəri. ʃiː prɪˈfɜːrz tuː wɜːrk ˈɜːrli ɒn ˈθɜːrzdeɪz. ðə ˈsɜːrvɪs ðeər ɪz ˈpɜːrfɪkt./', 'Cô gái với mái tóc xoăn làm việc tại nhà máy áo sơ mi. Cô ấy thích làm việc sớm vào các ngày thứ Năm. Dịch vụ ở đó rất hoàn hảo.', 'PARAGRAPH', 'MEDIUM', 5, topic_id),
('Her first purchase was a "bird" shirt. She loves learning about fashion. Her personal project is researching purple shirts.', NULL, '/hər fɜːrst ˈpɜːrtʃəs wəz ə "bɜːrd" ʃɜːrt. ʃiː lʌvz ˈlɜːrnɪŋ əˈbaʊt ˈfæʃən. hər ˈpɜːrsənəl ˈprɒdʒekt ɪz rɪˈsɜːrtʃɪŋ ˈpɜːrpəl ʃɜːrts./', 'Món hàng đầu tiên của cô ấy là một chiếc áo "chim". Cô ấy thích tìm hiểu về thời trang. Dự án cá nhân của cô ấy là nghiên cứu áo sơ mi màu tím.', 'PARAGRAPH', 'MEDIUM', 5, topic_id),
('We were researching German shirts. It was hard work. Our supervisor, Mr. Burns, certainly deserves perfect service for his purchase.', NULL, '/wiː wər rɪˈsɜːrtʃɪŋ ˈdʒɜːrmən ʃɜːrts. ɪt wəz hɑːrd wɜːrk. aʊər ˈsuːpərvaɪzər, ˈmɪstər bɜːrnz, ˈsɜːrtənli dɪˈzɜːrvz ˈpɜːrfɪkt ˈsɜːrvɪs fər hɪz ˈpɜːrtʃəs./', 'Chúng tôi đang nghiên cứu áo sơ mi Đức. Đó là công việc vất vả. Giám sát của chúng tôi, ông Burns, chắc chắn xứng đáng nhận được dịch vụ hoàn hảo cho giao dịch mua hàng của mình.', 'PARAGRAPH', 'HARD', 5, topic_id),
('The early purchase of the fur coat was a terrible idea. The customer service asserted it was perfect, but early research confirmed her fears: it was the wrong item.', NULL, '/ðiː ˈɜːrli ˈpɜːrtʃəs əv ðə fɜːr kəʊt wəz ə ˈterəbəl aɪˈdiːə. ðə ˈkʌstəmər ˈsɜːrvɪs əˈsɜːtɪd ɪt wəz ˈpɜːrfɪkt, bʌt ˈɜːrli rɪˈsɜːrtʃ kənˈfɜːrmd hər fɪərz: ɪt wəz ðə rɒŋ ˈaɪtəm./', 'Việc mua chiếc áo khoác lông sớm là một ý tưởng tồi tệ. Dịch vụ khách hàng khẳng định nó hoàn hảo, nhưng nghiên cứu ban đầu đã xác nhận nỗi sợ của cô: đó là món hàng sai.', 'PARAGRAPH', 'HARD', 5, topic_id);
END $$;

-- === 6. IPA /ʊ/ (ID 6) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('book', NULL, '/bʊk/', 'quyển sách', 'WORD', 'EASY', 6, topic_id),
('look', NULL, '/lʊk/', 'nhìn', 'WORD', 'EASY', 6, topic_id),
('good', NULL, '/ɡʊd/', 'tốt', 'WORD', 'MEDIUM', 6, topic_id),
('put', NULL, '/pʊt/', 'đặt', 'WORD', 'MEDIUM', 6, topic_id),
('cushion', NULL, '/ˈkʊʃən/', 'cái đệm', 'WORD', 'HARD', 6, topic_id),
('stood', NULL, '/stʊd/', 'đã đứng', 'WORD', 'HARD', 6, topic_id),
-- SENTENCE
('Look at this good book.', NULL, '/lʊk æt ðɪs ɡʊd bʊk/', 'Nhìn quyển sách hay này.', 'SENTENCE', 'EASY', 6, topic_id),
('Put the book in the classroom.', NULL, '/pʊt ðə bʊk ɪn ðə ˈklɑːsruːm/', 'Đặt quyển sách vào lớp học.', 'SENTENCE', 'EASY', 6, topic_id),
('The woman stood and looked at the book.', NULL, '/ðə ˈwʊmən stʊd ænd lʊkt æt ðə bʊk/', 'Người phụ nữ đứng và nhìn vào cuốn sách.', 'SENTENCE', 'MEDIUM', 6, topic_id),
('You should put the good book on the cushion.', NULL, '/juː ʃʊd pʊt ðə ɡʊd bʊk ɒn ðə ˈkʊʃən/', 'Bạn nên đặt cuốn sách hay lên đệm.', 'SENTENCE', 'MEDIUM', 6, topic_id),
('Could you look at my homework? I pushed myself to finish it.', NULL, '/kʊd juː lʊk æt maɪ ˈhəʊmwɜːk? aɪ pʊʃt maɪˈself tuː ˈfɪnɪʃ ɪt/', 'Bạn có thể xem bài tập về nhà của tôi không? Tôi đã cố gắng hết sức để hoàn thành nó.', 'SENTENCE', 'HARD', 6, topic_id),
('The butcher''s son stood and looked at the school cook.', NULL, '/ðə ˈbʊtʃərz sʌn stʊd ænd lʊkt æt ðə skuːl kʊk/', 'Con trai của người bán thịt đứng và nhìn người đầu bếp của trường.', 'SENTENCE', 'HARD', 6, topic_id),
-- PARAGRAPH
('Look at my book. It is a good book. I put my book in my bag. I go to school.', NULL, '/lʊk æt maɪ bʊk. ɪt ɪz ə ɡʊd bʊk. aɪ pʊt maɪ bʊk ɪn maɪ bæɡ. aɪ ɡəʊ tuː skuːl./', 'Nhìn cuốn sách của tôi này. Đó là một cuốn sách hay. Tôi đặt sách vào cặp. Tôi đi học.', 'PARAGRAPH', 'EASY', 6, topic_id),
('This is my school. Look at the classroom. I put my book on the table. My book is good.', NULL, '/ðɪs ɪz maɪ skuːl. lʊk æt ðə ˈklɑːsruːm. aɪ pʊt maɪ bʊk ɒn ðə ˈteɪbəl. maɪ bʊk ɪz ɡʊd./', 'Đây là trường học của tôi. Hãy nhìn lớp học. Tôi đặt sách của mình trên bàn. Sách của tôi rất hay.', 'PARAGRAPH', 'EASY', 6, topic_id),
('He put the book on the cushion. He took a good look at the sugar bowl in the classroom. It was full of sugar cubes. That''s not good for school.', NULL, '/hiː pʊt ðə bʊk ɒn ðə ˈkʊʃən. hiː tʊk ə ɡʊd lʊk æt ðə ˈʃʊɡər bəʊl ɪn ðə ˈklɑːsruːm. ɪt wəz fʊl əv ˈʃʊɡər kjuːbz. ðæts nɒt ɡʊd fər skuːl./', 'Anh ấy đặt cuốn sách lên đệm. Anh ấy nhìn kỹ vào bát đường trong lớp học. Nó đầy những viên đường. Điều đó không tốt cho trường học.', 'PARAGRAPH', 'MEDIUM', 6, topic_id),
('The woman stood and looked. She shook her head. She would not put up with the school''s cooking.', NULL, '/ðə ˈwʊmən stʊd ænd lʊkt. ʃiː ʃʊk hər hed. ʃiː wʊd nɒt pʊt ʌp wɪð ðə skuːlz ˈkʊkɪŋ./', 'Người phụ nữ đứng và nhìn. Cô ấy lắc đầu. Cô ấy sẽ không chịu đựng được việc nấu nướng của trường.', 'PARAGRAPH', 'MEDIUM', 6, topic_id),
('Could you look at my foot? I think I pushed it too hard during PE. The school nurse should look at it. It feels full of wool.', NULL, '/kʊd juː lʊk æt maɪ fʊt? aɪ θɪŋk aɪ pʊʃt ɪt tuː hɑːrd ˈdjʊərɪŋ piː.iː. ðə skuːl nɜːrs ʃʊd lʊk æt ɪt. ɪt fiːlz fʊl əv wʊl./', 'Bạn có thể xem chân của tôi được không? Tôi nghĩ mình đã đẩy nó quá mạnh trong giờ thể dục. Y tá của trường nên xem nó. Cảm giác như chứa đầy len.', 'PARAGRAPH', 'HARD', 6, topic_id),
('The student misunderstood the instructions and put sugar in the soup. The cook looked at the student, shook her head, and pushed the book of recipes away.', NULL, '/ðə ˈstjuːdənt ˌmɪsʌndərˈstʊd ðiː ɪnˈstrʌkʃənz ænd pʊt ˈʃʊɡər ɪn ðə suːp. ðə kʊk lʊkt æt ðə ˈstjuːdənt, ʃʊk hər hed, ænd pʊʃt ðə bʊk əv ˈresəpiːz əˈweɪ./', 'Học sinh hiểu nhầm hướng dẫn và cho đường vào súp. Người đầu bếp nhìn học sinh, lắc đầu và đẩy cuốn sách công thức nấu ăn ra xa.', 'PARAGRAPH', 'HARD', 6, topic_id);
END $$;

-- === 7. IPA /u:/ (ID 7) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('blue', NULL, '/bluː/', 'màu xanh', 'WORD', 'EASY', 7, topic_id),
('two', NULL, '/tuː/', 'số hai', 'WORD', 'EASY', 7, topic_id),
('music', NULL, '/ˈmjuːzɪk/', 'âm nhạc', 'WORD', 'MEDIUM', 7, topic_id),
('group', NULL, '/ɡruːp/', 'nhóm', 'WORD', 'MEDIUM', 7, topic_id),
('choose', NULL, '/tʃuːz/', 'chọn', 'WORD', 'HARD', 7, topic_id),
('beautiful', NULL, '/ˈbjuːtɪfəl/', 'xinh đẹp', 'WORD', 'HARD', 7, topic_id),
-- SENTENCE
('I have two blue shoes.', NULL, '/aɪ hæv tuː bluː ʃuːz/', 'Tôi có hai chiếc giày màu xanh.', 'SENTENCE', 'EASY', 7, topic_id),
('We need new shoes.', NULL, '/wiː niːd njuː ʃuːz/', 'Chúng ta cần giày mới.', 'SENTENCE', 'EASY', 7, topic_id),
('Our group flew to a new music school.', NULL, '/aʊər ɡruːp fluː tuː ə njuː ˈmjuːzɪk skuːl/', 'Nhóm của chúng tôi đã bay đến một trường âm nhạc mới.', 'SENTENCE', 'MEDIUM', 7, topic_id),
('Do you like blue music?', NULL, '/duː juː laɪk bluː ˈmjuːzɪk/', 'Bạn có thích nhạc blue không?', 'SENTENCE', 'MEDIUM', 7, topic_id),
('Two new students choose to play the flute.', NULL, '/tuː njuː ˈstjuːdənts tʃuːz tuː pleɪ ðə fluːt/', 'Hai học sinh mới chọn chơi sáo.', 'SENTENCE', 'HARD', 7, topic_id),
('They produce a beautiful, smooth sound.', NULL, '/ðeɪ prəˈdjuːs ə ˈbjuːtɪfəl, smuːð saʊnd/', 'Họ tạo ra một âm thanh hay, mượt mà.', 'SENTENCE', 'HARD', 7, topic_id),
-- PARAGRAPH
('I have two hobbies. Music is one. Two, I like blue. My room is blue. I listen to music soon.', NULL, '/aɪ hæv tuː ˈhɒbiz. ˈmjuːzɪk ɪz wʌn. tuː, aɪ laɪk bluː. maɪ ruːm ɪz bluː. aɪ ˈlɪsən tuː ˈmjuːzɪk suːn./', 'Tôi có hai sở thích. Âm nhạc là một. Hai là, tôi thích màu xanh. Phòng tôi màu xanh. Tôi sẽ sớm nghe nhạc.', 'PARAGRAPH', 'EASY', 7, topic_id),
('My group has two rules. Rule one: new music. Rule two: blue shoes. Do you like our rules?', NULL, '/maɪ ɡruːp hæz tuː ruːlz. ruːl wʌn: njuː ˈmjuːzɪk. ruːl tuː: bluː ʃuːz. duː juː laɪk aʊər ruːlz?/', 'Nhóm của tôi có hai quy tắc. Quy tắc một: nhạc mới. Quy tắc hai: giày xanh. Bạn có thích các quy tắc của chúng tôi không?', 'PARAGRAPH', 'EASY', 7, topic_id),
('Our group flew to a new music school in the afternoon. The school pool was huge and blue. We were in a good mood.', NULL, '/aʊər ɡruːp fluː tuː ə njuː ˈmjuːzɪk skuːl ɪn ðiː ˌɑːftərˈnuːn. ðə skuːl puːl wəz hjuːdʒ ænd bluː. wiː wər ɪn ə ɡʊd muːd./', 'Nhóm của chúng tôi bay đến một ngôi trường âm nhạc mới vào buổi chiều. Hồ bơi của trường rất lớn và có màu xanh. Chúng tôi đang có tâm trạng tốt.', 'PARAGRAPH', 'MEDIUM', 7, topic_id),
('Do you like food? I usually choose beef noodle soup. It has a beautiful blue bowl. You should try it soon.', NULL, '/duː juː laɪk fuːd? aɪ ˈjuːʒuəli tʃuːz biːf ˈnuːdəl suːp. ɪt hæz ə ˈbjuːtɪfəl bluː bəʊl. juː ʃʊd traɪ ɪt suːn./', 'Bạn có thích đồ ăn không? Tôi thường chọn phở bò. Nó có một cái bát màu xanh đẹp. Bạn nên thử nó sớm.', 'PARAGRAPH', 'MEDIUM', 7, topic_id),
('Two new students joined our music group. They choose to play the flute. They produce a beautiful, smooth sound that truly suits our moody blues music.', NULL, '/tuː njuː ˈstjuːdənts dʒɔɪnd aʊər ˈmjuːzɪk ɡruːp. ðeɪ tʃuːz tuː pleɪ ðə fluːt. ðeɪ prəˈdjuːs ə ˈbjuːtɪfəl, smuːð saʊnd ðæt ˈtruːli suːts aʊər ˈmuːdi bluːz ˈmjuːzɪk./', 'Hai học sinh mới tham gia nhóm nhạc của chúng tôi. Họ chọn chơi sáo. Họ tạo ra một âm thanh hay, mượt mà, thực sự phù hợp với dòng nhạc blues u buồn của chúng tôi.', 'PARAGRAPH', 'HARD', 7, topic_id),
('Choosing a new hobby is not always easy. You must choose something that truly stimulates you. For instance, blues music, painting with deep blues, or even spoon carving.', NULL, '/ˈtʃuːzɪŋ ə njuː ˈhɒbi ɪz nɒt ˈɔːlweɪz ˈiːzi. juː mʌst tʃuːz ˈsʌmθɪŋ ðæt ˈtruːli ˈstɪmjəleɪts juː. fər ˈɪnstəns, bluːz ˈmjuːzɪk, ˈpeɪntɪŋ wɪð diːp bluːz, ɔːr ˈiːvən spuːn ˈkɑːvɪŋ./', 'Chọn một sở thích mới không phải lúc nào cũng dễ dàng. Bạn phải chọn thứ gì đó thực sự kích thích bạn. Ví dụ, nhạc blues, vẽ tranh bằng màu xanh đậm, hoặc thậm chí là khắc thìa.', 'PARAGRAPH', 'HARD', 7, topic_id);
END $$;

-- === 8. IPA /ɒ/ (ID 8) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('hot', NULL, '/hɒt/', 'nóng', 'WORD', 'EASY', 8, topic_id),
('not', NULL, '/nɒt/', 'không', 'WORD', 'EASY', 8, topic_id),
('doctor', NULL, '/ˈdɒktər/', 'bác sĩ', 'WORD', 'MEDIUM', 8, topic_id),
('strong', NULL, '/strɒŋ/', 'mạnh mẽ', 'WORD', 'MEDIUM', 8, topic_id),
('problem', NULL, '/ˈprɒbləm/', 'vấn đề', 'WORD', 'HARD', 8, topic_id),
('positive', NULL, '/ˈpɒzətɪv/', 'tích cực', 'WORD', 'HARD', 8, topic_id),
-- SENTENCE
('This pot is not hot.', NULL, '/ðɪs pɒt ɪz nɒt hɒt/', 'Cái nồi này không nóng.', 'SENTENCE', 'EASY', 8, topic_id),
('Tom is not strong.', NULL, '/tɒm ɪz nɒt strɒŋ/', 'Tom không khỏe.', 'SENTENCE', 'EASY', 8, topic_id),
('The doctor''s office is on this block.', NULL, '/ðə ˈdɒktərz ˈɒfɪs ɪz ɒn ðɪs blɒk/', 'Phòng khám của bác sĩ ở trong khu nhà này.', 'SENTENCE', 'MEDIUM', 8, topic_id),
('He got a response from the doctor.', NULL, '/hiː ɡɒt ə rɪˈspɒns frɒm ðə ˈdɒktər/', 'Anh ấy đã nhận được phản hồi từ bác sĩ.', 'SENTENCE', 'MEDIUM', 8, topic_id),
('Honestly, the problem is not a common one.', NULL, '/ˈɒnɪstli, ðə ˈprɒbləm ɪz nɒt ə ˈkɒmən wʌn/', 'Thành thật mà nói, vấn đề này không phải là vấn đề phổ biến.', 'SENTENCE', 'HARD', 8, topic_id),
('The doctor wants a positive response to the policy.', NULL, '/ðə ˈdɒktər wɒnts ə ˈpɒzətɪv rɪˈspɒns tuː ðə ˈpɒləsi/', 'Bác sĩ muốn có một phản hồi tích cực đối với chính sách.', 'SENTENCE', 'HARD', 8, topic_id),
-- PARAGRAPH
('The pot is hot. Do not stop. I got this for my mom. She is not strong.', NULL, '/ðə pɒt ɪz hɒt. duː nɒt stɒp. aɪ ɡɒt ðɪs fər maɪ mɒm. ʃiː ɪz nɒt strɒŋ./', 'Cái nồi đang nóng. Đừng dừng lại. Tôi lấy cái này cho mẹ tôi. Bà ấy không khỏe.', 'PARAGRAPH', 'EASY', 8, topic_id),
('Tom is not hot. He has a cough. The doctor is on the way. Tom is not okay.', NULL, '/tɒm ɪz nɒt hɒt. hiː hæz ə kɒf. ðə ˈdɒktər ɪz ɒn ðə weɪ. tɒm ɪz nɒt əʊˈkeɪ./', 'Tom không bị nóng. Anh ấy bị ho. Bác sĩ đang trên đường đến. Tom không ổn.', 'PARAGRAPH', 'EASY', 8, topic_id),
('John wants a relaxing holiday. He does not want a stressful job. He wants to lie on a hot beach, not in a doctor''s office.', NULL, '/dʒɒn wɒnts ə rɪˈlæksɪŋ ˈhɒlədeɪ. hiː dəz nɒt wɒnt ə ˈstresfəl dʒɒb. hiː wɒnts tuː laɪ ɒn ə hɒt biːtʃ, nɒt ɪn ə ˈdɒktərz ˈɒfɪs./', 'John muốn một kỳ nghỉ thư giãn. Anh ấy không muốn một công việc căng thẳng. Anh ấy muốn nằm trên bãi biển nóng, không phải trong phòng khám bác sĩ.', 'PARAGRAPH', 'MEDIUM', 8, topic_id),
('The doctor''s job is often stressful. He got a lot of problems to solve. Honestly, I do not want his job.', NULL, '/ðə ˈdɒktərz dʒɒb ɪz ˈɒfən ˈstresfəl. hiː ɡɒt ə lɒt əv ˈprɒbləmz tuː sɒlv. ˈɒnɪstli, aɪ duː nɒt wɒnt hɪz dʒɒb./', 'Công việc của bác sĩ thường rất căng thẳng. Anh ấy có rất nhiều vấn đề phải giải quyết. Thật lòng mà nói, tôi không muốn công việc của anh ấy.', 'PARAGRAPH', 'MEDIUM', 8, topic_id),
('Tom lost his job at the hospital. He was often wrong. His boss, the doctor, was not positive. It was a common problem.', NULL, '/tɒm lɒst hɪz dʒɒb æt ðə ˈhɒspɪtəl. hiː wəz ˈɒfən rɒŋ. hɪz bɒs, ðə ˈdɒktər, wəz nɒt ˈpɒzətɪv. ɪt wəz ə ˈkɒmən ˈprɒbləm./', 'Tom bị mất việc ở bệnh viện. Anh ấy thường xuyên sai. Sếp của anh ấy, vị bác sĩ, không tích cực. Đó là một vấn đề phổ biến.', 'PARAGRAPH', 'HARD', 8, topic_id),
('The chronic problem requires a complex response. The hospital''s policy is to offer positive options, not to focus on what''s gone wrong. Honestly, that''s a solid policy.', NULL, '/ðə ˈkrɒnɪk ˈprɒbləm rɪˈkwaɪərz ə ˈkɒmpleks rɪˈspɒns. ðə ˈhɒspɪtəlz ˈpɒləsi ɪz tuː ˈɒfər ˈpɒzətɪv ˈɒpʃənz, nɒt tuː ˈfəʊkəs ɒn wɒts ɡɒn rɒŋ. ˈɒnɪstli, ðæts ə ˈsɒlɪd ˈpɒləsi./', 'Vấn đề mãn tính đòi hỏi một phản ứng phức tạp. Chính sách của bệnh viện là đưa ra các lựa chọn tích cực, không tập trung vào những gì đã sai. Thành thật mà nói, đó là một chính sách vững chắc.', 'PARAGRAPH', 'HARD', 8, topic_id);
END $$;

-- === 9. IPA /ɔ:/ (ID 9) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('all', NULL, '/ɔːl/', 'tất cả', 'WORD', 'EASY', 9, topic_id),
('talk', NULL, '/tɔːk/', 'nói chuyện', 'WORD', 'EASY', 9, topic_id),
('boss', NULL, '/bɒs/', 'sếp', 'WORD', 'MEDIUM', 9, topic_id),
('law', NULL, '/lɔː/', 'luật', 'WORD', 'MEDIUM', 9, topic_id),
('auction', NULL, '/ˈɔːkʃən/', 'buổi đấu giá', 'WORD', 'HARD', 9, topic_id),
('author', NULL, '/ˈɔːθər/', 'tác giả', 'WORD', 'HARD', 9, topic_id),
-- SENTENCE
('All jobs are on the board.', NULL, '/ɔːl dʒɒbz ɑːr ɒn ðə bɔːrd/', 'Tất cả công việc đều ở trên bảng.', 'SENTENCE', 'EASY', 9, topic_id),
('We talk all morning.', NULL, '/wiː tɔːk ɔːl ˈmɔːrnɪŋ/', 'Chúng tôi nói chuyện cả sáng.', 'SENTENCE', 'EASY', 9, topic_id),
('Paul saw his boss in the hall.', NULL, '/pɔːl sɔː hɪz bɒs ɪn ðə hɔːl/', 'Paul thấy sếp của mình ở hành lang.', 'SENTENCE', 'MEDIUM', 9, topic_id),
('He is always talking about the law.', NULL, '/hiː ɪz ˈɔːlweɪz ˈtɔːkɪŋ əˈbaʊt ðə lɔː/', 'Anh ấy luôn nói về luật pháp.', 'SENTENCE', 'MEDIUM', 9, topic_id),
('The author bought it at an auction.', NULL, '/ðiː ˈɔːθər bɔːt ɪt æt ən ˈɔːkʃən/', 'Tác giả đã mua nó tại một buổi đấu giá.', 'SENTENCE', 'HARD', 9, topic_id),
('I thought I should call my boss about the flawed report.', NULL, '/aɪ θɔːt aɪ ʃʊd kɔːl maɪ bɒs əˈbaʊt ðə flɔːd rɪˈpɔːrt/', 'Tôi nghĩ mình nên gọi cho sếp về bản báo cáo thiếu sót.', 'SENTENCE', 'HARD', 9, topic_id),
-- PARAGRAPH
('Paul has a job. He talks all morning. His boss is tall. All work is hard.', NULL, '/pɔːl hæz ə dʒɒb. hiː tɔːks ɔːl ˈmɔːrnɪŋ. hɪz bɒs ɪz tɔːl. ɔːl wɜːrk ɪz hɑːrd./', 'Paul có một công việc. Anh ấy nói chuyện cả sáng. Sếp của anh ấy cao. Mọi công việc đều vất vả.', 'PARAGRAPH', 'EASY', 9, topic_id),
('I saw the law. The law is for all. I thought about my job. I called my boss.', NULL, '/aɪ sɔː ðə lɔː. ðə lɔː ɪz fər ɔːl. aɪ θɔːt əˈbaʊt maɪ dʒɒb. aɪ kɔːld maɪ bɒs./', 'Tôi đã thấy luật. Luật là dành cho tất cả. Tôi đã nghĩ về công việc của mình. Tôi đã gọi cho sếp.', 'PARAGRAPH', 'EASY', 9, topic_id),
('Paul saw his boss in the hall. He was drawing on the wall. His boss called him, "Stop drawing on the wall!"', NULL, '/pɔːl sɔː hɪz bɒs ɪn ðə hɔːl. hiː wəz ˈdrɔːɪŋ ɒn ðə wɔːl. hɪz bɒs kɔːld hɪm, "stɒp ˈdrɔːɪŋ ɒn ðə wɔːl!"/', 'Paul thấy sếp của mình ở hành lang. Anh ấy đang vẽ lên tường. Sếp anh ấy gọi anh ấy, "Dừng vẽ lên tường!"', 'PARAGRAPH', 'MEDIUM', 9, topic_id),
('I woke up before dawn. I saw the autumn fog. It was all over the lawn. I thought I should call my boss.', NULL, '/aɪ wəʊk ʌp bɪˈfɔːr dɔːn. aɪ sɔː ðiː ˈɔːtəm fɒɡ. ɪt wəz ɔːl ˈəʊvər ðə lɔːn. aɪ θɔːt aɪ ʃʊd kɔːl maɪ bɒs./', 'Tôi thức dậy trước bình minh. Tôi thấy sương mù mùa thu. Nó ở khắp bãi cỏ. Tôi nghĩ mình nên gọi cho sếp.', 'PARAGRAPH', 'MEDIUM', 9, topic_id),
('George bought a small horse. He calls it "Shorty". It''s always eating corn. He bought it at an auction for his daughter.', NULL, '/dʒɔːrdʒ bɔːt ə smɔːl hɔːrs. hiː kɔːlz ɪt "ˈʃɔːrti". ɪts ˈɔːlweɪz ˈiːtɪŋ kɔːrn. hiː bɔːt ɪt æt ən ˈɔːkʃən fər hɪz ˈdɔːtər./', 'George đã mua một con ngựa nhỏ. Anh ấy gọi nó là "Shorty". Nó luôn ăn ngô. Anh ấy mua nó tại một buổi đấu giá cho con gái mình.', 'PARAGRAPH', 'HARD', 9, topic_id),
('The author, who also taught law, always spoke with authority. He called for all employees to report flaws, or else they would be caught.', NULL, '/ðiː ˈɔːθər, huː ˈɔːlsəʊ tɔːt lɔː, ˈɔːlweɪz spəʊk wɪð əˈθɒrəti. hiː kɔːld fər ɔːl ˌemplɔɪˈiːz tuː rɪˈpɔːrt flɔːz, ɔːr els ðeɪ wʊd biː kɔːt./', 'Tác giả, người cũng dạy luật, luôn nói với giọng điệu có thẩm quyền. Ông kêu gọi tất cả nhân viên báo cáo các sai sót, nếu không họ sẽ bị phát hiện.', 'PARAGRAPH', 'HARD', 9, topic_id);
END $$;

-- === 10. IPA /ʌ/ (ID 10) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('cup', NULL, '/kʌp/', 'cái cốc', 'WORD', 'EASY', 10, topic_id),
('sun', NULL, '/sʌn/', 'mặt trời', 'WORD', 'EASY', 10, topic_id),
('love', NULL, '/lʌv/', 'yêu', 'WORD', 'MEDIUM', 10, topic_id),
('mother', NULL, '/ˈmʌðər/', 'mẹ', 'WORD', 'MEDIUM', 10, topic_id),
('brother', NULL, '/ˈbrʌðər/', 'anh/em trai', 'WORD', 'HARD', 10, topic_id),
('cousin', NULL, '/ˈkʌzən/', 'anh/chị/em họ', 'WORD', 'HARD', 10, topic_id),
-- SENTENCE
('I love my mother.', NULL, '/aɪ lʌv maɪ ˈmʌðər/', 'Tôi yêu mẹ tôi.', 'SENTENCE', 'EASY', 10, topic_id),
('The sun is up.', NULL, '/ðə sʌn ɪz ʌp/', 'Mặt trời đã lên.', 'SENTENCE', 'EASY', 10, topic_id),
('My mother and my brother come for lunch.', NULL, '/maɪ ˈmʌðər ænd maɪ ˈbrʌðər kʌm fər lʌntʃ/', 'Mẹ và anh trai tôi đến ăn trưa.', 'SENTENCE', 'MEDIUM', 10, topic_id),
('My cousin is coming for lunch under the sun.', NULL, '/maɪ ˈkʌzən ɪz ˈkʌmɪŋ fər lʌntʃ ˈʌndər ðə sʌn/', 'Anh họ tôi đang đến ăn trưa dưới ánh mặt trời.', 'SENTENCE', 'MEDIUM', 10, topic_id),
('My younger brother won a ton of money.', NULL, '/maɪ ˈjʌŋɡər ˈbrʌðər wʌn ə tʌn əv ˈmʌni/', 'Em trai tôi đã thắng được cả đống tiền.', 'SENTENCE', 'HARD', 10, topic_id),
('Nothing is better than a lovely brunch with my mother.', NULL, '/ˈnʌθɪŋ ɪz ˈbetər ðæn ə ˈlʌvli brʌntʃ wɪð maɪ ˈmʌðər/', 'Không gì tuyệt vời hơn một bữa nửa buổi đáng yêu với mẹ tôi.', 'SENTENCE', 'HARD', 10, topic_id),
-- PARAGRAPH
('My son is in the sun. He has one cup. It is a fun cup. I love my son.', NULL, '/maɪ sʌn ɪz ɪn ðə sʌn. hiː hæz wʌn kʌp. ɪt ɪz ə fʌn kʌp. aɪ lʌv maɪ sʌn./', 'Con trai tôi đang ở ngoài nắng. Nó có một cái cốc. Đó là một cái cốc vui nhộn. Tôi yêu con trai tôi.', 'PARAGRAPH', 'EASY', 10, topic_id),
('Run, son! Come for lunch. I love you. The sun is hot.', NULL, '/rʌn, sʌn! kʌm fər lʌntʃ. aɪ lʌv juː. ðə sʌn ɪz hɒt./', 'Chạy đi, con trai! Đến ăn trưa nào. Mẹ yêu con. Trời nắng nóng.', 'PARAGRAPH', 'EASY', 10, topic_id),
('My mother and my brother come for lunch. They love my cooking. Today, we have curry and some nuts. It''s fun.', NULL, '/maɪ ˈmʌðər ænd maɪ ˈbrʌðər kʌm fər lʌntʃ. ðeɪ lʌv maɪ ˈkʊkɪŋ. təˈdeɪ, wiː hæv ˈkʌri ænd səm nʌts. ɪts fʌn./', 'Mẹ và anh trai tôi đến ăn trưa. Họ thích món tôi nấu. Hôm nay, chúng tôi có cà ri và một ít hạt. Thật là vui.', 'PARAGRAPH', 'MEDIUM', 10, topic_id),
('I have a lovely brunch under the sun. Nothing is better. I have a cup of tea and a bun. My cousin is coming.', NULL, '/aɪ hæv ə ˈlʌvli brʌntʃ ˈʌndər ðə sʌn. ˈnʌθɪŋ ɪz ˈbetər. aɪ hæv ə kʌp əv tiː ænd ə bʌn. maɪ ˈkʌzən ɪz ˈkʌmɪŋ./', 'Tôi có một bữa nửa buổi đáng yêu dưới ánh mặt trời. Không có gì tốt hơn. Tôi có một tách trà và một cái bánh. Anh họ tôi đang đến.', 'PARAGRAPH', 'MEDIUM', 10, topic_id),
('My younger brother won a ton of money. He is so lucky. Now he has enough money to study in London for a month, but my mother is unhappy.', NULL, '/maɪ ˈjʌŋɡər ˈbrʌðər wʌn ə tʌn əv ˈmʌni. hiː ɪz səʊ ˈlʌki. naʊ hiː hæz ɪˈnʌf ˈmʌni tuː ˈstʌdi ɪn ˈlʌndən fər ə mʌnθ, bʌt maɪ ˈmʌðər ɪz ʌnˈhæpi./', 'Em trai tôi đã thắng một tấn tiền. Anh ấy thật may mắn. Bây giờ anh ấy có đủ tiền để học ở London trong một tháng, nhưng mẹ tôi không vui.', 'PARAGRAPH', 'HARD', 10, topic_id),
('My mother''s cousin is a wonderful man. He has overcome much trouble. Nothing bothers him. He just wants a cup of tea under the sun.', NULL, '/maɪ ˈmʌðərz ˈkʌzən ɪz ə ˈwʌndərfəl mæn. hiː hæz ˌəʊvərˈkʌm mʌtʃ ˈtrʌbəl. ˈnʌθɪŋ ˈbɒðərz hɪm. hiː dʒəst wɒnts ə kʌp əv tiː ˈʌndər ðə sʌn./', 'Anh họ của mẹ tôi là một người đàn ông tuyệt vời. Ông đã vượt qua nhiều rắc rối. Không có gì làm phiền ông. Ông chỉ muốn một tách trà dưới ánh mặt trời.', 'PARAGRAPH', 'HARD', 10, topic_id);
END $$;

-- === 11. IPA /ɑ:/ (ID 11) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Technology' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('car', NULL, '/kɑːr/', 'xe hơi', 'WORD', 'EASY', 11, topic_id),
('park', NULL, '/pɑːrk/', 'công viên', 'WORD', 'EASY', 11, topic_id),
('smart', NULL, '/smɑːrt/', 'thông minh', 'WORD', 'MEDIUM', 11, topic_id),
('hard', NULL, '/hɑːrd/', 'khó, cứng', 'WORD', 'MEDIUM', 11, topic_id),
('charge', NULL, '/tʃɑːrdʒ/', 'sạc pin', 'WORD', 'HARD', 11, topic_id),
('artist', NULL, '/ˈɑːrtɪst/', 'nghệ sĩ', 'WORD', 'HARD', 11, topic_id),
-- SENTENCE
('My father parks the car.', NULL, '/maɪ ˈfɑːðər pɑːrks ðə kɑːr/', 'Bố tôi đỗ xe.', 'SENTENCE', 'EASY', 11, topic_id),
('It''s a large, smart car.', NULL, '/ɪts ə lɑːrdʒ, smɑːrt kɑːr/', 'Đó là một chiếc xe ô tô lớn, thông minh.', 'SENTENCE', 'EASY', 11, topic_id),
('It''s hard to charge my smart car.', NULL, '/ɪts hɑːrd tuː tʃɑːrdʒ maɪ smɑːrt kɑːr/', 'Thật khó để sạc chiếc xe thông minh của tôi.', 'SENTENCE', 'MEDIUM', 11, topic_id),
('I can''t park the car in this hard space.', NULL, '/aɪ kɑːnt pɑːrk ðə kɑːr ɪn ðɪs hɑːrd speɪs/', 'Tôi không thể đỗ xe trong không gian chật hẹp này.', 'SENTENCE', 'MEDIUM', 11, topic_id),
('My father started his car with a smart card.', NULL, '/maɪ ˈfɑːðər ˈstɑːrtɪd hɪz kɑːr wɪð ə smɑːrt kɑːrd/', 'Bố tôi khởi động xe bằng thẻ thông minh.', 'SENTENCE', 'HARD', 11, topic_id),
('The artist''s master plan is to charge for the art.', NULL, '/ðiː ˈɑːrtɪsts ˈmæstər plæn ɪz tuː tʃɑːrdʒ fər ðiː ɑːrt/', 'Kế hoạch tổng thể của người nghệ sĩ là thu phí cho nghệ thuật.', 'SENTENCE', 'HARD', 11, topic_id),
-- PARAGRAPH
('I have a smart car. My father has a smart car. We park our cars. Our cars are large.', NULL, '/aɪ hæv ə smɑːrt kɑːr. maɪ ˈfɑːðər hæz ə smɑːrt kɑːr. wiː pɑːrk aʊər kɑːrz. aʊər kɑːrz ɑːr lɑːrdʒ./', 'Tôi có một chiếc xe thông minh. Bố tôi có một chiếc xe thông minh. Chúng tôi đỗ xe. Xe của chúng tôi rất lớn.', 'PARAGRAPH', 'EASY', 11, topic_id),
('The car is hard. My father''s car is smart. We park in the garden. It is a large garden.', NULL, '/ðə kɑːr ɪz hɑːrd. maɪ ˈfɑːðərz kɑːr ɪz smɑːrt. wiː pɑːrk ɪn ðə ˈɡɑːrdən. ɪt ɪz ə lɑːrdʒ ˈɡɑːrdən./', 'Chiếc xe cứng. Xe của bố tôi thông minh. Chúng tôi đỗ xe trong vườn. Đó là một khu vườn rộng.', 'PARAGRAPH', 'EASY', 11, topic_id),
('My father and my partner are in the garden. They are starting the smart car. It''s hard work. After that, they will go to the bar.', NULL, '/maɪ ˈfɑːðər ænd maɪ ˈpɑːrtnər ɑːr ɪn ðə ˈɡɑːrdən. ðeɪ ɑːr ˈstɑːrtɪŋ ðə smɑːrt kɑːr. ɪts hɑːrd wɜːrk. ˈæftər ðæt, ðeɪ wɪl ɡəʊ tuː ðə bɑːr./', 'Bố tôi và đối tác của tôi đang ở trong vườn. Họ đang khởi động chiếc xe thông minh. Đó là công việc vất vả. Sau đó, họ sẽ đến quán bar.', 'PARAGRAPH', 'MEDIUM', 11, topic_id),
('I can''t find my car''s smart card. I think I left it in the staff room. It''s very dark in that part of the hard drive.', NULL, '/aɪ kɑːnt faɪnd maɪ kɑːrz smɑːrt kɑːrd. aɪ θɪŋk aɪ left ɪt ɪn ðə stæf ruːm. ɪts ˈveri dɑːrk ɪn ðæt pɑːrt əv ðə hɑːrd draɪv./', 'Tôi không thể tìm thấy thẻ thông minh của ô tô. Tôi nghĩ mình đã để nó trong phòng nhân viên. Rất tối ở phần đó của ổ cứng.', 'PARAGRAPH', 'MEDIUM', 11, topic_id),
('We are starting a new art class. My master is a smart artist. He taught us how to draw a heart on the smart-board.', NULL, '/wiː ɑːr ˈstɑːrtɪŋ ə njuː ɑːrt klæs. maɪ ˈmæstər ɪz ə smɑːrt ˈɑːrtɪst. hiː tɔːt ʌs haʊ tuː drɔː ə hɑːrt ɒn ðə smɑːrt-bɔːrd./', 'Chúng tôi đang bắt đầu một lớp học nghệ thuật mới. Thầy của tôi là một nghệ sĩ thông minh. Ông ấy dạy chúng tôi cách vẽ một trái tim trên bảng thông minh.', 'PARAGRAPH', 'HARD', 11, topic_id),
('The archive''s smart charging system is a work of art. It''s hard to imagine the artistry that went into planning that part of the architecture.', NULL, '/ðiː ˈɑːrkaɪvz smɑːrt ˈtʃɑːrdʒɪŋ ˈsɪstəm ɪz ə wɜːrk əv ɑːrt. ɪts hɑːrd tuː ɪˈmædʒɪn ðiː ˈɑːrtɪstri ðæt went ˈɪntuː ˈplænɪŋ ðæt pɑːrt əv ðiː ˈɑːrkɪtektʃər./', 'Hệ thống sạc thông minh của kho lưu trữ là một tác phẩm nghệ thuật. Thật khó để tưởng tượng nghệ thuật đã được dùng để lập kế hoạch cho phần kiến trúc đó.', 'PARAGRAPH', 'HARD', 11, topic_id);
END $$;

-- === 12. IPA /æ/ (ID 12) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Sports' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('cat', NULL, '/kæt/', 'con mèo', 'WORD', 'EASY', 12, topic_id),
('hat', NULL, '/hæt/', 'cái mũ', 'WORD', 'EASY', 12, topic_id),
('black', NULL, '/blæk/', 'màu đen', 'WORD', 'MEDIUM', 12, topic_id),
('plan', NULL, '/plæn/', 'kế hoạch', 'WORD', 'MEDIUM', 12, topic_id),
('match', NULL, '/mætʃ/', 'trận đấu', 'WORD', 'HARD', 12, topic_id),
('captain', NULL, '/ˈkæptɪn/', 'đội trưởng', 'WORD', 'HARD', 12, topic_id),
-- SENTENCE
('That fat cat ran.', NULL, '/ðæt fæt kæt ræn/', 'Con mèo béo đó đã chạy.', 'SENTENCE', 'EASY', 12, topic_id),
('Dan has a black hat.', NULL, '/dæn hæz ə blæk hæt/', 'Dan có một cái mũ đen.', 'SENTENCE', 'EASY', 12, topic_id),
('I have a black bag for the match.', NULL, '/aɪ hæv ə blæk bæɡ fər ðə mætʃ/', 'Tôi có một cái túi đen cho trận đấu.', 'SENTENCE', 'MEDIUM', 12, topic_id),
('That''s a bad plan for the match, captain.', NULL, '/ðæts ə bæd plæn fər ðə mætʃ, ˈkæptɪn/', 'Đó là một kế hoạch tồi cho trận đấu, đội trưởng.', 'SENTENCE', 'MEDIUM', 12, topic_id),
('The man ran after the captain.', NULL, '/ðə mæn ræn ˈæftər ðə ˈkæptɪn/', 'Người đàn ông chạy theo đội trưởng.', 'SENTENCE', 'HARD', 12, topic_id),
('The captain had a map in his hand.', NULL, '/ðə ˈkæptɪn hæd ə mæp ɪn hɪz hænd/', 'Đội trưởng có một bản đồ trong tay.', 'SENTENCE', 'HARD', 12, topic_id),
-- PARAGRAPH
('Dan has a black cat. The cat is fat. The cat ran. Dan ran after the cat.', NULL, '/dæn hæz ə blæk kæt. ðə kæt ɪz fæt. ðə kæt ræn. dæn ræn ˈæftər ðə kæt./', 'Dan có một con mèo đen. Con mèo béo. Con mèo đã chạy. Dan chạy theo con mèo.', 'PARAGRAPH', 'EASY', 12, topic_id),
('That man has a black hat. The hat is bad. The cat sat on the hat. The man is sad.', NULL, '/ðæt mæn hæz ə blæk hæt. ðə hæt ɪz bæd. ðə kæt sæt ɒn ðə hæt. ðə mæn ɪz sæd./', 'Người đàn ông đó có một cái mũ đen. Cái mũ bị hỏng. Con mèo ngồi lên mũ. Người đàn ông buồn.', 'PARAGRAPH', 'EASY', 12, topic_id),
('Dan has a black cat. The cat is very fat. It sat on his hat. Dan was not happy about that. He had a plan for the match.', NULL, '/dæn hæz ə blæk kæt. ðə kæt ɪz ˈveri fæt. ɪt sæt ɒn hɪz hæt. dæn wəz nɒt ˈhæpi əˈbaʊt ðæt. hiː hæd ə plæn fər ðə mætʃ./', 'Dan có một con mèo đen. Con mèo rất béo. Nó ngồi lên mũ của anh ấy. Dan không vui về điều đó. Anh ấy đã có một kế hoạch cho trận đấu.', 'PARAGRAPH', 'MEDIUM', 12, topic_id),
('The team captain has a plan. He has packed his bag. He has a map and a camera. He is ready for an adventure.', NULL, '/ðə tiːm ˈkæptɪn hæz ə plæn. hiː hæz pækt hɪz bæɡ. hiː hæz ə mæp ænd ə ˈkæmərə. hiː ɪz ˈredi fər ən ædˈventʃər./', 'Đội trưởng có một kế hoạch. Anh ấy đã đóng gói túi của mình. Anh ấy có một bản đồ và một máy ảnh. Anh ấy đã sẵn sàng cho một cuộc phiêu lưu.', 'PARAGRAPH', 'MEDIUM', 12, topic_id),
('The man ran after the taxi. He was carrying a heavy bag. He looked very sad. He was the captain of the team and he missed the match.', NULL, '/ðə mæn ræn ˈæftər ðə ˈtæksi. hiː wəz ˈkæriɪŋ ə ˈhevi bæɡ. hiː lʊkt ˈveri sæd. hiː wəz ðə ˈkæptɪn əv ðə tiːm ænd hiː mɪst ðə mætʃ./', 'Người đàn ông chạy theo taxi. Anh ta đang mang một cái túi nặng. Anh ta trông rất buồn. Anh ấy là đội trưởng của đội và anh ấy đã lỡ trận đấu.', 'PARAGRAPH', 'HARD', 12, topic_id),
('The captain''s ambitious plan was to attack the flanks. That strategy was fantastic. The fans in the stands were happy.', NULL, '/ðə ˈkæptɪnz æmˈbɪʃəs plæn wəz tuː əˈtæk ðə flæŋks. ðæt ˈstrætədʒi wəz fænˈtæstɪk. ðə fænz ɪn ðə stændz wər ˈhæpi./', 'Kế hoạch đầy tham vọng của đội trưởng là tấn công hai bên sườn. Chiến lược đó thật tuyệt vời. Các cổ động viên trên khán đài đã rất vui.', 'PARAGRAPH', 'HARD', 12, topic_id);
END $$;

-- === 13. IPA /ɪə/ (ID 13) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Environment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('here', NULL, '/hɪər/', 'ở đây', 'WORD', 'EASY', 13, topic_id),
('near', NULL, '/nɪər/', 'gần', 'WORD', 'EASY', 13, topic_id),
('year', NULL, '/jɪər/', 'năm', 'WORD', 'MEDIUM', 13, topic_id),
('clear', NULL, '/klɪər/', 'rõ ràng', 'WORD', 'MEDIUM', 13, topic_id),
('atmosphere', NULL, '/ˈætməsfɪər/', 'bầu không khí', 'WORD', 'HARD', 13, topic_id),
('engineer', NULL, '/ˌendʒɪˈnɪər/', 'kỹ sư', 'WORD', 'HARD', 13, topic_id),
-- SENTENCE
('He is here for a year.', NULL, '/hiː ɪz hɪər fɔːr ə jɪər/', 'Anh ấy ở đây một năm.', 'SENTENCE', 'EASY', 13, topic_id),
('We are near the clear water.', NULL, '/wiː ɑːr nɪər ðə klɪər ˈwɔːtər/', 'Chúng ta ở gần dòng nước trong.', 'SENTENCE', 'EASY', 13, topic_id),
('I fear I can''t hear clearly.', NULL, '/aɪ fɪər aɪ kɑːnt hɪər ˈklɪərli/', 'Tôi e là tôi không thể nghe rõ.', 'SENTENCE', 'MEDIUM', 13, topic_id),
('Are we near the theater here?', NULL, '/ɑːr wiː nɪər ðə ˈθɪətər hɪər/', 'Chúng ta có ở gần nhà hát ở đây không?', 'SENTENCE', 'MEDIUM', 13, topic_id),
('The engineer who lives near here has disappeared.', NULL, '/ðiː ˌendʒɪˈnɪər huː lɪvz nɪər hɪər hæz ˌdɪsəˈpɪərd/', 'Vị kỹ sư sống gần đây đã biến mất.', 'SENTENCE', 'HARD', 13, topic_id),
('It is clear the atmosphere here is great.', NULL, '/ɪt ɪz klɪər ðiː ˈætməsfɪər hɪər ɪz ɡreɪt/', 'Rõ ràng là bầu không khí ở đây rất tuyệt.', 'SENTENCE', 'HARD', 13, topic_id),
-- PARAGRAPH
('We are here. We are near the trees. The air is clear. We come here each year.', NULL, '/wiː ɑːr hɪər. wiː ɑːr nɪər ðə triːz. ðiː eər ɪz klɪər. wiː kʌm hɪər iːtʃ jɪər./', 'Chúng tôi ở đây. Chúng tôi ở gần những cái cây. Không khí trong lành. Chúng tôi đến đây hàng năm.', 'PARAGRAPH', 'EASY', 13, topic_id),
('Here is a deer. The deer is near. I fear the deer. Oh dear.', NULL, '/hɪər ɪz ə dɪər. ðə dɪər ɪz nɪər. aɪ fɪər ðə dɪər. əʊ dɪər./', 'Đây là một con hươu. Con hươu ở gần. Tôi sợ con hươu. Ôi trời.', 'PARAGRAPH', 'EASY', 13, topic_id),
('We are here, near the pier. It is clear that the atmosphere here is great. We come here every year.', NULL, '/wiː ɑːr hɪər, nɪər ðə pɪər. ɪt ɪz klɪər ðæt ðiː ˈætməsfɪər hɪər ɪz ɡreɪt. wiː kʌm hɪər ˈevri jɪər./', 'Chúng tôi ở đây, gần bến tàu. Rõ ràng là không khí ở đây rất tuyệt. Chúng tôi đến đây hàng năm.', 'PARAGRAPH', 'MEDIUM', 13, topic_id),
('My dear friend, I fear I have bad news. The engineer who lives near here is worried about the atmosphere.', NULL, '/maɪ dɪər frend, aɪ fɪər aɪ hæv bæd njuːz. ðiː ˌendʒɪˈnɪər huː lɪvz nɪər hɪər ɪz ˈwʌrid əˈbaʊt ðiː ˈætməsfɪər./', 'Bạn thân mến, tôi e là tôi có tin xấu. Vị kỹ sư sống gần đây lo lắng về bầu không khí.', 'PARAGRAPH', 'MEDIUM', 13, topic_id),
('Here is a glass of beer. Cheers to the new year! We really need to be more sincere about protecting the atmosphere.', NULL, '/hɪər ɪz ə ɡlɑːs əv bɪər. tʃɪərz tuː ðə njuː jɪər! wiː ˈriːəli niːd tuː biː mɔːr sɪnˈsɪər əˈbaʊt prəˈtektɪŋ ðiː ˈætməsfɪər./', 'Đây là một cốc bia. Chúc mừng năm mới! Chúng ta thực sự cần phải chân thành hơn trong việc bảo vệ bầu không khí.', 'PARAGRAPH', 'HARD', 13, topic_id),
('The engineer''s career is focused on the atmosphere. He fears that within a few years, the changes will be severe. We must hear his warnings clearly.', NULL, '/ðiː ˌendʒɪˈnɪərz kəˈrɪər ɪz ˈfəʊkəst ɒn ðiː ˈætməsfɪər. hiː fɪərz ðæt wɪðˈɪn ə fjuː jɪərz, ðə ˈtʃeɪndʒɪz wɪl biː sɪˈvɪər. wiː mʌst hɪər hɪz ˈwɔːnɪŋz ˈklɪərli./', 'Sự nghiệp của kỹ sư tập trung vào bầu không khí. Ông lo sợ rằng trong vòng vài năm nữa, những thay đổi sẽ rất nghiêm trọng. Chúng ta phải lắng nghe rõ ràng những cảnh báo của ông ấy.', 'PARAGRAPH', 'HARD', 13, topic_id);
END $$;

-- === 14. IPA /eə/ (ID 14) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Transportation' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('where', NULL, '/weər/', 'ở đâu', 'WORD', 'EASY', 14, topic_id),
('air', NULL, '/eər/', 'không khí', 'WORD', 'EASY', 14, topic_id),
('chair', NULL, '/tʃeər/', 'cái ghế', 'WORD', 'MEDIUM', 14, topic_id),
('airport', NULL, '/ˈeərpɔːrt/', 'sân bay', 'WORD', 'MEDIUM', 14, topic_id),
('careful', NULL, '/ˈkeərfəl/', 'cẩn thận', 'WORD', 'HARD', 14, topic_id),
('repairman', NULL, '/rɪˈpeərmæn/', 'thợ sửa chữa', 'WORD', 'HARD', 14, topic_id),
-- SENTENCE
('Where is the chair?', NULL, '/weər ɪz ðə tʃeər/', 'Cái ghế ở đâu?', 'SENTENCE', 'EASY', 14, topic_id),
('Look at the airplane in the air.', NULL, '/lʊk æt ðə ˈeərpleɪn ɪn ðiː eər/', 'Nhìn máy bay trên trời kìa.', 'SENTENCE', 'EASY', 14, topic_id),
('Please take care of the chair in the airport.', NULL, '/pliːz teɪk keər əv ðə tʃeər ɪn ðiː ˈeərpɔːrt/', 'Xin hãy giữ gìn cái ghế ở sân bay.', 'SENTENCE', 'MEDIUM', 14, topic_id),
('Where is my hairbrush? It''s over there, at the airport.', NULL, '/weər ɪz maɪ ˈheərbrʌʃ? ɪts ˈəʊvər ðeər, æt ðiː ˈeərpɔːrt/', 'Lược của tôi đâu? Nó ở đằng kia, ở sân bay.', 'SENTENCE', 'MEDIUM', 14, topic_id),
('The fair-haired man repaired the broken chair at the airport.', NULL, '/ðə feər-heərd mæn rɪˈpeərd ðə ˈbrəʊkən tʃeər æt ðiː ˈeərpɔːrt/', 'Người đàn ông tóc vàng đã sửa chiếc ghế bị hỏng ở sân bay.', 'SENTENCE', 'HARD', 14, topic_id),
('Be careful where you put the pair of chairs.', NULL, '/biː ˈkeərfəl weər juː pʊt ðə peər əv tʃeərz/', 'Hãy cẩn thận nơi bạn đặt cặp ghế.', 'SENTENCE', 'HARD', 14, topic_id),
-- PARAGRAPH
('Where is the air? The air is there. I sit on a chair. I look at the air.', NULL, '/weər ɪz ðiː eər? ðiː eər ɪz ðeər. aɪ sɪt ɒn ə tʃeər. aɪ lʊk æt ðiː eər./', 'Không khí ở đâu? Không khí ở đó. Tôi ngồi trên ghế. Tôi nhìn không khí.', 'PARAGRAPH', 'EASY', 14, topic_id),
('I share my chair. I care about my chair. Where is my chair? It is over there.', NULL, '/aɪ ʃeər maɪ tʃeər. aɪ keər əˈbaʊt maɪ tʃeər. weər ɪz maɪ tʃeər? ɪt ɪz ˈəʊvər ðeər./', 'Tôi chia sẻ cái ghế của mình. Tôi quan tâm đến cái ghế của mình. Ghế của tôi đâu? Nó ở đằng kia.', 'PARAGRAPH', 'EASY', 14, topic_id),
('Mary, where is your hairbrush? It''s over there, on the chair. Be careful, don''t drop it. We have to go to the airport.', NULL, '/ˈmeəri, weər ɪz jɔːr ˈheərbrʌʃ? ɪts ˈəʊvər ðeər, ɒn ðə tʃeər. biː ˈkeərfəl, dəʊnt drɒp ɪt. wiː hæv tuː ɡəʊ tuː ðiː ˈeərpɔːrt./', 'Mary, lược của bạn đâu? Nó ở đằng kia, trên ghế. Cẩn thận, đừng làm rơi nó. Chúng ta phải ra sân bay.', 'PARAGRAPH', 'MEDIUM', 14, topic_id),
('They share the air in the airport. They don''t care about the pair of bears staring at them from the chair.', NULL, '/ðeɪ ʃeər ðiː eər ɪn ðiː ˈeərpɔːrt. ðeɪ dəʊnt keər əˈbaʊt ðə peər əv beərz ˈsteərɪŋ æt ðem frɒm ðə tʃeər./', 'Họ hít thở chung không khí ở sân bay. Họ không quan tâm đến cặp gấu đang nhìn chằm chằm vào họ từ cái ghế.', 'PARAGRAPH', 'MEDIUM', 14, topic_id),
('The fair-haired repairman repaired the broken chair at the airport. He is a careful repairman. He wears a pair of gloves.', NULL, '/ðə feər-heərd rɪˈpeərmæn rɪˈpeərd ðə ˈbrəʊkən tʃeər æt ðiː ˈeərpɔːrt. hiː ɪz ə ˈkeərfəl rɪˈpeərmæn. hiː weərz ə peər əv ɡlʌvz./', 'Người thợ sửa chữa tóc vàng đã sửa chiếc ghế bị hỏng ở sân bay. Anh ấy là một thợ sửa chữa cẩn thận. Anh ấy đeo một đôi găng tay.', 'PARAGRAPH', 'HARD', 14, topic_id),
('There''s rarely any fresh air in the airport. I barely care, to be fair, as long as the airplane is repaired and ready.', NULL, '/ðeərz ˈreərli ˈeni freʃ eər ɪn ðiː ˈeərpɔːrt. aɪ ˈbeərli keər, tuː biː feər, æz lɒŋ æz ðiː ˈeərpleɪn ɪz rɪˈpeərd ænd ˈredi./', 'Hiếm khi có không khí trong lành ở sân bay. Công bằng mà nói, tôi hầu như không quan tâm, miễn là máy bay được sửa chữa và sẵn sàng.', 'PARAGRAPH', 'HARD', 14, topic_id);
END $$;

-- === 15. IPA /eɪ/ (ID 15) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('day', NULL, '/deɪ/', 'ngày', 'WORD', 'EASY', 15, topic_id),
('play', NULL, '/pleɪ/', 'chơi', 'WORD', 'EASY', 15, topic_id),
('game', NULL, '/ɡeɪm/', 'trò chơi', 'WORD', 'MEDIUM', 15, topic_id),
('great', NULL, '/ɡreɪt/', 'tuyệt vời', 'WORD', 'MEDIUM', 15, topic_id),
('station', NULL, '/ˈsteɪʃən/', 'nhà ga', 'WORD', 'HARD', 15, topic_id),
('explanation', NULL, '/ˌekspləˈneɪʃən/', 'lời giải thích', 'WORD', 'HARD', 15, topic_id),
-- SENTENCE
('It''s a great day today.', NULL, '/ɪts ə ɡreɪt deɪ təˈdeɪ/', 'Hôm nay là một ngày tuyệt vời.', 'SENTENCE', 'EASY', 15, topic_id),
('Let''s play a game.', NULL, '/lets pleɪ ə ɡeɪm/', 'Hãy chơi một trò chơi.', 'SENTENCE', 'EASY', 15, topic_id),
('They came late for the game.', NULL, '/ðeɪ keɪm leɪt fɔːr ðə ɡeɪm/', 'Họ đến muộn xem trận đấu.', 'SENTENCE', 'MEDIUM', 15, topic_id),
('The rain in Spain stays mainly on the plain.', NULL, '/ðə reɪn ɪn speɪn steɪz ˈmeɪnli ɒn ðə pleɪn/', 'Mưa ở Tây Ban Nha chủ yếu ở đồng bằng. (câu luyện âm nổi tiếng)', 'SENTENCE', 'MEDIUM', 15, topic_id),
('Jane came late. She missed the main game.', NULL, '/dʒeɪn keɪm leɪt. ʃiː mɪst ðə meɪn ɡeɪm/', 'Jane đến muộn. Cô ấy đã bỏ lỡ trận đấu chính.', 'SENTENCE', 'HARD', 15, topic_id),
('The main aim is to change the game.', NULL, '/ðə meɪn eɪm ɪz tuː tʃeɪndʒ ðə ɡeɪm/', 'Mục tiêu chính là thay đổi cuộc chơi.', 'SENTENCE', 'HARD', 15, topic_id),
-- PARAGRAPH
('Today is a great day. We play a game. We play all day. We are safe, we don''t play in the rain.', NULL, '/təˈdeɪ ɪz ə ɡreɪt deɪ. wiː pleɪ ə ɡeɪm. wiː pleɪ ɔːl deɪ. wiː ɑːr seɪf, wiː dəʊnt pleɪ ɪn ðə reɪn./', 'Hôm nay là một ngày tuyệt vời. Chúng tôi chơi một trò chơi. Chúng tôi chơi cả ngày. Chúng tôi an toàn, chúng tôi không chơi dưới mưa.', 'PARAGRAPH', 'EASY', 15, topic_id),
('My name is James. I play games. I play games all day. It is great.', NULL, '/maɪ neɪm ɪz dʒeɪmz. aɪ pleɪ ɡeɪmz. aɪ pleɪ ɡeɪmz ɔːl deɪ. ɪt ɪz ɡreɪt./', 'Tên tôi là James. Tôi chơi game. Tôi chơi game cả ngày. Thật tuyệt.', 'PARAGRAPH', 'EASY', 15, topic_id),
('Today is a great day. We are planning to play a game. We will wait for the rain to stop. We came to the station late.', NULL, '/təˈdeɪ ɪz ə ɡreɪt deɪ. wiː ɑːr ˈplænɪŋ tuː pleɪ ə ɡeɪm. wiː wɪl weɪt fər ðə reɪn tuː stɒp. wiː keɪm tuː ðə ˈsteɪʃən leɪt./', 'Hôm nay là một ngày tuyệt vời. Chúng tôi đang lên kế hoạch chơi một trò chơi. Chúng tôi sẽ đợi mưa tạnh. Chúng tôi đã đến ga muộn.', 'PARAGRAPH', 'MEDIUM', 15, topic_id),
('Jane came late. She missed the game. Her face was pale. She explained the delay.', NULL, '/dʒeɪn keɪm leɪt. ʃiː mɪst ðə ɡeɪm. hər feɪs wəz peɪl. ʃiː ɪkˈspleɪnd ðə dɪˈleɪ./', 'Jane đến muộn. Cô ấy đã bỏ lỡ trò chơi. Mặt cô ấy tái nhợt. Cô ấy đã giải thích sự chậm trễ.', 'PARAGRAPH', 'MEDIUM', 15, topic_id),
('The main aim of the game is to make a change. We cannot stay the same. We must break the chains and change our fate.', NULL, '/ðə meɪn eɪm əv ðə ɡeɪm ɪz tuː meɪk ə tʃeɪndʒ. wiː ˈkænɒt steɪ ðə seɪm. wiː mʌst breɪk ðə tʃeɪnz ænd tʃeɪndʒ aʊər feɪt./', 'Mục tiêu chính của trò chơi là tạo ra sự thay đổi. Chúng ta không thể giữ nguyên. Chúng ta phải phá vỡ xiềng xích và thay đổi số phận của mình.', 'PARAGRAPH', 'HARD', 15, topic_id),
('Jane''s explanation for the delay was the same as yesterday. She claims the main station is a maze. It''s a lame excuse for being late to the game.', NULL, '/dʒeɪnz ˌekspləˈneɪʃən fər ðə dɪˈleɪ wəz ðə seɪm æz ˈjestərdeɪ. ʃiː kleɪmz ðə meɪn ˈsteɪʃən ɪz ə meɪz. ɪts ə leɪm ɪkˈskjuːs fər ˈbiːɪŋ leɪt tuː ðə ɡeɪm./', 'Lời giải thích của Jane cho sự chậm trễ cũng giống như ngày hôm qua. Cô ấy nói rằng nhà ga chính là một mê cung. Đó là một lý do không chính đáng cho việc đến muộn trận đấu.', 'PARAGRAPH', 'HARD', 15, topic_id);
END $$;

-- === 16. IPA /ɔɪ/ (ID 16) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Holidays' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('boy', NULL, '/bɔɪ/', 'cậu bé', 'WORD', 'EASY', 16, topic_id),
('toy', NULL, '/tɔɪ/', 'đồ chơi', 'WORD', 'EASY', 16, topic_id),
('joy', NULL, '/dʒɔɪ/', 'niềm vui', 'WORD', 'MEDIUM', 16, topic_id),
('noise', NULL, '/nɔɪz/', 'tiếng ồn', 'WORD', 'MEDIUM', 16, topic_id),
('enjoy', NULL, '/ɪnˈdʒɔɪ/', 'thích thú', 'WORD', 'HARD', 16, topic_id),
('voyage', NULL, '/ˈvɔɪɪdʒ/', 'chuyến hải trình', 'WORD', 'HARD', 16, topic_id),
-- SENTENCE
('The boy has a new toy.', NULL, '/ðə bɔɪ hæz ə njuː tɔɪ/', 'Cậu bé có một món đồ chơi mới.', 'SENTENCE', 'EASY', 16, topic_id),
('He plays with joy.', NULL, '/hiː pleɪz wɪð dʒɔɪ/', 'Cậu ấy chơi với niềm vui.', 'SENTENCE', 'EASY', 16, topic_id),
('The boy''s voice is noisy.', NULL, '/ðə bɔɪz vɔɪs ɪz ˈnɔɪzi/', 'Giọng của cậu bé ồn ào.', 'SENTENCE', 'MEDIUM', 16, topic_id),
('He enjoys playing with toys.', NULL, '/hiː ɪnˈdʒɔɪz ˈpleɪɪŋ wɪð tɔɪz/', 'Anh ấy thích chơi với đồ chơi.', 'SENTENCE', 'MEDIUM', 16, topic_id),
('The royal convoy was appointed to join the voyage.', NULL, '/ðə ˈrɔɪəl ˈkɒnvɔɪ wəz əˈpɔɪntɪd tuː dʒɔɪn ðə ˈvɔɪɪdʒ/', 'Đoàn xe hoàng gia được chỉ định tham gia chuyến hải trình.', 'SENTENCE', 'HARD', 16, topic_id),
('The boy with the loyal dog was overjoyed.', NULL, '/ðə bɔɪ wɪð ðə ˈlɔɪəl dɒɡ wəz ˌəʊvərˈdʒɔɪd/', 'Cậu bé với con chó trung thành đã vô cùng vui sướng.', 'SENTENCE', 'HARD', 16, topic_id),
-- PARAGRAPH
('The boy has a toy. The toy makes noise. The boy has joy. It is a good toy.', NULL, '/ðə bɔɪ hæz ə tɔɪ. ðə tɔɪ meɪks nɔɪz. ðə bɔɪ hæz dʒɔɪ. ɪt ɪz ə ɡʊd tɔɪ./', 'Cậu bé có một món đồ chơi. Đồ chơi tạo ra tiếng ồn. Cậu bé có niềm vui. Đó là một món đồ chơi tốt.', 'PARAGRAPH', 'EASY', 16, topic_id),
('This boy is Roy. Roy has a toy. The toy is a choice item. Roy has joy.', NULL, '/ðɪs bɔɪ ɪz rɔɪ. rɔɪ hæz ə tɔɪ. ðə tɔɪ ɪz ə tʃɔɪs ˈaɪtəm. rɔɪ hæz dʒɔɪ./', 'Cậu bé này là Roy. Roy có một món đồ chơi. Món đồ chơi là một món hàng lựa chọn. Roy có niềm vui.', 'PARAGRAPH', 'EASY', 16, topic_id),
('The noisy boy enjoys his new toy. It''s a toy soldier. He pointed his finger and shouted with joy.', NULL, '/ðə ˈnɔɪzi bɔɪ ɪnˈdʒɔɪz hɪz njuː tɔɪ. ɪts ə tɔɪ ˈsəʊldʒər. hiː ˈpɔɪntɪd hɪz ˈfɪŋɡər ænd ˈʃaʊtɪd wɪð dʒɔɪ./', 'Cậu bé ồn ào thích món đồ chơi mới của mình. Đó là một người lính đồ chơi. Cậu bé chỉ tay và reo hò vui sướng.', 'PARAGRAPH', 'MEDIUM', 16, topic_id),
('I have no choice but to use my voice. The boiling oil is making a terrible noise. Please avoid it on your holiday.', NULL, '/aɪ hæv nəʊ tʃɔɪs bʌt tuː juːz maɪ vɔɪs. ðə ˈbɔɪlɪŋ ɔɪl ɪz ˈmeɪkɪŋ ə ˈterəbəl nɔɪz. pliːz əˈvɔɪd ɪt ɒn jɔːr ˈhɒlədeɪ./', 'Tôi không có lựa chọn nào khác ngoài việc sử dụng giọng nói của mình. Dầu sôi đang tạo ra tiếng ồn khủng khiếp. Xin hãy tránh nó vào kỳ nghỉ của bạn.', 'PARAGRAPH', 'MEDIUM', 16, topic_id),
('The royal convoy was appointed to join the holiday voyage. The loyal boy with the joyful dog was overjoyed.', NULL, '/ðə ˈrɔɪəl ˈkɒnvɔɪ wəz əˈpɔɪntɪd tuː dʒɔɪn ðə ˈhɒlədeɪ ˈvɔɪɪdʒ. ðə ˈlɔɪəl bɔɪ wɪð ðə ˈdʒɔɪfəl dɒɡ wəz ˌəʊvərˈdʒɔɪd./', 'Đoàn xe hoàng gia được chỉ định tham gia chuyến hải trình nghỉ lễ. Cậu bé trung thành với con chó vui vẻ đã vô cùng vui sướng.', 'PARAGRAPH', 'HARD', 16, topic_id),
('They deploy the noisy toys to annoy the royal guests. It''s a choice that will surely disappoint. The holiday is spoiled.', NULL, '/ðeɪ dɪˈplɔɪ ðə ˈnɔɪzi tɔɪz tuː əˈnɔɪ ðə ˈrɔɪəl ɡests. ɪts ə tʃɔɪs ðæt wɪl ˈʃʊərli ˌdɪsəˈpɔɪnt. ðə ˈhɒlədeɪ ɪz spɔɪld./', 'Họ triển khai những món đồ chơi ồn ào để làm phiền các vị khách hoàng gia. Đó là một lựa chọn chắc chắn sẽ gây thất vọng. Kỳ nghỉ bị hỏng.', 'PARAGRAPH', 'HARD', 16, topic_id);
END $$;

-- === 17. IPA /aɪ/ (ID 17) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('my', NULL, '/maɪ/', 'của tôi', 'WORD', 'EASY', 17, topic_id),
('fly', NULL, '/flaɪ/', 'bay', 'WORD', 'EASY', 17, topic_id),
('like', NULL, '/laɪk/', 'thích', 'WORD', 'MEDIUM', 17, topic_id),
('white', NULL, '/waɪt/', 'màu trắng', 'WORD', 'MEDIUM', 17, topic_id),
('tiger', NULL, '/ˈtaɪɡər/', 'con hổ', 'WORD', 'HARD', 17, topic_id),
('spider', NULL, '/ˈspaɪdər/', 'con nhện', 'WORD', 'HARD', 17, topic_id),
-- SENTENCE
('My white cat likes to fly.', NULL, '/maɪ waɪt kæt laɪks tuː flaɪ/', 'Con mèo trắng của tôi thích bay.', 'SENTENCE', 'EASY', 17, topic_id),
('I like my white cat.', NULL, '/aɪ laɪk maɪ waɪt kæt/', 'Tôi thích con mèo trắng của tôi.', 'SENTENCE', 'EASY', 17, topic_id),
('I like to fly high in the sky like a white bird.', NULL, '/aɪ laɪk tuː flaɪ haɪ ɪn ðə skaɪ laɪk ə waɪt bɜːrd/', 'Tôi thích bay cao trên trời như một con chim trắng.', 'SENTENCE', 'MEDIUM', 17, topic_id),
('My white tiger is nine.', NULL, '/maɪ waɪt ˈtaɪɡər ɪz naɪn/', 'Con hổ trắng của tôi chín tuổi.', 'SENTENCE', 'MEDIUM', 17, topic_id),
('The spider tries to climb high.', NULL, '/ðə ˈspaɪdər traɪz tuː klaɪm haɪ/', 'Con nhện cố gắng trèo cao.', 'SENTENCE', 'HARD', 17, topic_id),
('Why don''t you try to find the white tiger?', NULL, '/waɪ dəʊnt juː traɪ tuː faɪnd ðə waɪt ˈtaɪɡər/', 'Tại sao bạn không thử tìm con hổ trắng?', 'SENTENCE', 'HARD', 17, topic_id),
-- PARAGRAPH
('My cat is white. I like my cat. My cat likes to fly. I like to watch it fly high.', NULL, '/maɪ kæt ɪz waɪt. aɪ laɪk maɪ kæt. maɪ kæt laɪks tuː flaɪ. aɪ laɪk tuː wɒtʃ ɪt flaɪ haɪ./', 'Con mèo của tôi màu trắng. Tôi thích con mèo của tôi. Con mèo của tôi thích bay. Tôi thích xem nó bay cao.', 'PARAGRAPH', 'EASY', 17, topic_id),
('I fly my kite. It is white and high. My cat sits by my side. It is a nice time.', NULL, '/aɪ flaɪ maɪ kaɪt. ɪt ɪz waɪt ænd haɪ. maɪ kæt sɪts baɪ maɪ saɪd. ɪt ɪz ə naɪs taɪm./', 'Tôi thả diều. Nó màu trắng và ở trên cao. Con mèo của tôi ngồi bên cạnh tôi. Đó là một thời gian tốt đẹp.', 'PARAGRAPH', 'EASY', 17, topic_id),
('I like to ride my bike at night. I see a white tiger. The tiger is bright in the moonlight. It''s my favorite time.', NULL, '/aɪ laɪk tuː raɪd maɪ baɪk æt naɪt. aɪ siː ə waɪt ˈtaɪɡər. ðə ˈtaɪɡər ɪz braɪt ɪn ðə ˈmuːnlaɪt. ɪts maɪ ˈfeɪvərɪt taɪm./', 'Tôi thích đạp xe vào ban đêm. Tôi thấy một con hổ trắng. Con hổ sáng rực dưới ánh trăng. Đó là thời gian yêu thích của tôi.', 'PARAGRAPH', 'MEDIUM', 17, topic_id),
('My client arrived on time. He is a nice guy. He likes white tigers and apple pie.', NULL, '/maɪ ˈklaɪənt əˈraɪvd ɒn taɪm. hiː ɪz ə naɪs ɡaɪ. hiː laɪks waɪt ˈtaɪɡərz ænd ˈæpəl paɪ./', 'Khách hàng của tôi đến đúng giờ. Anh ấy là một chàng trai tốt. Anh ấy thích hổ trắng và bánh táo.', 'PARAGRAPH', 'MEDIUM', 17, topic_id),
('Why don''t you try to find the right-sized spider? I think this one is fine. It''s high quality and the price is nice.', NULL, '/waɪ dəʊnt juː traɪ tuː faɪnd ðə raɪt-saɪzd ˈspaɪdər? aɪ θɪŋk ðɪs wʌn ɪz faɪn. ɪts haɪ ˈkwɒləti ænd ðə praɪs ɪz naɪs./', 'Tại sao bạn không thử tìm con nhện kích cỡ phù hợp? Tôi nghĩ con này ổn. Nó chất lượng cao và giá cả phải chăng.', 'PARAGRAPH', 'HARD', 17, topic_id),
('The zookeeper''s life is demanding. He provides oversight for the white tigers and the spiders. He tries his best, day and night.', NULL, '/ðə ˈzuːkiːpərz laɪf ɪz dɪˈmɑːndɪŋ. hiː prəˈvaɪdz ˈəʊvəsaɪt fər ðə waɪt ˈtaɪɡərz ænd ðə ˈspaɪdərz. hiː traɪz hɪz best, deɪ ænd naɪt./', 'Cuộc sống của người trông sở thú rất vất vả. Ông giám sát hổ trắng và nhện. Ông cố gắng hết sức, ngày và đêm.', 'PARAGRAPH', 'HARD', 17, topic_id);
END $$;

-- === 18. IPA /əʊ/ (ID 18) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'News and Media' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('go', NULL, '/ɡəʊ/', 'đi', 'WORD', 'EASY', 18, topic_id),
('no', NULL, '/nəʊ/', 'không', 'WORD', 'EASY', 18, topic_id),
('old', NULL, '/əʊld/', 'cũ', 'WORD', 'MEDIUM', 18, topic_id),
('show', NULL, '/ʃəʊ/', 'chương trình', 'WORD', 'MEDIUM', 18, topic_id),
('phone', NULL, '/fəʊn/', 'điện thoại', 'WORD', 'HARD', 18, topic_id),
('global', NULL, '/ˈɡləʊbəl/', 'toàn cầu', 'WORD', 'HARD', 18, topic_id),
-- SENTENCE
('Don''t go so slow.', NULL, '/dəʊnt ɡəʊ səʊ sləʊ/', 'Đừng đi chậm quá.', 'SENTENCE', 'EASY', 18, topic_id),
('I don''t know the old show.', NULL, '/aɪ dəʊnt nəʊ ðiː əʊld ʃəʊ/', 'Tôi không biết chương trình cũ đó.', 'SENTENCE', 'EASY', 18, topic_id),
('He spoke in a low, slow voice on the show.', NULL, '/hiː spəʊk ɪn ə ləʊ, sləʊ vɔɪs ɒn ðə ʃəʊ/', 'Anh ấy nói bằng giọng trầm, chậm trong chương trình.', 'SENTENCE', 'MEDIUM', 18, topic_id),
('The old show is on the phone.', NULL, '/ðiː əʊld ʃəʊ ɪz ɒn ðə fəʊn/', 'Chương trình cũ có trên điện thoại.', 'SENTENCE', 'MEDIUM', 18, topic_id),
('The global show has old windows.', NULL, '/ðə ˈɡləʊbəl ʃəʊ hæz əʊld ˈwɪndəʊz/', 'Chương trình toàn cầu có cửa sổ cũ.', 'SENTENCE', 'HARD', 18, topic_id),
('I don''t know where to go to find the global phone.', NULL, '/aɪ dəʊnt nəʊ weər tuː ɡəʊ tuː faɪnd ðə ˈɡləʊbəl fəʊn/', 'Tôi không biết đi đâu để tìm chiếc điện thoại toàn cầu.', 'SENTENCE', 'HARD', 18, topic_id),
-- PARAGRAPH
('Don''t go. No, no. I am old. I am slow. This is my show. Hello.', NULL, '/dəʊnt ɡəʊ. nəʊ, nəʊ. aɪ æm əʊld. aɪ æm sləʊ. ðɪs ɪz maɪ ʃəʊ. həˈləʊ./', 'Đừng đi. Không, không. Tôi già rồi. Tôi chậm chạp. Đây là chương trình của tôi. Xin chào.', 'PARAGRAPH', 'EASY', 18, topic_id),
('I go home. I go slow. I have no phone. My home is old.', NULL, '/aɪ ɡəʊ həʊm. aɪ ɡəʊ sləʊ. aɪ hæv nəʊ fəʊn. maɪ həʊm ɪz əʊld./', 'Tôi về nhà. Tôi đi chậm. Tôi không có điện thoại. Nhà tôi cũ rồi.', 'PARAGRAPH', 'EASY', 18, topic_id),
('I don''t know where to go. I want to go home. The road is full of snow. The news show told me to go slow.', NULL, '/aɪ dəʊnt nəʊ weər tuː ɡəʊ. aɪ wɒnt tuː ɡəʊ həʊm. ðə rəʊd ɪz fʊl əv snəʊ. ðə njuːz ʃəʊ təʊld miː tuː ɡəʊ sləʊ./', 'Tôi không biết đi đâu. Tôi muốn về nhà. Đường đầy tuyết. Chương trình tin tức bảo tôi đi chậm.', 'PARAGRAPH', 'MEDIUM', 18, topic_id),
('Joe has a broken phone. He is lying on the sofa. He hopes the phone will work so he can watch the show.', NULL, '/dʒəʊ hæz ə ˈbrəʊkən fəʊn. hiː ɪz ˈlaɪɪŋ ɒn ðə ˈsəʊfə. hiː həʊps ðə fəʊn wɪl wɜːrk səʊ hiː kæn wɒtʃ ðə ʃəʊ./', 'Joe có một chiếc điện thoại bị hỏng. Anh ấy đang nằm trên ghế sofa. Anh ấy hy vọng điện thoại sẽ hoạt động để anh ấy có thể xem chương trình.', 'PARAGRAPH', 'MEDIUM', 18, topic_id),
('Don''t go so fast. The boat is old and slow. We need to row over the ocean. I hope you know how to follow the global show.', NULL, '/dəʊnt ɡəʊ səʊ fæst. ðə bəʊt ɪz əʊld ænd sləʊ. wiː niːd tuː rəʊ ˈəʊvər ðiː ˈəʊʃən. aɪ həʊp juː nəʊ haʊ tuː ˈfɒləʊ ðə ˈɡləʊbəl ʃəʊ./', 'Đừng đi nhanh quá. Con thuyền cũ và chậm. Chúng ta cần chèo qua đại dương. Tôi hy vọng bạn biết cách theo dõi chương trình toàn cầu.', 'PARAGRAPH', 'HARD', 18, topic_id),
('The host of the show spoke in a low tone. He told a story about a broken bone. He showed a photo on his phone. It was a global news moment.', NULL, '/ðə həʊst əv ðə ʃəʊ spəʊk ɪn ə ləʊ təʊn. hiː təʊld ə ˈstɔːri əˈbaʊt ə ˈbrəʊkən bəʊn. hiː ʃəʊd ə ˈfəʊtəʊ ɒn hɪz fəʊn. ɪt wəz ə ˈɡləʊbəl njuːz ˈməʊmənt./', 'Người dẫn chương trình nói bằng giọng trầm. Anh ấy kể một câu chuyện về một cái xương bị gãy. Anh ấy cho xem một bức ảnh trên điện thoại của mình. Đó là một khoảnh khắc tin tức toàn cầu.', 'PARAGRAPH', 'HARD', 18, topic_id);
END $$;

-- === 19. IPA /aʊ/ (ID 19) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('now', NULL, '/naʊ/', 'bây giờ', 'WORD', 'EASY', 19, topic_id),
('how', NULL, '/haʊ/', 'như thế nào', 'WORD', 'EASY', 19, topic_id),
('down', NULL, '/daʊn/', 'xuống', 'WORD', 'MEDIUM', 19, topic_id),
('town', NULL, '/taʊn/', 'thị trấn', 'WORD', 'MEDIUM', 19, topic_id),
('around', NULL, '/əˈraʊnd/', 'xung quanh', 'WORD', 'HARD', 19, topic_id),
('proud', NULL, '/praʊd/', 'tự hào', 'WORD', 'HARD', 19, topic_id),
-- SENTENCE
('How is the town now?', NULL, '/haʊ ɪz ðə taʊn naʊ/', 'Thị trấn bây giờ thế nào?', 'SENTENCE', 'EASY', 19, topic_id),
('The brown cow is sitting down.', NULL, '/ðə braʊn kaʊ ɪz ˈsɪtɪŋ daʊn/', 'Con bò nâu đang ngồi.', 'SENTENCE', 'EASY', 19, topic_id),
('I found my brown crown.', NULL, '/aɪ faʊnd maɪ braʊn kraʊn/', 'Tôi đã tìm thấy vương miện màu nâu của mình.', 'SENTENCE', 'MEDIUM', 19, topic_id),
('How can we go downtown now?', NULL, '/haʊ kæn wiː ɡəʊ ˈdaʊntaʊn naʊ/', 'Làm thế nào chúng ta có thể xuống trung tâm thành phố bây giờ?', 'SENTENCE', 'MEDIUM', 19, topic_id),
('There are people all around the house.', NULL, '/ðər ɑːr ˈpiːpəl ɔːl əˈraʊnd ðə haʊs/', 'Có mọi người ở xung quanh ngôi nhà.', 'SENTENCE', 'HARD', 19, topic_id),
('We are so proud of our town''s culture.', NULL, '/wiː ɑːr səʊ praʊd əv aʊər taʊnz ˈkʌltʃər/', 'Chúng tôi rất tự hào về văn hóa của thị trấn mình.', 'SENTENCE', 'HARD', 19, topic_id),
-- PARAGRAPH
('How now, brown cow? The cow is in the town. The town is down. The cow is brown.', NULL, '/haʊ naʊ, braʊn kaʊ? ðə kaʊ ɪz ɪn ðə taʊn. ðə taʊn ɪz daʊn. ðə kaʊ ɪz braʊn./', 'Thế nào rồi, bò nâu? Con bò ở trong thị trấn. Thị trấn ở dưới. Con bò màu nâu.', 'PARAGRAPH', 'EASY', 19, topic_id),
('A brown mouse. In the house. Now, get it out. Out of the house now!', NULL, '/ə braʊn maʊs. ɪn ðə haʊs. naʊ, ɡet ɪt aʊt. aʊt əv ðə haʊs naʊ!/', 'Một con chuột nâu. Trong nhà. Bây giờ, đuổi nó ra. Ra khỏi nhà ngay!', 'PARAGRAPH', 'EASY', 19, topic_id),
('How can we go downtown now? The town is crowded. There are people all around. They are proud of their town.', NULL, '/haʊ kæn wiː ɡəʊ ˈdaʊntaʊn naʊ? ðə taʊn ɪz ˈkraʊdɪd. ðər ɑːr ˈpiːpəl ɔːl əˈraʊnd. ðeɪ ɑːr praʊd əv ðeər taʊn./', 'Làm thế nào chúng ta có thể xuống trung tâm thành phố bây giờ? Thị trấn đông đúc. Có mọi người ở khắp mọi nơi. Họ tự hào về thị trấn của họ.', 'PARAGRAPH', 'MEDIUM', 19, topic_id),
('The brown mouse ran around the house. We found it under the couch. Now it''s out. We are loud and proud.', NULL, '/ðə braʊn maʊs ræn əˈraʊnd ðə haʊs. wiː faʊnd ɪt ˈʌndər ðə kaʊtʃ. naʊ ɪts aʊt. wiː ɑːr laʊd ænd praʊd./', 'Con chuột nâu chạy quanh nhà. Chúng tôi tìm thấy nó dưới ghế sofa. Bây giờ nó đã ra ngoài. Chúng tôi ồn ào và tự hào.', 'PARAGRAPH', 'MEDIUM', 19, topic_id),
('Our house is down the south road. Around the house, there are beautiful flowers. We are so proud of our house''s culture.', NULL, '/aʊər haʊs ɪz daʊn ðə saʊθ rəʊd. əˈraʊnd ðə haʊs, ðər ɑːr ˈbjuːtɪfəl ˈflaʊərz. wiː ɑːr səʊ praʊd əv aʊər haʊsɪz ˈkʌltʃər./', 'Nhà của chúng tôi ở cuối con đường phía nam. Xung quanh nhà có rất nhiều hoa đẹp. Chúng tôi rất tự hào về văn hóa của ngôi nhà mình.', 'PARAGRAPH', 'HARD', 19, topic_id),
('The renowned count from the south was proud. He announced, "Our town''s cultural prowess is astounding!" The crowd shouted loudly in agreement.', NULL, '/ðə rɪˈnaʊnd kaʊnt frɒm ðə saʊθ wəz praʊd. hiː əˈnaʊnst, "aʊər taʊnz ˈkʌltʃərəl ˈpraʊɪs ɪz əˈstaʊndɪŋ!" ðə kraʊd ˈʃaʊtɪd ˈlaʊdli ɪn əˈɡriːmənt./', 'Vị bá tước nổi tiếng từ phương nam rất tự hào. Ông tuyên bố, "Sự tài giỏi về văn hóa của thị trấn chúng ta thật đáng kinh ngạc!" Đám đông la to đồng ý.', 'PARAGRAPH', 'HARD', 19, topic_id);
END $$;

-- === 20. IPA /ʊə/ (ID 20) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('tour', NULL, '/tʊər/', 'chuyến du lịch', 'WORD', 'EASY', 20, topic_id),
('poor', NULL, '/pʊər/', 'nghèo', 'WORD', 'EASY', 20, topic_id),
('sure', NULL, '/ʃʊər/', 'chắc chắn', 'WORD', 'MEDIUM', 20, topic_id),
('cure', NULL, '/kjʊər/', 'chữa trị', 'WORD', 'MEDIUM', 20, topic_id),
('tourist', NULL, '/ˈtʊərɪst/', 'khách du lịch', 'WORD', 'HARD', 20, topic_id),
('security', NULL, '/sɪˈkjʊərɪti/', 'an ninh', 'WORD', 'HARD', 20, topic_id),
-- SENTENCE
('I am not sure about the tour.', NULL, '/aɪ æm nɒt ʃʊər əˈbaʊt ðə tʊər/', 'Tôi không chắc về chuyến du lịch.', 'SENTENCE', 'EASY', 20, topic_id),
('The poor man is on a tour.', NULL, '/ðə pʊər mæn ɪz ɒn ə tʊər/', 'Người đàn ông tội nghiệp đang đi du lịch.', 'SENTENCE', 'EASY', 20, topic_id),
('Are you sure he is a tourist?', NULL, '/ɑːr juː ʃʊər hiː ɪz ə ˈtʊərɪst/', 'Bạn có chắc anh ấy là khách du lịch không?', 'SENTENCE', 'MEDIUM', 20, topic_id),
('We need to find a cure for our poor planning.', NULL, '/wiː niːd tuː faɪnd ə kjʊər fər aʊər pʊər ˈplænɪŋ/', 'Chúng ta cần tìm cách khắc phục cho kế hoạch nghèo nàn của mình.', 'SENTENCE', 'MEDIUM', 20, topic_id),
('We need to ensure the security of the tourists.', NULL, '/wiː niːd tuː ɪnˈʃʊər ðə sɪˈkjʊərɪti əv ðə ˈtʊərɪsts/', 'Chúng ta cần đảm bảo an ninh cho các du khách.', 'SENTENCE', 'HARD', 20, topic_id),
('He is a curious tourist, but he is poor.', NULL, '/hiː ɪz ə ˈkjʊəriəs ˈtʊərɪst, bʌt hiː ɪz pʊər/', 'Anh ấy là một du khách tò mò, nhưng anh ấy nghèo.', 'SENTENCE', 'HARD', 20, topic_id),
-- PARAGRAPH
('I am sure. I will go on a tour. I am not poor. I will go on a tour.', NULL, '/aɪ æm ʃʊər. aɪ wɪl ɡəʊ ɒn ə tʊər. aɪ æm nɒt pʊər. aɪ wɪl ɡəʊ ɒn ə tʊər./', 'Tôi chắc chắn. Tôi sẽ đi du lịch. Tôi không nghèo. Tôi sẽ đi du lịch.', 'PARAGRAPH', 'EASY', 20, topic_id),
('This tour is for the poor. Are you sure? Yes, I am sure. It is a poor tour.', NULL, '/ðɪs tʊər ɪz fər ðə pʊər. ɑːr juː ʃʊər? jes, aɪ æm ʃʊər. ɪt ɪz ə pʊər tʊər./', 'Chuyến du lịch này dành cho người nghèo. Bạn có chắc không? Vâng, tôi chắc chắn. Đó là một chuyến du lịch tồi tệ.', 'PARAGRAPH', 'EASY', 20, topic_id),
('The tourist is not sure about the tour. He is looking for the brochure. He seems poor. He is not sure about his future plans.', NULL, '/ðə ˈtʊərɪst ɪz nɒt ʃʊər əˈbaʊt ðə tʊər. hiː ɪz ˈlʊkɪŋ fər ðə ˈbrəʊʃər. hiː siːmz pʊər. hiː ɪz nɒt ʃʊər əˈbaʊt hɪz ˈfjuːtʃər plænz./', 'Du khách không chắc chắn về chuyến tham quan. Anh ta đang tìm tờ rơi. Anh ta có vẻ nghèo. Anh ấy không chắc chắn về kế hoạch tương lai của mình.', 'PARAGRAPH', 'MEDIUM', 20, topic_id),
('During the tour, we saw a moor. The guide was not very good, to be sure. It was a poor experience for our future plans.', NULL, '/ˈdjʊərɪŋ ðə tʊər, wiː sɔː ə mʊər. ðə ɡaɪd wəz nɒt ˈveri ɡʊd, tuː biː ʃʊər. ɪt wəz ə pʊər ɪkˈspɪəriəns fər aʊər ˈfjuːtʃər plænz./', 'Trong suốt chuyến tham quan, chúng tôi đã thấy một đồng hoang. Người hướng dẫn không giỏi lắm, chắc chắn là vậy. Đó là một trải nghiệm tồi tệ cho các kế hoạch tương lai của chúng tôi.', 'PARAGRAPH', 'MEDIUM', 20, topic_id),
('He is a curious tourist. He is looking for a cure for his poor planning. He is sure he will find it in Europe. This will ensure his future security.', NULL, '/hiː ɪz ə ˈkjʊəriəs ˈtʊərɪst. hiː ɪz ˈlʊkɪŋ fər ə kjʊər fər hɪz pʊər ˈplænɪŋ. hiː ɪz ʃʊər hiː wɪl faɪnd ɪt ɪn ˈjʊərəp. ðɪs wɪl ɪnˈʃʊər hɪz ˈfjuːtʃər sɪˈkjʊərɪti./', 'Anh ấy là một du khách tò mò. Anh ấy đang tìm kiếm một phương pháp chữa trị cho kế hoạch nghèo nàn của mình. Anh ấy chắc chắn mình sẽ tìm thấy nó ở châu Âu. Điều này sẽ đảm bảo an ninh tương lai của anh ấy.', 'PARAGRAPH', 'HARD', 20, topic_id),
('To ensure the security of his future, the poor tourist had to endure a detour. He was sure it was a poor choice, but he had no cure for the situation.', NULL, '/tuː ɪnˈʃʊər ðə sɪˈkjʊərɪti əv hɪz ˈfjuːtʃər, ðə pʊər ˈtʊərɪst hæd tuː ɪnˈdjʊər ə ˈdiːtʊər. hiː wəz ʃʊər ɪt wəz ə pʊər tʃɔɪs, bʌt hiː hæd nəʊ kjʊər fər ðə ˌsɪtʃuˈeɪʃən./', 'Để đảm bảo an ninh cho tương lai của mình, người khách du lịch nghèo đã phải chịu đi đường vòng. Anh ấy chắc chắn đó là một lựa chọn tồi, nhưng anh ấy không có cách nào khắc phục được tình hình.', 'PARAGRAPH', 'HARD', 20, topic_id);
END $$;

-- === 21. IPA /p/ (ID 21) ===
DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, level, pronunciation_id, topic_id) VALUES
-- WORD
('pen', NULL, '/pen/', 'cái bút', 'WORD', 'EASY', 21, topic_id),
('paper', NULL, '/ˈpeɪpər/', 'giấy', 'WORD', 'EASY', 21, topic_id),
('plan', NULL, '/plæn/', 'kế hoạch', 'WORD', 'MEDIUM', 21, topic_id),
('prepare', NULL, '/prɪˈpeər/', 'chuẩn bị', 'WORD', 'MEDIUM', 21, topic_id),
('proper', NULL, '/ˈprɒpər/', 'đúng đắn', 'WORD', 'HARD', 21, topic_id),
('passport', NULL, '/ˈpɑːspɔːrt/', 'hộ chiếu', 'WORD', 'HARD', 21, topic_id),
-- SENTENCE
('Put the pen on the paper.', NULL, '/pʊt ðə pen ɒn ðə ˈpeɪpər/', 'Đặt bút lên giấy.', 'SENTENCE', 'EASY', 21, topic_id),
('Peter has a pen and paper.', NULL, '/ˈpiːtər hæz ə pen ænd ˈpeɪpər/', 'Peter có bút và giấy.', 'SENTENCE', 'EASY', 21, topic_id),
('Please stop playing and prepare your plan.', NULL, '/pliːz stɒp ˈpleɪɪŋ ænd prɪˈpeər jɔːr plæn/', 'Làm ơn dừng chơi và chuẩn bị kế hoạch của bạn.', 'SENTENCE', 'MEDIUM', 21, topic_id),
('I need to prepare a proper plan for the party.', NULL, '/aɪ niːd tuː prɪˈpeər ə ˈprɒpər plæn fər ðə ˈpɑːrti/', 'Tôi cần chuẩn bị một kế hoạch phù hợp cho bữa tiệc.', 'SENTENCE', 'MEDIUM', 21, topic_id),
('I have a problem: my passport is missing.', NULL, '/aɪ hæv ə ˈprɒbləm: maɪ ˈpɑːspɔːrt ɪz ˈmɪsɪŋ/', 'Tôi có một vấn đề: hộ chiếu của tôi bị mất.', 'SENTENCE', 'HARD', 21, topic_id),
('People prefer to park their private property here.', NULL, '/ˈpiːpəl prɪˈfɜːr tuː pɑːrk ðeər ˈpraɪvət ˈprɒpərti hɪər/', 'Mọi người thích đỗ tài sản riêng của họ ở đây.', 'SENTENCE', 'HARD', 21, topic_id),
-- PARAGRAPH
('Peter, please stop. Put the pen on the paper. I have a plan. We play a game.', NULL, '/ˈpiːtər, pliːz stɒp. pʊt ðə pen ɒn ðə ˈpeɪpər. aɪ hæv ə plæn. wiː pleɪ ə ɡeɪm./', 'Peter, làm ơn dừng lại. Đặt bút lên giấy. Tôi có một kế hoạch. Chúng ta chơi một trò chơi.', 'PARAGRAPH', 'EASY', 21, topic_id),
('I have a pen. I have paper. I plan my day. My plan is perfect.', NULL, '/aɪ hæv ə pen. aɪ hæv ˈpeɪpər. aɪ plæn maɪ deɪ. maɪ plæn ɪz ˈpɜːfɪkt./', 'Tôi có một cây bút. Tôi có giấy. Tôi lên kế hoạch cho ngày của mình. Kế hoạch của tôi là hoàn hảo.', 'PARAGRAPH', 'EASY', 21, topic_id),
('Peter, please stop. Put the pen on the paper. We need to prepare a proper plan for the party.', NULL, '/ˈpiːtər, pliːz stɒp. pʊt ðə pen ɒn ðə ˈpeɪpər. wiː niːd tuː prɪˈpeər ə ˈprɒpər plæn fər ðə ˈpɑːrti./', 'Peter, làm ơn dừng lại. Đặt bút lên giấy. Chúng ta cần chuẩn bị một kế hoạch phù hợp cho bữa tiệc.', 'PARAGRAPH', 'MEDIUM', 21, topic_id),
('I have a big problem. My passport is missing. Perhaps I dropped it at the bus stop. I need to report it.', NULL, '/aɪ hæv ə bɪɡ ˈprɒbləm. maɪ ˈpɑːspɔːrt ɪz ˈmɪsɪŋ. pərˈhæps aɪ drɒpt ɪt æt ðə bʌs stɒp. aɪ niːd tuː rɪˈpɔːrt ɪt./', 'Tôi có một vấn đề lớn. Hộ chiếu của tôi bị mất. Có lẽ tôi đã làm rơi nó ở trạm dừng xe buýt. Tôi cần phải báo cáo nó.', 'PARAGRAPH', 'MEDIUM', 21, topic_id),
('People prefer to plan their shopping trips. It''s a popular practice. Please prepare a proper shopping list.', NULL, '/ˈpiːpəl prɪˈfɜːr tuː plæn ðeər ˈʃɒpɪŋ trɪps. ɪts ə ˈpɒpjələr ˈpræktɪs. pliːz prɪˈpeər ə ˈprɒpər ˈʃɒpɪŋ lɪst./', 'Mọi người thích lên kế hoạch cho các chuyến đi mua sắm của họ. Đó là một thực tế phổ biến. Vui lòng chuẩn bị một danh sách mua sắm phù hợp.', 'PARAGRAPH', 'HARD', 21, topic_id),
('My plan is to pack my passport. Preparing for a trip is a process. People depend on proper planning. I hope my presentation is persuasive.', NULL, '/maɪ plæn ɪz tuː pæk maɪ ˈpɑːspɔːrt. prɪˈpeərɪŋ fər ə trɪp ɪz ə ˈprəʊses. ˈpiːpəl dɪˈpend ɒn ˈprɒpər ˈplænɪŋ. aɪ həʊp maɪ ˌprezenˈteɪʃən ɪz pərˈsweɪsɪv./', 'Kế hoạch của tôi là đóng gói hộ chiếu. Chuẩn bị cho một chuyến đi là một quá trình. Mọi người phụ thuộc vào kế hoạch phù hợp. Tôi hy vọng bài thuyết trình của mình có sức thuyết phục.', 'PARAGRAPH', 'HARD', 21, topic_id);
END $$;

-- === ID 22: /b/ ===
DO $$
DECLARE
topic_fam INTEGER;
    topic_job INTEGER;
    topic_hob INTEGER;
BEGIN
SELECT id INTO topic_fam FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
SELECT id INTO topic_job FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
SELECT id INTO topic_hob FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;

INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id) VALUES
    -- WORD
    ('baby', NULL, '/ˈbeɪbi/', 'em bé', 'WORD', 22, 'EASY', topic_fam),
    ('book', NULL, '/bʊk/', 'quyển sách', 'WORD', 22, 'EASY', topic_hob),
    ('baker', NULL, '/ˈbeɪkər/', 'thợ làm bánh', 'WORD', 22, 'MEDIUM', topic_job),
    ('bicycle', NULL, '/ˈbaɪsɪkl/', 'xe đạp', 'WORD', 22, 'MEDIUM', topic_hob),
    ('breadwinner', NULL, '/ˈbredˌwɪnər/', 'trụ cột gia đình', 'WORD', 22, 'HARD', topic_fam),
    ('bibliophile', NULL, '/ˈbɪbliəˌfaɪl/', 'người yêu sách', 'WORD', 22, 'HARD', topic_hob),
    -- SENTENCE
    ('My baby brother is big.', NULL, '/maɪ ˈbeɪbi ˈbrʌðər ɪz bɪɡ/', 'Em trai tôi rất to.', 'SENTENCE', 22, 'EASY', topic_fam),
    ('Bob has a new job.', NULL, '/bɒb hæz ə njuː dʒɒb/', 'Bob có công việc mới.', 'SENTENCE', 22, 'EASY', topic_job),
    ('Barbara''s hobby is baking bread.', NULL, '/ˈbɑːrbərəz ˈhɒbi ɪz ˈbeɪkɪŋ bred/', 'Sở thích của Barbara là nướng bánh mì.', 'SENTENCE', 22, 'MEDIUM', topic_hob),
    ('My brother is a busy banker.', NULL, '/maɪ ˈbrʌðər ɪz ə ˈbɪzi ˈbæŋkər/', 'Anh trai tôi là một nhân viên ngân hàng bận rộn.', 'SENTENCE', 22, 'MEDIUM', topic_job),
    ('The breadwinner''s burgeoning business obligations became a burden.', NULL, '/ðə ˈbredˌwɪnərz ˈbɜːrdʒənɪŋ ˈbɪznəs ˌɒblɪˈɡeɪʃənz bɪˈkeɪm ə ˈbɜːrdn/', 'Những nghĩa vụ kinh doanh đang phát triển của người trụ cột đã trở thành gánh nặng.', 'SENTENCE', 22, 'HARD', topic_job),
    ('The bibliophile''s biggest boast was his substantial, leather-bound book collection.', NULL, '/ðə ˈbɪbliəˌfaɪlz ˈbɪɡɪst bəʊst wəz hɪz səbˈstænʃəl, ˈleðər-baʊnd bʊk kəˈlekʃən/', 'Niềm tự hào lớn nhất của người yêu sách là bộ sưu tập sách bọc da đáng kể của anh ấy.', 'SENTENCE', 22, 'HARD', topic_hob),
    -- PARAGRAPH
    ('Bob has a baby brother. His brother likes big, blue balls. Bob reads a book to his baby brother every night before bed.', NULL, '/bɒb hæz ə ˈbeɪbi ˈbrʌðər. hɪz ˈbrʌðər laɪks bɪɡ, bluː bɔːlz. bɒb riːdz ə bʊk tuː hɪz ˈbeɪbi ˈbrʌðər ˈevri naɪt bɪˈfɔːr bed/', 'Bob có một em trai. Em cậu bé thích những quả bóng to màu xanh. Bob đọc sách cho em trai mỗi tối trước khi ngủ.', 'PARAGRAPH', 22, 'EASY', topic_fam),
    ('My hobby is riding my blue bicycle. I ride it to the library. I bring back big books. It is the best hobby for me.', NULL, '/maɪ ˈhɒbi ɪz ˈraɪdɪŋ maɪ bluː ˈbaɪsɪkl. aɪ raɪd ɪt tuː ðə ˈlaɪbreri. aɪ brɪŋ bæk bɪɡ bʊks. ɪt ɪz ðə best ˈhɒbi fɔːr miː/', 'Sở thích của tôi là đạp chiếc xe đạp màu xanh. Tôi đạp xe đến thư viện. Tôi mang về những cuốn sách lớn. Đó là sở thích tốt nhất đối với tôi.', 'PARAGRAPH', 22, 'EASY', topic_hob),
    ('My brother, Bill, began a new job as a baker. He bakes bread, buns, and biscuits. His business is in a big blue building by the bay. I believe he will be a big success because everybody loves his baked goods.', NULL, '/maɪ ˈbrʌðər, bɪl, bɪˈɡæn ə njuː dʒɒb æz ə ˈbeɪkər. hiː beɪks bred, bʌnz, ænd ˈbɪskɪts. hɪz ˈbɪznəs ɪz ɪn ə bɪɡ bluː ˈbɪldɪŋ baɪ ðə beɪ. aɪ bɪˈliːv hiː wɪl biː ə bɪɡ səkˈses bɪˈkɔːz ˈevrɪbɒdi lʌvz hɪz beɪkt ɡʊdz/', 'Anh trai tôi, Bill, bắt đầu công việc mới là thợ làm bánh. Anh ấy nướng bánh mì, bánh bao và bánh quy. Cửa hàng của anh ấy ở trong một tòa nhà lớn màu xanh bên vịnh. Tôi tin anh ấy sẽ thành công lớn vì mọi người đều thích đồ nướng của anh ấy.', 'PARAGRAPH', 22, 'MEDIUM', topic_job),
    ('Being the family breadwinner is a substantial responsibility. My brother, Bob, embraces this role. He balances his demanding job with being a present and supportive brother, always bringing back books and fabulous gifts from his business trips.', NULL, '/ˈbiːɪŋ ðə ˈfæməli ˈbredˌwɪnər ɪz ə səbˈstænʃəl rɪˌspɒnsəˈbɪləti. maɪ ˈbrʌðər, bɒb, ɪmˈbreɪsɪz ðɪs rəʊl. hiː ˈbælənsɪz hɪz dɪˈmɑːndɪŋ dʒɒb wɪð ˈbiːɪŋ ə ˈpreznt ænd səˈpɔːrtɪv ˈbrʌðər, ˈɔːlweɪz ˈbrɪŋɪŋ bæk bʊks ænd ˈfæbjələs ɡɪfts frɒm hɪz ˈbɪznəs trɪps/', 'Trở thành trụ cột gia đình là một trách nhiệm đáng kể. Anh trai tôi, Bob, đón nhận vai trò này. Anh ấy cân bằng công việc đòi hỏi khắt khe của mình với việc là một người anh chu đáo và hỗ trợ, luôn mang về sách và những món quà tuyệt vời từ các chuyến công tác.', 'PARAGRAPH', 22, 'MEDIUM', topic_fam),
    ('The board debated the viability of the burgeoning biotech business. Bob, the ambitious junior banker, presented a robust breakdown, but the brazen, stubborn board members balked, believing it to be an unacceptably big gamble.', NULL, '/ðə bɔːrd dɪˈbeɪtɪd ðə ˌvaɪəˈbɪləti əv ðə ˈbɜːrdʒənɪŋ ˈbaɪəʊtek ˈbɪznəs. bɒb, ðiː æmˈbɪʃəs ˈdʒuːniər ˈbæŋkər, prɪˈzentɪd ə rəʊˈbʌst ˈbreɪkdaʊn, bʌt ðə ˈbreɪzən, ˈstʌbərn bɔːrd ˈmembərz bɔːkt, bɪˈliːvɪŋ ɪt tuː biː ən ˌʌnəkˈseptəbli bɪɡ ˈɡæmbl/', 'Hội đồng quản trị đã tranh luận về khả năng tồn tại của doanh nghiệp công nghệ sinh học đang phát triển. Bob, nhân viên ngân hàng trẻ tuổi đầy tham vọng, đã trình bày một bản phân tích chi tiết, nhưng các thành viên hội đồng quản trị trơ tráo, cứng đầu đã chùn bước, tin rằng đó là một canh bạc quá lớn không thể chấp nhận được.', 'PARAGRAPH', 22, 'HARD', topic_job),
    ('Barbara, a self-proclaimed bibliophile, balanced her bookkeeping hobby with a burgeoning interest in botany. She built bespoke bookshelves for her biology books and bought bulbous, vibrant begonias, bringing both her passions together beautifully.', NULL, '/ˈbɑːrbərə, ə self-prəˈkleɪmd ˈbɪbliəˌfaɪl, ˈbælənst hɜːr ˈbʊkˌkiːpɪŋ ˈhɒbi wɪð ə ˈbɜːrdʒənɪŋ ˈɪntrəst ɪn ˈbɒtəni. ʃiː bɪlt bɪˈspəʊk ˈbʊkʃelvz fɔːr hɜːr baɪˈɒlədʒi bʊks ænd bɔːt ˈbʌlbəs, ˈvaɪbrənt bɪˈɡəʊniəz, ˈbrɪŋɪŋ bəʊθ hɜːr ˈpæʃənz təˈɡeðər ˈbjuːtɪfli/', 'Barbara, một người tự xưng là yêu sách, đã cân bằng sở thích kế toán của mình với niềm yêu thích đang nảy nở với thực vật học. Cô đã đóng những giá sách đặt làm riêng cho sách sinh học của mình và mua những cây thu hải đường có củ, rực rỡ, mang cả hai niềm đam mê của mình lại với nhau một cách tuyệt đẹp.', 'PARAGRAPH', 22, 'HARD', topic_hob);
END $$;

-- === ID 23: /t/ ===
DO $$
DECLARE
topic_sch INTEGER;
    topic_tra INTEGER;
    topic_food INTEGER;
BEGIN
SELECT id INTO topic_sch FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
SELECT id INTO topic_tra FROM topics WHERE name = 'Transportation' AND type = 'EXERCISE' LIMIT 1;
SELECT id INTO topic_food FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;

INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id) VALUES
    -- WORD
    ('test', NULL, '/test/', 'bài kiểm tra', 'WORD', 23, 'EASY', topic_sch),
    ('train', NULL, '/treɪn/', 'xe lửa', 'WORD', 23, 'EASY', topic_tra),
    ('teacher', NULL, '/ˈtiːtʃər/', 'giáo viên', 'WORD', 23, 'MEDIUM', topic_sch),
    ('ticket', NULL, '/ˈtɪkɪt/', 'vé', 'WORD', 23, 'MEDIUM', topic_tra),
    ('tuition', NULL, '/tuˈɪʃn/', 'học phí', 'WORD', 23, 'HARD', topic_sch),
    ('timetable', NULL, '/ˈtaɪmˌteɪbl/', 'thời khóa biểu', 'WORD', 23, 'HARD', topic_sch),
    -- SENTENCE
    ('I have a big test today.', NULL, '/aɪ hæv ə bɪɡ test təˈdeɪ/', 'Hôm nay tôi có bài kiểm tra lớn.', 'SENTENCE', 23, 'EASY', topic_sch),
    ('I want tea, not toast.', NULL, '/aɪ wɒnt tiː, nɒt təʊst/', 'Tôi muốn trà, không phải bánh mì nướng.', 'SENTENCE', 23, 'EASY', topic_food),
    ('The teacher told the students to take their time.', NULL, '/ðə ˈtiːtʃər təʊld ðə ˈstjuːdənts tuː teɪk ðeər taɪm/', 'Giáo viên bảo học sinh cứ từ từ.', 'SENTENCE', 23, 'MEDIUM', topic_sch),
    ('What time does the train to Texas depart?', NULL, '/wɒt taɪm dəz ðə treɪn tuː ˈteksəs dɪˈpɑːrt/', 'Mấy giờ tàu đi Texas khởi hành?', 'SENTENCE', 23, 'MEDIUM', topic_tra),
    ('The university''s stringent tuition policy timetable was tough to interpret.', NULL, '/ðə ˌjuːnɪˈvɜːrsətiz ˈstrɪndʒənt tuˈɪʃn ˈpɒləsi ˈtaɪmˌteɪbl wəz tʌf tuː ɪnˈtɜːrprɪt/', 'Thời khóa biểu chính sách học phí nghiêm ngặt của trường đại học rất khó giải thích.', 'SENTENCE', 23, 'HARD', topic_sch),
    ('The tentative transportation strategy involved intermittent transit tests.', NULL, '/ðə ˈtentətɪv ˌtrænspɔːrˈteɪʃən ˈstrætədʒi ɪnˈvɒlvd ˌɪntərˈmɪtənt ˈtrænzɪt tests/', 'Chiến lược vận tải dự kiến bao gồm các thử nghiệm vận chuyển không liên tục.', 'SENTENCE', 23, 'HARD', topic_tra),
    -- PARAGRAPH
    ('Today, my teacher, Tim, taught us about trains. We had a test. It was not a difficult test. I got ten out of ten.', NULL, '/təˈdeɪ, maɪ ˈtiːtʃər, tɪm, tɔːt ʌs əˈbaʊt treɪnz. wiː hæd ə test. ɪt wəz nɒt ə ˈdɪfɪkəlt test. aɪ ɡɒt ten aʊt əv ten/', 'Hôm nay, thầy giáo tôi, Tim, dạy chúng tôi về tàu hỏa. Chúng tôi đã có một bài kiểm tra. Đó không phải là một bài kiểm tra khó. Tôi được mười trên mười.', 'PARAGRAPH', 23, 'EASY', topic_sch),
    ('I want to eat toast and drink tea. After that, I will take the train. The train ticket is in my bag. I will be at the station at ten.', NULL, '/aɪ wɒnt tuː iːt təʊst ænd drɪŋk tiː. ˈæftər ðæt, aɪ wɪl teɪk ðə treɪn. ðə treɪn ˈtɪkɪt ɪz ɪn maɪ bæɡ. aɪ wɪl biː æt ðə ˈsteɪʃən æt ten/', 'Tôi muốn ăn bánh mì nướng và uống trà. Sau đó, tôi sẽ đi tàu. Vé tàu ở trong túi tôi. Tôi sẽ có mặt ở ga lúc mười giờ.', 'PARAGRAPH', 23, 'EASY', topic_food),
    ('The student transportation system is testing a new timetable. Students need to get their tickets updated. The teacher stated that this test is important for estimating travel times during the turbulent tourist season.', NULL, '/ðə ˈstjuːdənt ˌtrænspɔːrˈteɪʃən ˈsɪstəm ɪz ˈtestɪŋ ə njuː ˈtaɪmˌteɪbl. ˈstjuːdənts niːd tuː ɡet ðeər ˈtɪkɪts ʌpˈdeɪtɪd. ðə ˈtiːtʃər ˈsteɪtɪd ðæt ðɪs test ɪz ɪmˈpɔːrtənt fɔːr ˈestɪmeɪtɪŋ ˈtrævl taɪmz ˈdjʊərɪŋ ðə ˈtɜːrbjələnt ˈtʊərɪst ˈsiːzən/', 'Hệ thống vận chuyển sinh viên đang thử nghiệm một thời khóa biểu mới. Sinh viên cần cập nhật vé. Giáo viên cho biết bài kiểm tra này rất quan trọng để ước tính thời gian di chuyển trong mùa du lịch hỗn loạn.', 'PARAGRAPH', 23, 'MEDIUM', topic_tra),
    ('Our teacher, Mr. Tate, is very strict about tests. He tests us every Tuesday. Today''s test was about tomatoes, potatoes, and other tasty vegetables. I think I did a great job on the test.', NULL, '/aʊər ˈtiːtʃər, ˈmɪstər teɪt, ɪz ˈveri strɪkt əˈbaʊt tests. hiː tests ʌs ˈevri ˈtjuːzdeɪ. təˈdeɪz test wəz əˈbaʊt təˈmɑːtəʊz, pəˈteɪtəʊz, ænd ˈʌðər ˈteɪsti ˈvedʒtəbəlz. aɪ θɪŋk aɪ dɪd ə ɡreɪt dʒɒb ɒn ðə test/', 'Giáo viên của chúng tôi, ông Tate, rất nghiêm khắc về các bài kiểm tra. Ông ấy kiểm tra chúng tôi vào thứ Ba hàng tuần. Bài kiểm tra hôm nay là về cà chua, khoai tây và các loại rau ngon khác. Tôi nghĩ mình đã làm bài kiểm tra rất tốt.', 'PARAGRAPH', 23, 'MEDIUM', topic_food),
    ('The university''s intricate tuition timetable, intended to streamline student payments, instead instituted a complicated and protracted process that frustrated both the student body and the administrative staff.', NULL, '/ðə ˌjuːnɪˈvɜːrsətiz ˈɪntrɪkət tuˈɪʃn ˈtaɪmˌteɪbl, ɪnˈtendɪd tuː ˈstriːmlaɪn ˈstjuːdənt ˈpeɪmənts, ɪnˈsted ˈɪnstɪtjuːtɪd ə ˈkɒmplɪkeɪtɪd ænd prəˈtræktɪd ˈprəʊses ðæt frʌˈstreɪtɪd bəʊθ ðə ˈstjuːdənt ˈbɒdi ænd ðiː ədˈmɪnɪstrətɪv stɑːf/', 'Thời khóa biểu học phí phức tạp của trường đại học, nhằm mục đích hợp lý hóa các khoản thanh toán của sinh viên, thay vào đó lại tạo ra một quy trình phức tạp và kéo dài làm nản lòng cả sinh viên và nhân viên hành chính.', 'PARAGRAPH', 23, 'HARD', topic_sch),
    ('The tertiary-level textbook''s chapter on thermotolerant tomatoes treated the topic with tangential, theoretical details, frustrating students who just wanted to understand the staple''s agricultural utility.', NULL, '/ðə ˈtɜːrʃəri-ˈlevl ˈtekstbʊks ˈtʃæptər ɒn ˈθɜːrməʊˌtɒlərənt təˈmɑːtəʊz ˈtriːtɪd ðə ˈtɒpɪk wɪð tænˈdʒenʃəl, θɪəˈretɪkəl ˈdiːteɪlz, frʌˈstreɪtɪŋ ˈstjuːdənts huː dʒəst ˈwɒntɪd tuː ˌʌndərˈstænd ðə ˈsteɪplz ˌæɡrɪˈkʌltʃərəl juːˈtɪləti/', 'Chương sách giáo khoa cấp ba về cà chua chịu nhiệt đã xử lý chủ đề này bằng các chi tiết lý thuyết, tiếp tuyến, làm nản lòng những sinh viên chỉ muốn hiểu công dụng nông nghiệp của loại cây lương thực này.', 'PARAGRAPH', 23, 'HARD', topic_food);
END $$;

-- === ID 24: /d/ ===
DO $$
DECLARE
topic_daily INTEGER;
    topic_fam INTEGER;
    topic_health INTEGER;
BEGIN
SELECT id INTO topic_daily FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
SELECT id INTO topic_fam FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
SELECT id INTO topic_health FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;

INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id) VALUES
    -- WORD
    ('dad', NULL, '/dæd/', 'bố', 'WORD', 24, 'EASY', topic_fam),
    ('day', NULL, '/deɪ/', 'ngày', 'WORD', 24, 'EASY', topic_daily),
    ('doctor', NULL, '/ˈdɒktər/', 'bác sĩ', 'WORD', 24, 'MEDIUM', topic_health),
    ('daughter', NULL, '/ˈdɔːtər/', 'con gái', 'WORD', 24, 'MEDIUM', topic_fam),
    ('dehydrated', NULL, '/diːˈhaɪdreɪtɪd/', 'mất nước', 'WORD', 24, 'HARD', topic_health),
    ('dread', NULL, '/dred/', 'khiếp sợ', 'WORD', 24, 'HARD', topic_daily),
    -- SENTENCE
    ('My dad drinks coffee every day.', NULL, '/maɪ dæd drɪŋks ˈkɒfi ˈevri deɪ/', 'Bố tôi uống cà phê mỗi ngày.', 'SENTENCE', 24, 'EASY', topic_daily),
    ('I had a bad day.', NULL, '/aɪ hæd ə bæd deɪ/', 'Tôi đã có một ngày tồi tệ.', 'SENTENCE', 24, 'EASY', topic_daily),
    ('David''s dad is a dedicated doctor.', NULL, '/ˈdeɪvɪdz dæd ɪz ə ˈdedɪkeɪtɪd ˈdɒktər/', 'Bố của David là một bác sĩ tận tâm.', 'SENTENCE', 24, 'MEDIUM', topic_health),
    ('Diana, my daughter, dreams of being a dancer.', NULL, '/daɪˈænə, maɪ ˈdɔːtər, driːmz əv ˈbiːɪŋ ə ˈdɑːnsər/', 'Diana, con gái tôi, mơ ước trở thành một vũ công.', 'SENTENCE', 24, 'MEDIUM', topic_fam),
    ('The doctor dreaded delivering the difficult diagnosis.', NULL, '/ðə ˈdɒktər ˈdredɪd dɪˈlɪvərɪŋ ðə ˈdɪfɪkəlt ˌdaɪəɡˈnəʊsɪs/', 'Bác sĩ sợ hãi khi phải đưa ra chẩn đoán khó khăn.', 'SENTENCE', 24, 'HARD', topic_health),
    ('David''s daily dread was the demanding and dreadful deadline.', NULL, '/ˈdeɪvɪdz ˈdeɪli dred wəz ðə dɪˈmɑːndɪŋ ænd ˈdredfəl ˈdedlaɪn/', 'Nỗi sợ hãi hàng ngày của David là thời hạn đòi hỏi và khủng khiếp.', 'SENTENCE', 24, 'HARD', topic_daily),
    -- PARAGRAPH
    ('My dad has a busy day. He wakes up and drives to work. He is a doctor. At the end of the day, he is glad to be home with his daughter.', NULL, '/maɪ dæd hæz ə ˈbɪzi deɪ. hiː weɪks ʌp ænd draɪvz tuː wɜːrk. hiː ɪz ə ˈdɒktər. æt ðiː end əv ðə deɪ, hiː ɪz ɡlæd tuː biː həʊm wɪð hɪz ˈdɔːtər/', 'Bố tôi có một ngày bận rộn. Ông thức dậy và lái xe đi làm. Ông ấy là một bác sĩ. Cuối ngày, ông vui mừng khi được về nhà với con gái.', 'PARAGRAPH', 24, 'EASY', topic_daily),
    ('I had a bad dream. I dreamed about a dark dog. My dad woke me up. "Don''t be sad," he said. It is a new day.', NULL, '/aɪ hæd ə bæd driːm. aɪ driːmd əˈbaʊt ə dɑːrk dɒɡ. maɪ dæd wəʊk miː ʌp. "dəʊnt biː sæd," hiː sed. ɪt ɪz ə njuː deɪ/', 'Tôi đã có một giấc mơ xấu. Tôi mơ về một con chó đen. Bố tôi đã đánh thức tôi. "Đừng buồn," ông nói. Đó là một ngày mới.', 'PARAGRAPH', 24, 'EASY', topic_fam),
    ('David''s daughter, Diana, decided to adopt a healthier daily diet. She avoided deep-fried foods and added delicious dates and dried fruits. Her dad, a doctor, was delighted with her dedication.', NULL, '/ˈdeɪvɪdz ˈdɔːtər, daɪˈænə, dɪˈsaɪdɪd tuː əˈdɒpt ə ˈhelθiər ˈdeɪli ˈdaɪət. ʃiː əˈvɔɪdɪd diːp-fraɪd fuːdz ænd ˈædɪd dɪˈlɪʃəs deɪts ænd draɪd fruːts. hɜːr dæd, ə ˈdɒktər, wəz dɪˈlaɪtɪd wɪð hɜːr ˌdedɪˈkeɪʃən/', 'Con gái của David, Diana, đã quyết định áp dụng một chế độ ăn uống hàng ngày lành mạnh hơn. Cô tránh đồ chiên rán và thêm chà là ngon và trái cây sấy khô. Bố cô, một bác sĩ, rất vui mừng với sự cống hiến của cô.', 'PARAGRAPH', 24, 'MEDIUM', topic_health),
    ('During David''s daily commute, he dreaded the dense downtown traffic. He decided to ditch his car and dedicate himself to cycling, a decision that drastically reduced his daily stress and improved his cardiovascular health.', NULL, '/ˈdjʊərɪŋ ˈdeɪvɪdz ˈdeɪli kəˈmjuːt, hiː ˈdredɪd ðə dens ˈdaʊntaʊn ˈtræfɪk. hiː dɪˈsaɪdɪd tuː dɪtʃ hɪz kɑːr ænd ˈdedɪkeɪt hɪmˈself tuː ˈsaɪklɪŋ, ə dɪˈsɪʒən ðæt ˈdræstɪkli rɪˈdjuːst hɪz ˈdeɪli stres ænd ɪmˈpruːvd hɪz ˌkɑːrdiəʊˈvæskjələr helθ/', 'Trong suốt chuyến đi làm hàng ngày, David sợ hãi tình trạng giao thông đông đúc ở trung tâm thành phố. Anh quyết định vứt bỏ chiếc xe của mình và cống hiến hết mình cho việc đạp xe, một quyết định giúp giảm đáng kể căng thẳng hàng ngày và cải thiện sức khỏe tim mạch của anh.', 'PARAGRAPH', 24, 'MEDIUM', topic_daily),
    ('The doctor documented a dreadful and decidedly difficult diagnosis: degenerative disc disease. David, the patient, was understandably despondent, dreading a future dependent on demanding medical procedures.', NULL, '/ðə ˈdɒktər ˈdɒkjumentɪd ə ˈdredfəl ænd dɪˈsaɪdɪdli ˈdɪfɪkəlt ˌdaɪəɡˈnəʊsɪs: dɪˈdʒenərətɪv dɪsk dɪˈziːz. ˈdeɪvɪd, ðə ˈpeɪʃənt, wəz ˌʌndərˈstændəbli dɪˈspɒndənt, ˈdredɪŋ ə ˈfjuːtʃər dɪˈpendənt ɒn dɪˈmɑːndɪŋ ˈmedɪkəl prəˈsiːdʒərz/', 'Bác sĩ đã ghi lại một chẩn đoán khủng khiếp và rõ ràng là khó khăn: bệnh thoái hóa đĩa đệm. David, bệnh nhân, tỏ ra chán nản, sợ hãi một tương lai phụ thuộc vào các thủ thuật y tế đòi hỏi khắt khe.', 'PARAGRAPH', 24, 'HARD', topic_health),
    ('The dedication demanded of Diana''s demanding dance schedule was dreadful. Her days were a dizzying deluge of drills and disciplines, driving her to daydream of distant, different destinations, far from her demanding dad.', NULL, '/ðə ˌdedɪˈkeɪʃən dɪˈmɑːndɪd əv daɪˈænəz dɪˈmɑːndɪŋ dɑːns ˈʃedjuːl wəz ˈdredfəl. hɜːr deɪz wər ə ˈdɪziɪŋ ˈdeljuːdʒ əv drɪlz ænd ˈdɪsəplɪnz, ˈdraɪvɪŋ hɜːr tuː ˈdeɪdriːm əv ˈdɪstənt, ˈdɪfrənt ˌdestɪˈneɪʃənz, fɑːr frɒm hɜːr dɪˈmɑːndɪŋ dæd/', 'Sự cống hiến đòi hỏi trong lịch tập nhảy dày đặc của Diana thật khủng khiếp. Những ngày của cô là một cơn lốc chóng mặt của các bài tập và kỷ luật, khiến cô mơ mộng về những điểm đến xa xôi, khác biệt, xa người cha đòi hỏi của mình.', 'PARAGRAPH', 24, 'HARD', topic_fam);
END $$;

-- === ID 25: /tʃ/ ===
DO $$
DECLARE
topic_food INTEGER;
    topic_shop INTEGER;
    topic_sch INTEGER;
BEGIN
SELECT id INTO topic_food FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
SELECT id INTO topic_shop FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
SELECT id INTO topic_sch FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;

INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id) VALUES
    -- WORD
    ('cheese', NULL, '/tʃiːz/', 'phô mai', 'WORD', 25, 'EASY', topic_food),
    ('cheap', NULL, '/tʃiːp/', 'rẻ', 'WORD', 25, 'EASY', topic_shop),
    ('teacher', NULL, '/ˈtiːtʃər/', 'giáo viên', 'WORD', 25, 'MEDIUM', topic_sch),
    ('chicken', NULL, '/ˈtʃɪkɪn/', 'thịt gà', 'WORD', 25, 'MEDIUM', topic_food),
    ('challenge', NULL, '/ˈtʃælɪndʒ/', 'thách thức', 'WORD', 25, 'HARD', topic_sch),
    ('franchise', NULL, '/ˈfræntʃaɪz/', 'nhượng quyền', 'WORD', 25, 'HARD', topic_shop),
    -- SENTENCE
    ('I choose cheese for lunch.', NULL, '/aɪ tʃuːz tʃiːz fɔːr lʌntʃ/', 'Tôi chọn phô mai cho bữa trưa.', 'SENTENCE', 25, 'EASY', topic_food),
    ('Which chair do you choose?', NULL, '/wɪtʃ tʃeər duː juː tʃuːz/', 'Bạn chọn cái ghế nào?', 'SENTENCE', 25, 'EASY', topic_shop),
    ('The teacher is in the kitchen.', NULL, '/ðə ˈtiːtʃər ɪz ɪn ðə ˈkɪtʃɪn/', 'Giáo viên đang ở trong bếp.', 'SENTENCE', 25, 'MEDIUM', topic_sch),
    ('Charlie is checking the cheap chairs.', NULL, '/ˈtʃɑːrli ɪz ˈtʃekɪŋ ðə tʃiːp tʃeərz/', 'Charlie đang kiểm tra mấy cái ghế rẻ tiền.', 'SENTENCE', 25, 'MEDIUM', topic_shop),
    ('Each teaching chapter presents a unique challenge.', NULL, '/iːtʃ ˈtiːtʃɪŋ ˈtʃæptər prɪˈzents ə juːˈniːk ˈtʃælɪndʒ/', 'Mỗi chương giảng dạy đều đưa ra một thách thức riêng.', 'SENTENCE', 25, 'HARD', topic_sch),
    ('The overarching challenge is the ethical procurement of chicken for the franchise.', NULL, '/ðiː ˌəʊvərˈɑːrtʃɪŋ ˈtʃælɪndʒ ɪz ðiː ˈeθɪkəl prəˈkjʊərmənt əv ˈtʃɪkɪn fɔːr ðə ˈfræntʃaɪz/', 'Thách thức bao trùm là việc thu mua gà có đạo đức cho chuỗi nhượng quyền.', 'SENTENCE', 25, 'HARD', topic_food),
    -- PARAGRAPH
    ('My teacher is Mr. Chase. He teaches us in the kitchen. Today, we made a chicken sandwich with cheese. It was cheap and delicious.', NULL, '/maɪ ˈtiːtʃər ɪz ˈmɪstər tʃeɪs. hiː ˈtiːtʃɪz ʌs ɪn ðə ˈkɪtʃɪn. təˈdeɪ, wiː meɪd ə ˈtʃɪkɪn ˈsænwɪdʒ wɪð tʃiːz. ɪt wəz tʃiːp ænd dɪˈlɪʃəs/', 'Giáo viên của tôi là thầy Chase. Thầy dạy chúng tôi trong nhà bếp. Hôm nay, chúng tôi đã làm bánh mì kẹp thịt gà với phô mai. Nó rẻ và ngon.', 'PARAGRAPH', 25, 'EASY', topic_food),
    ('Which shop did you choose? I chose the cheap one. I bought a chair and a watch. The cashier was very cheerful.', NULL, '/wɪtʃ ʃɒp dɪd juː tʃuːz? aɪ tʃəʊz ðə tʃiːp wʌn. aɪ bɔːt ə tʃeər ænd ə wɒtʃ. ðə kæˈʃɪər wəz ˈveri ˈtʃɪərfəl/', 'Bạn đã chọn cửa hàng nào? Tôi đã chọn cái rẻ. Tôi đã mua một cái ghế và một cái đồng hồ. Người thu ngân rất vui vẻ.', 'PARAGRAPH', 25, 'EASY', topic_shop),
    ('The teacher''s challenge is to capture each child''s attention. She uses charts and pictures of chickens and cherries. The children much prefer this to chanting grammar rules. It''s a much better approach.', NULL, '/ðə ˈtiːtʃərz ˈtʃælɪndʒ ɪz tuː ˈkæptʃər iːtʃ tʃaɪldz əˈtenʃən. ʃiː ˈjuːzɪz tʃɑːrts ænd ˈpɪktʃərz əv ˈtʃɪkɪnz ænd ˈtʃeriz. ðə ˈtʃɪldrən mʌtʃ prɪˈfɜːr ðɪs tuː ˈtʃæntɪŋ ˈɡræmər ruːlz. ɪts ə mʌtʃ ˈbetər əˈprəʊtʃ/', 'Thách thức của giáo viên là thu hút sự chú ý của mỗi đứa trẻ. Cô ấy sử dụng biểu đồ và hình ảnh về gà và anh đào. Bọn trẻ thích điều này hơn nhiều so với việc hô vang các quy tắc ngữ pháp. Đó là một cách tiếp cận tốt hơn nhiều.', 'PARAGRAPH', 25, 'MEDIUM', topic_sch),
    ('Which cheap chair should I choose? This furniture shop has a wide choice. The brochure shows many options. I''ll ask the cheerful manager for his suggestion on which to purchase.', NULL, '/wɪtʃ tʃiːp tʃeər ʃʊd aɪ tʃuːz? ðɪs ˈfɜːrnɪtʃər ʃɒp hæz ə waɪd tʃɔɪs. ðə ˈbrəʊʃər ʃəʊz ˈmeni ˈɒpʃənz. aɪl ɑːsk ðə ˈtʃɪərfəl ˈmænɪdʒər fɔːr hɪz səˈdʒestʃən ɒn wɪtʃ tuː ˈpɜːrtʃəs/', 'Tôi nên chọn cái ghế rẻ nào? Cửa hàng nội thất này có nhiều lựa chọn. Tờ rơi giới thiệu nhiều lựa chọn. Tôi sẽ hỏi người quản lý vui vẻ để xin gợi ý nên mua cái nào.', 'PARAGRAPH', 25, 'MEDIUM', topic_shop),
    ('The university''s research charter is facing a significant challenge. The chancellor is pushing for more commercially-driven research, which other academics charge is a breach of their cherished scholarly independence.', NULL, '/ðə ˌjuːnɪˈvɜːrsətiz rɪˈsɜːrtʃ ˈtʃɑːrtər ɪz ˈfeɪsɪŋ ə sɪɡˈnɪfɪkənt ˈtʃælɪndʒ. ðə ˈtʃɑːnsələr ɪz ˈpʊʃɪŋ fɔːr mɔːr kəˈmɜːrʃəli-ˈdrɪvən rɪˈsɜːrtʃ, wɪtʃ ˈʌðər ˌækəˈdemɪks tʃɑːrdʒ ɪz ə briːtʃ əv ðeər ˈtʃerɪʃt ˈskɒlərli ˌɪndɪˈpendəns/', 'Hiến chương nghiên cứu của trường đại học đang đối mặt với một thách thức đáng kể. Hiệu trưởng đang thúc đẩy nghiên cứu theo định hướng thương mại nhiều hơn, điều mà các học giả khác cho là vi phạm quyền tự chủ học thuật mà họ hằng trân trọng.', 'PARAGRAPH', 25, 'HARD', topic_sch),
    ('The chicken franchise''s chief challenge was supply chain management. Ensuring each batch of chicken reached the shops while fresh, cheap, and ethically sourced required a change in purchasing strategy and overarching restructuring.', NULL, '/ðə ˈtʃɪkɪn ˈfræntʃaɪzɪz tʃiːf ˈtʃælɪndʒ wəz səˈplaɪ tʃeɪn ˈmænɪdʒmənt. ɪnˈʃʊərɪŋ iːtʃ bætʃ əv ˈtʃɪkɪn riːtʃt ðə ʃɒps waɪl freʃ, tʃiːp, ænd ˈeθɪkli sɔːrst rɪˈkwaɪərd ə tʃeɪndʒ ɪn ˈpɜːrtʃəsɪŋ ˈstrætədʒi ænd ˌəʊvərˈɑːrtʃɪŋ ˌriːˈstrʌktʃərɪŋ/', 'Thách thức chính của chuỗi nhượng quyền gà là quản lý chuỗi cung ứng. Việc đảm bảo mỗi lô gà đến các cửa hàng trong khi còn tươi, rẻ và có nguồn gốc đạo đức đòi hỏi phải thay đổi chiến lược mua hàng và tái cấu trúc tổng thể.', 'PARAGRAPH', 25, 'HARD', topic_shop);
END $$;

-- === ID 26: /dʒ/ ===
DO $$
DECLARE
topic_job INTEGER;
    topic_cul INTEGER;
    topic_tra INTEGER;
BEGIN
SELECT id INTO topic_job FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
SELECT id INTO topic_cul FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;
SELECT id INTO topic_tra FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;

INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id) VALUES
    -- WORD
    ('job', NULL, '/dʒɒb/', 'công việc', 'WORD', 26, 'EASY', topic_job),
    ('jet', NULL, '/dʒet/', 'máy bay phản lực', 'WORD', 26, 'EASY', topic_tra),
    ('manager', NULL, '/ˈmænɪdʒər/', 'quản lý', 'WORD', 26, 'MEDIUM', topic_job),
    ('journey', NULL, '/ˈdʒɜːrni/', 'hành trình', 'WORD', 26, 'MEDIUM', topic_tra),
    ('judge', NULL, '/dʒʌdʒ/', 'thẩm phán', 'WORD', 26, 'HARD', topic_job),
    ('juxtaposition', NULL, '/ˌdʒʌkstəpəˈzɪʃn/', 'sự kề nhau', 'WORD', 26, 'HARD', topic_cul),
    -- SENTENCE
    ('George has a new job.', NULL, '/dʒɔːrdʒ hæz ə njuː dʒɒb/', 'George có công việc mới.', 'SENTENCE', 26, 'EASY', topic_job),
    ('We took a large jet.', NULL, '/wiː tʊk ə lɑːrdʒ dʒet/', 'Chúng tôi đã đi một chiếc máy bay phản lực lớn.', 'SENTENCE', 26, 'EASY', topic_tra),
    ('The manager''s job is challenging.', NULL, '/ðə ˈmænɪdʒərz dʒɒb ɪz ˈtʃælɪndʒɪŋ/', 'Công việc của người quản lý rất thách thức.', 'SENTENCE', 26, 'MEDIUM', topic_job),
    ('The general public enjoys jazz music.', NULL, '/ðə ˈdʒenərəl ˈpʌblɪk ɪnˈdʒɔɪz dʒæz ˈmjuːzɪk/', 'Công chúng nói chung thích nhạc jazz.', 'SENTENCE', 26, 'MEDIUM', topic_cul),
    ('The judge''s judicious judgment on the jurisdiction was major.', NULL, '/ðə ˈdʒʌdʒɪz dʒuˈdɪʃəs ˈdʒʌdʒmənt ɒn ðə ˌdʒʊərɪsˈdɪkʃən wəz ˈmeɪdʒər/', 'Phán quyết sáng suốt của thẩm phán về quyền tài phán là rất quan trọng.', 'SENTENCE', 26, 'HARD', topic_job),
    ('The jarring juxtaposition of ancient temples and gigantic jets defines the region''s image.', NULL, '/ðə ˈdʒɑːrɪŋ ˌdʒʌkstəpəˈzɪʃən əv ˈeɪnʃənt ˈtempəlz ænd dʒaɪˈɡæntɪk dʒets dɪˈfaɪnz ðə ˈriːdʒənz ˈɪmɪdʒ/', 'Sự đối lập rõ rệt giữa các ngôi đền cổ kính và máy bay phản lực khổng lồ định hình nên hình ảnh của khu vực.', 'SENTENCE', 26, 'HARD', topic_tra),
    -- PARAGRAPH
    ('My new job is in Japan. I will take a large jet. The journey is long. I am a manager. It is a good job.', NULL, '/maɪ njuː dʒɒb ɪz ɪn dʒəˈpæn. aɪ wɪl teɪk ə lɑːrdʒ dʒet. ðə ˈdʒɜːrni ɪz lɒŋ. aɪ æm ə ˈmænɪdʒər. ɪt ɪz ə ɡʊd dʒɒb/', 'Công việc mới của tôi ở Nhật Bản. Tôi sẽ đi một chiếc máy bay phản lực lớn. Hành trình rất dài. Tôi là một quản lý. Đó là một công việc tốt.', 'PARAGRAPH', 26, 'EASY', topic_job),
    ('George enjoys his job. He is an engineer. He manages a large project. He just got a new jacket for his job.', NULL, '/dʒɔːrdʒ ɪnˈdʒɔɪz hɪz dʒɒb. hiː ɪz ən ˌendʒɪˈnɪər. hiː ˈmænɪdʒɪz ə lɑːrdʒ ˈprɒdʒekt. hiː dʒəst ɡɒt ə njuː ˈdʒækɪt fɔːr hɪz dʒɒb/', 'George thích công việc của mình. Anh ấy là một kỹ sư. Anh ấy quản lý một dự án lớn. Anh ấy vừa có một chiếc áo khoác mới cho công việc của mình.', 'PARAGRAPH', 26, 'EASY', topic_job),
    ('George, the project manager, has a challenging job. He manages a gigantic project in Japan. His job requires frequent journeys, adjusting to jet lag, and managing a large, diverse team.', NULL, '/dʒɔːrdʒ, ðə ˈprɒdʒekt ˈmænɪdʒər, hæz ə ˈtʃælɪndʒɪŋ dʒɒb. hiː ˈmænɪdʒɪz ə dʒaɪˈɡæntɪk ˈprɒdʒekt ɪn dʒəˈpæn. hɪz dʒɒb rɪˈkwaɪərz ˈfriːkwənt ˈdʒɜːrniz, əˈdʒʌstɪŋ tuː dʒet læɡ, ænd ˈmænɪdʒɪŋ ə lɑːrdʒ, daɪˈvɜːrs tiːm/', 'George, giám đốc dự án, có một công việc đầy thách thức. Anh ấy quản lý một dự án khổng lồ ở Nhật Bản. Công việc của anh ấy đòi hỏi phải đi lại thường xuyên, điều chỉnh để thích nghi với việc lệch múi giờ và quản lý một đội ngũ lớn, đa dạng.', 'PARAGRAPH', 26, 'MEDIUM', topic_job),
    ('Jazz music, originally from the United States, is a major part of global culture. Many jazz legends are celebrated in regions far from their origin. The genre enjoys major popularity.', NULL, '/dʒæz ˈmjuːzɪk, əˈrɪdʒənəli frɒm ðə juːˈnaɪtɪd steɪts, ɪz ə ˈmeɪdʒər pɑːrt əv ˈɡləʊbəl ˈkʌltʃər. ˈmeni dʒæz ˈledʒəndz ɑːr ˈseləbreɪtɪd ɪn ˈriːdʒənz fɑːr frɒm ðeər ˈɒrɪdʒɪn. ðə ˈʒɑːnrə ɪnˈdʒɔɪz ˈmeɪdʒər ˌpɒpjuˈlærəti/', 'Nhạc jazz, có nguồn gốc từ Hoa Kỳ, là một phần quan trọng của văn hóa toàn cầu. Nhiều huyền thoại nhạc jazz được tôn vinh ở những vùng xa xôi. Thể loại này rất được ưa chuộng.', 'PARAGRAPH', 26, 'MEDIUM', topic_cul),
    ('The prestigious judicial job, which George aspired to, required judicious judgment and a general rejection of subjective biases. The major challenge was objectively navigating the jungle of legislation.', NULL, '/ðə preˈstɪdʒəs dʒuˈdɪʃəl dʒɒb, wɪtʃ dʒɔːrdʒ əˈspaɪərd tuː, rɪˈkwaɪərd dʒuˈdɪʃəs ˈdʒʌdʒmənt ænd ə ˈdʒenərəl rɪˈdʒekʃən əv səbˈdʒektɪv ˈbaɪəsɪz. ðə ˈmeɪdʒər ˈtʃælɪndʒ wəz əbˈdʒektɪvli ˈnævɪɡeɪtɪŋ ðə ˈdʒʌŋɡəl əv ˌledʒɪsˈleɪʃən/', 'Công việc tư pháp danh giá mà George khao khát đòi hỏi sự phán xét sáng suốt và sự từ bỏ chung những thành kiến chủ quan. Thách thức lớn là điều hướng một cách khách quan trong rừng luật pháp.', 'PARAGRAPH', 26, 'HARD', topic_job),
    ('The jarring juxtaposition of the region''s joyous, indigenous jazz culture against the rigid, generic architecture of the new developments generated major debate amongst sociologists and urban planners.', NULL, '/ðə ˈdʒɑːrɪŋ ˌdʒʌkstəpəˈzɪʃən əv ðə ˈriːdʒənz ˈdʒɔɪəs, ɪnˈdɪdʒənəs dʒæz ˈkʌltʃər əˈɡenst ðə ˈrɪdʒɪd, dʒəˈnerɪk ˈɑːrkɪtektʃər əv ðə njuː dɪˈveləpmənts ˈdʒenəreɪtɪd ˈmeɪdʒər dɪˈbeɪt əˈmʌŋst ˌsəʊsiˈɒlədʒɪsts ænd ˈɜːrbən ˈplænərz/', 'Sự đối lập rõ rệt của văn hóa nhạc jazz bản địa, vui tươi của khu vực so với kiến trúc chung, cứng nhắc của các khu phát triển mới đã tạo ra cuộc tranh luận lớn giữa các nhà xã hội học và các nhà quy hoạch đô thị.', 'PARAGRAPH', 26, 'HARD', topic_cul);
END $$;

-- === ID 27: /k/ ===
DO $$
DECLARE
topic_sch INTEGER;
    topic_food INTEGER;
    topic_hob INTEGER;
BEGIN
SELECT id INTO topic_sch FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
SELECT id INTO topic_food FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
SELECT id INTO topic_hob FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;

INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id) VALUES
    -- WORD
    ('book', NULL, '/bʊk/', 'sách', 'WORD', 27, 'EASY', topic_sch),
    ('cook', NULL, '/kʊk/', 'nấu ăn', 'WORD', 27, 'EASY', topic_food),
    ('kitchen', NULL, '/ˈkɪtʃɪn/', 'nhà bếp', 'WORD', 27, 'MEDIUM', topic_food),
    ('music', NULL, '/ˈmjuːzɪk/', 'âm nhạc', 'WORD', 27, 'MEDIUM', topic_hob),
    ('academic', NULL, '/ˌækəˈdemɪk/', 'học thuật', 'WORD', 27, 'HARD', topic_sch),
    ('technique', NULL, '/tekˈniːk/', 'kỹ thuật', 'WORD', 27, 'HARD', topic_food),
    -- SENTENCE
    ('I cook in the kitchen.', NULL, '/aɪ kʊk ɪn ðə ˈkɪtʃɪn/', 'Tôi nấu ăn trong bếp.', 'SENTENCE', 27, 'EASY', topic_food),
    ('Keep the key in your pocket.', NULL, '/kiːp ðə kiː ɪn jɔːr ˈpɒkɪt/', 'Giữ chìa khóa trong túi của bạn.', 'SENTENCE', 27, 'EASY', topic_sch),
    ('I like classical music.', NULL, '/aɪ laɪk ˈklæsɪkəl ˈmjuːzɪk/', 'Tôi thích nhạc cổ điển.', 'SENTENCE', 27, 'MEDIUM', topic_hob),
    ('Kate''s black cat is quick.', NULL, '/keɪts blæk kæt ɪz kwɪk/', 'Con mèo đen của Kate rất nhanh.', 'SENTENCE', 27, 'MEDIUM', topic_sch),
    ('The cooking technique requires accurate clock-watching.', NULL, '/ðə ˈkʊkɪŋ tekˈniːk rɪˈkwaɪərz ˈækjərət ˈklɒk-wɒtʃɪŋ/', 'Kỹ thuật nấu ăn đòi hỏi phải canh giờ chính xác.', 'SENTENCE', 27, 'HARD', topic_food),
    ('The academic''s critique of the chaotic curriculum was caustic.', NULL, '/ðiː ˌækəˈdemɪks krɪˈtiːk əv ðə keɪˈɒtɪk kəˈrɪkjələm wəz ˈkɔːstɪk/', 'Lời phê bình của học giả về chương trình học hỗn loạn rất gay gắt.', 'SENTENCE', 27, 'HARD', topic_sch),
    -- PARAGRAPH
    ('I like my school. I have a big book. I keep it in my backpack. I like to cook. I cook a cake for my teacher.', NULL, '/aɪ laɪk maɪ skuːl. aɪ hæv ə bɪɡ bʊk. aɪ kiːp ɪt ɪn maɪ ˈbækpæk. aɪ laɪk tuː kʊk. aɪ kʊk ə keɪk fɔːr maɪ ˈtiːtʃər/', 'Tôi thích trường của tôi. Tôi có một cuốn sách lớn. Tôi giữ nó trong ba lô. Tôi thích nấu ăn. Tôi nướng một cái bánh cho giáo viên của tôi.', 'PARAGRAPH', 27, 'EASY', topic_sch),
    ('My hobby is cooking. I cook in the kitchen. I like to make coffee and cake. Come to my kitchen and have some cake.', NULL, '/maɪ ˈhɒbi ɪz ˈkʊkɪŋ. aɪ kʊk ɪn ðə ˈkɪtʃɪn. aɪ laɪk tuː meɪk ˈkɒfi ænd keɪk. kʌm tuː maɪ ˈkɪtʃɪn ænd hæv səm keɪk/', 'Sở thích của tôi là nấu ăn. Tôi nấu ăn trong bếp. Tôi thích pha cà phê và làm bánh. Hãy đến bếp của tôi và ăn bánh nhé.', 'PARAGRAPH', 27, 'EASY', topic_food),
    ('Kevin''s hobby is collecting comic books. He keeps his collection in a locked cabinet. He likes the classic comics with chaotic action. His academic work comes first, but his comics are his escape.', NULL, '/ˈkevɪnz ˈhɒbi ɪz kəˈlektɪŋ ˈkɒmɪk bʊks. hiː kiːps hɪz kəˈlekʃən ɪn ə lɒkt ˈkæbɪnɪt. hiː laɪks ðə ˈklæsɪk ˈkɒmɪks wɪð keɪˈɒtɪk ˈækʃən. hɪz ˌækəˈdemɪk wɜːrk kʌmz fɜːrst, bʌt hɪz ˈkɒmɪks ɑːr hɪz ɪˈskeɪp/', 'Sở thích của Kevin là sưu tập truyện tranh. Anh ấy giữ bộ sưu tập của mình trong một tủ khóa. Anh ấy thích những bộ truyện tranh cổ điển với những pha hành động hỗn loạn. Công việc học tập của anh ấy là trên hết, nhưng truyện tranh là lối thoát của anh ấy.', 'PARAGRAPH', 27, 'MEDIUM', topic_hob),
    ('The school''s cooking class teaches practical kitchen techniques. Kids learn to make quick snacks and basic meals. The teacher, Mr. Clark, makes sure the class is creative, chaotic, and completely captivating.', NULL, '/ðə skuːlz ˈkʊkɪŋ klɑːs ˈtiːtʃɪz ˈpræktɪkəl ˈkɪtʃɪn tekˈniːks. kɪdz lɜːrn tuː meɪk kwɪk snæks ænd ˈbeɪsɪk miːlz. ðə ˈtiːtʃər, ˈmɪstər klɑːrk, meɪks ʃɔːr ðə klɑːs ɪz kriˈeɪtɪv, keɪˈɒtɪk, ænd kəmˈpliːtli ˈkæptɪveɪtɪŋ/', 'Lớp học nấu ăn của trường dạy các kỹ thuật nhà bếp thực tế. Trẻ em học cách làm đồ ăn nhẹ nhanh và các bữa ăn cơ bản. Giáo viên, ông Clark, đảm bảo lớp học sáng tạo, hỗn loạn và hoàn toàn hấp dẫn.', 'PARAGRAPH', 27, 'MEDIUM', topic_sch),
    ('The academic critique of the cooking school''s curriculum was scathing. It lacked focus on classic techniques, concentrating excessively on quick, "kitchen-hack" style cooking, which the critic considered a disservice to aspiring chefs.', NULL, '/ðiː ˌækəˈdemɪk krɪˈtiːk əv ðə ˈkʊkɪŋ skuːlz kəˈrɪkjələm wəz ˈskeɪðɪŋ. ɪt lækt ˈfəʊkəs ɒn ˈklæsɪk tekˈniːks, ˈkɒnsəntreɪtɪŋ ɪkˈsesɪvli ɒn kwɪk, "ˈkɪtʃɪn-hæk" staɪl ˈkʊkɪŋ, wɪtʃ ðə ˈkrɪtɪk kənˈsɪdərd ə dɪsˈsɜːrvɪs tuː əˈspaɪərɪŋ ʃefs/', 'Lời phê bình học thuật về chương trình giảng dạy của trường dạy nấu ăn rất gay gắt. Nó thiếu tập trung vào các kỹ thuật cổ điển, tập trung quá nhiều vào kiểu nấu ăn nhanh, "mẹo vặt nhà bếp", mà nhà phê bình coi là một sự xúc phạm đối với các đầu bếp đầy tham vọng.', 'PARAGRAPH', 27, 'HARD', topic_food),
    ('The school''s archaic academic curriculum faced a caustic critique from a collective of economists. They remarked that the lack of focus on technical skills and critical thinking makes students uncompetitive in the current economic climate.', NULL, '/ðə skuːlz ɑːrˈkeɪɪk ˌækəˈdemɪk kəˈrɪkjələm feɪst ə ˈkɔːstɪk krɪˈtiːk frɒm ə kəˈlektɪv əv ɪˈkɒnəmɪsts. ðeɪ rɪˈmɑːrkt ðæt ðə læk əv ˈfəʊkəs ɒn ˈteknɪkəl skɪlz ænd ˈkrɪtɪkəl ˈθɪŋkɪŋ meɪks ˈstjuːdənts ˌʌnkəmˈpetətɪv ɪn ðə ˈkʌrənt ˌiːkəˈnɒmɪk ˈklaɪmət/', 'Chương trình học thuật cổ xưa của trường phải đối mặt với sự chỉ trích gay gắt từ một tập thể các nhà kinh tế học. Họ nhận xét rằng việc thiếu tập trung vào các kỹ năng kỹ thuật và tư duy phản biện khiến sinh viên không đủ năng lực cạnh tranh trong môi trường kinh tế hiện tại.', 'PARAGRAPH', 27, 'HARD', topic_sch);
END $$;

-- === ID 28: /g/ ===
DO $$
DECLARE
topic_hob INTEGER;
    topic_ani INTEGER;
    topic_fut INTEGER;
BEGIN
SELECT id INTO topic_hob FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
SELECT id INTO topic_ani FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
SELECT id INTO topic_fut FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;

INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id) VALUES
    -- WORD
    ('game', NULL, '/ɡeɪm/', 'trò chơi', 'WORD', 28, 'EASY', topic_hob),
    ('dog', NULL, '/dɒɡ/', 'con chó', 'WORD', 28, 'EASY', topic_ani),
    ('green', NULL, '/ɡriːn/', 'màu xanh lá', 'WORD', 28, 'MEDIUM', topic_ani),
    ('goal', NULL, '/ɡəʊl/', 'mục tiêu', 'WORD', 28, 'MEDIUM', topic_fut),
    ('gardening', NULL, '/ˈɡɑːrdnɪŋ/', 'làm vườn', 'WORD', 28, 'HARD', topic_hob),
    ('graduate', NULL, '/ˈɡrædʒuət/', 'tốt nghiệp', 'WORD', 28, 'HARD', topic_fut),
    -- SENTENCE
    ('I love this game.', NULL, '/aɪ lʌv ðɪs ɡeɪm/', 'Tôi yêu trò chơi này.', 'SENTENCE', 28, 'EASY', topic_hob),
    ('My dog is big and green.', NULL, '/maɪ dɒɡ ɪz bɪɡ ænd ɡriːn/', 'Con chó của tôi to và... màu xanh lá? (câu này hơi lạ nhưng vẫn đúng ngữ pháp)', 'SENTENCE', 28, 'EASY', topic_ani),
    ('My big goal is to get a good job.', NULL, '/maɪ bɪɡ ɡəʊl ɪz tuː ɡet ə ɡʊd dʒɒb/', 'Mục tiêu lớn của tôi là có một công việc tốt.', 'SENTENCE', 28, 'MEDIUM', topic_fut),
    ('Gardening is a great and engaging hobby.', NULL, '/ˈɡɑːrdnɪŋ ɪz ə ɡreɪt ænd ɪnˈɡeɪdʒɪŋ ˈhɒbi/', 'Làm vườn là một sở thích tuyệt vời và hấp dẫn.', 'SENTENCE', 28, 'MEDIUM', topic_hob),
    ('After I graduate, my goal is to get a job in government.', NULL, '/ˈæftər aɪ ˈɡrædʒuət, maɪ ɡəʊl ɪz tuː ɡet ə dʒɒb ɪn ˈɡʌvənmənt/', 'Sau khi tốt nghiệp, mục tiêu của tôi là kiếm một công việc trong chính phủ.', 'SENTENCE', 28, 'HARD', topic_fut),
    ('The gigantic green iguana gave a grumpy growl.', NULL, '/ðə dʒaɪˈɡæntɪk ɡriːn ɪˈɡwɑːnə ɡeɪv ə ˈɡrʌmpi ɡraʊl/', 'Con cự đà xanh khổng lồ gầm gừ cáu kỉnh.', 'SENTENCE', 28, 'HARD', topic_ani),
    -- PARAGRAPH
    ('I have a big green garden. I grow good green beans. A big dog guards my garden. He is a good dog.', NULL, '/aɪ hæv ə bɪɡ ɡriːn ˈɡɑːrdən. aɪ ɡrəʊ ɡʊd ɡriːn biːnz. ə bɪɡ dɒɡ ɡɑːrdz maɪ ˈɡɑːrdən. hiː ɪz ə ɡʊd dɒɡ/', 'Tôi có một khu vườn lớn màu xanh. Tôi trồng những hạt đậu xanh tốt. Một con chó lớn canh giữ khu vườn của tôi. Nó là một con chó tốt.', 'PARAGRAPH', 28, 'EASY', topic_hob),
    ('My goal is to get a dog. I will get a big dog. We will go to the park and play games. It will be great.', NULL, '/maɪ ɡəʊl ɪz tuː ɡet ə dɒɡ. aɪ wɪl ɡet ə bɪɡ dɒɡ. wiː wɪl ɡəʊ tuː ðə pɑːrk ænd pleɪ ɡeɪmz. ɪt wɪl biː ɡreɪt/', 'Mục tiêu của tôi là có một con chó. Tôi sẽ có một con chó lớn. Chúng tôi sẽ đến công viên và chơi trò chơi. Sẽ rất tuyệt.', 'PARAGRAPH', 28, 'EASY', topic_fut),
    ('My big goal for the future is to graduate. After graduating, I''m going to get a good job. My current plan is to work hard and get good grades. I am eager to begin.', NULL, '/maɪ bɪɡ ɡəʊl fɔːr ðə ˈfjuːtʃər ɪz tuː ˈɡrædʒuət. ˈæftər ˈɡrædʒueɪtɪŋ, aɪm ˈɡəʊɪŋ tuː ɡet ə ɡʊd dʒɒb. maɪ ˈkʌrənt plæn ɪz tuː wɜːrk hɑːrd ænd ɡet ɡʊd ɡreɪdz. aɪ æm ˈiːɡər tuː bɪˈɡɪn/', 'Mục tiêu lớn của tôi cho tương lai là tốt nghiệp. Sau khi tốt nghiệp, tôi sẽ kiếm một công việc tốt. Kế hoạch hiện tại của tôi là học tập chăm chỉ và đạt điểm cao. Tôi rất mong được bắt đầu.', 'PARAGRAPH', 28, 'MEDIUM', topic_fut),
    ('My dog, Gus, is a great big golden retriever. He loves playing games in the green grass. His favorite game is chasing a ball. He brings a lot of ongoing joy to our family.', NULL, '/maɪ dɒɡ, ɡʌs, ɪz ə ɡreɪt bɪɡ ˈɡəʊldən rɪˈtriːvər. hiː lʌvz ˈpleɪɪŋ ɡeɪmz ɪn ðə ɡriːn ɡrɑːs. hɪz ˈfeɪvərɪt ɡeɪm ɪz ˈtʃeɪsɪŋ ə bɔːl. hiː brɪŋz ə lɒt əv ˈɒnˌɡəʊɪŋ dʒɔɪ tuː aʊər ˈfæməli/', 'Con chó của tôi, Gus, là một con chó săn lông vàng to lớn. Nó thích chơi trò chơi trên bãi cỏ xanh. Trò chơi yêu thích của nó là đuổi theo một quả bóng. Nó mang lại nhiều niềm vui liên tục cho gia đình chúng tôi.', 'PARAGRAPH', 28, 'MEDIUM', topic_ani),
    ('Gazing at his overgrown garden, Greg felt a growing sense of guilt. His grandiose gardening goals, conceived in spring, had given way to negligence. Gigantic weeds now choked the struggling green beans.', NULL, '/ˈɡeɪzɪŋ æt hɪz ˈəʊvərɡrəʊn ˈɡɑːrdən, ɡreɡ felt ə ˈɡrəʊɪŋ sens əv ɡɪlt. hɪz ˈɡrændiəʊs ˈɡɑːrdnɪŋ ɡəʊlz, kənˈsiːvd ɪn sprɪŋ, hæd ˈɡɪvən weɪ tuː ˈneɡlɪdʒəns. dʒaɪˈɡæntɪk wiːdz naʊ tʃəʊkt ðə ˈstrʌɡəlɪŋ ɡriːn biːnz/', 'Nhìn khu vườn mọc um tùm của mình, Greg cảm thấy ngày càng tội lỗi. Mục tiêu làm vườn hoành tráng của anh, được hình thành vào mùa xuân, đã nhường chỗ cho sự cẩu thả. Cỏ dại khổng lồ giờ đây đã bóp nghẹt những cây đậu xanh đang vật lộn.', 'PARAGRAPH', 28, 'HARD', topic_hob),
    ('Graduating represents a significant pedagogical goal, signifying the culmination of years of rigorous academic grinding. The graduation ceremony itself is a grand, poignant gathering for graduates and their proud families.', NULL, '/ˈɡrædʒueɪtɪŋ ˌreprɪˈzents ə sɪɡˈnɪfɪkənt ˌpedəˈɡɒdʒɪkəl ɡəʊl, ˈsɪɡnɪfaɪɪŋ ðə ˌkʌlmɪˈneɪʃən əv jɪərz əv ˈrɪɡərəs ˌækəˈdemɪk ˈɡraɪndɪŋ. ðə ˌɡrædʒuˈeɪʃən ˈserəməni ɪtˈself ɪz ə ɡrænd, ˈpɔɪnjənt ˈɡæðərɪŋ fɔːr ˈɡrædʒuəts ænd ðeər praʊd ˈfæməliz/', 'Tốt nghiệp đại diện cho một mục tiêu sư phạm quan trọng, biểu thị đỉnh cao của nhiều năm mài giũa học thuật nghiêm túc. Bản thân lễ tốt nghiệp là một buổi họp mặt trọng đại, xúc động dành cho các sinh viên tốt nghiệp và gia đình tự hào của họ.', 'PARAGRAPH', 28, 'HARD', topic_fut);
END $$;

-- === ID 29: /f/ ===
DO $$
DECLARE
topic_fam INTEGER;
    topic_food INTEGER;
    topic_fut INTEGER;
BEGIN
SELECT id INTO topic_fam FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
SELECT id INTO topic_food FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
SELECT id INTO topic_fut FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;

INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id) VALUES
    -- WORD
    ('father', NULL, '/ˈfɑːðər/', 'bố', 'WORD', 29, 'EASY', topic_fam),
    ('food', NULL, '/fuːd/', 'thức ăn', 'WORD', 29, 'EASY', topic_food),
    ('family', NULL, '/ˈfæməli/', 'gia đình', 'WORD', 29, 'MEDIUM', topic_fam),
    ('future', NULL, '/ˈfjuːtʃər/', 'tương lai', 'WORD', 29, 'MEDIUM', topic_fut),
    ('financial', NULL, '/faɪˈnænʃəl/', 'tài chính', 'WORD', 29, 'HARD', topic_fut),
    ('fulfilling', NULL, '/fʊlˈfɪlɪŋ/', 'trọn vẹn', 'WORD', 29, 'HARD', topic_fam),
    -- SENTENCE
    ('My father has four friends.', NULL, '/maɪ ˈfɑːðər hæz fɔːr frendz/', 'Bố tôi có bốn người bạn.', 'SENTENCE', 29, 'EASY', topic_fam),
    ('This food is for my family.', NULL, '/ðɪs fuːd ɪz fɔːr maɪ ˈfæməli/', 'Thức ăn này là dành cho gia đình tôi.', 'SENTENCE', 29, 'EASY', topic_food),
    ('I often think about my future.', NULL, '/aɪ ˈɒfən θɪŋk əˈbaʊt maɪ ˈfjuːtʃər/', 'Tôi thường nghĩ về tương lai của mình.', 'SENTENCE', 29, 'MEDIUM', topic_fut),
    ('My father offers financial advice.', NULL, '/maɪ ˈfɑːðər ˈɒfərz faɪˈnænʃəl ədˈvaɪs/', 'Bố tôi đưa ra lời khuyên tài chính.', 'SENTENCE', 29, 'MEDIUM', topic_fut),
    ('Finding a fulfilling family life is a fine-tuned affair.', NULL, '/ˈfaɪndɪŋ ə fʊlˈfɪlɪŋ ˈfæməli laɪf ɪz ə faɪn-tjuːnd əˈfeər/', 'Tìm kiếm một cuộc sống gia đình trọn vẹn là một việc được điều chỉnh tinh vi.', 'SENTENCE', 29, 'HARD', topic_fam),
    ('Future financial freedom often flows from fastidious, focused effort.', NULL, '/ˈfjuːtʃər faɪˈnænʃəl ˈfriːdəm ˈɒfən fləʊz frɒm fəˈstɪdiəs, ˈfəʊkəst ˈefərt/', 'Tự do tài chính trong tương lai thường đến từ nỗ lực tỉ mỉ, tập trung.', 'SENTENCE', 29, 'HARD', topic_fut),
    -- PARAGRAPH
    ('My father is funny. He has a friend. His friend is from France. They often eat fish and chips. It is their favorite food.', NULL, '/maɪ ˈfɑːðər ɪz ˈfʌni. hiː hæz ə frend. hɪz frend ɪz frɒm fræns. ðeɪ ˈɒfən iːt fɪʃ ænd tʃɪps. ɪt ɪz ðeər ˈfeɪvərɪt fuːd/', 'Bố tôi rất vui tính. Ông ấy có một người bạn. Bạn của ông ấy đến từ Pháp. Họ thường ăn cá và khoai tây chiên. Đó là món ăn yêu thích của họ.', 'PARAGRAPH', 29, 'EASY', topic_fam),
    ('For my future, I have a plan. First, I will finish school. After that, I will find a job. I feel fine about my future.', NULL, '/fɔːr maɪ ˈfjuːtʃər, aɪ hæv ə plæn. fɜːrst, aɪ wɪl ˈfɪnɪʃ skuːl. ˈæftər ðæt, aɪ wɪl faɪnd ə dʒɒb. aɪ fiːl faɪn əˈbaʊt maɪ ˈfjuːtʃər/', 'Cho tương lai của mình, tôi có một kế hoạch. Đầu tiên, tôi sẽ học xong. Sau đó, tôi sẽ tìm một công việc. Tôi cảm thấy ổn về tương lai của mình.', 'PARAGRAPH', 29, 'EASY', topic_fut),
    ('My family often eats food together. My father''s favorite food is fresh fish. My mother prefers foreign food, like French fries. For me, I find all food fantastic.', NULL, '/maɪ ˈfæməli ˈɒfən iːts fuːd təˈɡeðər. maɪ ˈfɑːðərz ˈfeɪvərɪt fuːd ɪz freʃ fɪʃ. maɪ ˈmʌðər prɪˈfɜːrz ˈfɒrɪn fuːd, laɪk frentʃ fraɪz. fɔːr miː, aɪ faɪnd ɔːl fuːd fænˈtæstɪk/', 'Gia đình tôi thường ăn cơm cùng nhau. Món ăn yêu thích của bố tôi là cá tươi. Mẹ tôi thích đồ ăn nước ngoài, như khoai tây chiên. Đối với tôi, tôi thấy tất cả các món ăn đều tuyệt vời.', 'PARAGRAPH', 29, 'MEDIUM', topic_food),
    ('For my future, I focus on financial freedom. My father often gives me fantastic advice. He feels I should focus on a few fields and follow my plan. I find his advice very helpful.', NULL, '/fɔːr maɪ ˈfjuːtʃər, aɪ ˈfəʊkəs ɒn faɪˈnænʃəl ˈfriːdəm. maɪ ˈfɑːðər ˈɒfən ɡɪvz miː fænˈtæstɪk ədˈvaɪs. hiː fiːlz aɪ ʃʊd ˈfəʊkəs ɒn ə fjuː fiːldz ænd ˈfɒləʊ maɪ plæn. aɪ faɪnd hɪz ədˈvaɪs ˈveri ˈhelpfəl/', 'Đối với tương lai của mình, tôi tập trung vào tự do tài chính. Bố tôi thường cho tôi những lời khuyên tuyệt vời. Ông cảm thấy tôi nên tập trung vào một vài lĩnh vực và theo kế hoạch của mình. Tôi thấy lời khuyên của ông rất hữu ích.', 'PARAGRAPH', 29, 'MEDIUM', topic_fut),
    ('My father, a finance professional, frequently frets about my future. He finds my fascination with freelance photography a fiscally fraught field. I feel, however, that a fulfilling life is preferable to a financially fat one.', NULL, '/maɪ ˈfɑːðər, ə faɪˈnæns prəˈfeʃənəl, ˈfriːkwəntli frets əˈbaʊt maɪ ˈfjuːtʃər. hiː faɪndz maɪ ˌfæsɪˈneɪʃən wɪð ˈfriːlɑːns fəˈtɒɡrəfi ə ˈfɪskəli frɔːt fiːld. aɪ fiːl, haʊˈevər, ðæt ə fʊlˈfɪlɪŋ laɪf ɪz ˈprefərəbəl tuː ə faɪˈnænʃəli fæt wʌn/', 'Bố tôi, một chuyên gia tài chính, thường xuyên lo lắng về tương lai của tôi. Ông thấy niềm đam mê của tôi với nhiếp ảnh tự do là một lĩnh vực đầy rủi ro về mặt tài chính. Tuy nhiên, tôi cảm thấy rằng một cuộc sống trọn vẹn thì thích hơn một cuộc sống giàu có về tài chính.', 'PARAGRAPH', 29, 'HARD', topic_fut),
    ('Few families find themselves free from financial friction. Differences in fiscal philosophies often fester, forcing fundamental fractures. Finding a fulfilling, friction-free family life is, for many, a fanciful fantasy.', NULL, '/fjuː ˈfæməliz faɪnd ðəmˈselvz friː frɒm faɪˈnænʃəl ˈfrɪkʃən. ˈdɪfrənsɪz ɪn ˈfɪskəl fɪˈlɒsəfiz ˈɒfən ˈfestər, ˈfɔːrsɪŋ ˌfʌndəˈmentəl ˈfræktʃərz. ˈfaɪndɪŋ ə fʊlˈfɪlɪŋ, ˈfrɪkʃən-friː ˈfæməli laɪf ɪz, fɔːr ˈmeni, ə ˈfænsɪfəl ˈfæntəsi/', 'Rất ít gia đình thấy mình thoát khỏi xích mích tài chính. Sự khác biệt trong triết lý tài chính thường nảy sinh, buộc phải có những rạn nứt cơ bản. Tìm kiếm một cuộc sống gia đình trọn vẹn, không mâu thuẫn, đối với nhiều người, là một tưởng tượng xa vời.', 'PARAGRAPH', 29, 'HARD', topic_fam);
END $$;

-- === ID 30: /v/ ===
DO $$
DECLARE
    topic_tra INTEGER;
    topic_ent INTEGER;
    topic_job INTEGER;
BEGIN
    SELECT id INTO topic_tra FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
    SELECT id INTO topic_ent FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
    SELECT id INTO topic_job FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;

    INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id) VALUES
    -- WORD
    ('visit', NULL, '/ˈvɪzɪt/', 'thăm', 'WORD', 30, 'EASY', topic_tra),
    ('very', NULL, '/ˈveri/', 'rất', 'WORD', 30, 'EASY', topic_job),
    ('voice', NULL, '/vɔɪs/', 'giọng nói', 'WORD', 30, 'MEDIUM', topic_ent),
    ('view', NULL, '/vjuː/', 'quang cảnh', 'WORD', 30, 'MEDIUM', topic_tra),
    ('valuable', NULL, '/ˈvæljuəbəl/', 'giá trị', 'WORD', 30, 'HARD', topic_job),
    ('variety', NULL, '/vəˈraɪəti/', 'sự đa dạng', 'WORD', 30, 'HARD', topic_ent),
    -- SENTENCE
    ('I want to visit Venice.', NULL, '/aɪ wɒnt tuː ˈvɪzɪt ˈvenɪs/', 'Tôi muốn đến thăm Venice.', 'SENTENCE', 30, 'EASY', topic_tra),
    ('My job is very hard.', NULL, '/maɪ dʒɒb ɪz ˈveri hɑːrd/', 'Công việc của tôi rất vất vả.', 'SENTENCE', 30, 'EASY', topic_job),
    ('She has a very lovely voice.', NULL, '/ʃiː hæz ə ˈveri ˈlʌvli vɔɪs/', 'Cô ấy có một giọng nói rất đáng yêu.', 'SENTENCE', 30, 'MEDIUM', topic_ent),
    ('The view from the van was vast.', NULL, '/ðə vjuː frɒm ðə væn wəz vɑːst/', 'Tầm nhìn từ chiếc xe tải rất rộng lớn.', 'SENTENCE', 30, 'MEDIUM', topic_tra),
    ('Diverse views provide valuable insights for every venture.', NULL, '/daɪˈvɜːrs vjuːz prəˈvaɪd ˈvæljuəbəl ˈɪnsaɪts fɔːr ˈevri ˈventʃər/', 'Những quan điểm đa dạng cung cấp những hiểu biết có giá trị cho mọi dự án kinh doanh.', 'SENTENCE', 30, 'HARD', topic_job),
    ('The variety show''s value was in its vibrant, if vapid, visuals.', NULL, '/ðə vəˈraɪəti ʃəʊz ˈvæljuː wəz ɪn ɪts ˈvaɪbrənt, ɪf ˈvæpɪd, ˈvɪʒuəlz/', 'Giá trị của chương trình tạp kỹ nằm ở hình ảnh sống động, dù vô vị.', 'SENTENCE', 30, 'HARD', topic_ent),
    -- PARAGRAPH
    ('I have a new job. It is a very good job. I drive a van. I visit five villages every day. I love my new job.', NULL, '/aɪ hæv ə njuː dʒɒb. ɪt ɪz ə ˈveri ɡʊd dʒɒb. aɪ draɪv ə væn. aɪ ˈvɪzɪt faɪv ˈvɪlɪdʒɪz ˈevri deɪ. aɪ lʌv maɪ njuː dʒɒb/', 'Tôi có một công việc mới. Đó là một công việc rất tốt. Tôi lái một chiếc xe tải. Tôi đến thăm năm ngôi làng mỗi ngày. Tôi yêu công việc mới của mình.', 'PARAGRAPH', 30, 'EASY', topic_job),
    ('We love to travel. We visit various places. We have a van. The view from the van is very nice. We will visit five villages.', NULL, '/wiː lʌv tuː ˈtrævəl. wiː ˈvɪzɪt ˈveəriəs ˈpleɪsɪz. wiː hæv ə væn. ðə vjuː frɒm ðə væn ɪz ˈveri naɪs. wiː wɪl ˈvɪzɪt faɪv ˈvɪlɪdʒɪz/', 'Chúng tôi thích đi du lịch. Chúng tôi đến thăm nhiều nơi khác nhau. Chúng tôi có một chiếc xe tải. Khung cảnh từ xe tải rất đẹp. Chúng tôi sẽ đến thăm năm ngôi làng.', 'PARAGRAPH', 30, 'EASY', topic_tra),
    ('Victor has a very powerful voice. He is a vocalist in a band. They play a variety of music. Many people love his voice and view him as a rising star in the entertainment world.', NULL, '/ˈvɪktər hæz ə ˈveri ˈpaʊərfəl vɔɪs. hiː ɪz ə ˈvəʊkəlɪst ɪn ə bænd. ðeɪ pleɪ ə vəˈraɪəti əv ˈmjuːzɪk. ˈmeni ˈpiːpəl lʌv hɪz vɔɪs ænd vjuː hɪm æz ə ˈraɪzɪŋ stɑːr ɪn ðiː ˌentərˈteɪnmənt wɜːrld/', 'Victor có một giọng hát rất nội lực. Anh ấy là ca sĩ chính trong một ban nhạc. Họ chơi nhiều thể loại nhạc. Nhiều người yêu thích giọng hát của anh và xem anh là một ngôi sao đang lên trong làng giải trí.', 'PARAGRAPH', 30, 'MEDIUM', topic_ent),
    ('My job provides me with valuable experience. I advise various clients. My manager believes my views are innovative and valuable. I''m very involved in several new ventures, and I love the variety.', NULL, '/maɪ dʒɒb prəˈvaɪdz miː wɪð ˈvæljuəbəl ɪkˈspɪəriəns. aɪ ədˈvaɪz ˈveəriəs ˈklaɪənts. maɪ ˈmænɪdʒər bɪˈliːvz maɪ vjuːz ɑːr ˈɪnəvətɪv ænd ˈvæljuəbəl. aɪm ˈveri ɪnˈvɒlvd ɪn ˈsevrəl njuː ˈventʃərz, ænd aɪ lʌv ðə vəˈraɪəti/', 'Công việc của tôi cung cấp cho tôi kinh nghiệm quý báu. Tôi tư vấn cho nhiều khách hàng khác nhau. Quản lý của tôi tin rằng quan điểm của tôi là sáng tạo và có giá trị. Tôi tham gia rất nhiều vào một số dự án kinh doanh mới và tôi yêu thích sự đa dạng.', 'PARAGRAPH', 30, 'MEDIUM', topic_job),
    ('The venture capitalist''s valuation of the entertainment start-up was viewed as overly conservative. Despite the vibrant variety of its offerings, he believed its revenue streams were too volatile and provided vague, evasive answers about his investment.', NULL, '/ðə ˈventʃər ˈkæpɪtəlɪsts ˌvæljuˈeɪʃən əv ðiː ˌentərˈteɪnmənt ˈstɑːrt-ʌp wəz vjuːd æz ˈəʊvərli kənˈsɜːrvətɪv. dɪˈspaɪt ðə ˈvaɪbrənt vəˈraɪəti əv ɪts ˈɒfərɪŋz, hiː bɪˈliːvd ɪts ˈrevənjuː striːmz wər tuː ˈvɒlətaɪl ænd prəˈvaɪdɪd veɪɡ, ɪˈveɪsɪv ˈɑːnsərz əˈbaʊt hɪz ɪnˈvestmənt/', 'Định giá của nhà đầu tư mạo hiểm đối với công ty khởi nghiệp giải trí bị coi là quá thận trọng. Bất chấp sự đa dạng sống động của các sản phẩm, ông tin rằng các dòng doanh thu của nó quá biến động và đưa ra những câu trả lời mơ hồ, lảng tránh về khoản đầu tư của mình.', 'PARAGRAPH', 30, 'HARD', topic_ent),
    ('Valerie''s visa victory was pivotal. After several vexing bureaucratic volleys, her application was verified, validating her plans for a vast overland voyage. She envisioned the vibrant views and diverse cultures, a welcome reprieve from her vacant, vanilla life.', NULL, '/ˈvæləriz ˈviːzə ˈvɪktəri wəz ˈpɪvətl. ˈæftər ˈsevrəl ˈveksɪŋ ˌbjʊərəˈkrætɪk ˈvɒliz, hɜːr ˌæplɪˈkeɪʃən wəz ˈverɪfaɪd, ˈvælɪdeɪtɪŋ hɜːr plænz fɔːr ə vɑːst ˈəʊvərlænd ˈvɔɪɪdʒ. ʃiː ɪnˈvɪʒənd ðə ˈvaɪbrənt vjuːz ænd daɪˈvɜːrs ˈkʌltʃərz, ə ˈwelkəm rɪˈpriːv frɒm hɜːr ˈveɪkənt, vəˈnɪlə laɪf/', 'Chiến thắng visa của Valerie là then chốt. Sau nhiều lần trả lời quan liêu phiền phức, đơn của cô đã được xác minh, xác thực kế hoạch cho một chuyến đi xuyên lục địa rộng lớn. Cô hình dung ra những khung cảnh sống động và các nền văn hóa đa dạng, một sự giải thoát đáng hoan nghênh khỏi cuộc sống trống rỗng, nhạt nhẽo của cô.', 'PARAGRAPH', 30, 'HARD', topic_tra);
END $$;

-- === ID 31: /ð/ ===
DO $$
DECLARE
    topic_fam INTEGER;
    topic_wea INTEGER;
    topic_hea INTEGER;
BEGIN
    SELECT id INTO topic_fam FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
    SELECT id INTO topic_wea FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
    SELECT id INTO topic_hea FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;

    INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id) VALUES
    -- WORD
    ('this', NULL, '/ðɪs/', 'cái này', 'WORD', 31, 'EASY', topic_fam),
    ('the', NULL, '/ðə/', 'mạo từ', 'WORD', 31, 'EASY', topic_wea),
    ('mother', NULL, '/ˈmʌðər/', 'mẹ', 'WORD', 31, 'MEDIUM', topic_fam),
    ('weather', NULL, '/ˈweðər/', 'thời tiết', 'WORD', 31, 'MEDIUM', topic_wea),
    ('breathe', NULL, '/briːð/', 'thở', 'WORD', 31, 'HARD', topic_hea),
    ('together', NULL, '/təˈɡeðər/', 'cùng nhau', 'WORD', 31, 'HARD', topic_fam),
    -- SENTENCE
    ('This is my mother.', NULL, '/ðɪs ɪz maɪ ˈmʌðər/', 'Đây là mẹ tôi.', 'SENTENCE', 31, 'EASY', topic_fam),
    ('The weather is good.', NULL, '/ðə ˈweðər ɪz ɡʊd/', 'Thời tiết tốt.', 'SENTENCE', 31, 'EASY', topic_wea),
    ('My mother and father are together.', NULL, '/maɪ ˈmʌðər ænd ˈfɑːðər ɑːr təˈɡeðər/', 'Bố và mẹ tôi ở cùng nhau.', 'SENTENCE', 31, 'MEDIUM', topic_fam),
    ('This weather makes them happy.', NULL, '/ðɪs ˈweðər meɪks ðem ˈhæpi/', 'Thời tiết này làm họ vui.', 'SENTENCE', 31, 'MEDIUM', topic_wea),
    ('They advised them to breathe the fresh air.', NULL, '/ðeɪ ədˈvaɪzd ðem tuː briːð ðə freʃ eər/', 'Họ khuyên họ nên hít thở không khí trong lành.', 'SENTENCE', 31, 'HARD', topic_hea),
    ('Gathering together with their mother and father is their favorite thing.', NULL, '/ˈɡæðərɪŋ təˈɡeðər wɪð ðeər ˈmʌðər ænd ˈfɑːðər ɪz ðeər ˈfeɪvərɪt θɪŋ/', 'Sum họp cùng bố mẹ là điều họ yêu thích nhất.', 'SENTENCE', 31, 'HARD', topic_fam),
    -- PARAGRAPH
    ('This is my father. That is my mother. This is my brother. We are together. I love my family.', NULL, '/ðɪs ɪz maɪ ˈfɑːðər. ðæt ɪz maɪ ˈmʌðər. ðɪs ɪz maɪ ˈbrʌðər. wiː ɑːr təˈɡeðər. aɪ lʌv maɪ ˈfæməli/', 'Đây là bố tôi. Kia là mẹ tôi. Đây là anh trai tôi. Chúng tôi ở bên nhau. Tôi yêu gia đình của tôi.', 'PARAGRAPH', 31, 'EASY', topic_fam),
    ('I like this weather. The weather is warm. My brothers and I play together. Then we see our mother.', NULL, '/aɪ laɪk ðɪs ˈweðər. ðə ˈweðər ɪz wɔːrm. maɪ ˈbrʌðərz ænd aɪ pleɪ təˈɡeðər. ðen wiː siː aʊər ˈmʌðər/', 'Tôi thích thời tiết này. Thời tiết ấm áp. Các anh em tôi chơi cùng nhau. Sau đó chúng tôi gặp mẹ.', 'PARAGRAPH', 31, 'EASY', topic_wea),
    ('This weather is rather bothersome. My mother and father would rather stay inside. They are watching television together, rather than going out in this weather.', NULL, '/ðɪs ˈweðər ɪz ˈrɑːðər ˈbɒðərsəm. maɪ ˈmʌðər ænd ˈfɑːðər wʊd ˈrɑːðər steɪ ɪnˈsaɪd. ðeɪ ɑːr ˈwɒtʃɪŋ ˈtelɪvɪʒən təˈɡeðər, ˈrɑːðər ðæn ˈɡəʊɪŋ aʊt ɪn ðɪs ˈweðər/', 'Thời tiết này khá là phiền phức. Bố và mẹ tôi thích ở trong nhà hơn. Họ đang xem tivi cùng nhau, thay vì ra ngoài trong thời tiết này.', 'PARAGRAPH', 31, 'MEDIUM', topic_wea),
    ('My other brother is not feeling well. The doctor said he needs to breathe fresh air. Therefore, my mother and father are taking him to the countryside, rather than staying in the city.', NULL, '/maɪ ˈʌðər ˈbrʌðər ɪz nɒt ˈfiːlɪŋ wel. ðə ˈdɒktər sed hiː niːdz tuː briːð freʃ eər. ˈðeəfɔːr, maɪ ˈmʌðər ænd ˈfɑːðər ɑːr ˈteɪkɪŋ hɪm tuː ðə ˈkʌntrisaɪd, ˈrɑːðər ðæn ˈsteɪɪŋ ɪn ðə ˈsɪti/', 'Một người anh khác của tôi đang không khỏe. Bác sĩ nói anh ấy cần hít thở không khí trong lành. Vì vậy, bố mẹ tôi đang đưa anh ấy về quê, thay vì ở lại thành phố.', 'PARAGRAPH', 31, 'MEDIUM', topic_hea),
    ('Though they were loath to admit it, the rather inclement weather further tethered them together, smothering their other plans. They decided to brave the outdoors nonetheless, breathing in the damp, earthy air.', NULL, '/ðəʊ ðeɪ wər ləʊθ tuː ədˈmɪt ɪt, ðə ˈrɑːðər ɪnˈklemənt ˈweðər ˈfɜːrðər ˈteðərd ðem təˈɡeðər, ˈsmʌðərɪŋ ðeər ˈʌðər plænz. ðeɪ dɪˈsaɪdɪd tuː breɪv ðiː ˈaʊtdɔːrz ˌnʌnðəˈles, ˈbriːðɪŋ ɪn ðə dæmp, ˈɜːrθi eər/', 'Mặc dù họ không muốn thừa nhận, thời tiết khá khắc nghiệt càng trói buộc họ lại với nhau, dập tắt các kế hoạch khác của họ. Tuy nhiên, họ quyết định dũng cảm ra ngoài trời, hít thở không khí ẩm ướt, đậm mùi đất.', 'PARAGRAPH', 31, 'HARD', topic_wea),
    ('The soothing rhythm of their mother''s breathing, as they sat together in the quiet room, was the only thing that calmed them. This, rather than any medicine, helped them weather the difficult diagnosis.', NULL, '/ðə ˈsuːðɪŋ ˈrɪðəm əv ðeər ˈmʌðərz ˈbriːðɪŋ, æz ðeɪ sæt təˈɡeðər ɪn ðə ˈkwaɪət ruːm, wəz ðiː ˈəʊnli θɪŋ ðæt kɑːmd ðem. ðɪs, ˈrɑːðər ðæn ˈeni ˈmedsən, helpt ðem ˈweðər ðə ˈdɪfɪkəlt ˌdaɪəɡˈnəʊsɪs/', 'Nhịp thở êm dịu của mẹ họ, khi họ ngồi cùng nhau trong căn phòng yên tĩnh, là điều duy nhất làm họ bình tĩnh lại. Điều này, chứ không phải bất kỳ loại thuốc nào, đã giúp họ vượt qua chẩn đoán khó khăn.', 'PARAGRAPH', 31, 'HARD', topic_fam);
END $$;

-- === ID 32: /θ/ ===
DO $$
DECLARE
    topic_hea INTEGER;
    topic_sch INTEGER;
    topic_cul INTEGER;
BEGIN
    SELECT id INTO topic_hea FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;
    SELECT id INTO topic_sch FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
    SELECT id INTO topic_cul FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;

    INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id) VALUES
    -- WORD
    ('three', NULL, '/θriː/', 'số ba', 'WORD', 32, 'EASY', topic_sch),
    ('thin', NULL, '/θɪn/', 'gầy', 'WORD', 32, 'EASY', topic_hea),
    ('health', NULL, '/helθ/', 'sức khỏe', 'WORD', 32, 'MEDIUM', topic_hea),
    ('math', NULL, '/mæθ/', 'toán', 'WORD', 32, 'MEDIUM', topic_sch),
    ('theater', NULL, '/ˈθɪətər/', 'nhà hát', 'WORD', 32, 'HARD', topic_cul),
    ('theory', NULL, '/ˈθɪəri/', 'lý thuyết', 'WORD', 32, 'HARD', topic_sch),
    -- SENTENCE
    ('I think I have three books.', NULL, '/aɪ θɪŋk aɪ hæv θriː bʊks/', 'Tôi nghĩ tôi có ba cuốn sách.', 'SENTENCE', 32, 'EASY', topic_sch),
    ('Thank you for the healthy food.', NULL, '/θæŋk juː fɔːr ðə ˈhelθi fuːd/', 'Cảm ơn bạn vì món ăn lành mạnh.', 'SENTENCE', 32, 'EASY', topic_hea),
    ('I think I will study math.', NULL, '/aɪ θɪŋk aɪ wɪl ˈstʌdi mæθ/', 'Tôi nghĩ tôi sẽ học toán.', 'SENTENCE', 32, 'MEDIUM', topic_sch),
    ('Both of them are thin.', NULL, '/bəʊθ əv ðem ɑːr θɪn/', 'Cả hai bọn họ đều gầy.', 'SENTENCE', 32, 'MEDIUM', topic_hea),
    ('The playwright''s theory on theatrical ethics was thought-provoking.', NULL, '/ðə ˈpleɪraɪts ˈθɪəri ɒn θiˈætrɪkəl ˈeθɪks wəz ˈθɔːt-prəˈvəʊkɪŋ/', 'Lý thuyết của nhà viết kịch về đạo đức sân khấu đã kích thích tư duy.', 'SENTENCE', 32, 'HARD', topic_cul),
    ('His thesis lacked thorough theoretical grounding.', NULL, '/hɪz ˈθiːsɪs lækt ˈθʌrəʊ θɪəˈretɪkəl ˈɡraʊndɪŋ/', 'Luận án của ông thiếu cơ sở lý thuyết thấu đáo.', 'SENTENCE', 32, 'HARD', topic_sch),
    -- PARAGRAPH
    ('I have three tests on Thursday. I have a math test and two others. I think I am ready. I thank my teacher for his help.', NULL, '/aɪ hæv θriː tests ɒn ˈθɜːrzdeɪ. aɪ hæv ə mæθ test ænd tuː ˈʌðərz. aɪ θɪŋk aɪ æm ˈredi. aɪ θæŋk maɪ ˈtiːtʃər fɔːr hɪz help/', 'Tôi có ba bài kiểm tra vào thứ Năm. Tôi có một bài kiểm tra toán và hai bài khác. Tôi nghĩ mình đã sẵn sàng. Tôi cảm ơn thầy giáo vì sự giúp đỡ của thầy.', 'PARAGRAPH', 32, 'EASY', topic_sch),
    ('I am thin. I think I need to think about my health. My mother thinks I should eat healthy food. I thank her for her thoughts.', NULL, '/aɪ æm θɪn. aɪ θɪŋk aɪ niːd tuː θɪŋk əˈbaʊt maɪ helθ. maɪ ˈmʌðər θɪŋks aɪ ʃʊd iːt ˈhelθi fuːd. aɪ θæŋk hɜːr fɔːr hɜːr θɔːts/', 'Tôi gầy. Tôi nghĩ tôi cần nghĩ về sức khỏe của mình. Mẹ tôi nghĩ tôi nên ăn thức ăn lành mạnh. Tôi cảm ơn bà vì những suy nghĩ đó.', 'PARAGRAPH', 32, 'EASY', topic_hea),
    ('My health is my top priority. I exercise three times a week. I also avoid unhealthy fats. I think this thoughtful approach is good for both my physical and mental health.', NULL, '/maɪ helθ ɪz maɪ tɒp praɪˈɒrəti. aɪ ˈeksərsaɪz θriː taɪmz ə wiːk. aɪ ˈɔːlsəʊ əˈvɔɪd ʌnˈhelθi fæts. aɪ θɪŋk ðɪs ˈθɔːtfəl əˈprəʊtʃ ɪz ɡʊd fɔːr bəʊθ maɪ ˈfɪzɪkəl ænd ˈmentəl helθ/', 'Sức khỏe là ưu tiên hàng đầu của tôi. Tôi tập thể dục ba lần một tuần. Tôi cũng tránh chất béo không lành mạnh. Tôi nghĩ cách tiếp cận chu đáo này tốt cho cả sức khỏe thể chất và tinh thần của tôi.', 'PARAGRAPH', 32, 'MEDIUM', topic_hea),
    ('On Thursday, our math class debated a theorem. Our teacher, Mr. Smith, thinks theory is everything. Three of us disagreed. We think practical skills are also important. It was a thoughtful debate.', NULL, '/ɒn ˈθɜːrzdeɪ, aʊər mæθ klɑːs dɪˈbeɪtɪd ə ˈθɪərəm. aʊər ˈtiːtʃər, ˈmɪstər smɪθ, θɪŋks ˈθɪəri ɪz ˈevrɪθɪŋ. θriː əv ʌs ˌdɪsəˈɡriːd. wiː θɪŋk ˈpræktɪkəl skɪlz ɑːr ˈɔːlsəʊ ɪmˈpɔːrtənt. ɪt wəz ə ˈθɔːtfəl dɪˈbeɪt/', 'Vào thứ Năm, lớp toán của chúng tôi đã tranh luận về một định lý. Giáo viên của chúng tôi, ông Smith, nghĩ rằng lý thuyết là tất cả. Ba người chúng tôi không đồng ý. Chúng tôi nghĩ rằng các kỹ năng thực tế cũng quan trọng. Đó là một cuộc tranh luận thấu đáo.', 'PARAGRAPH', 32, 'MEDIUM', topic_sch),
    ('The theater''s thematic through-line, a thoughtful critique of authority, was threaded throughout three acts. Critics praised the author''s thorough and empathetic treatment of a difficult subject.', NULL, '/ðə ˈθɪətərz θiˈmætɪk ˈθruː-laɪn, ə ˈθɔːtfəl krɪˈtiːk əv ɔːˈθɒrəti, wəz ˈθredɪd θruːˈaʊt θriː ækts. ˈkrɪtɪks preɪzd ðiː ˈɔːθərz ˈθʌrəʊ ænd ˌempəˈθetɪk ˈtriːtmənt əv ə ˈdɪfɪkəlt ˈsʌbdʒekt/', 'Chủ đề xuyên suốt của nhà hát, một sự chỉ trích chu đáo về chính quyền, đã được lồng ghép suốt ba hồi. Các nhà phê bình ca ngợi cách xử lý thấu đáo và đồng cảm của tác giả đối với một chủ đề khó.', 'PARAGRAPH', 32, 'HARD', topic_cul),
    ('The student''s mathematics thesis, though theoretically sound, lacked a thorough exploration of its practical applications. The committee threatened to withhold his degree, thinking the research was not substantial enough.', NULL, '/ðə ˈstjuːdənts ˌmæθəˈmætɪks ˈθiːsɪs, ðəʊ θɪəˈretɪkli saʊnd, lækt ə ˈθʌrəʊ ˌekspləˈreɪʃən əv ɪts ˈpræktɪkəl ˌæplɪˈkeɪʃənz. ðə kəˈmɪti ˈθretənd tuː wɪðˈhəʊld hɪz dɪˈɡriː, ˈθɪŋkɪŋ ðə rɪˈsɜːrtʃ wəz nɒt səbˈstænʃəl ɪˈnʌf/', 'Luận án toán học của sinh viên, mặc dù về mặt lý thuyết là hợp lý, nhưng thiếu sự khám phá thấu đáo về các ứng dụng thực tế của nó. Hội đồng đe dọa giữ lại bằng của anh ta, nghĩ rằng nghiên cứu không đủ thực chất.', 'PARAGRAPH', 32, 'HARD', topic_sch);
END $$;

-- === ID 33: /s/ ===
DO $$
DECLARE
    topic_spo INTEGER;
    topic_sho INTEGER;
    topic_sch INTEGER;
BEGIN
    SELECT id INTO topic_spo FROM topics WHERE name = 'Sports' AND type = 'EXERCISE' LIMIT 1;
    SELECT id INTO topic_sho FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
    SELECT id INTO topic_sch FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;

    INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id) VALUES
    -- WORD
    ('see', NULL, '/siː/', 'nhìn', 'WORD', 33, 'EASY', topic_spo),
    ('bus', NULL, '/bʌs/', 'xe buýt', 'WORD', 33, 'EASY', topic_sch),
    ('science', NULL, '/ˈsaɪəns/', 'khoa học', 'WORD', 33, 'MEDIUM', topic_sch),
    ('price', NULL, '/praɪs/', 'giá cả', 'WORD', 33, 'MEDIUM', topic_sho),
    ('success', NULL, '/səkˈses/', 'thành công', 'WORD', 33, 'HARD', topic_spo),
    ('statistics', NULL, '/stəˈtɪstɪks/', 'thống kê', 'WORD', 33, 'HARD', topic_sch),
    -- SENTENCE
    ('I see the sports bus.', NULL, '/aɪ siː ðə spɔːrts bʌs/', 'Tôi thấy chiếc xe buýt thể thao.', 'SENTENCE', 33, 'EASY', topic_spo),
    ('This price is nice.', NULL, '/ðɪs praɪs ɪz naɪs/', 'Giá này tốt.', 'SENTENCE', 33, 'EASY', topic_sho),
    ('Sue sits in the sixth seat.', NULL, '/suː sɪts ɪn ðə sɪksθ siːt/', 'Sue ngồi ở ghế thứ sáu.', 'SENTENCE', 33, 'MEDIUM', topic_sch),
    ('The supermarket has special prices.', NULL, '/ðə ˈsuːpərˌmɑːrkɪt hæz ˈspeʃəl ˈpraɪsɪz/', 'Siêu thị có giá đặc biệt.', 'SENTENCE', 33, 'MEDIUM', topic_sho),
    ('The science student''s success in statistics was surprising.', NULL, '/ðə ˈsaɪəns ˈstjuːdənts səkˈses ɪn stəˈtɪstɪks wəz sərˈpraɪzɪŋ/', 'Thành công của sinh viên khoa học về thống kê thật đáng ngạc nhiên.', 'SENTENCE', 33, 'HARD', topic_sch),
    ('His success in sports seems to stem from his relentless persistence.', NULL, '/hɪz səkˈses ɪn spɔːrts siːmz tuː stem frɒm hɪz rɪˈlentləs pərˈsɪstəns/', 'Thành công của anh ấy trong thể thao dường như bắt nguồn từ sự kiên trì không ngừng của anh ấy.', 'SENTENCE', 33, 'HARD', topic_spo),
    -- PARAGRAPH
    ('I see six students. They are on the bus. The bus is slow. They are going to school. They miss the bus sometimes.', NULL, '/aɪ siː sɪks ˈstjuːdənts. ðeɪ ɑːr ɒn ðə bʌs. ðə bʌs ɪz sləʊ. ðeɪ ɑːr ˈɡəʊɪŋ tuː skuːl. ðeɪ mɪs ðə bʌs ˈsʌmtaɪmz/', 'Tôi thấy sáu học sinh. Họ đang trên xe buýt. Xe buýt chạy chậm. Họ đang đến trường. Đôi khi họ bị lỡ xe buýt.', 'PARAGRAPH', 33, 'EASY', topic_sch),
    ('Sue likes sports. She likes soccer. She plays on Saturdays. She is very fast. She has six soccer shirts.', NULL, '/suː laɪks spɔːrts. ʃiː laɪks ˈsɒkər. ʃiː pleɪz ɒn ˈsætərdeɪz. ʃiː ɪz ˈveri fæst. ʃiː hæz sɪks ˈsɒkər ʃɜːrts/', 'Sue thích thể thao. Cô ấy thích bóng đá. Cô ấy chơi vào các ngày thứ Bảy. Cô ấy rất nhanh. Cô ấy có sáu cái áo bóng đá.', 'PARAGRAPH', 33, 'EASY', topic_spo),
    ('This supermarket''s prices are sometimes excessive. Especially for sports supplements. I''m seriously considering switching stores. I''ll search for sales this Sunday.', NULL, '/ðɪs ˈsuːpərˌmɑːrkɪts ˈpraɪsɪz ɑːr ˈsʌmtaɪmz ɪkˈsesɪv. ɪˈspeʃəli fɔːr spɔːrts ˈsʌpləmənts. aɪm ˈsɪəriəsli kənˈsɪdərɪŋ ˈswɪtʃɪŋ stɔːrz. aɪl sɜːrtʃ fɔːr seɪlz ðɪs ˈsʌndeɪ/', 'Giá của siêu thị này đôi khi quá cao. Đặc biệt là đối với các chất bổ sung thể thao. Tôi đang nghiêm túc xem xét việc chuyển cửa hàng. Tôi sẽ tìm kiếm đợt giảm giá vào Chủ nhật này.', 'PARAGRAPH', 33, 'MEDIUM', topic_sho),
    ('Science students often face immense stress. They have six classes, complex subjects, and incessant assignments. Success seems distant sometimes, but persistence is the key.', NULL, '/ˈsaɪəns ˈstjuːdənts ˈɒfən feɪs ɪˈmens stres. ðeɪ hæv sɪks ˈklɑːsɪz, ˈkɒmpleks ˈsʌbdʒekts, ænd ɪnˈsesənt əˈsaɪnmənts. səkˈses siːmz ˈdɪstənt ˈsʌmtaɪmz, bʌt pərˈsɪstəns ɪz ðə kiː/', 'Sinh viên khoa học thường phải đối mặt với áp lực rất lớn. Họ có sáu lớp học, các môn học phức tạp và các bài tập không ngớt. Thành công đôi khi có vẻ xa vời, nhưng sự kiên trì là chìa khóa.', 'PARAGRAPH', 33, 'MEDIUM', topic_sch),
    ('The incessant sales strategies of superstitious store owners, focusing on symbolic prices and sentimental slogans, seems statistically baseless. Consumers, however, seem susceptible to these psychological tactics.', NULL, '/ðiː ɪnˈsesənt seɪlz ˈstrætədʒiz əv ˌsuːpərˈstɪʃəs stɔːr ˈəʊnərz, ˈfəʊkəsɪŋ ɒn sɪmˈbɒlɪk ˈpraɪsɪz ænd ˌsentɪˈmentəl ˈsləʊɡənz, siːmz stəˈtɪstɪkli ˈbeɪsləs. kənˈsjuːmərz, haʊˈevər, siːm səˈseptəbəl tuː ðiːz ˌsaɪkəˈlɒdʒɪkəl ˈtæktɪks/', 'Các chiến lược bán hàng không ngừng của các chủ cửa hàng mê tín, tập trung vào giá cả tượng trưng và khẩu hiệu tình cảm, dường như không có cơ sở thống kê. Tuy nhiên, người tiêu dùng dường như dễ bị ảnh hưởng bởi các chiến thuật tâm lý này.', 'PARAGRAPH', 33, 'HARD', topic_sho),
    ('The team''s statistical success seems almost suspicious. Several specialists suspect sophisticated sign-stealing systems are in place, a serious accusation that casts a shadow over their recent victories.', NULL, '/ðə tiːmz stəˈtɪstɪkəl səkˈses siːmz ˈɔːlməʊst səˈspɪʃəs. ˈsevrəl ˈspeʃəlɪsts səˈspekt səˈfɪstɪkeɪtɪd ˈsaɪn-stiːlɪŋ ˈsɪstəmz ɑːr ɪn pleɪs, ə ˈsɪəriəs ˌækjuˈzeɪʃən ðæt kɑːsts ə ˈʃædəʊ ˈəʊvər ðeər ˈriːsənt ˈvɪktəriz/', 'Thành công về mặt thống kê của đội dường như gần như đáng ngờ. Một số chuyên gia nghi ngờ có hệ thống đánh cắp dấu hiệu tinh vi, một cáo buộc nghiêm trọng phủ bóng đen lên những chiến thắng gần đây của họ.', 'PARAGRAPH', 33, 'HARD', topic_spo);
END $$;

-- === ID 34: /z/ ===
DO $$
DECLARE
    topic_ani INTEGER;
    topic_hob INTEGER;
    topic_sho INTEGER;
BEGIN
    SELECT id INTO topic_ani FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
    SELECT id INTO topic_hob FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
    SELECT id INTO topic_sho FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;

    INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id) VALUES
    -- WORD
    ('zoo', NULL, '/zuː/', 'sở thú', 'WORD', 34, 'EASY', topic_ani),
    ('lazy', NULL, '/ˈleɪzi/', 'lười biếng', 'WORD', 34, 'EASY', topic_ani),
    ('music', NULL, '/ˈmjuːzɪk/', 'âm nhạc', 'WORD', 34, 'MEDIUM', topic_hob),
    ('prizes', NULL, '/ˈpraɪzɪz/', 'giải thưởng', 'WORD', 34, 'MEDIUM', topic_hob),
    ('jazz', NULL, '/dʒæz/', 'nhạc jazz', 'WORD', 34, 'HARD', topic_hob),
    ('buzz', NULL, '/bʌz/', 'tiếng vù vù', 'WORD', 34, 'HARD', topic_sho),
    -- SENTENCE
    ('The lazy zebra is at the zoo.', NULL, '/ðə ˈleɪzi ˈzebrə ɪz æt ðə zuː/', 'Con ngựa vằn lười biếng ở sở thú.', 'SENTENCE', 34, 'EASY', topic_ani),
    ('I love jazz music.', NULL, '/aɪ lʌv dʒæz ˈmjuːzɪk/', 'Tôi yêu nhạc jazz.', 'SENTENCE', 34, 'EASY', topic_hob),
    ('He has many prizes for his music.', NULL, '/hiː hæz ˈmeni ˈpraɪzɪz fɔːr hɪz ˈmjuːzɪk/', 'Anh ấy có nhiều giải thưởng cho âm nhạc của mình.', 'SENTENCE', 34, 'MEDIUM', topic_hob),
    ('My cousin''s roses are amazing.', NULL, '/maɪ ˈkʌzənz ˈrəʊzɪz ɑːr əˈmeɪzɪŋ/', 'Những bông hồng của anh họ tôi thật tuyệt vời.', 'SENTENCE', 34, 'MEDIUM', topic_ani),
    ('The zealous musician''s jazz improvisations were dazzling.', NULL, '/ðə ˈzeləs mjuˈzɪʃənz dʒæz ˌɪmprəvaɪˈzeɪʃənz wər ˈdæzlɪŋ/', 'Những màn ngẫu hứng jazz của nhạc sĩ nhiệt huyết thật rực rỡ.', 'SENTENCE', 34, 'HARD', topic_hob),
    ('The constant buzz and dazzling lights of the sales floor are mesmerizing.', NULL, '/ðə ˈkɒnstənt bʌz ænd ˈdæzlɪŋ laɪts əv ðə seɪlz flɔːr ɑːr ˈmezməraɪzɪŋ/', 'Tiếng vù vù liên tục và ánh đèn rực rỡ của sàn bán hàng thật mê hoặc.', 'SENTENCE', 34, 'HARD', topic_sho),
    -- PARAGRAPH
    ('Zoe is at the zoo. She sees zebras and lions. The zebras are lazy. The lions are sleeping. Zoe loves the zoo.', NULL, '/ˈzəʊi ɪz æt ðə zuː. ʃiː siːz ˈzebrəz ænd ˈlaɪənz. ðə ˈzebrəz ɑːr ˈleɪzi. ðə ˈlaɪənz ɑːr ˈsliːpɪŋ. ˈzəʊi lʌvz ðə zuː/', 'Zoe ở sở thú. Cô ấy thấy ngựa vằn và sư tử. Những con ngựa vằn lười biếng. Những con sư tử đang ngủ. Zoe yêu sở thú.', 'PARAGRAPH', 34, 'EASY', topic_ani),
    ('My hobby is music. I listen to jazz. I have six jazz CDs. My friend says I am crazy, but I think jazz is amazing.', NULL, '/maɪ ˈhɒbi ɪz ˈmjuːzɪk. aɪ ˈlɪsən tuː dʒæz. aɪ hæv sɪks dʒæz ˌsiːˈdiːz. maɪ frend sez aɪ æm ˈkreɪzi, bʌt aɪ θɪŋk dʒæz ɪz əˈmeɪzɪŋ/', 'Sở thích của tôi là âm nhạc. Tôi nghe nhạc jazz. Tôi có sáu đĩa CD nhạc jazz. Bạn tôi nói tôi bị điên, nhưng tôi nghĩ nhạc jazz thật tuyệt vời.', 'PARAGRAPH', 34, 'EASY', topic_hob),
    ('My cousin, Zach, is a zealous musician. His specialization is jazz. He plays complex pieces with dazzling speed. He has won dozens of prizes and is always busy with his concerts.', NULL, '/maɪ ˈkʌzən, zæk, ɪz ə ˈzeləs mjuˈzɪʃən. hɪz ˌspeʃəlaɪˈzeɪʃən ɪz dʒæz. hiː pleɪz ˈkɒmpleks ˈpiːsɪz wɪð ˈdæzlɪŋ spiːd. hiː hæz wʌn ˈdʌzənz əv ˈpraɪzɪz ænd ɪz ˈɔːlweɪz ˈbɪzi wɪð hɪz ˈkɒnsərts/', 'Anh họ tôi, Zach, là một nhạc sĩ nhiệt huyết. Chuyên môn của anh ấy là nhạc jazz. Anh ấy chơi những bản nhạc phức tạp với tốc độ đáng kinh ngạc. Anh ấy đã giành được hàng chục giải thưởng và luôn bận rộn với các buổi hòa nhạc của mình.', 'PARAGRAPH', 34, 'MEDIUM', topic_hob),
    ('These days, business is crazy. The shopping plaza buzzes with thousands of customers. The prices are rising, but people are still buying. It''s amazing to observe these chaotic sales.', NULL, '/ðiːz deɪz, ˈbɪznəs ɪz ˈkreɪzi. ðə ˈʃɒpɪŋ ˈplɑːzə ˈbʌzɪz wɪð ˈθaʊzəndz əv ˈkʌstəmərz. ðə ˈpraɪsɪz ɑːr ˈraɪzɪŋ, bʌt ˈpiːpəl ɑːr stɪl ˈbaɪɪŋ. ɪts əˈmeɪzɪŋ tuː əbˈzɜːrv ðiːz keɪˈɒtɪk seɪlz/', 'Dạo này, kinh doanh thật điên rồ. Trung tâm mua sắm nhộn nhịp với hàng ngàn khách hàng. Giá cả đang tăng, nhưng mọi người vẫn đang mua. Thật đáng kinh ngạc khi quan sát những đợt bán hàng hỗn loạn này.', 'PARAGRAPH', 34, 'MEDIUM', topic_sho),
    ('Zoos present an ethical puzzle. While they present opportunities for conservation and education, the sight of mesmerizing, exotic animals confined to enclosures, far from their natural zones, is a cause for serious debate.', NULL, '/zuːz prɪˈzent ən ˈeθɪkəl ˈpʌzl. waɪl ðeɪ prɪˈzent ˌɒpərˈtjuːnətiz fɔːr ˌkɒnsərˈveɪʃən ænd ˌedʒuˈkeɪʃən, ðə saɪt əv ˈmezməraɪzɪŋ, ɪɡˈzɒtɪk ˈænɪməlz kənˈfaɪnd tuː ɪnˈkləʊʒərz, fɑːr frɒm ðeər ˈnætʃərəl zəʊnz, ɪz ə kɔːz fɔːr ˈsɪəriəs dɪˈbeɪt/', 'Các sở thú đặt ra một câu đố về đạo đức. Mặc dù chúng mang đến cơ hội bảo tồn và giáo dục, nhưng cảnh tượng những loài động vật kỳ lạ, mê hoặc bị nhốt trong chuồng, xa khu vực tự nhiên của chúng, là nguyên nhân gây tranh cãi nghiêm túc.', 'PARAGRAPH', 34, 'HARD', topic_ani),
    ('The zealous jazz aficionado''s apartment was a dizzying maze of vinyl. His prized possessions were obscure pressings from bygone eras, and he was obsessive about organizing his collection alphabetically.', NULL, '/ðə ˈzeləs dʒæz əˌfɪʃəˈnɑːdəʊz əˈpɑːrtmənt wəz ə ˈdɪziɪŋ meɪz əv ˈvaɪnəl. hɪz praɪzd pəˈzeʃənz wər əbˈskjʊər ˈpresɪŋz frɒm ˈbaɪɡɒn ˈɪərəz, ænd hiː wəz əbˈsesɪv əˈbaʊt ˈɔːrɡənaɪzɪŋ hɪz kəˈlekʃən ˌælfəˈbetɪkli/', 'Căn hộ của người đam mê nhạc jazz cuồng nhiệt là một mê cung đĩa vinyl chóng mặt. Tài sản quý giá của anh là những bản ghi âm không rõ ràng từ các thời đại đã qua, và anh bị ám ảnh bởi việc sắp xếp bộ sưu tập của mình theo thứ tự bảng chữ cái.', 'PARAGRAPH', 34, 'HARD', topic_hob);
END $$;

-- === ID 35: /ʃ/ ===
DO $$
DECLARE
    topic_sho INTEGER;
    topic_food INTEGER;
    topic_job INTEGER;
BEGIN
    SELECT id INTO topic_sho FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
    SELECT id INTO topic_food FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
    SELECT id INTO topic_job FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;

    INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id) VALUES
    -- WORD
    ('shop', NULL, '/ʃɒp/', 'cửa hàng', 'WORD', 35, 'EASY', topic_sho),
    ('fresh', NULL, '/freʃ/', 'tươi', 'WORD', 35, 'EASY', topic_food),
    ('fashion', NULL, '/ˈfæʃn/', 'thời trang', 'WORD', 35, 'MEDIUM', topic_sho),
    ('chef', NULL, '/ʃef/', 'đầu bếp', 'WORD', 35, 'MEDIUM', topic_job),
    ('special', NULL, '/ˈspeʃəl/', 'đặc biệt', 'WORD', 35, 'HARD', topic_food),
    ('shipping', NULL, '/ˈʃɪpɪŋ/', 'vận chuyển', 'WORD', 35, 'HARD', topic_sho),
    -- SENTENCE
    ('She buys shoes at the shop.', NULL, '/ʃiː baɪz ʃuːz æt ðə ʃɒp/', 'Cô ấy mua giày ở cửa hàng.', 'SENTENCE', 35, 'EASY', topic_sho),
    ('I wish I had a fresh fish.', NULL, '/aɪ wɪʃ aɪ hæd ə freʃ fɪʃ/', 'Tôi ước tôi có một con cá tươi.', 'SENTENCE', 35, 'EASY', topic_food),
    ('She is a special chef.', NULL, '/ʃiː ɪz ə ˈspeʃəl ʃef/', 'Cô ấy là một đầu bếp đặc biệt.', 'SENTENCE', 35, 'MEDIUM', topic_job),
    ('The ship is in the ocean.', NULL, '/ðə ʃɪp ɪz ɪn ðiː ˈəʊʃən/', 'Con tàu ở trên đại dương.', 'SENTENCE', 35, 'MEDIUM', topic_sho),
    ('The chef''s special dish is shrimp.', NULL, '/ðə ʃefs ˈspeʃəl dɪʃ ɪz ʃrɪmp/', 'Món ăn đặc biệt của đầu bếp là tôm.', 'SENTENCE', 35, 'HARD', topic_job),
    ('The shipping conditions for the fragile fashion items are crucial.', NULL, '/ðə ˈʃɪpɪŋ kənˈdɪʃənz fɔːr ðə ˈfrædʒaɪl ˈfæʃn ˈaɪtəmz ɑːr ˈkruːʃəl/', 'Điều kiện vận chuyển cho các mặt hàng thời trang dễ vỡ là rất quan trọng.', 'SENTENCE', 35, 'HARD', topic_sho),
    -- PARAGRAPH
    ('I wish to shop for fish. I need fresh fish. This shop has fresh fish. I shall buy shrimp, too. The fish is cheap.', NULL, '/aɪ wɪʃ tuː ʃɒp fɔːr fɪʃ. aɪ niːd freʃ fɪʃ. ðɪs ʃɒp hæz freʃ fɪʃ. aɪ ʃæl baɪ ʃrɪmp, tuː. ðə fɪʃ ɪz tʃiːp/', 'Tôi muốn đi mua cá. Tôi cần cá tươi. Cửa hàng này có cá tươi. Tôi cũng sẽ mua tôm. Cá rẻ.', 'PARAGRAPH', 35, 'EASY', topic_food),
    ('She works in a shop. The shop sells shoes and shirts. She is a cashier. She is very shy. She wishes she had a different job.', NULL, '/ʃiː wɜːrks ɪn ə ʃɒp. ðə ʃɒp selz ʃuːz ænd ʃɜːrts. ʃiː ɪz ə kæˈʃɪər. ʃiː ɪz ˈveri ʃaɪ. ʃiː ˈwɪʃɪz ʃiː hæd ə ˈdɪfrənt dʒɒb/', 'Cô ấy làm việc trong một cửa hàng. Cửa hàng bán giày và áo sơ mi. Cô ấy là nhân viên thu ngân. Cô ấy rất nhút nhát. Cô ấy ước mình có một công việc khác.', 'PARAGRAPH', 35, 'EASY', topic_job),
    ('Sharon is a fashion-conscious shopper. She always checks the special promotions. Today, she is shopping for shoes and a new shirt. She must be sure the shop offers international shipping.', NULL, '/ˈʃærən ɪz ə ˈfæʃən-ˈkɒnʃəs ˈʃɒpər. ʃiː ˈɔːlweɪz tʃeks ðə ˈspeʃəl prəˈməʊʃənz. təˈdeɪ, ʃiː ɪz ˈʃɒpɪŋ fɔːr ʃuːz ænd ə njuː ʃɜːrt. ʃiː məst biː ʃɔːr ðə ʃɒp ˈɒfərz ˌɪntərˈnæʃənəl ˈʃɪpɪŋ/', 'Sharon là một người mua sắm có ý thức về thời trang. Cô luôn kiểm tra các chương trình khuyến mãi đặc biệt. Hôm nay, cô ấy đi mua giày và một chiếc áo sơ mi mới. Cô ấy phải chắc chắn rằng cửa hàng có cung cấp dịch vụ vận chuyển quốc tế.', 'PARAGRAPH', 35, 'MEDIUM', topic_sho),
    ('The chef''s specialty is a fresh shellfish dish. He uses shallots, shrimp, and fresh herbs. The presentation is professional. It''s a shining example of his culinary passion.', NULL, '/ðə ʃefs ˈspeʃəlti ɪz ə freʃ ˈʃelfɪʃ dɪʃ. hiː ˈjuːzɪz ʃəˈlɒts, ʃrɪmp, ænd freʃ hɜːrbz. ðə ˌprezenˈteɪʃən ɪz prəˈfeʃənəl. ɪts ə ˈʃaɪnɪŋ ɪɡˈzæmpəl əv hɪz ˈkʌlɪnəri ˈpæʃən/', 'Món đặc sản của đầu bếp là món hải sản có vỏ tươi. Ông sử dụng hẹ, tôm và các loại thảo mộc tươi. Cách trình bày rất chuyên nghiệp. Đó là một ví dụ rõ nét về niềm đam mê ẩm thực của ông.', 'PARAGRAPH', 35, 'MEDIUM', topic_food),
    ('The chef''s shaky professional reputation stems from a decision to shun fresh, local ingredients. Instead, he shockingly ships in substandard, preserved shellfish, a choice that shows his diminishing passion.', NULL, '/ðə ʃefs ˈʃeɪki prəˈfeʃənəl ˌrepjuˈteɪʃən stemz frɒm ə dɪˈsɪʒən tuː ʃʌn freʃ, ˈləʊkəl ɪnˈɡriːdiənts. ɪnˈsted, hiː ˈʃɒkɪŋli ʃɪps ɪn ˌsʌbˈstændərd, prɪˈzɜːrvd ˈʃelfɪʃ, ə tʃɔɪs ðæt ʃəʊz hɪz dɪˈmɪnɪʃɪŋ ˈpæʃən/', 'Danh tiếng nghề nghiệp lung lay của đầu bếp bắt nguồn từ quyết định xa lánh các nguyên liệu tươi, địa phương. Thay vào đó, ông ta gây sốc khi vận chuyển các loại hải sản có vỏ bảo quản, không đạt tiêu chuẩn, một lựa chọn cho thấy niềm đam mê đang suy giảm của ông.', 'PARAGRAPH', 35, 'HARD', topic_job),
    ('The fashion boutique''s shareholders expressed sharp criticism over the inefficient shipping operations. Their decision to centralize the sheer volume of international shipments has shown itself to be a short-sighted and costly error.', NULL, '/ðə ˈfæʃn buːˈtiːks ˈʃeəˌhəʊldərz ɪkˈsprest ʃɑːrp ˈkrɪtɪsɪzəm ˈəʊvər ðiː ˌɪnɪˈfɪʃənt ˈʃɪpɪŋ ˌɒpəˈreɪʃənz. ðeər dɪˈsɪʒən tuː ˈsentrəlaɪz ðə ʃɪər ˈvɒljuːm əv ˌɪntərˈnæʃənəl ˈʃɪpmənts hæz ʃəʊn ɪtˈself tuː biː ə ʃɔːrt-ˈsaɪtɪd ænd ˈkɒstli ˈerər/', 'Các cổ đông của cửa hàng thời trang đã bày tỏ sự chỉ trích gay gắt về hoạt động vận chuyển không hiệu quả. Quyết định của họ tập trung hóa khối lượng lớn các lô hàng quốc tế đã cho thấy đó là một sai lầm thiển cận và tốn kém.', 'PARAGRAPH', 35, 'HARD', topic_sho);
END $$;

-- === ID 36: /ʒ/ ===
DO $$
DECLARE
    topic_ent INTEGER;
    topic_cul INTEGER;
    topic_fut INTEGER;
BEGIN
    SELECT id INTO topic_ent FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
    SELECT id INTO topic_cul FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;
    SELECT id INTO topic_fut FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;

    INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id) VALUES
    -- WORD
    ('usual', NULL, '/ˈjuːʒuəl/', 'thông thường', 'WORD', 36, 'EASY', topic_ent),
    ('vision', NULL, '/ˈvɪʒən/', 'tầm nhìn', 'WORD', 36, 'EASY', topic_fut),
    ('pleasure', NULL, '/ˈpleʒər/', 'niềm vui', 'WORD', 36, 'MEDIUM', topic_ent),
    ('decision', NULL, '/dɪˈsɪʒən/', 'quyết định', 'WORD', 36, 'MEDIUM', topic_fut),
    ('prestige', NULL, '/preˈstiːʒ/', 'uy tín', 'WORD', 36, 'HARD', topic_cul),
    ('espionage', NULL, '/ˈespiənɑːʒ/', 'gián điệp', 'WORD', 36, 'HARD', topic_ent),
    -- SENTENCE
    ('I watch television. It is usual.', NULL, '/aɪ wɒtʃ ˈtelɪvɪʒən. ɪt ɪz ˈjuːʒuəl/', 'Tôi xem ti vi. Điều đó là bình thường.', 'SENTENCE', 36, 'EASY', topic_ent),
    ('My vision for the future is good.', NULL, '/maɪ ˈvɪʒən fɔːr ðə ˈfjuːtʃər ɪz ɡʊd/', 'Tầm nhìn của tôi cho tương lai là tốt đẹp.', 'SENTENCE', 36, 'EASY', topic_fut),
    ('It is my pleasure to make this decision.', NULL, '/ɪt ɪz maɪ ˈpleʒər tuː meɪk ðɪs dɪˈsɪʒən/', 'Tôi rất vinh dự khi đưa ra quyết định này.', 'SENTENCE', 36, 'MEDIUM', topic_fut),
    ('This unusual visual is a pleasure.', NULL, '/ðɪs ʌnˈjuːʒuəl ˈvɪʒuəl ɪz ə ˈpleʒər/', 'Hình ảnh bất thường này là một niềm vui.', 'SENTENCE', 36, 'MEDIUM', topic_ent),
    ('The decision to feature the espionage film was for prestige.', NULL, '/ðə dɪˈsɪʒən tuː ˈfiːtʃər ðiː ˈespiənɑːʒ fɪlm wəz fɔːr preˈstiːʒ/', 'Quyết định chiếu bộ phim gián điệp là vì uy tín.', 'SENTENCE', 36, 'HARD', topic_ent),
    ('The juxtaposition of beige leisurewear and cultural prestige is a strange vision.', NULL, '/ðə ˌdʒʌkstəpəˈzɪʃən əv beɪʒ ˈleʒəweər ænd ˈkʌltʃərəl preˈstiːʒ ɪz ə streɪndʒ ˈvɪʒən/', 'Sự đối lập giữa trang phục giải trí màu be và uy tín văn hóa là một tầm nhìn kỳ lạ.', 'SENTENCE', 36, 'HARD', topic_cul),
    -- PARAGRAPH
    ('My usual pleasure is television. I watch it every day. My vision is to get a bigger television. That is my future plan.', NULL, '/maɪ ˈjuːʒuəl ˈpleʒər ɪz ˈtelɪvɪʒən. aɪ wɒtʃ ɪt ˈevri deɪ. maɪ ˈvɪʒən ɪz tuː ɡet ə ˈbɪɡər ˈtelɪvɪʒən. ðæt ɪz maɪ ˈfjuːtʃər plæn/', 'Niềm vui thông thường của tôi là tivi. Tôi xem nó mỗi ngày. Tầm nhìn của tôi là có một chiếc tivi lớn hơn. Đó là kế hoạch tương lai của tôi.', 'PARAGRAPH', 36, 'EASY', topic_ent),
    ('My vision for the future is a house. It is not a big decision. It is my usual dream. It gives me pleasure to think about it.', NULL, '/maɪ ˈvɪʒən fɔːr ðə ˈfjuːtʃər ɪz ə haʊs. ɪt ɪz nɒt ə bɪɡ dɪˈsɪʒən. ɪt ɪz maɪ ˈjuːʒuəl driːm. ɪt ɡɪvz miː ˈpleʒər tuː θɪŋk əˈbaʊt ɪt/', 'Tầm nhìn của tôi cho tương lai là một ngôi nhà. Đó không phải là một quyết định lớn. Đó là giấc mơ thường ngày của tôi. Tôi cảm thấy vui khi nghĩ về nó.', 'PARAGRAPH', 36, 'EASY', topic_fut),
    ('My decision to pursue a career in television was unusual. My family had envisioned a future in measure and precision. But the pleasure of creative vision was too strong. I have no regrets about my decision.', NULL, '/maɪ dɪˈsɪʒən tuː pərˈsuː ə kəˈrɪər ɪn ˈtelɪvɪʒən wəz ʌnˈjuːʒuəl. maɪ ˈfæməli hæd ɪnˈvɪʒənd ə ˈfjuːtʃər ɪn ˈmeʒər ænd prɪˈsɪʒən. bʌt ðə ˈpleʒər əv kriˈeɪtɪv ˈvɪʒən wəz tuː strɒŋ. aɪ hæv nəʊ rɪˈɡrets əˈbaʊt maɪ dɪˈsɪʒən/', 'Quyết định theo đuổi sự nghiệp truyền hình của tôi là bất thường. Gia đình tôi đã hình dung một tương lai trong đo lường và chính xác. Nhưng niềm vui của tầm nhìn sáng tạo quá mạnh mẽ. Tôi không hối tiếc về quyết định của mình.', 'PARAGRAPH', 36, 'MEDIUM', topic_fut),
    ('The prestige of the Parisian art scene is usually a pleasure to observe. The collision of visual arts and leisure creates a unique cultural environment. It''s an unusual, but treasured, experience.', NULL, '/ðə preˈstiːʒ əv ðə pəˈrɪziən ɑːrt siːn ɪz ˈjuːʒuəli ə ˈpleʒər tuː əbˈzɜːrv. ðə kəˈlɪʒən əv ˈvɪʒuəl ɑːrts ænd ˈleʒər kriˈeɪts ə juːˈniːk ˈkʌltʃərəl ɪnˈvaɪrənmənt. ɪts ən ʌnˈjuːʒuəl, bʌt ˈtreʒərd, ɪkˈspɪəriəns/', 'Uy tín của nền nghệ thuật Paris thường là một niềm vui để quan sát. Sự va chạm của nghệ thuật thị giác và giải trí tạo ra một môi trường văn hóa độc đáo. Đó là một trải nghiệm bất thường, nhưng quý giá.', 'PARAGRAPH', 36, 'MEDIUM', topic_cul),
    ('The clandestine world of espionage is a collision of prestige and deception. The casual pleasure of a beige coat can conceal a treasure of secrets. This juxtaposition is the genre''s central pleasure.', NULL, '/ðə klænˈdestɪn wɜːrld əv ˈespiənɑːʒ ɪz ə kəˈlɪʒən əv preˈstiːʒ ænd dɪˈsepʃən. ðə ˈkæʒuəl ˈpleʒər əv ə beɪʒ kəʊt kæn kənˈsiːl ə ˈtreʒər əv ˈsiːkrəts. ðɪs ˌdʒʌkstəpəˈzɪʃən ɪz ðə ˈʒɑːnrəz ˈsentrəl ˈpleʒər/', 'Thế giới gián điệp bí mật là sự va chạm giữa uy tín và lừa dối. Niềm vui bình thường của một chiếc áo khoác màu be có thể che giấu một kho báu bí mật. Sự đối lập này là niềm vui trung tâm của thể loại này.', 'PARAGRAPH', 36, 'HARD', topic_ent),
    ('The regime''s vision of cultural prestige was built on delusion and revisionism. They used television and visual media to project an image of leisure and strength, a decision that ultimately led to their corrosion from within.', NULL, '/ðə reɪˈʒiːmz ˈvɪʒən əv ˈkʌltʃərəl preˈstiːʒ wəz bɪlt ɒn dɪˈluːʒən ænd rɪˈvɪʒənɪzəm. ðeɪ juːzd ˈtelɪvɪʒən ænd ˈvɪʒuəl ˈmiːdiə tuː prəˈdʒekt ən ˈɪmɪdʒ əv ˈleʒər ænd streŋθ, ə dɪˈsɪʒən ðæt ˈʌltɪmətli led tuː ðeər kəˈrəʊʒən frɒm wɪðˈɪn/', 'Tầm nhìn của chế độ về uy tín văn hóa được xây dựng trên ảo tưởng và chủ nghĩa xét lại. Họ đã sử dụng truyền hình và phương tiện truyền thông thị giác để trình chiếu hình ảnh giải trí và sức mạnh, một quyết định cuối cùng đã dẫn đến sự xói mòn của họ từ bên trong.', 'PARAGRAPH', 36, 'HARD', topic_cul);
END $$;

-- === ID 37: /m/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('me', NULL, '/miː/', 'tôi', 'WORD', 37, 'EASY', topic_id),
('mom', NULL, '/mɒm/', 'mẹ', 'WORD', 37, 'EASY', topic_id),
('name', NULL, '/neɪm/', 'tên', 'WORD', 37, 'MEDIUM', topic_id),
('family', NULL, '/ˈfæməli/', 'gia đình', 'WORD', 37, 'MEDIUM', topic_id),
('member', NULL, '/ˈmembər/', 'thành viên', 'WORD', 37, 'HARD', topic_id),
('memory', NULL, '/ˈmeməri/', 'kỷ niệm', 'WORD', 37, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('Give me some milk.', NULL, '/ɡɪv miː səm mɪlk./', 'Đưa tôi một ít sữa.', 'SENTENCE', 37, 'EASY', topic_id),
('My mom is making jam.', NULL, '/maɪ mɒm ɪz ˈmeɪkɪŋ dʒæm./', 'Mẹ tôi đang làm mứt.', 'SENTENCE', 37, 'EASY', topic_id),
('This meal is amazing.', NULL, '/ðɪs miːl ɪz əˈmeɪzɪŋ./', 'Bữa ăn này thật tuyệt.', 'SENTENCE', 37, 'MEDIUM', topic_id),
('Remember to buy more meat.', NULL, '/rɪˈmembər tuː baɪ mɔːr miːt./', 'Nhớ mua thêm thịt.', 'SENTENCE', 37, 'MEDIUM', topic_id),
('Some mushrooms are immensely flavorful.', NULL, '/səm ˈmʌʃrʊmz ɑːr ɪˈmensli ˈfleɪvərfəl./', 'Một số loại nấm có hương vị vô cùng đậm đà.', 'SENTENCE', 37, 'HARD', topic_id),
('He recommended the most amazing meal from the menu.', NULL, '/hiː ˌrekəˈmendɪd ðə məʊst əˈmeɪzɪŋ miːl frɒm ðə ˈmenjuː./', 'Anh ấy đã giới thiệu bữa ăn tuyệt vời nhất trong thực đơn.', 'SENTENCE', 37, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('My name is Sam. I am a farmer. I have many animals.', NULL, '/maɪ neɪm ɪz sæm. aɪ æm ə ˈfɑːrmər. aɪ hæv ˈmeni ˈænɪməlz./', 'Tên tôi là Sam. Tôi là một nông dân. Tôi có nhiều động vật.', 'PARAGRAPH', 37, 'EASY', topic_id),
('My mom is a manager. She works from home. She has many meetings.', NULL, '/maɪ mɒm ɪz ə ˈmænɪdʒər. ʃiː wɜːrks frɒm həʊm. ʃiː hæz ˈmeni ˈmiːtɪŋz./', 'Mẹ tôi là một quản lý. Bà ấy làm việc tại nhà. Bà ấy có nhiều cuộc họp.', 'PARAGRAPH', 37, 'EASY', topic_id),
('Many team members seem motivated. Management promised more bonuses. This summer, my team will aim for amazing results.', NULL, '/ˈmeni tiːm ˈmembərz siːm ˈməʊtɪveɪtɪd. ˈmænɪdʒmənt ˈprɒmɪst mɔːr ˈbəʊnəsɪz. ðɪs ˈsʌmər, maɪ tiːm wɪl eɪm fɔːr əˈmeɪzɪŋ rɪˈzʌlts./', 'Nhiều thành viên trong nhóm có vẻ có động lực. Ban quản lý đã hứa thêm nhiều tiền thưởng. Mùa hè này, nhóm của tôi sẽ nhắm đến kết quả tuyệt vời.', 'PARAGRAPH', 37, 'MEDIUM', topic_id),
('My primary motivation for moving companies was the commute. I remember spending many hours in traffic. My new employment is much more manageable.', NULL, '/maɪ ˈpraɪməri ˌməʊtɪˈveɪʃən fɔːr ˈmuːvɪŋ ˈkʌmpəniz wɒz ðə kəˈmjuːt. aɪ rɪˈmembər ˈspendɪŋ ˈmeni aʊərz ɪn ˈtræfɪk. maɪ njuː ɪmˈplɔɪmənt ɪz mʌtʃ mɔːr ˈmænɪdʒəbəl./', 'Động lực chính của tôi để chuyển công ty là việc đi lại. Tôi nhớ đã dành nhiều giờ kẹt xe. Công việc mới của tôi dễ quản lý hơn nhiều.', 'PARAGRAPH', 37, 'MEDIUM', topic_id),
('Many ambitious managers aim for immense accomplishments. They meticulously map out strategies, mentoring team members to maximize performance and meet demanding milestones.', NULL, '/ˈmeni æmˈbɪʃəs ˈmænɪdʒərz eɪm fɔːr ɪˈmens əˈkʌmplɪʃmənts. ðeɪ mɪˈtɪkjələsli mæp aʊt ˈstrætədʒiz, ˈmentɔːrɪŋ tiːm ˈmembərz tuː ˈmæksɪmaɪz pərˈfɔːrməns ænd miːt dɪˈmɑːndɪŋ ˈmaɪlstəʊnz./', 'Nhiều nhà quản lý tham vọng nhắm đến những thành tựu to lớn. Họ vạch ra chiến lược một cách tỉ mỉ, cố vấn cho các thành viên trong nhóm để tối đa hóa hiệu suất và đạt được các mốc quan trọng đầy yêu cầu.', 'PARAGRAPH', 37, 'HARD', topic_id),
('The committee members commemorated the momentous achievement. Management emphasized the immense importance of teamwork and communication in overcoming seemingly insurmountable problems.', NULL, '/ðə kəˈmɪti ˈmembərz kəˈmeməreɪtɪd ðə məʊˈmentəs əˈtʃiːvmənt. ˈmænɪdʒmənt ˈemfəsaɪzd ði ɪˈmens ɪmˈpɔːrtəns ɒv ˈtiːmwɜːrk ænd kəˌmjuːnɪˈkeɪʃən ɪn ˌəʊvərˈkʌmɪŋ ˈsiːmɪŋli ˌɪnsərˈmaʊntəbəl ˈprɒbləmz./', 'Các thành viên ủy ban đã kỷ niệm thành tựu quan trọng. Ban quản lý nhấn mạnh tầm quan trọng to lớn của tinh thần đồng đội và giao tiếp trong việc vượt qua các vấn đề dường như không thể vượt qua.', 'PARAGRAPH', 37, 'HARD', topic_id);
END $$;

-- === ID 38: /n/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'News and Media' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('news', NULL, '/njuːz/', 'tin tức', 'WORD', 38, 'EASY', topic_id),
('on', NULL, '/ɒn/', 'trên', 'WORD', 38, 'EASY', topic_id),
('online', NULL, '/ˈɒnlaɪn/', 'trực tuyến', 'WORD', 38, 'MEDIUM', topic_id),
('opinion', NULL, '/əˈpɪnjən/', 'ý kiến', 'WORD', 38, 'MEDIUM', topic_id),
('information', NULL, '/ˌɪnfərˈmeɪʃən/', 'thông tin', 'WORD', 38, 'HARD', topic_id),
('unintentional', NULL, '/ˌʌnɪnˈtenʃənəl/', 'không cố ý', 'WORD', 38, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I have a new pen.', NULL, '/aɪ hæv ə njuː pen./', 'Tôi có một cây bút mới.', 'SENTENCE', 38, 'EASY', topic_id),
('He needs nine notebooks.', NULL, '/hiː niːdz naɪn ˈnəʊtbʊks./', 'Anh ấy cần chín quyển vở.', 'SENTENCE', 38, 'EASY', topic_id),
('No one knows the answer.', NULL, '/nəʊ wʌn nəʊz ðiː ˈɑːnsər./', 'Không ai biết câu trả lời.', 'SENTENCE', 38, 'MEDIUM', topic_id),
('Can you explain this again?', NULL, '/kæn juː ɪkˈspleɪn ðɪs əˈɡen?/', 'Bạn có thể giải thích lại điều này không?', 'SENTENCE', 38, 'MEDIUM', topic_id),
('The examination requires intense concentration.', NULL, '/ðiː ɪɡˌzæmɪˈneɪʃən rɪˈkwaɪərz ɪnˈtens ˌkɒnsənˈtreɪʃən./', 'Kỳ thi đòi hỏi sự tập trung cao độ.', 'SENTENCE', 38, 'HARD', topic_id),
('His unconventional presentation impressed many examiners.', NULL, '/hɪz ˌʌnkənˈvenʃənəl ˌprezənˈteɪʃən ɪmˈprest ˈmeni ɪɡˈzæmɪnərz./', 'Bài thuyết trình độc đáo của anh ấy đã gây ấn tượng với nhiều giám khảo.', 'SENTENCE', 38, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I plan to run. I will run in the sun. It is fun.', NULL, '/aɪ plæn tuː rʌn. aɪ wɪl rʌn ɪn ðə sʌn. ɪt ɪz fʌn./', 'Tôi dự định chạy. Tôi sẽ chạy dưới nắng. Thật là vui.', 'PARAGRAPH', 38, 'EASY', topic_id),
('Next month, I want a new phone. I need one. My old one is not fun.', NULL, '/nekst mʌnθ, aɪ wɒnt ə njuː fəʊn. aɪ niːd wʌn. maɪ əʊld wʌn ɪz nɒt fʌn./', 'Tháng tới, tôi muốn một chiếc điện thoại mới. Tôi cần một cái. Cái cũ của tôi không còn vui nữa.', 'PARAGRAPH', 38, 'EASY', topic_id),
('Next year, Anna plans to learn a new language. She thinks learning Spanish online is a fine plan. She can connect with many new friends.', NULL, '/nekst jɪər, ˈænə plænz tuː lɜːrn ə njuː ˈlæŋɡwɪdʒ. ʃiː θɪŋks ˈlɜːrnɪŋ ˈspænɪʃ ˈɒnlaɪn ɪz ə faɪn plæn. ʃiː kæn kəˈnekt wɪð ˈmeni njuː frendz./', 'Năm tới, Anna dự định học một ngôn ngữ mới. Cô ấy nghĩ học tiếng Tây Ban Nha trực tuyến là một kế hoạch tốt. Cô ấy có thể kết nối với nhiều bạn mới.', 'PARAGRAPH', 38, 'MEDIUM', topic_id),
('Ben has no intention of remaining in his current position. He mentioned planning an unconventional career change. He wants to find new inspiration.', NULL, '/ben hæz nəʊ ɪnˈtenʃən ɒv rɪˈmeɪnɪŋ ɪn hɪz ˈkʌrənt pəˈzɪʃən. hiː ˈmenʃənd ˈplænɪŋ ən ˌʌnkənˈvenʃənəl kəˈrɪər tʃeɪndʒ. hiː wɒnts tuː faɪnd njuː ˌɪnspɪˈreɪʃən./', 'Ben không có ý định ở lại vị trí hiện tại. Anh ấy đã đề cập đến việc lên kế hoạch cho một sự thay đổi nghề nghiệp độc đáo. Anh ấy muốn tìm nguồn cảm hứng mới.', 'PARAGRAPH', 38, 'MEDIUM', topic_id),
('Many financial planners mentioned the non-negotiable need for continuous innovation. Planning for the long term involves anticipating numerous unforeseen contingencies.', NULL, '/ˈmeni faɪˈnænʃəl ˈplænərz ˈmenʃənd ðə nɒn-nɪˈɡəʊʃiəbəl niːd fɔːr kənˈtɪnjuəs ˌɪnəʊˈveɪʃən. ˈplænɪŋ fɔːr ðə lɒŋ tɜːrm ɪnˈvɒlvz ænˈtɪsɪpeɪtɪŋ ˈnjuːmərəs ˌʌnfɔːrˈsiːn kənˈtɪndʒənsiz./', 'Nhiều nhà hoạch định tài chính đã đề cập đến nhu cầu không thể thương lượng về đổi mới liên tục. Lập kế hoạch cho dài hạn bao gồm việc lường trước nhiều tình huống bất ngờ không lường trước được.', 'PARAGRAPH', 38, 'HARD', topic_id),
('The superintendent announced an unconventional plan, mentioning the complete termination of numerous inefficient operations. This monumental decision stunned everyone.', NULL, '/ðə ˌsuːpərɪnˈtendənt əˈnaʊnst ən ˌʌnkənˈvenʃənəl plæn, ˈmenʃənɪŋ ðə kəmˈpliːt ˌtɜːrmɪˈneɪʃən ɒv ˈnjuːmərəs ˌɪnɪˈfɪʃənt ˌɒpəˈreɪʃənz. ðɪs ˌmɒnjuˈmentəl dɪˈsɪʒən stʌnd ˈevriwʌn./', 'Giám đốc đã công bố một kế hoạch độc đáo, đề cập đến việc chấm dứt hoàn toàn nhiều hoạt động không hiệu quả. Quyết định mang tính kỷ niệm này đã làm mọi người choáng váng.', 'PARAGRAPH', 38, 'HARD', topic_id);
END $$;

-- === ID 39: /ŋ/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('sing', NULL, '/sɪŋ/', 'hát', 'WORD', 39, 'EASY', topic_id),
('song', NULL, '/sɒŋ/', 'bài hát', 'WORD', 39, 'EASY', topic_id),
('long', NULL, '/lɒŋ/', 'dài', 'WORD', 39, 'MEDIUM', topic_id),
('singer', NULL, '/ˈsɪŋər/', 'ca sĩ', 'WORD', 39, 'MEDIUM', topic_id),
('bringing', NULL, '/ˈbrɪŋɪŋ/', 'mang đến', 'WORD', 39, 'HARD', topic_id),
('captivating', NULL, '/ˈkæptɪveɪtɪŋ/', 'lôi cuốn', 'WORD', 39, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I love to sing.', NULL, '/aɪ lʌv tuː sɪŋ./', 'Tôi thích hát.', 'SENTENCE', 39, 'EASY', topic_id),
('He is drawing something.', NULL, '/hiː ɪz ˈdrɔːɪŋ ˈsʌmθɪŋ./', 'Anh ấy đang vẽ gì đó.', 'SENTENCE', 39, 'EASY', topic_id),
('Singing brings me joy.', NULL, '/ˈsɪŋɪŋ brɪŋz miː dʒɔɪ./', 'Ca hát mang lại cho tôi niềm vui.', 'SENTENCE', 39, 'MEDIUM', topic_id),
('She is learning a long song.', NULL, '/ʃiː ɪz ˈlɜːrnɪŋ ə lɒŋ sɒŋ./', 'Cô ấy đang học một bài hát dài.', 'SENTENCE', 39, 'MEDIUM', topic_id),
('Thinking long-term, mastering this is challenging.', NULL, '/ˈθɪŋkɪŋ lɒŋ-tɜːrm, ˈmɑːstərɪŋ ðɪs ɪz ˈtʃælɪndʒɪŋ./', 'Nghĩ về lâu dài, việc làm chủ điều này thật thách thức.', 'SENTENCE', 39, 'HARD', topic_id),
('Engaging in challenging hobbies is incredibly rewarding.', NULL, '/ɪnˈɡeɪdʒɪŋ ɪn ˈtʃælɪndʒɪŋ ˈhɒbiz ɪz ɪnˈkredɪbli rɪˈwɔːrdɪŋ./', 'Tham gia vào các sở thích đầy thử thách là vô cùng đáng giá.', 'SENTENCE', 39, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Sports' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I am running. He is jumping. We are having fun.', NULL, '/aɪ æm ˈrʌnɪŋ. hiː ɪz ˈdʒʌmpɪŋ. wiː ɑːr ˈhævɪŋ fʌn./', 'Tôi đang chạy. Anh ấy đang nhảy. Chúng tôi đang vui vẻ.', 'PARAGRAPH', 39, 'EASY', topic_id),
('The king is strong. He is winning the long game. The crowd is singing.', NULL, '/ðə kɪŋ ɪz strɒŋ. hiː ɪz ˈwɪnɪŋ ðə lɒŋ ɡeɪm. ðə kraʊd ɪz ˈsɪŋɪŋ./', 'Nhà vua rất mạnh. Ông ấy đang thắng trận đấu dài. Đám đông đang hát.', 'PARAGRAPH', 39, 'EASY', topic_id),
('Running long distances is challenging. It requires strong lungs and amazing timing. I am practicing every single morning.', NULL, '/ˈrʌnɪŋ lɒŋ ˈdɪstənsɪz ɪz ˈtʃælɪndʒɪŋ. ɪt rɪˈkwaɪərz strɒŋ lʌŋz ænd əˈmeɪzɪŋ ˈtaɪmɪŋ. aɪ æm ˈpræktɪsɪŋ ˈevri ˈsɪŋɡəl ˈmɔːrnɪŋ./', 'Chạy đường dài rất thử thách. Nó đòi hỏi lá phổi khỏe và căn thời gian tuyệt vời. Tôi đang luyện tập mỗi sáng.', 'PARAGRAPH', 39, 'MEDIUM', topic_id),
('The young athlete is training for a boxing match. He is practicing hitting the punching bag. His strength is growing.', NULL, '/ðə jʌŋ ˈæθliːt ɪz ˈtreɪnɪŋ fɔːr ə ˈbɒksɪŋ mætʃ. hiː ɪz ˈpræktɪsɪŋ ˈhɪtɪŋ ðə ˈpʌntʃɪŋ bæɡ. hɪz streŋθ ɪz ˈɡrəʊɪŋ./', 'Vận động viên trẻ đang tập luyện cho một trận đấu boxing. Anh ấy đang luyện đấm bao cát. Sức mạnh của anh ấy đang tăng lên.', 'PARAGRAPH', 39, 'MEDIUM', topic_id),
('During the thrilling final, the singing of the fans was deafening. The winning team, feeling overwhelming joy, ran a victory lap, thanking everyone.', NULL, '/ˈdjʊərɪŋ ðə ˈθrɪlɪŋ ˈfaɪnəl, ðə ˈsɪŋɪŋ ɒv ðə fænz wɒz ˈdefənɪŋ. ðə ˈwɪnɪŋ tiːm, ˈfiːlɪŋ ˌəʊvərˈwelmɪŋ dʒɔɪ, ræn ə ˈvɪktəri læp, ˈθæŋkɪŋ ˈevriwʌn./', 'Trong suốt trận chung kết gay cấn, tiếng hát của người hâm mộ thật chói tai. Đội chiến thắng, cảm thấy vui sướng tột độ, đã chạy một vòng chiến thắng, cảm ơn tất cả mọi người.', 'PARAGRAPH', 39, 'HARD', topic_id),
('Anything involving such grueling training requires unwavering dedication. The young champion’s training regimen, lasting for months, is yielding outstanding results.', NULL, '/ˈeniθɪŋ ɪnˈvɒlvɪŋ sʌtʃ ˈɡruːəlɪŋ ˈtreɪnɪŋ rɪˈkwaɪərz ʌnˈweɪvərɪŋ ˌdedɪˈkeɪʃən. ðə jʌŋ ˈtʃæmpiənz ˈtreɪnɪŋ ˈreɪʒiːm, ˈlɑːstɪŋ fɔːr mʌnθs, ɪz ˈjiːldɪŋ ˌaʊtˈstændɪŋ rɪˈzʌlts./', 'Bất cứ điều gì liên quan đến việc đào tạo mệt mỏi như vậy đều đòi hỏi sự cống hiến không ngừng. Chế độ luyện tập của nhà vô địch trẻ, kéo dài hàng tháng, đang mang lại kết quả vượt trội.', 'PARAGRAPH', 39, 'HARD', topic_id);
END $$;

-- === ID 40: /h/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Holidays' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('hat', NULL, '/hæt/', 'mũ', 'WORD', 40, 'EASY', topic_id),
('hot', NULL, '/hɒt/', 'nóng', 'WORD', 40, 'EASY', topic_id),
('happy', NULL, '/ˈhæpi/', 'hạnh phúc', 'WORD', 40, 'MEDIUM', topic_id),
('hotel', NULL, '/həʊˈtel/', 'khách sạn', 'WORD', 40, 'MEDIUM', topic_id),
('hospitable', NULL, '/hɒˈspɪtəbəl/', 'hiếu khách', 'WORD', 40, 'HARD', topic_id),
('hinterland', NULL, '/ˈhɪntərlænd/', 'vùng nội địa', 'WORD', 40, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('He has a bad head.', NULL, '/hiː hæz ə bæd hed./', 'Anh ấy bị đau đầu.', 'SENTENCE', 40, 'EASY', topic_id),
('How is your health?', NULL, '/haʊ ɪz jɔːr helθ?/', 'Sức khỏe của bạn thế nào?', 'SENTENCE', 40, 'EASY', topic_id),
('He hurt his hand.', NULL, '/hiː hɜːrt hɪz hænd./', 'Anh ấy bị đau tay.', 'SENTENCE', 40, 'MEDIUM', topic_id),
('Health is happiness.', NULL, '/helθ ɪz ˈhæpinəs./', 'Sức khỏe là hạnh phúc.', 'SENTENCE', 40, 'MEDIUM', topic_id),
('He has a history of hypertension.', NULL, '/hiː hæz ə ˈhɪstəri ɒv ˌhaɪpərˈtenʃən./', 'Anh ấy có tiền sử cao huyết áp.', 'SENTENCE', 40, 'HARD', topic_id),
('Healthy habits perhaps help halt hereditary health problems.', NULL, '/ˈhelθi ˈhæbɪts pərˈhæps help hɔːlt həˈredɪtəri helθ ˈprɒbləmz./', 'Các thói quen lành mạnh có lẽ giúp ngăn chặn các vấn đề sức khỏe di truyền.', 'SENTENCE', 40, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('He helps at home. He is happy. He has a hot meal.', NULL, '/hiː helps æt həʊm. hiː ɪz ˈhæpi. hiː hæz ə hɒt miːl./', 'Anh ấy giúp đỡ ở nhà. Anh ấy hạnh phúc. Anh ấy có một bữa ăn nóng.', 'PARAGRAPH', 40, 'EASY', topic_id),
('I have a big house. I am happy at home. I help my husband.', NULL, '/aɪ hæv ə bɪɡ haʊs. aɪ æm ˈhæpi æt həʊm. aɪ help maɪ ˈhʌzbənd./', 'Tôi có một ngôi nhà lớn. Tôi hạnh phúc ở nhà. Tôi giúp chồng tôi.', 'PARAGRAPH', 40, 'EASY', topic_id),
('Harry has a hectic schedule. He has to hurry to get home. He helps his children with their homework. He is a happy husband.', NULL, '/ˈhæri hæz ə ˈhektɪk ˈʃedjuːl. hiː hæz tuː ˈhʌri tuː ɡet həʊm. hiː helps hɪz ˈtʃɪldrən wɪð ðeər ˈhəʊmwɜːrk. hiː ɪz ə ˈhæpi ˈhʌzbənd./', 'Harry có một lịch trình bận rộn. Anh ấy phải vội về nhà. Anh ấy giúp con mình làm bài tập về nhà. Anh ấy là một người chồng hạnh phúc.', 'PARAGRAPH', 40, 'MEDIUM', topic_id),
('Hannah hates housework. However, she has to help. Her whole house is a huge mess. She hopes to have it clean within the hour.', NULL, '/ˈhænə heɪts ˈhaʊswɜːrk. haʊˈevər, ʃiː hæz tuː help. hɜːr həʊl haʊs ɪz ə hjuːdʒ mes. ʃiː həʊps tuː hæv ɪt kliːn wɪðˈɪn ðiː aʊər./', 'Hannah ghét việc nhà. Tuy nhiên, cô ấy phải giúp đỡ. Toàn bộ ngôi nhà của cô ấy là một mớ hỗn độn lớn. Cô ấy hy vọng sẽ dọn dẹp sạch sẽ trong vòng một giờ.', 'PARAGRAPH', 40, 'MEDIUM', topic_id),
('Perhaps his haphazard approach to his household responsibilities explains the chaos. He himself, however, hypotheses that his hectic schedule is the hindrance.', NULL, '/pərˈhæps hɪz hæpˈhæzərd əˈprəʊtʃ tuː hɪz ˈhaʊshəʊld rɪˌspɒnsəˈbɪlɪtiz ɪkˈspleɪnz ðə ˈkeɪɒs. hiː hɪmˈself, haʊˈevər, haɪˈpɒθɪsaɪzɪz ðæt hɪz ˈhektɪk ˈʃedjuːl ɪz ðə ˈhɪndrəns./', 'Có lẽ cách tiếp cận bừa bãi của anh ấy đối với trách nhiệm gia đình giải thích cho sự hỗn loạn. Tuy nhiên, bản thân anh ấy lại giả thuyết rằng lịch trình bận rộn của mình là trở ngại.', 'PARAGRAPH', 40, 'HARD', topic_id),
('Helen''s husband, a historian, helps her wholeheartedly. His helpful habits have, however, hardly shielded him from her high expectations regarding household hygiene.', NULL, '/ˈhelənz ˈhʌzbənd, ə hɪˈstɔːriən, helps hɜːr ˌhəʊlˈhɑːrtɪdli. hɪz ˈhelpfəl ˈhæbɪts hæv, haʊˈevər, ˈhɑːrdli ˈʃiːldɪd hɪm frɒm hɜːr haɪ ˌekspekˈteɪʃənz rɪˈɡɑːrdɪŋ ˈhaʊshəʊld ˈhaɪdʒiːn./', 'Chồng của Helen, một nhà sử học, giúp đỡ cô hết lòng. Tuy nhiên, những thói quen hay giúp đỡ của anh ấy hầu như không che chắn được anh ấy khỏi những kỳ vọng cao của cô ấy về vệ sinh gia đình.', 'PARAGRAPH', 40, 'HARD', topic_id);
END $$;

-- === ID 41: /l/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('learn', NULL, '/lɜːrn/', 'học', 'WORD', 41, 'EASY', topic_id),
('like', NULL, '/laɪk/', 'thích', 'WORD', 41, 'EASY', topic_id),
('lesson', NULL, '/ˈlesən/', 'bài học', 'WORD', 41, 'MEDIUM', topic_id),
('library', NULL, '/ˈlaɪbrəri/', 'thư viện', 'WORD', 41, 'MEDIUM', topic_id),
('literature', NULL, '/ˈlɪtərətʃər/', 'văn học', 'WORD', 41, 'HARD', topic_id),
('collaboration', NULL, '/kəˌlæbəˈreɪʃən/', 'sự hợp tác', 'WORD', 41, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I like local food.', NULL, '/aɪ laɪk ˈləʊkəl fuːd./', 'Tôi thích đồ ăn địa phương.', 'SENTENCE', 41, 'EASY', topic_id),
('Learn the local laws.', NULL, '/lɜːrn ðə ˈləʊkəl lɔːz./', 'Học luật địa phương.', 'SENTENCE', 41, 'EASY', topic_id),
('Language is linked to culture.', NULL, '/ˈlæŋɡwɪdʒ ɪz lɪŋkt tuː ˈkʌltʃər./', 'Ngôn ngữ liên kết với văn hóa.', 'SENTENCE', 41, 'MEDIUM', topic_id),
('They sell lovely local crafts.', NULL, '/ðeɪ sel ˈlʌvli ˈləʊkəl krɑːfts./', 'Họ bán đồ thủ công địa phương đáng yêu.', 'SENTENCE', 41, 'MEDIUM', topic_id),
('Local folklore tells compelling legends.', NULL, '/ˈləʊkəl ˈfəʊklɔːr telz kəmˈpelɪŋ ˈledʒəndz./', 'Văn hóa dân gian địa phương kể những truyền thuyết hấp dẫn.', 'SENTENCE', 41, 'HARD', topic_id),
('Globalization presents challenges to cultural locality.', NULL, '/ˌɡləʊbəlaɪˈzeɪʃən prɪˈzents ˈtʃælɪndʒɪz tuː ˈkʌltʃərəl ləʊˈkælɪti./', 'Toàn cầu hóa mang đến những thách thức cho địa phương văn hóa.', 'SENTENCE', 41, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I will fly. I will fly to London. I love London.', NULL, '/aɪ wɪl flaɪ. aɪ wɪl flaɪ tuː ˈlʌndən. aɪ lʌv ˈlʌndən./', 'Tôi sẽ bay. Tôi sẽ bay đến London. Tôi yêu London.', 'PARAGRAPH', 41, 'EASY', topic_id),
('Lily likes to travel. She will fly on a plane. She feels lucky.', NULL, '/ˈlɪli laɪks tuː ˈtrævəl. ʃiː wɪl flaɪ ɒn ə pleɪn. ʃiː fiːlz ˈlʌki./', 'Lily thích đi du lịch. Cô ấy sẽ bay trên máy bay. Cô ấy cảm thấy may mắn.', 'PARAGRAPH', 41, 'EASY', topic_id),
('Last July, I traveled to Italy. I loved the local lifestyle. People were lovely and the food felt like a celebration.', NULL, '/lɑːst dʒuːˈlaɪ, aɪ ˈtrævəld tuː ˈɪtəli. aɪ lʌvd ðə ˈləʊkəl ˈlaɪfstaɪl. ˈpiːpəl wər ˈlʌvli ænd ðə fuːd felt laɪk ə ˌselɪˈbreɪʃən./', 'Tháng bảy năm ngoái, tôi đã đi du lịch đến Ý. Tôi yêu lối sống địa phương. Mọi người thật đáng yêu và đồ ăn giống như một lễ kỷ niệm.', 'PARAGRAPH', 41, 'MEDIUM', topic_id),
('I believe locally-led tours are valuable. They allow you to learn about the culture. I will likely look for one on my next holiday.', NULL, '/aɪ bɪˈliːv ˈləʊkəli-led tʊərz ɑːr ˈvæljuəbəl. ðeɪ əˈlaʊ juː tuː lɜːrn əˈbaʊt ðə ˈkʌltʃər. aɪ wɪl ˈlaɪkli lʊk fɔːr wʌn ɒn maɪ nekst ˈhɒlədeɪ./', 'Tôi tin rằng các tour du lịch do địa phương dẫn dắt rất có giá trị. Chúng cho phép bạn tìm hiểu về văn hóa. Tôi có thể sẽ tìm một tour như vậy vào kỳ nghỉ tới.', 'PARAGRAPH', 41, 'MEDIUM', topic_id),
('The colossal challenge of long-haul travel is alleviating jet lag. Lately, I''ve followed scholarly articles suggesting melatonin supplements, but the results are negligible.', NULL, '/ðə kəˈlɒsəl ˈtʃælɪndʒ ɒv lɒŋ-hɔːl ˈtrævəl ɪz əˈliːvieɪtɪŋ ˈdʒet læɡ. ˈleɪtli, aɪv ˈfɒləʊd ˈskɒlərli ˈɑːrtɪkəlz səgˈdʒestɪŋ ˌmeləˈtəʊnɪn ˈsʌplɪmənts, bʌt ðə rɪˈzʌlts ɑːr ˈneɡlɪdʒəbəl./', 'Thách thức lớn của du lịch đường dài là giảm bớt hội chứng mệt mỏi sau chuyến bay. Gần đây, tôi đã theo dõi các bài báo học thuật đề xuất bổ sung melatonin, nhưng kết quả không đáng kể.', 'PARAGRAPH', 41, 'HARD', topic_id),
('Locals illustratively explained the complex political landscape. It illuminated the cultural subtleties I''d failed to grasp simply from preliminary reading.', NULL, '/ˈləʊkəlz ɪˈlʌstrətɪvli ɪkˈspleɪnd ðə ˈkɒmpleks pəˈlɪtɪkəl ˈlændskeɪp. ɪt ɪˈluːmɪneɪtɪd ðə ˈkʌltʃərəl ˈsʌtəltiz aɪd feɪld tuː ɡrɑːsp ˈsɪmpli frɒm prɪˈlɪmɪnəri ˈriːdɪŋ./', 'Người dân địa phương đã giải thích một cách minh họa về bối cảnh chính trị phức tạp. Điều đó làm sáng tỏ những nét tinh tế văn hóa mà tôi đã không thể nắm bắt được chỉ từ việc đọc sơ bộ.', 'PARAGRAPH', 41, 'HARD', topic_id);
END $$;

-- === ID 42: /r/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Transportation' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('car', NULL, '/kɑːr/', 'xe hơi', 'WORD', 42, 'EASY', topic_id),
('red', NULL, '/red/', 'màu đỏ', 'WORD', 42, 'EASY', topic_id),
('road', NULL, '/rəʊd/', 'con đường', 'WORD', 42, 'MEDIUM', topic_id),
('train', NULL, '/treɪn/', 'tàu hỏa', 'WORD', 42, 'MEDIUM', topic_id),
('traffic', NULL, '/ˈtræfɪk/', 'giao thông', 'WORD', 42, 'HARD', topic_id),
('infrastructure', NULL, '/ˈɪnfrəˌstrʌktʃər/', 'cơ sở hạ tầng', 'WORD', 42, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('He is a driver.', NULL, '/hiː ɪz ə ˈdraɪvər./', 'Anh ấy là tài xế.', 'SENTENCE', 42, 'EASY', topic_id),
('Her job is great.', NULL, '/hɜːr dʒɒb ɪz ɡreɪt./', 'Công việc của cô ấy rất tuyệt.', 'SENTENCE', 42, 'EASY', topic_id),
('He is a really great writer.', NULL, '/hiː ɪz ə ˈrɪəli ɡreɪt ˈraɪtər./', 'Anh ấy là một nhà văn thực sự vĩ đại.', 'SENTENCE', 42, 'MEDIUM', topic_id),
('She prepares reports for her career.', NULL, '/ʃiː prɪˈpeərz rɪˈpɔːrts fɔːr hɜːr kəˈrɪər./', 'Cô ấy chuẩn bị các báo cáo cho sự nghiệp của mình.', 'SENTENCE', 42, 'MEDIUM', topic_id),
('The reporter criticized the erroneous career advice.', NULL, '/ðə rɪˈpɔːrtər ˈkrɪtɪsaɪzd ðiː ɪˈrəʊniəs kəˈrɪər ədˈvaɪs./', 'Phóng viên đã chỉ trích lời khuyên nghề nghiệp sai lầm.', 'SENTENCE', 42, 'HARD', topic_id),
('His entrepreneurial prowess is truly remarkable.', NULL, '/hɪz ˌɒntrəprəˈnɜːriəl ˈpraʊɪs ɪz ˈtruːli rɪˈmɑːrkəbəl./', 'Tài năng kinh doanh của anh ấy thực sự đáng nể.', 'SENTENCE', 42, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Environment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I care for the earth. The grass is green. The river is clear.', NULL, '/aɪ keər fɔːr ðiː ɜːrθ. ðə ɡrɑːs ɪz ɡriːn. ðə ˈrɪvər ɪz klɪər./', 'Tôi quan tâm đến trái đất. Cỏ xanh. Sông trong.', 'PARAGRAPH', 42, 'EASY', topic_id),
('Try to recycle. Do not throw trash. The earth is our treasure.', NULL, '/traɪ tuː ˌriːˈsaɪkəl. duː nɒt θrəʊ træʃ. ðiː ɜːrθ ɪz aʊər ˈtreʒər./', 'Hãy cố gắng tái chế. Đừng vứt rác. Trái đất là kho báu của chúng ta.', 'PARAGRAPH', 42, 'EASY', topic_id),
('Recycling paper and plastic truly matters. Our rivers are suffering from trash. We must try harder to protect our environment.', NULL, '/ˌriːˈsaɪklɪŋ ˈpeɪpər ænd ˈplæstɪk ˈtruːli ˈmætərz. aʊər ˈrɪvərz ɑːr ˈsʌfərɪŋ frɒm træʃ. wiː mʌst traɪ ˈhɑːrdər tuː prəˈtekt aʊər ɪnˈvaɪrənmənt./', 'Tái chế giấy và nhựa thực sự quan trọng. Các con sông của chúng ta đang khổ sở vì rác. Chúng ta phải cố gắng hơn nữa để bảo vệ môi trường của mình.', 'PARAGRAPH', 42, 'MEDIUM', topic_id),
('Trees are crucial for our air. They produce the oxygen we breathe. More trees create a greener, healthier world for everyone.', NULL, '/triːz ɑːr ˈkruːʃəl fɔːr aʊər eər. ðeɪ prəˈdjuːs ðiː ˈɒksɪdʒən wiː briːð. mɔːr triːz kriːˈeɪt ə ˈɡriːnər, ˈhelθiər wɜːrld fɔːr ˈevriwʌn./', 'Cây cối rất quan trọng cho không khí của chúng ta. Chúng tạo ra oxy chúng ta hít thở. Nhiều cây hơn tạo ra một thế giới xanh hơn, lành mạnh hơn cho mọi người.', 'PARAGRAPH', 42, 'MEDIUM', topic_id),
('Reforestation represents a critical strategy for reversing terrestrial degradation. Restoring forested areas provides crucial habitats and drastically improves air quality.', NULL, '/ˌriːfɒrɪˈsteɪʃən ˌreprɪˈzents ə ˈkrɪtɪkəl ˈstrætədʒi fɔːr rɪˈvɜːrsɪŋ təˈrestriəl ˌdeɡrəˈdeɪʃən. rɪˈstɔːrɪŋ ˈfɒrɪstɪd ˈeəriəz prəˈvaɪdz ˈkruːʃəl ˈhæbɪtæts ænd ˈdræstɪkli ɪmˈpruːvz eər ˈkwɒlɪti./', 'Trồng rừng trở lại đại diện cho một chiến lược quan trọng để đảo ngược suy thoái đất. Khôi phục các khu vực rừng cung cấp môi trường sống quan trọng và cải thiện đáng kể chất lượng không khí.', 'PARAGRAPH', 42, 'HARD', topic_id),
('The arbitrary release of refrigerant chemicals creates irreversible atmospheric damage. Stricter regulations are required to preserve our precarious environment.', NULL, '/ðiː ˈɑːrbɪtrəri rɪˈliːs ɒv rɪˈfrɪdʒərənt ˈkemɪkəlz kriːˈeɪts ˌɪrɪˈvɜːrsəbəl ˌætməsˈferɪk ˈdæmɪdʒ. ˈstrɪktər ˌreɡjuˈleɪʃənz ɑːr rɪˈkwaɪəd tuː prɪˈzɜːrv aʊər prɪˈkeəriəs ɪnˈvaɪrənmənt./', 'Việc thải tùy tiện các hóa chất làm lạnh tạo ra thiệt hại không thể đảo ngược cho khí quyển. Cần có các quy định nghiêm ngặt hơn để bảo tồn môi trường bấp bênh của chúng ta.', 'PARAGRAPH', 42, 'HARD', topic_id);
END $$;

-- === ID 43: /w/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('wet', NULL, '/wet/', 'ẩm ướt', 'WORD', 43, 'EASY', topic_id),
('wind', NULL, '/wɪnd/', 'gió', 'WORD', 43, 'EASY', topic_id),
('weather', NULL, '/ˈweðər/', 'thời tiết', 'WORD', 43, 'MEDIUM', topic_id),
('warm', NULL, '/wɔːrm/', 'ấm áp', 'WORD', 43, 'MEDIUM', topic_id),
('worldwide', NULL, '/ˈwɜːrldwaɪd/', 'toàn thế giới', 'WORD', 43, 'HARD', topic_id),
('wherewithal', NULL, '/ˈweərwɪðɔːl/', 'phương tiện, tiền bạc', 'WORD', 43, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('Wow, what a watch!', NULL, '/waʊ, wɒt ə wɒtʃ!/', 'Wow, thật là một cái đồng hồ!', 'SENTENCE', 43, 'EASY', topic_id),
('We want to buy water.', NULL, '/wiː wɒnt tuː baɪ ˈwɔːtər./', 'Chúng tôi muốn mua nước.', 'SENTENCE', 43, 'EASY', topic_id),
('Which one do you want?', NULL, '/wɪtʃ wʌn duː juː wɒnt?/', 'Bạn muốn cái nào?', 'SENTENCE', 43, 'MEDIUM', topic_id),
('Where is the wallet section?', NULL, '/weər ɪz ðə ˈwɒlɪt ˈsekʃən?/', 'Khu vực ví ở đâu?', 'SENTENCE', 43, 'MEDIUM', topic_id),
('We were wondering whether to wait.', NULL, '/wiː wər ˈwʌndərɪŋ ˈweðər tuː weɪt./', 'Chúng tôi đã tự hỏi liệu có nên đợi không.', 'SENTENCE', 43, 'HARD', topic_id),
('We won''t waive the warranty without proper paperwork.', NULL, '/wiː wəʊnt weɪv ðə ˈwɒrənti wɪðˈaʊt ˈprɒpər ˈpeɪpərwɜːrk./', 'Chúng tôi sẽ không từ bỏ bảo hành nếu không có giấy tờ phù hợp.', 'SENTENCE', 43, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Technology' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('What is this? It is a watch. It works well.', NULL, '/wɒt ɪz ðɪs? ɪt ɪz ə wɒtʃ. ɪt wɜːrks wel./', 'Đây là gì? Nó là một cái đồng hồ. Nó hoạt động tốt.', 'PARAGRAPH', 43, 'EASY', topic_id),
('We have a new website. We work with wood. We want to sell it.', NULL, '/wiː hæv ə njuː ˈwebsaɪt. wiː wɜːrk wɪð wʊd. wiː wɒnt tuː sel ɪt./', 'Chúng tôi có một trang web mới. Chúng tôi làm việc với gỗ. Chúng tôi muốn bán nó.', 'PARAGRAPH', 43, 'EASY', topic_id),
('We always wanted a wireless network. We waited for a week. Now, we can watch videos whenever we want.', NULL, '/wiː ˈɔːlweɪz ˈwɒntɪd ə ˈwaɪərləs ˈnetwɜːrk. wiː ˈweɪtɪd fɔːr ə wiːk. naʊ, wiː kæn wɒtʃ ˈvɪdiəʊz wɪˈnevər wiː wɒnt./', 'Chúng tôi luôn muốn có một mạng không dây. Chúng tôi đã đợi một tuần. Bây giờ, chúng tôi có thể xem video bất cứ khi nào chúng tôi muốn.', 'PARAGRAPH', 43, 'MEDIUM', topic_id),
('The website was very slow. We were wondering why. It was a problem with the web server, which was weak.', NULL, '/ðə ˈwebsaɪt wɒz ˈveri sləʊ. wiː wər ˈwʌndərɪŋ waɪ. ɪt wɒz ə ˈprɒbləm wɪð ðə web ˈsɜːrvər, wɪtʃ wɒz wiːk./', 'Trang web rất chậm. Chúng tôi đã tự hỏi tại sao. Đó là một vấn đề với máy chủ web, nó đã yếu.', 'PARAGRAPH', 43, 'MEDIUM', topic_id),
('We were working with wearable devices. The hardware was powerful, but the software was wanting. We worked tirelessly to weave together a worthwhile user experience.', NULL, '/wiː wər ˈwɜːrkɪŋ wɪð ˈweərəbəl dɪˈvaɪsɪz. ðə ˈhɑːrdweər wɒz ˈpaʊərfəl, bʌt ðə ˈsɒftweər wɒz ˈwɒntɪŋ. wiː wɜːrkt ˈtaɪərlɪsli tuː wiːv təˈɡeðər ə ˈwɜːrθˈwaɪl ˈjuːzər ɪkˈspɪəriəns./', 'Chúng tôi đang làm việc với các thiết bị đeo được. Phần cứng rất mạnh, nhưng phần mềm còn thiếu. Chúng tôi đã làm việc không mệt mỏi để dệt nên một trải nghiệm người dùng đáng giá.', 'PARAGRAPH', 43, 'HARD', topic_id),
('Worldwide, quantum computing will weave a complex web of opportunities and worries. We will require the wisdom to wield this power without worsening global inequalities.', NULL, '/ˈwɜːrldwaɪd, ˈkwɒntəm kəmˈpjuːtɪŋ wɪl wiːv ə ˈkɒmpleks web ɒv ˌɒpərˈtjuːnətiz ænd ˈwʌriz. wiː wɪl rɪˈkwaɪər ðə ˈwɪzdəm tuː wiːld ðɪs ˈpaʊər wɪðˈaʊt ˈwɜːrsənɪŋ ˈɡləʊbəl ˌɪnɪˈkwɒlɪtiz./', 'Trên toàn thế giới, máy tính lượng tử sẽ dệt nên một mạng lưới phức tạp gồm các cơ hội và lo lắng. Chúng ta sẽ cần trí tuệ để sử dụng sức mạnh này mà không làm trầm trọng thêm bất bình đẳng toàn cầu.', 'PARAGRAPH', 43, 'HARD', topic_id);
END $$;

-- === ID 44: /j/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('yes', NULL, '/jes/', 'vâng', 'WORD', 44, 'EASY', topic_id),
('you', NULL, '/juː/', 'bạn', 'WORD', 44, 'EASY', topic_id),
('year', NULL, '/jɪər/', 'năm', 'WORD', 44, 'MEDIUM', topic_id),
('student', NULL, '/ˈstjuːdənt/', 'học sinh', 'WORD', 44, 'MEDIUM', topic_id),
('university', NULL, '/ˌjuːnɪˈvɜːrsəti/', 'trường đại học', 'WORD', 44, 'HARD', topic_id),
('yesteryear', NULL, '/ˈjestərjɪər/', 'năm xưa', 'WORD', 44, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('Yes, you can use it.', NULL, '/jes, juː kæn juːz ɪt./', 'Vâng, bạn có thể dùng nó.', 'SENTENCE', 44, 'EASY', topic_id),
('I saw you yesterday.', NULL, '/aɪ sɔː juː ˈjestərdeɪ./', 'Tôi thấy bạn hôm qua.', 'SENTENCE', 44, 'EASY', topic_id),
('Do you like jazz music?', NULL, '/duː juː laɪk dʒæz ˈmjuːzɪk?/', 'Bạn có thích nhạc jazz không?', 'SENTENCE', 44, 'MEDIUM', topic_id),
('The young musician plays beautifully.', NULL, '/ðə jʌŋ mjuːˈzɪʃən pleɪz ˈbjuːtɪfəli./', 'Nhạc sĩ trẻ chơi rất hay.', 'SENTENCE', 44, 'MEDIUM', topic_id),
('His unique style is beyond compare.', NULL, '/hɪz juːˈniːk staɪl ɪz bɪˈjɒnd kəmˈpeər./', 'Phong cách độc đáo của anh ấy là không thể so sánh được.', 'SENTENCE', 44, 'HARD', topic_id),
('The jury is unanimous in its opinion.', NULL, '/ðə ˈdʒʊəri ɪz juːˈnænɪməs ɪn ɪts əˈpɪnjən./', 'Ban giám khảo đồng lòng trong ý kiến của mình.', 'SENTENCE', 44, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('Yes, I will join you. I will see you next year. You are young.', NULL, '/jes, aɪ wɪl dʒɔɪn juː. aɪ wɪl siː juː nekst jɪər. juː ɑːr jʌŋ./', 'Vâng, tôi sẽ tham gia cùng bạn. Hẹn gặp bạn năm sau. Bạn còn trẻ.', 'PARAGRAPH', 44, 'EASY', topic_id),
('Are you busy next year? Yes. I will study in New York. I hope you visit.', NULL, '/ɑːr juː ˈbɪzi nekst jɪər? jes. aɪ wɪl ˈstʌdi ɪn njuː jɔːrk. aɪ həʊp juː ˈvɪzɪt./', 'Bạn có bận năm sau không? Có. Tôi sẽ học ở New York. Tôi hy vọng bạn sẽ đến thăm.', 'PARAGRAPH', 44, 'EASY', topic_id),
('Usually, I am not a fan of New Year''s resolutions. But this year, I am planning to join a yoga studio. I hope to improve my flexibility.', NULL, '/ˈjuːʒuəli, aɪ æm nɒt ə fæn ɒv njuː jɪərz ˌrezəˈluːʃənz. bʌt ðɪs jɪər, aɪ æm ˈplænɪŋ tuː dʒɔɪn ə ˈjəʊɡə ˈstjuːdiəʊ. aɪ həʊp tuː ɪmˈpruːv maɪ ˌfleksəˈbɪlɪti./', 'Thường thì tôi không thích các quyết tâm năm mới. Nhưng năm nay, tôi dự định tham gia một phòng tập yoga. Tôi hy vọng cải thiện sự linh hoạt của mình.', 'PARAGRAPH', 44, 'MEDIUM', topic_id),
('My university studies will conclude next year. Yes, I am already applying for jobs beyond my usual scope. My future is yet to be decided.', NULL, '/maɪ ˌjuːnɪˈvɜːrsəti ˈstʌdiz wɪl kənˈkluːd nekst jɪər. jes, aɪ æm ɔːlˈredi əˈplaɪɪŋ fɔːr dʒɒbz bɪˈjɒnd maɪ ˈjuːʒuəl skəʊp. maɪ ˈfjuːtʃər ɪz jet tuː biː dɪˈsaɪdɪd./', 'Việc học đại học của tôi sẽ kết thúc vào năm tới. Vâng, tôi đã nộp đơn xin việc vượt ra ngoài phạm vi thông thường của mình. Tương lai của tôi vẫn chưa được quyết định.', 'PARAGRAPH', 44, 'MEDIUM', topic_id),
('Your hypothesis for the yearly budget is, in my opinion, unjustifiably optimistic. We have yet to see substantial yields from previous investments.', NULL, '/jɔːr haɪˈpɒθəsɪs fɔːr ðə ˈjɪərli ˈbʌdʒɪt ɪz, ɪn maɪ əˈpɪnjən, ˌʌnˈdʒʌstɪfaɪəbli ˌɒptɪˈmɪstɪk. wiː hæv jet tuː siː səbˈstænʃəl jiːldz frɒm ˈpriːviəs ɪnˈvestmənts./', 'Giả thuyết của bạn cho ngân sách hàng năm, theo tôi, là lạc quan một cách phi lý. Chúng ta vẫn chưa thấy lợi nhuận đáng kể từ các khoản đầu tư trước đó.', 'PARAGRAPH', 44, 'HARD', topic_id),
('Beyond this year, our unique strategic vision is to rejuvenate the company. We reject the paradigms of yesteryear and champion a new, dynamic methodology.', NULL, '/bɪˈjɒnd ðɪs jɪər, aʊər juːˈniːk strəˈtiːdʒɪk ˈvɪʒən ɪz tuː rɪˈdʒuːvəneɪt ðə ˈkʌmpəni. wiː rɪˈdʒekt ðə ˈpærədaɪmz ɒv ˈjestərjɪər ænd ˈtʃæmpiən ə njuː, daɪˈnæmɪk ˌmeθəˈdɒlədʒi./', 'Ngoài năm nay, tầm nhìn chiến lược độc đáo của chúng tôi là làm trẻ hóa công ty. Chúng tôi bác bỏ các mô hình của năm xưa và ủng hộ một phương pháp luận năng động, mới mẻ.', 'PARAGRAPH', 44, 'HARD', topic_id);
END $$;

-- === ID 31: /ð/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('this', NULL, '/ðɪs/', 'cái này', 'WORD', 31, 'EASY', topic_id),
('that', NULL, '/ðæt/', 'cái kia', 'WORD', 31, 'EASY', topic_id),
('mother', NULL, '/ˈmʌðər/', 'mẹ', 'WORD', 31, 'MEDIUM', topic_id),
('father', NULL, '/ˈfɑːðər/', 'bố', 'WORD', 31, 'MEDIUM', topic_id),
('together', NULL, '/təˈɡeðər/', 'cùng nhau', 'WORD', 31, 'HARD', topic_id),
('although', NULL, '/ɔːlˈðəʊ/', 'mặc dù', 'WORD', 31, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('This is my brother.', NULL, '/ðɪs ɪz maɪ ˈbrʌðər./', 'Đây là anh trai tôi.', 'SENTENCE', 31, 'EASY', topic_id),
('That is my other sister.', NULL, '/ðæt ɪz maɪ ˈʌðər ˈsɪstər./', 'Kia là người chị khác của tôi.', 'SENTENCE', 31, 'EASY', topic_id),
('The weather is nice today.', NULL, '/ðə ˈweðər ɪz naɪs təˈdeɪ./', 'Thời tiết hôm nay thật đẹp.', 'SENTENCE', 31, 'MEDIUM', topic_id),
('They would rather stay together.', NULL, '/ðeɪ wʊd ˈrɑːðər steɪ təˈɡeðər./', 'Họ thà ở bên nhau.', 'SENTENCE', 31, 'MEDIUM', topic_id),
('Although the weather was bad, they went.', NULL, '/ɔːlˈðəʊ ðə ˈweðər wɒz bæd, ðeɪ went./', 'Mặc dù thời tiết xấu, họ vẫn đi.', 'SENTENCE', 31, 'HARD', topic_id),
('Breathing the air is difficult with this weather.', NULL, '/ˈbriːðɪŋ ðiː eər ɪz ˈdɪfɪkəlt wɪð ðɪs ˈweðər./', 'Hít thở không khí thật khó khăn với thời tiết này.', 'SENTENCE', 31, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('This is my father. That is my mother. I love them.', NULL, '/ðɪs ɪz maɪ ˈfɑːðər. ðæt ɪz maɪ ˈmʌðər. aɪ lʌv ðem./', 'Đây là bố tôi. Kia là mẹ tôi. Tôi yêu họ.', 'PARAGRAPH', 31, 'EASY', topic_id),
('They are my brothers. I play with them. This is our home.', NULL, '/ðeɪ ɑːr maɪ ˈbrʌðərz. aɪ pleɪ wɪð ðem. ðɪs ɪz aʊər həʊm./', 'Họ là anh em của tôi. Tôi chơi với họ. Đây là nhà của chúng tôi.', 'PARAGRAPH', 31, 'EASY', topic_id),
('The northern weather is colder than the southern weather. Therefore, they wear different clothes. I like this diversity.', NULL, '/ðə ˈnɔːrðərn ˈweðər ɪz ˈkəʊldər ðæn ðə ˈsʌðərn ˈweðər. ˈðeərfɔːr, ðeɪ weər ˈdɪfrənt kləʊðz. aɪ laɪk ðɪs daɪˈvɜːrsəti./', 'Thời tiết miền Bắc lạnh hơn thời tiết miền Nam. Vì vậy, họ mặc quần áo khác nhau. Tôi thích sự đa dạng này.', 'PARAGRAPH', 31, 'MEDIUM', topic_id),
('My brothers and I would rather travel together. We value these moments. This is more important than other things.', NULL, '/maɪ ˈbrʌðərz ænd aɪ wʊd ˈrɑːðər ˈtrævəl təˈɡeðər. wiː ˈvæljuː ðiːz ˈməʊmənts. ðɪs ɪz mɔːr ɪmˈpɔːrtənt ðæn ˈʌðər θɪŋz./', 'Anh em tôi thà đi du lịch cùng nhau. Chúng tôi trân trọng những khoảnh khắc này. Điều này quan trọng hơn những thứ khác.', 'PARAGRAPH', 31, 'MEDIUM', topic_id),
('Although they live far apart, the brothers gather faithfully. Their mother appreciates this. This tradition is important to them.', NULL, '/ɔːlˈðəʊ ðeɪ lɪv fɑːr əˈpɑːrt, ðə ˈbrʌðərz ˈɡæðər ˈfeɪθfəli. ðeər ˈmʌðər əˈpriːʃieɪts ðɪs. ðɪs trəˈdɪʃən ɪz ɪmˈpɔːrtənt tuː ðem./', 'Mặc dù sống xa nhau, những người anh em vẫn tụ họp trung thành. Mẹ của họ đánh giá cao điều này. Truyền thống này rất quan trọng đối vơi họ.', 'PARAGRAPH', 31, 'HARD', topic_id),
('This cultural phenomenon is worth further study. Rather than dismissing it, they sought to understand its breathing rhythm. This thereby broadened their perspective.', NULL, '/ðɪs ˈkʌltʃərəl fɪˈnɒmɪnən ɪz wɜːrθ ˈfɜːrðər ˈstʌdi. ˈrɑːðər ðæn dɪsˈmɪsɪŋ ɪt, ðeɪ sɔːt tuː ˌʌndərˈstænd ɪts ˈbriːðɪŋ ˈrɪðəm. ðɪs ˈðeərbaɪ ˈbrɔːdənd ðeər pərˈspektɪv./', 'Hiện tượng văn hóa này đáng để nghiên cứu thêm. Thay vì bác bỏ nó, họ đã tìm cách hiểu nhịp thở của nó. Điều này qua đó đã mở rộng quan điểm của họ.', 'PARAGRAPH', 31, 'HARD', topic_id);
END $$;

-- === ID 32: /θ/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('thin', NULL, '/θɪn/', 'gầy', 'WORD', 32, 'EASY', topic_id),
('three', NULL, '/θriː/', 'số ba', 'WORD', 32, 'EASY', topic_id),
('health', NULL, '/helθ/', 'sức khỏe', 'WORD', 32, 'MEDIUM', topic_id),
('thanks', NULL, '/θæŋks/', 'cảm ơn', 'WORD', 32, 'MEDIUM', topic_id),
('healthy', NULL, '/ˈhelθi/', 'khỏe mạnh', 'WORD', 32, 'HARD', topic_id),
('thoughtful', NULL, '/ˈθɔːtfəl/', 'chu đáo', 'WORD', 32, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I think I am sick.', NULL, '/aɪ θɪŋk aɪ æm sɪk./', 'Tôi nghĩ tôi bị ốm.', 'SENTENCE', 32, 'EASY', topic_id),
('I have three books.', NULL, '/aɪ hæv θriː bʊks./', 'Tôi có ba cuốn sách.', 'SENTENCE', 32, 'EASY', topic_id),
('Thank you for your thoughts.', NULL, '/θæŋk juː fɔːr jɔːr θɔːts./', 'Cảm ơn vì những suy nghĩ của bạn.', 'SENTENCE', 32, 'MEDIUM', topic_id),
('I need to think about my health.', NULL, '/aɪ niːd tuː θɪŋk əˈbaʊt maɪ helθ./', 'Tôi cần nghĩ về sức khỏe của mình.', 'SENTENCE', 32, 'MEDIUM', topic_id),
('His theory on mathematics is thorough.', NULL, '/hɪz ˈθɪəri ɒn ˌmæθəˈmætɪks ɪz ˈθʌrəʊ./', 'Lý thuyết của ông về toán học rất kỹ lưỡng.', 'SENTENCE', 32, 'HARD', topic_id),
('I thought the thesis was thought-provoking.', NULL, '/aɪ θɔːt ðə ˈθiːsɪs wɒz ˈθɔːt-prəˈvəʊkɪŋ./', 'Tôi nghĩ luận án này rất kích thích tư duy.', 'SENTENCE', 32, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'News and Media' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I think I read it. The author is thirty. He has three books.', NULL, '/aɪ θɪŋk aɪ red ɪt. ðiː ˈɔːθər ɪz ˈθɜːrti. hiː hæz θriː bʊks./', 'Tôi nghĩ tôi đã đọc nó. Tác giả ba mươi tuổi. Ông ấy có ba cuốn sách.', 'PARAGRAPH', 32, 'EASY', topic_id),
('Think about this. He said thank you. I think he is truthful.', NULL, '/θɪŋk əˈbaʊt ðɪs. hiː sed θæŋk juː. aɪ θɪŋk hiː ɪz ˈtruːθfəl./', 'Hãy nghĩ về điều này. Anh ấy nói cảm ơn. Tôi nghĩ anh ấy nói thật.', 'PARAGRAPH', 32, 'EASY', topic_id),
('The author''s new book is a thousand pages. It is very thick. I think I will read it on Thursday.', NULL, '/ðiː ˈɔːθərz njuː bʊk ɪz ə ˈθaʊzənd ˈpeɪdʒɪz. ɪt ɪz ˈveri θɪk. aɪ θɪŋk aɪ wɪl riːd ɪt ɒn ˈθɜːrzdeɪ./', 'Cuốn sách mới của tác giả dày một nghìn trang. Nó rất dày. Tôi nghĩ tôi sẽ đọc nó vào thứ Năm.', 'PARAGRAPH', 32, 'MEDIUM', topic_id),
('I think both theories are valid. The third one, however, is thin on evidence. I thank the author for his thoughts.', NULL, '/aɪ θɪŋk bəʊθ ˈθɪəriz ɑːr ˈvælɪd. ðə θɜːrd wʌn, haʊˈevər, ɪz θɪn ɒn ˈevɪdəns. aɪ θæŋk ðiː ˈɔːθər fɔːr hɪz θɔːts./', 'Tôi nghĩ cả hai lý thuyết đều hợp lệ. Tuy nhiên, lý thuyết thứ ba thì thiếu bằng chứng. Tôi cảm ơn tác giả vì những suy nghĩ của ông ấy.', 'PARAGRAPH', 32, 'MEDIUM', topic_id),
('Throughout the broadcast, the thoughtful analyst offered a thorough critique. He thought the political theatre was anything but truthful.', NULL, '/θruːˈaʊt ðə ˈbrɔːdkɑːst, ðə ˈθɔːtfəl ˈænəlɪst ˈɒfərd ə ˈθʌrəʊ krɪˈtiːk. hiː θɔːt ðə pəˈlɪtɪkəl ˈθɪətər wɒz ˈeniθɪŋ bʌt ˈtruːθfəl./', 'Trong suốt buổi phát sóng, nhà phân tích chu đáo đã đưa ra một bài phê bình kỹ lưỡng. Ông nghĩ rằng sân khấu chính trị không hề trung thực.', 'PARAGRAPH', 32, 'HARD', topic_id),
('The lengthy thesis explored the ethics of biotechnology. The author''s thoughtful hypothesis threatened established thinking, thrilling the academic theatre.', NULL, '/ðə ˈleŋθi ˈθiːsɪs ɪkˈsplɔːrd ðiː ˈeθɪks ɒv ˌbaɪəʊtekˈnɒlədʒi. ðiː ˈɔːθərz ˈθɔːtfəl haɪˈpɒθəsɪs ˈθretənd ɪˈstæblɪʃt ˈθɪŋkɪŋ, ˈθrɪlɪŋ ðiː ˌækəˈdemɪk ˈθɪətər./', 'Luận án dài khám phá đạo đức của công nghệ sinh học. Giả thuyết sâu sắc của tác giả đe dọa tư duy đã được thiết lập, làm náo động giới học thuật.', 'PARAGRAPH', 32, 'HARD', topic_id);
END $$;

-- === ID 33: /s/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Transportation' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('see', NULL, '/siː/', 'thấy', 'WORD', 33, 'EASY', topic_id),
('bus', NULL, '/bʌs/', 'xe buýt', 'WORD', 33, 'EASY', topic_id),
('street', NULL, '/striːt/', 'phố', 'WORD', 33, 'MEDIUM', topic_id),
('fast', NULL, '/fɑːst/', 'nhanh', 'WORD', 33, 'MEDIUM', topic_id),
('system', NULL, '/ˈsɪstəm/', 'hệ thống', 'WORD', 33, 'HARD', topic_id),
('expensive', NULL, '/ɪkˈspensɪv/', 'đắt', 'WORD', 33, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I see the school.', NULL, '/aɪ siː ðə skuːl./', 'Tôi thấy trường học.', 'SENTENCE', 33, 'EASY', topic_id),
('I sit in class.', NULL, '/aɪ sɪt ɪn klɑːs./', 'Tôi ngồi trong lớp.', 'SENTENCE', 33, 'EASY', topic_id),
('Science is a good subject.', NULL, '/ˈsaɪəns ɪz ə ɡʊd ˈsʌbdʒɪkt./', 'Khoa học là một môn học tốt.', 'SENTENCE', 33, 'MEDIUM', topic_id),
('His sister is a student.', NULL, '/hɪz ˈsɪstər ɪz ə ˈstjuːdənt./', 'Chị gái anh ấy là sinh viên.', 'SENTENCE', 33, 'MEDIUM', topic_id),
('This system is excessively complex.', NULL, '/ðɪs ˈsɪstəm ɪz ɪkˈsesɪvli ˈkɒmpleks./', 'Hệ thống này phức tạp quá mức.', 'SENTENCE', 33, 'HARD', topic_id),
('Statistics are essential for this science.', NULL, '/stəˈtɪstɪks ɑːr ɪˈsenʃəl fɔːr ðɪs ˈsaɪəns./', 'Thống kê là cần thiết cho môn khoa học này.', 'SENTENCE', 33, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Technology' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('This is my desk. I have six pens. I see my notes.', NULL, '/ðɪs ɪz maɪ desk. aɪ hæv sɪks penz. aɪ siː maɪ nəʊts./', 'Đây là bàn của tôi. Tôi có sáu cái bút. Tôi thấy ghi chú của mình.', 'PARAGRAPH', 33, 'EASY', topic_id),
('Sue likes this class. She sits and smiles. She likes to listen.', NULL, '/suː laɪks ðɪs klɑːs. ʃiː sɪts ænd smaɪlz. ʃiː laɪks tuː ˈlɪsən./', 'Sue thích lớp học này. Cô ấy ngồi và mỉm cười. Cô ấy thích lắng nghe.', 'PARAGRAPH', 33, 'EASY', topic_id),
('This city has a fast bus system. It is always busy. Sometimes, the streets are noisy.', NULL, '/ðɪs ˈsɪti hæz ə fɑːst bʌs ˈsɪstəm. ɪt ɪz ˈɔːlweɪz ˈbɪzi. ˈsʌmtaɪmz, ðə striːts ɑːr ˈnɔɪzi./', 'Thành phố này có hệ thống xe buýt nhanh. Nó luôn luôn bận rộn. Đôi khi, đường phố ồn ào.', 'PARAGRAPH', 33, 'MEDIUM', topic_id),
('Our science class is discussing space. We saw pictures of the solar system. It is so interesting to see.', NULL, '/aʊər ˈsaɪəns klɑːs ɪz dɪsˈkʌsɪŋ speɪs. wiː sɔː ˈpɪktʃərz ɒv ðə ˈsəʊlər ˈsɪstəm. ɪt ɪz səʊ ˈɪntrəstɪŋ tuː siː./', 'Lớp khoa học của chúng tôi đang thảo luận về không gian. Chúng tôi đã xem hình ảnh của hệ mặt trời. Thật thú vị khi xem.', 'PARAGRAPH', 33, 'MEDIUM', topic_id),
('This sophisticated system processes vast datasets. Its success depends on statistical significance and server stability. Scientists see immense possibilities.', NULL, '/ðɪs səˈfɪstɪkeɪtɪd ˈsɪstəm ˈprəʊsesɪz vɑːst ˈdeɪtəsets. ɪts səkˈses dɪˈpendz ɒn stəˈtɪstɪkəl sɪɡˈnɪfɪkəns ænd ˈsɜːrvər stəˈbɪlɪti. ˈsaɪəntɪsts siː ɪˈmens ˌpɒsəˈbɪlɪtiz./', 'Hệ thống tinh vi này xử lý các bộ dữ liệu khổng lồ. Thành công của nó phụ thuộc vào ý nghĩa thống kê và sự ổn định của máy chủ. Các nhà khoa học nhìn thấy những khả năng to lớn.', 'PARAGRAPH', 33, 'HARD', topic_id),
('Software solutions are assessed based on precise specifications. Cybersecurity specialists stress the necessity of system resilience against insidious attacks.', NULL, '/ˈsɒftweər səˈluːʃənz ɑːr əˈsest beɪst ɒn prɪˈsaɪs ˌspesɪfɪˈkeɪʃənz. ˌsaɪbər sɪˈkjʊərɪti ˈspeʃəlɪsts stres ðə nəˈsesəti ɒv ˈsɪstəm rɪˈzɪliəns əˈɡenst ɪnˈsɪdiəs əˈtæks./', 'Các giải pháp phần mềm được đánh giá dựa trên các thông số kỹ thuật chính xác. Các chuyên gia an ninh mạng nhấn mạnh sự cần thiết của khả năng phục hồi hệ thống trước các cuộc tấn công ngấm ngầm.', 'PARAGRAPH', 33, 'HARD', topic_id);
END $$;

-- === ID 34: /z/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('zoo', NULL, '/zuː/', 'sở thú', 'WORD', 34, 'EASY', topic_id),
('is', NULL, '/ɪz/', 'là', 'WORD', 34, 'EASY', topic_id),
('lazy', NULL, '/ˈleɪzi/', 'lười biếng', 'WORD', 34, 'MEDIUM', topic_id),
('has', NULL, '/hæz/', 'có', 'WORD', 34, 'MEDIUM', topic_id),
('zebras', NULL, '/ˈzebrəz/', 'ngựa vằn', 'WORD', 34, 'HARD', topic_id),
('buzzing', NULL, '/ˈbʌzɪŋ/', 'kêu vo vo', 'WORD', 34, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('He is lazy.', NULL, '/hiː ɪz ˈleɪzi./', 'Anh ấy lười.', 'SENTENCE', 34, 'EASY', topic_id),
('His dog is big.', NULL, '/hɪz dɒɡ ɪz bɪɡ./', 'Con chó của anh ấy to.', 'SENTENCE', 34, 'EASY', topic_id),
('These puzzles are easy.', NULL, '/ðiːz ˈpʌzəlz ɑːr ˈiːzi./', 'Những câu đố này thật dễ.', 'SENTENCE', 34, 'MEDIUM', topic_id),
('He loves jazz music.', NULL, '/hiː lʌvz dʒæz ˈmjuːzɪk./', 'Anh ấy yêu nhạc jazz.', 'SENTENCE', 34, 'MEDIUM', topic_id),
('His collection of prized possessions is amazing.', NULL, '/hɪz kəˈlekʃən ɒv praɪzd pəˈzeʃənz ɪz əˈmeɪzɪŋ./', 'Bộ sưu tập tài sản quý giá của anh ấy thật đáng kinh ngạc.', 'SENTENCE', 34, 'HARD', topic_id),
('Organizing these quizzes requires zero guesswork.', NULL, '/ˈɔːrɡənaɪzɪŋ ðiːz ˈkwɪzɪz rɪˈkwaɪərz ˈzɪərəʊ ˈɡeswɜːrk./', 'Tổ chức những câu đố này đòi hỏi không được phỏng đoán.', 'SENTENCE', 34, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('His job is easy. He is not lazy. He has two cats.', NULL, '/hɪz dʒɒb ɪz ˈiːzi. hiː ɪz nɒt ˈleɪzi. hiː hæz tuː kæts./', 'Công việc của anh ấy dễ dàng. Anh ấy không lười biếng. Anh ấy có hai con mèo.', 'PARAGRAPH', 34, 'EASY', topic_id),
('Zoe is at the zoo. She sees zebras. The zebras are lazy.', NULL, '/ˈzəʊi ɪz æt ðə zuː. ʃiː siːz ˈzebrəz. ðə ˈzebrəz ɑːr ˈleɪzi./', 'Zoe ở sở thú. Cô ấy thấy ngựa vằn. Những con ngựa vằn thì lười biếng.', 'PARAGRAPH', 34, 'EASY', topic_id),
('My cousin''s business is amazing. He has many employees. His reasons for success are always clear.', NULL, '/maɪ ˈkʌzənz ˈbɪznəs ɪz əˈmeɪzɪŋ. hiː hæz ˈmeni ˌemplɔɪˈiːz. hɪz ˈriːzənz fɔːr səkˈses ɑːr ˈɔːlweɪz klɪər./', 'Công việc kinh doanh của anh họ tôi thật tuyệt vời. Anh ấy có nhiều nhân viên. Lý do thành công của anh ấy luôn rõ ràng.', 'PARAGRAPH', 34, 'MEDIUM', topic_id),
('These days, finding a job is a puzzle. My sister is a designer. She has zero interviews.', NULL, '/ðiːz deɪz, ˈfaɪndɪŋ ə dʒɒb ɪz ə ˈpʌzəl. maɪ ˈsɪstər ɪz ə dɪˈzaɪnər. ʃiː hæz ˈzɪərəʊ ˈɪntərvjuːz./', 'Ngày nay, tìm việc làm là một câu đố. Chị tôi là một nhà thiết kế. Chị ấy không có cuộc phỏng vấn nào.', 'PARAGRAPH', 34, 'MEDIUM', topic_id),
('His zealous approach to organizing the business was amazing. He analyzed dozens of proposals, choosing the most resilient.', NULL, '/hɪz ˈzeləs əˈprəʊtʃ tuː ˈɔːrɡənaɪzɪŋ ðə ˈbɪznəs wɒz əˈmeɪzɪŋ. hiː ˈænəlaɪzd ˈdʌzənz ɒv prəˈpəʊzəlz, ˈtʃuːzɪŋ ðə məʊst rɪˈzɪliənt./', 'Cách tiếp cận đầy nhiệt huyết của anh ấy trong việc tổ chức kinh doanh thật đáng kinh ngạc. Anh ấy đã phân tích hàng tá đề xuất, chọn ra đề xuất kiên cường nhất.', 'PARAGRAPH', 34, 'HARD', topic_id),
('The organization''s positive results are precisely because of his expertise. He minimizes risks and maximizes opportunities with amazing precision.', NULL, '/ðiː ˌɔːrɡənaɪˈzeɪʃənz ˈpɒzətɪv rɪˈzʌlts ɑːr prɪˈsaɪsli bɪˈkɒz ɒv hɪz ˌekspɜːrˈtiːz. hiː ˈmɪnɪmaɪzɪz rɪsks ænd ˈmæksɪmaɪzɪz ˌɒpərˈtjuːnətiz wɪð əˈmeɪzɪŋ prɪˈsɪʒən./', 'Kết quả tích cực của tổ chức chính xác là nhờ vào chuyên môn của anh ấy. Anh ấy giảm thiểu rủi ro và tối đa hóa cơ hội với độ chính xác đáng kinh ngạc.', 'PARAGRAPH', 34, 'HARD', topic_id);
END $$;

-- === ID 35: /ʃ/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('she', NULL, '/ʃiː/', 'cô ấy', 'WORD', 35, 'EASY', topic_id),
('shop', NULL, '/ʃɒp/', 'cửa hàng', 'WORD', 35, 'EASY', topic_id),
('shoes', NULL, '/ʃuːz/', 'giày', 'WORD', 35, 'MEDIUM', topic_id),
('shirt', NULL, '/ʃɜːrt/', 'áo sơ mi', 'WORD', 35, 'MEDIUM', topic_id),
('fashion', NULL, '/ˈfæʃən/', 'thời trang', 'WORD', 35, 'HARD', topic_id),
('special', NULL, '/ˈspeʃəl/', 'đặc biệt', 'WORD', 35, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('She needs sugar.', NULL, '/ʃiː niːdz ˈʃʊɡər./', 'Cô ấy cần đường.', 'SENTENCE', 35, 'EASY', topic_id),
('Wash the fish.', NULL, '/wɒʃ ðə fɪʃ./', 'Rửa cá đi.', 'SENTENCE', 35, 'EASY', topic_id),
('This is a special dish.', NULL, '/ðɪs ɪz ə ˈspeʃəl dɪʃ./', 'Đây là một món ăn đặc biệt.', 'SENTENCE', 35, 'MEDIUM', topic_id),
('The chef is shouting.', NULL, '/ðə ʃef ɪz ˈʃaʊtɪŋ./', 'Đầu bếp đang la hét.', 'SENTENCE', 35, 'MEDIUM', topic_id),
('She showed me the special selection of shellfish.', NULL, '/ʃiː ʃəʊd miː ðə ˈspeʃəl sɪˈlekʃən ɒv ˈʃelfɪʃ./', 'Cô ấy đã cho tôi xem bộ sưu tập động vật có vỏ đặc biệt.', 'SENTENCE', 35, 'HARD', topic_id),
('This international chef''s reputation is assured.', NULL, '/ðɪs ˌɪntərˈnæʃənəl ʃefs ˌrepjəˈteɪʃən ɪz əˈʃʊərd./', 'Danh tiếng của đầu bếp quốc tế này đã được đảm bảo.', 'SENTENCE', 35, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Sports' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('She has new shoes. She will show them. She is sure.', NULL, '/ʃiː hæz njuː ʃuːz. ʃiː wɪl ʃəʊ ðem. ʃiː ɪz ʃʊər./', 'Cô ấy có giày mới. Cô ấy sẽ khoe chúng. Cô ấy chắc chắn.', 'PARAGRAPH', 35, 'EASY', topic_id),
('I fish in a small ship. I wish for a big fish. The ocean is fresh.', NULL, '/aɪ fɪʃ ɪn ə smɔːl ʃɪp. aɪ wɪʃ fɔːr ə bɪɡ fɪʃ. ðiː ˈəʊʃən ɪz freʃ./', 'Tôi câu cá trên một con tàu nhỏ. Tôi ước có một con cá lớn. Đại dương thật trong lành.', 'PARAGRAPH', 35, 'EASY', topic_id),
('She is shaping up to be a champion. Her transition is smooth. She shows exceptional potential.', NULL, '/ʃiː ɪz ˈʃeɪpɪŋ ʌp tuː biː ə ˈtʃæmpiən. hɜːr trænˈzɪʃən ɪz smuːð. ʃiː ʃəʊz ɪkˈsepʃənəl pəˈtenʃəl./', 'Cô ấy đang dần trở thành một nhà vô địch. Sự chuyển đổi của cô ấy rất suôn sẻ. Cô ấy cho thấy tiềm năng đặc biệt.', 'PARAGRAPH', 35, 'MEDIUM', topic_id),
('This shop sells special running shoes. They are professional quality. I should buy them for my championship.', NULL, '/ðɪs ʃɒp selz ˈspeʃəl ˈrʌnɪŋ ʃuːz. ðeɪ ɑːr prəˈfeʃənəl ˈkwɒlɪti. aɪ ʃʊd baɪ ðem fɔːr maɪ ˈtʃæmpiənʃɪp./', 'Cửa hàng này bán giày chạy bộ đặc biệt. Chúng có chất lượng chuyên nghiệp. Tôi nên mua chúng cho chức vô địch của mình.', 'PARAGRAPH', 35, 'MEDIUM', topic_id),
('She is a professional squash player. The pressure of the championship is immense. Her technical precision is astonishing.', NULL, '/ʃiː ɪz ə prəˈfeʃənəl skwɒʃ ˈpleɪər. ðə ˈpreʃər ɒv ðə ˈtʃæmpiənʃɪp ɪz ɪˈmens. hɜːr ˈteknɪkəl prɪˈsɪʒən ɪz əˈstɒnɪʃɪŋ./', 'Cô ấy là một vận động viên bóng quần chuyên nghiệp. Áp lực của chức vô địch là rất lớn. Sự chính xác kỹ thuật của cô ấy thật đáng kinh ngạc.', 'PARAGRAPH', 35, 'HARD', topic_id),
('The official issued a short statement. The session was overshadowed by accusations of cheating. The tension was palpable.', NULL, '/ðiː əˈfɪʃəl ˈɪʃuːd ə ʃɔːrt ˈsteɪtmənt. ðə ˈseʃən wɒz ˌəʊvərˈʃædəʊd baɪ ˌækjuˈzeɪʃənz ɒv ˈtʃiːtɪŋ. ðə ˈtenʃən wɒz ˈpælpəbəl./', 'Vị quan chức đã đưa ra một tuyên bố ngắn. Buổi họp đã bị lu mờ bởi những cáo buộc gian lận. Sự căng thẳng có thể cảm nhận được.', 'PARAGRAPH', 35, 'HARD', topic_id);
END $$;

-- === ID 36: /ʒ/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('beige', NULL, '/beɪʒ/', 'màu be', 'WORD', 36, 'EASY', topic_id),
('Asia', NULL, '/ˈeɪʒə/', 'Châu Á', 'WORD', 36, 'EASY', topic_id),
('vision', NULL, '/ˈvɪʒən/', 'tầm nhìn', 'WORD', 36, 'MEDIUM', topic_id),
('usual', NULL, '/ˈjuːʒuəl/', 'thông thường', 'WORD', 36, 'MEDIUM', topic_id),
('pleasure', NULL, '/ˈpleʒər/', 'niềm vui', 'WORD', 36, 'HARD', topic_id),
('television', NULL, '/ˈtelɪvɪʒən/', 'ti vi', 'WORD', 36, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'News and Media' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I usually watch TV.', NULL, '/aɪ ˈjuːʒuəli wɒtʃ ˌtiːˈviː./', 'Tôi thường xem TV.', 'SENTENCE', 36, 'EASY', topic_id),
('It is a pleasure.', NULL, '/ɪt ɪz ə ˈpleʒər./', 'Đó là một niềm vinh dự.', 'SENTENCE', 36, 'EASY', topic_id),
('The decision was on television.', NULL, '/ðə dɪˈsɪʒən wɒz ɒn ˈtelɪvɪʒən./', 'Quyết định đã được đưa lên ti vi.', 'SENTENCE', 36, 'MEDIUM', topic_id),
('This is the usual procedure.', NULL, '/ðɪs ɪz ðə ˈjuːʒuəl prəˈsiːdʒər./', 'Đây là thủ tục thông thường.', 'SENTENCE', 36, 'MEDIUM', topic_id),
('The vision for the division is clear.', NULL, '/ðə ˈvɪʒən fɔːr ðə dɪˈvɪʒən ɪz klɪər./', 'Tầm nhìn cho bộ phận đã rõ ràng.', 'SENTENCE', 36, 'HARD', topic_id),
('The explosion caused confusion and a media deluge.', NULL, '/ðiː ɪkˈspləʊʒən kɔːzd kənˈfjuːʒən ænd ə ˈmiːdiə ˈdeljuːdʒ./', 'Vụ nổ gây ra sự bối rối và một trận lụt truyền thông.', 'SENTENCE', 36, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('As usual, I will go to Asia. It is my pleasure. The trip is in beige.', NULL, '/æz ˈjuːʒuəl, aɪ wɪl ɡəʊ tuː ˈeɪʒə. ɪt ɪz maɪ ˈpleʒər. ðə trɪp ɪz ɪn beɪʒ./', 'Như thường lệ, tôi sẽ đi châu Á. Đó là niềm vui của tôi. Chuyến đi có màu be.', 'PARAGRAPH', 36, 'EASY', topic_id),
('My vision is to go to Asia. I usually travel in leisure. It is a pleasure.', NULL, '/maɪ ˈvɪʒən ɪz tuː ɡəʊ tuː ˈeɪʒə. aɪ ˈjuːʒuəli ˈtrævəl ɪn ˈleʒər. ɪt ɪz ə ˈpleʒər./', 'Tầm nhìn của tôi là đi châu Á. Tôi thường đi du lịch nhàn nhã. Đó là một niềm vui.', 'PARAGRAPH', 36, 'EASY', topic_id),
('My decision is to revise my vision. Usually, I am not this decisive. It is a pleasure to finally have a conclusion.', NULL, '/maɪ dɪˈsɪʒən ɪz tuː rɪˈvaɪz maɪ ˈvɪʒən. ˈjuːʒuəli, aɪ æm nɒt ðɪs dɪˈsaɪsɪv. ɪt ɪz ə ˈpleʒər tuː ˈfaɪnəli hæv ə kənˈkluːʒən./', 'Quyết định của tôi là xem xét lại tầm nhìn của mình. Thường thì tôi không quyết đoán như vậy. Thật vui khi cuối cùng cũng có kết luận.', 'PARAGRAPH', 36, 'MEDIUM', topic_id),
('We measured the treasure with pleasure. It was an unusual discovery. The occasion was filmed for television.', NULL, '/wiː ˈmeʒərd ðə ˈtreʒər wɪð ˈpleʒər. ɪt wɒz ən ʌnˈjuːʒuəl dɪsˈkʌvəri. ðiː əˈkeɪʒən wɒz fɪlmd fɔːr ˈtelɪvɪʒən./', 'Chúng tôi đo kho báu với niềm vui. Đó là một phát hiện bất thường. Dịp này đã được quay cho truyền hình.', 'PARAGRAPH', 36, 'MEDIUM', topic_id),
('The strategic revision of the division''s vision is crucial. This decision avoids the usual confusion and provides measurable objectives.', NULL, '/ðə strəˈtiːdʒɪk rɪˈvɪʒən ɒv ðə dɪˈvɪʒənz ˈvɪʒən ɪz ˈkruːʃəl. ðɪs dɪˈsɪʒən əˈvɔɪdz ðə ˈjuːʒuəl kənˈfjuːʒən ænd prəˈvaɪdz ˈmeʒərəbəl əbˈdʒektɪvz./', 'Việc xem xét lại chiến lược về tầm nhìn của bộ phận là rất quan trọng. Quyết định này tránh được sự nhầm lẫn thông thường và cung cấp các mục tiêu có thể đo lường được.', 'PARAGRAPH', 36, 'HARD', topic_id),
('A collision of visions led to confusion. The subsequent decision to merge the divisions was a measure of managerial desperation, not pleasure.', NULL, '/ə kəˈlɪʒən ɒv ˈvɪʒənz led tuː kənˈfjuːʒən. ðə ˈsʌbsɪkwənt dɪˈsɪʒən tuː mɜːrdʒ ðə dɪˈvɪʒənz wɒz ə ˈmeʒər ɒv ˌmænəˈdʒɪəriəl ˌdespəˈreɪʃən, nɒt ˈpleʒər./', 'Một sự va chạm về tầm nhìn đã dẫn đến sự nhầm lẫn. Quyết định sáp nhập các bộ phận sau đó là một biện pháp tuyệt vọng của ban quản lý, chứ không phải là niềm vui.', 'PARAGRAPH', 36, 'HARD', topic_id);
END $$;

-- === ID 37: /m/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('me', NULL, '/miː/', 'tôi', 'WORD', 37, 'EASY', topic_id),
('my', NULL, '/maɪ/', 'của tôi', 'WORD', 37, 'EASY', topic_id),
('mom', NULL, '/mɒm/', 'mẹ', 'WORD', 37, 'MEDIUM', topic_id),
('home', NULL, '/həʊm/', 'nhà', 'WORD', 37, 'MEDIUM', topic_id),
('memory', NULL, '/ˈmeməri/', 'kỷ niệm', 'WORD', 37, 'HARD', topic_id),
('amazing', NULL, '/əˈmeɪzɪŋ/', 'tuyệt vời', 'WORD', 37, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('My name is Tim.', NULL, '/maɪ neɪm ɪz tɪm./', 'Tên tôi là Tim.', 'SENTENCE', 37, 'EASY', topic_id),
('I love my mom.', NULL, '/aɪ lʌv maɪ mɒm./', 'Tôi yêu mẹ tôi.', 'SENTENCE', 37, 'EASY', topic_id),
('My family makes me happy.', NULL, '/maɪ ˈfæməli meɪks miː ˈhæpi./', 'Gia đình làm tôi hạnh phúc.', 'SENTENCE', 37, 'MEDIUM', topic_id),
('I remember my home.', NULL, '/aɪ rɪˈmembər maɪ həʊm./', 'Tôi nhớ nhà của tôi.', 'SENTENCE', 37, 'MEDIUM', topic_id),
('My memory of the amazing museum is strong.', NULL, '/maɪ ˈmeməri ɒv ðiː əˈmeɪzɪŋ mjuːˈziəm ɪz strɒŋ./', 'Ký ức của tôi về bảo tàng tuyệt vời rất mạnh mẽ.', 'SENTENCE', 37, 'HARD', topic_id),
('Making music is my main hobby.', NULL, '/ˈmeɪkɪŋ ˈmjuːzɪk ɪz maɪ meɪn ˈhɒbi./', 'Sáng tác nhạc là sở thích chính của tôi.', 'SENTENCE', 37, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('My mom is home. Give me the map. Come with me.', NULL, '/maɪ mɒm ɪz həʊm. ɡɪv miː ðə mæp. kʌm wɪð miː./', 'Mẹ tôi ở nhà. Đưa tôi bản đồ. Đi với tôi.', 'PARAGRAPH', 37, 'EASY', topic_id),
('My name is Sam. I am home. My room is small. Mom is with me.', NULL, '/maɪ neɪm ɪz sæm. aɪ æm həʊm. maɪ ruːm ɪz smɔːl. mɒm ɪz wɪð miː./', 'Tên tôi là Sam. Tôi ở nhà. Phòng tôi nhỏ. Mẹ ở với tôi.', 'PARAGRAPH', 37, 'EASY', topic_id),
('My manager seems happy. My team is amazing. We meet in the morning. Many members come from my home town.', NULL, '/maɪ ˈmænɪdʒər siːmz ˈhæpi. maɪ tiːm ɪz əˈmeɪzɪŋ. wiː miːt ɪn ðə ˈmɔːrnɪŋ. ˈmeni ˈmembərz kʌm frɒm maɪ həʊm taʊn./', 'Quản lý của tôi có vẻ hạnh phúc. Nhóm của tôi thật tuyệt vời. Chúng tôi họp vào buổi sáng. Nhiều thành viên đến từ quê nhà của tôi.', 'PARAGRAPH', 37, 'MEDIUM', topic_id),
('I am a cameraman. My job is amazing. I make films. Sometimes my job makes me famous.', NULL, '/aɪ æm ə ˈkæmərəmæn. maɪ dʒɒb ɪz əˈmeɪzɪŋ. aɪ meɪk fɪlmz. ˈsʌmtaɪmz maɪ dʒɒb meɪks miː ˈfeɪməs./', 'Tôi là một nhà quay phim. Công việc của tôi thật tuyệt vời. Tôi làm phim. Đôi khi công việc khiến tôi nổi tiếng.', 'PARAGRAPH', 37, 'MEDIUM', topic_id),
('Management meetings are immensely important. My team members and I must formulate strategies for the upcoming months. Communication is paramount.', NULL, '/ˈmænɪdʒmənt ˈmiːtɪŋz ɑːr ɪˈmensli ɪmˈpɔːrtənt. maɪ tiːm ˈmembərz ænd aɪ mʌst ˈfɔːrmjəleɪt ˈstrætədʒiz fɔːr ðiː ʌpˈkʌmɪŋ mʌnθs. kəˌmjuːnɪˈkeɪʃən ɪz ˈpærəmaʊnt./', 'Các cuộc họp quản lý là vô cùng quan trọng. Các thành viên trong nhóm của tôi và tôi phải xây dựng chiến lược cho những tháng sắp tới. Giao tiếp là tối quan trọng.', 'PARAGRAPH', 37, 'HARD', topic_id),
('My main ambition is to become a member of management. I am committed to my team. I aim to make many meaningful improvements.', NULL, '/maɪ meɪn æmˈbɪʃən ɪz tuː bɪˈkʌm ə ˈmembər ɒv ˈmænɪdʒmənt. aɪ æm kəˈmɪtɪd tuː maɪ tiːm. aɪ eɪm tuː meɪk ˈmeni ˈmiːnɪŋfəl ɪmˈpruːvmənts./', 'Tham vọng chính của tôi là trở thành một thành viên của ban quản lý. Tôi cam kết với nhóm của mình. Tôi mong muốn thực hiện nhiều cải tiến có ý nghĩa.', 'PARAGRAPH', 37, 'HARD', topic_id);
END $$;

-- === ID 38: /n/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('no', NULL, '/nəʊ/', 'không', 'WORD', 38, 'EASY', topic_id),
('nine', NULL, '/naɪn/', 'chín', 'WORD', 38, 'EASY', topic_id),
('name', NULL, '/neɪm/', 'tên', 'WORD', 38, 'MEDIUM', topic_id),
('student', NULL, '/ˈstjuːdənt/', 'học sinh', 'WORD', 38, 'MEDIUM', topic_id),
('opinion', NULL, '/əˈpɪnjən/', 'ý kiến', 'WORD', 38, 'HARD', topic_id),
('unconventional', NULL, '/ˌʌnkənˈvenʃənəl/', 'khác thường', 'WORD', 38, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Environment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('The sun is not hot.', NULL, '/ðə sʌn ɪz nɒt hɒt./', 'Mặt trời không nóng.', 'SENTENCE', 38, 'EASY', topic_id),
('No, I cannot go.', NULL, '/nəʊ, aɪ ˈkænɒt ɡəʊ./', 'Không, tôi không thể đi.', 'SENTENCE', 38, 'EASY', topic_id),
('We need clean energy.', NULL, '/wiː niːd kliːn ˈenədʒi./', 'Chúng ta cần năng lượng sạch.', 'SENTENCE', 38, 'MEDIUM', topic_id),
('The environment needs our attention.', NULL, '/ðiː ɪnˈvaɪrənmənt niːdz aʊər əˈtenʃən./', 'Môi trường cần sự quan tâm của chúng ta.', 'SENTENCE', 38, 'MEDIUM', topic_id),
('Many nations signed the environmental convention.', NULL, '/ˈmeni ˈneɪʃənz saɪnd ðiː ɪnˌvaɪrənˈmentəl kənˈvenʃən./', 'Nhiều quốc gia đã ký công ước về môi trường.', 'SENTENCE', 38, 'HARD', topic_id),
('In my opinion, innovation is non-negotiable.', NULL, '/ɪn maɪ əˈpɪnjən, ˌɪnəʊˈveɪʃən ɪz nɒn-nɪˈɡəʊʃiəbəl./', 'Theo tôi, sự đổi mới là không thể thương lượng.', 'SENTENCE', 38, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'News and Media' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I have no new news. I know nothing. Anna is nice.', NULL, '/aɪ hæv nəʊ njuː njuːz. aɪ nəʊ ˈnʌθɪŋ. ˈænə ɪz naɪs./', 'Tôi không có tin gì mới. Tôi không biết gì. Anna rất tốt.', 'PARAGRAPH', 38, 'EASY', topic_id),
('The man is on the phone. He is not happy. The connection is thin.', NULL, '/ðə mæn ɪz ɒn ðə fəʊn. hiː ɪz nɒt ˈhæpi. ðə kəˈnekʃən ɪz θɪn./', 'Người đàn ông đang nghe điện thoại. Anh ấy không vui. Kết nối kém.', 'PARAGRAPH', 38, 'EASY', topic_id),
('Nine new channels are on television. Many of them focus on international news. None of them are interesting, in my opinion.', NULL, '/naɪn njuː ˈtʃænəlz ɑːr ɒn ˈtelɪvɪʒən. ˈmeni ɒv ðem ˈfəʊkəs ɒn ˌɪntərˈnæʃənəl njuːz. nʌn ɒv ðem ɑːr ˈɪntrəstɪŋ, ɪn maɪ əˈpɪnjən./', 'Chín kênh mới có trên truyền hình. Nhiều kênh trong số đó tập trung vào tin tức quốc tế. Theo tôi, không có kênh nào thú vị.', 'PARAGRAPH', 38, 'MEDIUM', topic_id),
('The announcement mentioned new regulations. Many citizens have strong opinions. The online discussion is intense.', NULL, '/ðiː əˈnaʊnsmənt ˈmenʃənd njuː ˌreɡjuˈleɪʃənz. ˈmeni ˈsɪtɪzənz hæv strɒŋ əˈpɪnjənz. ðiː ˈɒnlaɪn dɪsˈkʌʃən ɪz ɪnˈtens./', 'Thông báo đã đề cập đến các quy định mới. Nhiều công dân có ý kiến mạnh mẽ. Cuộc thảo luận trực tuyến rất căng thẳng.', 'PARAGRAPH', 38, 'MEDIUM', topic_id),
('The analyst''s unconventional opinion on the nation''s economy gained instantaneous attention. His nuanced points were ignored by many.', NULL, '/ðiː ˈænəlɪsts ˌʌnkənˈvenʃənəl əˈpɪnjən ɒn ðə ˈneɪʃənz ɪˈkɒnəmi ɡeɪnd ˌɪnstənˈteɪniəs əˈtenʃən. hɪz ˈnjuːɑːnst pɔɪnts wər ɪɡˈnɔːrd baɪ ˈmeni./', 'Ý kiến khác thường của nhà phân tích về nền kinh tế quốc gia đã ngay lập tức thu hút sự chú ý. Những điểm tinh tế của ông đã bị nhiều người bỏ qua.', 'PARAGRAPH', 38, 'HARD', topic_id),
('Information, when manipulated, is a dangerous menace. Unintentional misinformation is common; intentional disinformation is poison.', NULL, '/ˌɪnfərˈmeɪʃən, wen məˈnɪpjəleɪtɪd, ɪz ə ˈdeɪndʒərəs ˈmenəs. ˌʌnɪnˈtenʃənəl ˌmɪsɪnfərˈmeɪʃən ɪz ˈkɒmən; ɪnˈtenʃənəl ˌdɪsɪnfərˈmeɪʃən ɪz ˈpɔɪzən./', 'Thông tin, khi bị thao túng, là một mối đe dọa nguy hiểm. Thông tin sai lệch không chủ ý là phổ biến; thông tin sai lệch có chủ ý là thuốc độc.', 'PARAGRAPH', 38, 'HARD', topic_id);
END $$;

-- === ID 39: /ŋ/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('sing', NULL, '/sɪŋ/', 'hát', 'WORD', 39, 'EASY', topic_id),
('long', NULL, '/lɒŋ/', 'dài', 'WORD', 39, 'EASY', topic_id),
('song', NULL, '/sɒŋ/', 'bài hát', 'WORD', 39, 'MEDIUM', topic_id),
('strong', NULL, '/strɒŋ/', 'mạnh mẽ', 'WORD', 39, 'MEDIUM', topic_id),
('thinking', NULL, '/ˈθɪŋkɪŋ/', 'suy nghĩ', 'WORD', 39, 'HARD', topic_id),
('amazing', NULL, '/əˈmeɪzɪŋ/', 'tuyệt vời', 'WORD', 39, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I sing a long song.', NULL, '/aɪ sɪŋ ə lɒŋ sɒŋ./', 'Tôi hát một bài hát dài.', 'SENTENCE', 39, 'EASY', topic_id),
('He likes running.', NULL, '/hiː laɪks ˈrʌnɪŋ./', 'Anh ấy thích chạy.', 'SENTENCE', 39, 'EASY', topic_id),
('I am thinking about painting.', NULL, '/aɪ æm ˈθɪŋkɪŋ əˈbaʊt ˈpeɪntɪŋ./', 'Tôi đang nghĩ về việc vẽ.', 'SENTENCE', 39, 'MEDIUM', topic_id),
('Singing is a strong passion.', NULL, '/ˈsɪŋɪŋ ɪz ə strɒŋ ˈpæʃən./', 'Ca hát là một đam mê mạnh mẽ.', 'SENTENCE', 39, 'MEDIUM', topic_id),
('Learning something new is challenging.', NULL, '/ˈlɜːrnɪŋ ˈsʌmθɪŋ njuː ɪz ˈtʃælɪndʒɪŋ./', 'Học một điều gì đó mới thật thử thách.', 'SENTENCE', 39, 'HARD', topic_id),
('Engaging in this hobby is surprisingly rewarding.', NULL, '/ɪnˈɡeɪdʒɪŋ ɪn ðɪs ˈhɒbi ɪz səˈpraɪzɪŋli rɪˈwɔːrdɪŋ./', 'Tham gia vào sở thích này thật đáng ngạc nhiên.', 'SENTENCE', 39, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Sports' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('He is strong. He is running. He is winning.', NULL, '/hiː ɪz strɒŋ. hiː ɪz ˈrʌnɪŋ. hiː ɪz ˈwɪnɪŋ./', 'Anh ấy mạnh mẽ. Anh ấy đang chạy. Anh ấy đang chiến thắng.', 'PARAGRAPH', 39, 'EASY', topic_id),
('The king is singing. He is playing a game. It is fun.', NULL, '/ðə kɪŋ ɪz ˈsɪŋɪŋ. hiː ɪz ˈpleɪɪŋ ə ɡeɪm. ɪt ɪz fʌn./', 'Nhà vua đang hát. Ông ấy đang chơi một trò chơi. Thật là vui.', 'PARAGRAPH', 39, 'EASY', topic_id),
('The young player is training. He is practicing his swing. His strength is growing every single day.', NULL, '/ðə jʌŋ ˈpleɪər ɪz ˈtreɪnɪŋ. hiː ɪz ˈpræktɪsɪŋ hɪz swɪŋ. hɪz streŋθ ɪz ˈɡrəʊɪŋ ˈevri ˈsɪŋɡəl deɪ./', 'Vận động viên trẻ đang tập luyện. Anh ấy đang luyện tập cú vung của mình. Sức mạnh của anh ấy đang tăng lên mỗi ngày.', 'PARAGRAPH', 39, 'MEDIUM', topic_id),
('Running a marathon is a long and challenging thing. I am training in the morning and evening. I am feeling strong.', NULL, '/ˈrʌnɪŋ ə ˈmærəθən ɪz ə lɒŋ ænd ˈtʃælɪndʒɪŋ θɪŋ. aɪ æm ˈtreɪnɪŋ ɪn ðə ˈmɔːrnɪŋ ænd ˈiːvnɪŋ. aɪ æm ˈfiːlɪŋ strɒŋ./', 'Chạy marathon là một việc dài và đầy thử thách. Tôi đang tập luyện vào buổi sáng và buổi tối. Tôi đang cảm thấy mạnh mẽ.', 'PARAGRAPH', 39, 'MEDIUM', topic_id),
('The ongoing championship is thrilling. We are bringing everything we have. We are thinking only of winning.', NULL, '/ðiː ˈɒnɡəʊɪŋ ˈtʃæmpiənʃɪp ɪz ˈθrɪlɪŋ. wiː ɑːr ˈbrɪŋɪŋ ˈevriθɪŋ wiː hæv. wiː ɑːr ˈθɪŋkɪŋ ˈəʊnli ɒv ˈwɪnɪŋ./', 'Giải vô địch đang diễn ra thật gay cấn. Chúng tôi đang mang đến mọi thứ chúng tôi có. Chúng tôi chỉ nghĩ đến chiến thắng.', 'PARAGRAPH', 39, 'HARD', topic_id),
('Competing at this level is exceedingly demanding. Everything hinges on split-second timing and unwavering concentration.', NULL, '/kəmˈpiːtɪŋ æt ðɪs ˈlevəl ɪz ɪkˈsiːdɪŋli dɪˈmɑːndɪŋ. ˈevriθɪŋ ˈhɪndʒɪz ɒn splɪt-ˈsekənd ˈtaɪmɪŋ ænd ʌnˈweɪvərɪŋ ˌkɒnsənˈtreɪʃən./', 'Thi đấu ở cấp độ này đòi hỏi vô cùng khắt khe. Mọi thứ phụ thuộc vào thời gian tích tắc và sự tập trung không lay chuyển.', 'PARAGRAPH', 39, 'HARD', topic_id);
END $$;

-- === ID 40: /h/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('he', NULL, '/hiː/', 'anh ấy', 'WORD', 40, 'EASY', topic_id),
('hat', NULL, '/hæt/', 'cái mũ', 'WORD', 40, 'EASY', topic_id),
('home', NULL, '/həʊm/', 'nhà', 'WORD', 40, 'MEDIUM', topic_id),
('happy', NULL, '/ˈhæpi/', 'hạnh phúc', 'WORD', 40, 'MEDIUM', topic_id),
('husband', NULL, '/ˈhʌzbənd/', 'chồng', 'WORD', 40, 'HARD', topic_id),
('household', NULL, '/ˈhaʊshəʊld/', 'gia đình, hộ gia đình', 'WORD', 40, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('He has a hat.', NULL, '/hiː hæz ə hæt./', 'Anh ấy có một cái mũ.', 'SENTENCE', 40, 'EASY', topic_id),
('How are you?', NULL, '/haʊ ɑːr juː?/', 'Bạn khỏe không?', 'SENTENCE', 40, 'EASY', topic_id),
('How is your health?', NULL, '/haʊ ɪz jɔːr helθ?/', 'Sức khỏe của bạn thế nào?', 'SENTENCE', 40, 'MEDIUM', topic_id),
('He is happy and healthy.', NULL, '/hiː ɪz ˈhæpi ænd ˈhelθi./', 'Anh ấy vui vẻ và khỏe mạnh.', 'SENTENCE', 40, 'MEDIUM', topic_id),
('Perhaps his health is happiness.', NULL, '/pərˈhæps hɪz helθ ɪz ˈhæpinəs./', 'Có lẽ sức khỏe của anh ấy là hạnh phúc.', 'SENTENCE', 40, 'HARD', topic_id),
('He has a history of heart issues.', NULL, '/hiː hæz ə ˈhɪstəri ɒv hɑːrt ˈɪʃuːz./', 'Anh ấy có tiền sử bệnh tim.', 'SENTENCE', 40, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Holidays' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('He is here. He has a hat. He is happy.', NULL, '/hiː ɪz hɪər. hiː hæz ə hæt. hiː ɪz ˈhæpi./', 'Anh ấy ở đây. Anh ấy có một cái mũ. Anh ấy đang vui.', 'PARAGRAPH', 40, 'EASY', topic_id),
('How is the hotel? I hope he is happy. He has a hard job.', NULL, '/haʊ ɪz ðə həʊˈtel? aɪ həʊp hiː ɪz ˈhæpi. hiː hæz ə hɑːrd dʒɒb./', 'Khách sạn thế nào? Tôi hy vọng anh ấy hạnh phúc. Anh ấy có một công việc vất vả.', 'PARAGRAPH', 40, 'EASY', topic_id),
('Helen is happy on her holiday. She has a huge hotel room. Her husband is happy, too. How wonderful!', NULL, '/ˈhelən ɪz ˈhæpi ɒn hɜːr ˈhɒlədeɪ. ʃiː hæz ə hjuːdʒ həʊˈtel ruːm. hɜːr ˈhʌzbənd ɪz ˈhæpi, tuː. haʊ ˈwʌndərfəl!/', 'Helen hạnh phúc trong kỳ nghỉ của mình. Cô ấy có một phòng khách sạn khổng lồ. Chồng cô ấy cũng hạnh phúc. Thật tuyệt vời!', 'PARAGRAPH', 40, 'MEDIUM', topic_id),
('How do you plan a holiday? Perhaps I should ask for help. I have no idea how to book a hotel or a flight.', NULL, '/haʊ duː juː plæn ə ˈhɒlədeɪ? pərˈhæps aɪ ʃʊd ɑːsk fɔːr help. aɪ hæv nəʊ aɪˈdɪə haʊ tuː bʊk ə həʊˈtel ɔːr ə flaɪt./', 'Bạn lên kế hoạch cho một kỳ nghỉ như thế nào? Có lẽ tôi nên nhờ giúp đỡ. Tôi không biết làm thế nào để đặt khách sạn hoặc chuyến bay.', 'PARAGRAPH', 40, 'MEDIUM', topic_id),
('The whole household is planning a trip to Hawaii. However, the high humidity is a huge hesitation for her husband.', NULL, '/ðə həʊl ˈhaʊshəʊld ɪz ˈplænɪŋ ə trɪp tuː həˈwaɪiː. haʊˈevər, ðə haɪ hjuːˈmɪdɪti ɪz ə hjuːdʒ ˌhezɪˈteɪʃən fɔːr hɜːr ˈhʌzbənd./', 'Cả gia đình đang lên kế hoạch cho một chuyến đi đến Hawaii. Tuy nhiên, độ ẩm cao là một do dự lớn đối với chồng cô ấy.', 'PARAGRAPH', 40, 'HARD', topic_id),
('Perhaps the historical significance of the hotel has been heavily exaggerated. I have heard hints of this from other historians.', NULL, '/pərˈhæps ðə hɪˈstɒrɪkəl sɪɡˈnɪfɪkəns ɒv ðə həʊˈtel hæz bɪn ˈhevɪli ɪɡˈzædʒəreɪtɪd. aɪ hæv hɜːrd hɪnts ɒv ðɪs frɒm ˈʌðər hɪˈstɔːriənz./', 'Có lẽ tầm quan trọng lịch sử của khách sạn đã bị phóng đại quá mức. Tôi đã nghe những gợi ý về điều này từ các nhà sử học khác.', 'PARAGRAPH', 40, 'HARD', topic_id);
END $$;

-- === ID 41: /l/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('like', NULL, '/laɪk/', 'thích', 'WORD', 41, 'EASY', topic_id),
('long', NULL, '/lɒŋ/', 'dài', 'WORD', 41, 'EASY', topic_id),
('learn', NULL, '/lɜːrn/', 'học', 'WORD', 41, 'MEDIUM', topic_id),
('lesson', NULL, '/ˈlesən/', 'bài học', 'WORD', 41, 'MEDIUM', topic_id),
('language', NULL, '/ˈlæŋɡwɪdʒ/', 'ngôn ngữ', 'WORD', 41, 'HARD', topic_id),
('literature', NULL, '/ˈlɪtərətʃər/', 'văn học', 'WORD', 41, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I like school.', NULL, '/aɪ laɪk skuːl./', 'Tôi thích trường học.', 'SENTENCE', 41, 'EASY', topic_id),
('The lesson is long.', NULL, '/ðə ˈlesən ɪz lɒŋ./', 'Bài học thật dài.', 'SENTENCE', 41, 'EASY', topic_id),
('I love local culture.', NULL, '/aɪ lʌv ˈləʊkəl ˈkʌltʃər./', 'Tôi yêu văn hóa địa phương.', 'SENTENCE', 41, 'MEDIUM', topic_id),
('Please listen carefully.', NULL, '/pliːz ˈlɪsən ˈkeərfəli./', 'Làm ơn lắng nghe cẩn thận.', 'SENTENCE', 41, 'MEDIUM', topic_id),
('Learning a local language is valuable.', NULL, '/ˈlɜːrnɪŋ ə ˈləʊkəl ˈlæŋɡwɪdʒ ɪz ˈvæljuəbəl./', 'Học ngôn ngữ địa phương rất quý giá.', 'SENTENCE', 41, 'HARD', topic_id),
('Literature reflects the soul of a people.', NULL, '/ˈlɪtərətʃər rɪˈflekts ðə səʊl ɒv ə ˈpiːpəl./', 'Văn học phản ánh tâm hồn của một dân tộc.', 'SENTENCE', 41, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I will fly. I like to fly. I feel lucky.', NULL, '/aɪ wɪl flaɪ. aɪ laɪk tuː flaɪ. aɪ fiːl ˈlʌki./', 'Tôi sẽ bay. Tôi thích bay. Tôi cảm thấy may mắn.', 'PARAGRAPH', 41, 'EASY', topic_id),
('Let''s go to the lake. The lake is lovely. It is not a long walk.', NULL, '/lets ɡəʊ tuː ðə leɪk. ðə leɪk ɪz ˈlʌvli. ɪt ɪz nɒt ə lɒŋ wɔːk./', 'Hãy đi đến hồ. Cái hồ thật đáng yêu. Đi bộ không lâu.', 'PARAGRAPH', 41, 'EASY', topic_id),
('I love to travel alone. I feel liberated. Last July, I flew to London. It was lovely.', NULL, '/aɪ lʌv tuː ˈtrævəl əˈləʊn. aɪ fiːl ˈlɪbəreɪtɪd. lɑːst dʒuːˈlaɪ, aɪ fluː tuː ˈlʌndən. ɪt wɒz ˈlʌvli./', 'Tôi thích đi du lịch một mình. Tôi cảm thấy tự do. Tháng Bảy năm ngoái, tôi đã bay đến London. Thật là đáng yêu.', 'PARAGRAPH', 41, 'MEDIUM', topic_id),
('Please look at the local map. The hotel is located on the left. You will easily find it. Call me if you feel lost.', NULL, '/pliːz lʊk æt ðə ˈləʊkəl mæp. ðə həʊˈtel ɪz ləʊˈkeɪtɪd ɒn ðə left. juː wɪl ˈiːzɪli faɪnd ɪt. kɔːl miː ɪf juː fiːl lɒst./', 'Vui lòng nhìn vào bản đồ địa phương. Khách sạn nằm ở bên trái. Bạn sẽ dễ dàng tìm thấy nó. Gọi cho tôi nếu bạn cảm thấy bị lạc.', 'PARAGRAPH', 41, 'MEDIUM', topic_id),
('The airline''s convoluted loyalty program is difficult to follow. Calculating the real value is nearly impossible for the average traveler.', NULL, '/ðiː ˈeərlaɪnz ˈkɒnvəluːtɪd ˈlɔɪəlti ˈprəʊɡræm ɪz ˈdɪfɪkəlt tuː ˈfɒləʊ. ˈkælkjəleɪtɪŋ ðə rɪəl ˈvæljuː ɪz ˈnɪərli ɪmˈpɒsəbəl fɔːr ðiː ˈævərɪdʒ ˈtrævələr./', 'Chương trình khách hàng thân thiết phức tạp của hãng hàng không rất khó theo dõi. Tính toán giá trị thực gần như không thể đối với du khách trung bình.', 'PARAGRAPH', 41, 'HARD', topic_id),
('Local dialects beautifully illustrate the cultural collateral of the region. Unfortunately, globalization has led to a palpable decline in their daily use.', NULL, '/ˈləʊkəl ˈdaɪəlekts ˈbjuːtɪfəli ˈɪləstreɪt ðə ˈkʌltʃərəl kəˈlætərəl ɒv ðə ˈriːdʒən. ʌnˈfɔːrtʃənətli, ˌɡləʊbəlaɪˈzeɪʃən hæz led tuː ə ˈpælpəbəl dɪˈklaɪn ɪn ðeər ˈdeɪli juːs./', 'Các phương ngữ địa phương minh họa đẹp đẽ tài sản văn hóa của vùng. Thật không may, toàn cầu hóa đã dẫn đến sự suy giảm rõ rệt trong việc sử dụng chúng hàng ngày.', 'PARAGRAPH', 41, 'HARD', topic_id);
END $$;

-- === ID 42: /r/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Transportation' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('red', NULL, '/red/', 'màu đỏ', 'WORD', 42, 'EASY', topic_id),
('run', NULL, '/rʌn/', 'chạy', 'WORD', 42, 'EASY', topic_id),
('car', NULL, '/kɑːr/', 'xe hơi', 'WORD', 42, 'MEDIUM', topic_id),
('street', NULL, '/striːt/', 'đường phố', 'WORD', 42, 'MEDIUM', topic_id),
('driver', NULL, '/ˈdraɪvər/', 'tài xế', 'WORD', 42, 'HARD', topic_id),
('traffic', NULL, '/ˈtræfɪk/', 'giao thông', 'WORD', 42, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('It is raining.', NULL, '/ɪt ɪz ˈreɪnɪŋ./', 'Trời đang mưa.', 'SENTENCE', 42, 'EASY', topic_id),
('The car is red.', NULL, '/ðə kɑːr ɪz red./', 'Chiếc xe màu đỏ.', 'SENTENCE', 42, 'EASY', topic_id),
('The street is very dry.', NULL, '/ðə striːt ɪz ˈveri draɪ./', 'Đường phố rất khô ráo.', 'SENTENCE', 42, 'MEDIUM', topic_id),
('I remember the rain.', NULL, '/aɪ rɪˈmembər ðə reɪn./', 'Tôi nhớ cơn mưa.', 'SENTENCE', 42, 'MEDIUM', topic_id),
('The dreary rain restricts road travel.', NULL, '/ðə ˈdrɪəri reɪn rɪˈstrɪkts rəʊd ˈtrævəl./', 'Cơn mưa buồn tẻ hạn chế việc đi lại trên đường.', 'SENTENCE', 42, 'HARD', topic_id),
('Their research predicts more extreme weather.', NULL, '/ðeər rɪˈsɜːrtʃ prɪˈdɪkts mɔːr ɪkˈstriːm ˈweðər./', 'Nghiên cứu của họ dự đoán thời tiết khắc nghiệt hơn.', 'SENTENCE', 42, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('Her car is red. She drives to work. Her job is great.', NULL, '/hɜːr kɑːr ɪz red. ʃiː draɪvz tuː wɜːrk. hɜːr dʒɒb ɪz ɡreɪt./', 'Xe của cô ấy màu đỏ. Cô ấy lái xe đi làm. Công việc của cô ấy rất tuyệt.', 'PARAGRAPH', 42, 'EASY', topic_id),
('I read the report. The driver is ready. The road is clear.', NULL, '/aɪ red ðə rɪˈpɔːrt. ðə ˈdraɪvər ɪz ˈredi. ðə rəʊd ɪz klɪər./', 'Tôi đã đọc báo cáo. Tài xế đã sẵn sàng. Con đường thông thoáng.', 'PARAGRAPH', 42, 'EASY', topic_id),
('My career requires a lot of reading. I read reports every morning. I am also preparing for a promotion.', NULL, '/maɪ kəˈrɪər rɪˈkwaɪərz ə lɒt ɒv ˈriːdɪŋ. aɪ riːd rɪˈpɔːrts ˈevri ˈmɔːrnɪŋ. aɪ æm ˈɔːlsəʊ prɪˈpeərɪŋ fɔːr ə prəˈməʊʃən./', 'Sự nghiệp của tôi đòi hỏi phải đọc rất nhiều. Tôi đọc báo cáo mỗi sáng. Tôi cũng đang chuẩn bị cho việc thăng chức.', 'PARAGRAPH', 42, 'MEDIUM', topic_id),
('Robert is a great writer. His writing is very creative. He dreams of writing a bestseller.', NULL, '/ˈrɒbərt ɪz ə ɡreɪt ˈraɪtər. hɪz ˈraɪtɪŋ ɪz ˈveri kriːˈeɪtɪv. hiː driːmz ɒv ˈraɪtɪŋ ə bestˈselər./', 'Robert là một nhà văn vĩ đại. Bài viết của anh ấy rất sáng tạo. Anh ấy mơ ước viết một cuốn sách bán chạy nhất.', 'PARAGRAPH', 42, 'MEDIUM', topic_id),
('The erroneous report created a terrible problem. The director requires a thorough review of our procedures.', NULL, '/ðiː ɪˈrəʊniəs rɪˈpɔːrt kriːˈeɪtɪd ə ˈterəbəl ˈprɒbləm. ðə dɪˈrektər rɪˈkwaɪərz ə ˈθʌrəʊ rɪˈvjuː ɒv aʊər prəˈsiːdʒərz./', 'Báo cáo sai lầm đã tạo ra một vấn đề khủng khiếp. Giám đốc yêu cầu xem xét kỹ lưỡng các thủ tục của chúng ta.', 'PARAGRAPH', 42, 'HARD', topic_id),
('Her research on corporate restructuring is groundbreaking. Her career trajectory is truly remarkable and very rare.', NULL, '/hɜːr rɪˈsɜːrtʃ ɒn ˈkɔːrpərət ˌriːˈstrʌktʃərɪŋ ɪz ˈɡraʊndbreɪkɪŋ. hɜːr kəˈrɪər trəˈdʒektəri ɪz ˈtruːli rɪˈmɑːrkəbəl ænd ˈveri reər./', 'Nghiên cứu của cô ấy về tái cấu trúc doanh nghiệp là một bước đột phá. Quỹ đạo sự nghiệp của cô ấy thực sự đáng nể và rất hiếm.', 'PARAGRAPH', 42, 'HARD', topic_id);
END $$;

-- === ID 43: /w/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('we', NULL, '/wiː/', 'chúng ta', 'WORD', 43, 'EASY', topic_id),
('wet', NULL, '/wet/', 'ẩm ướt', 'WORD', 43, 'EASY', topic_id),
('wind', NULL, '/wɪnd/', 'gió', 'WORD', 43, 'MEDIUM', topic_id),
('what', NULL, '/wɒt/', 'cái gì', 'WORD', 43, 'MEDIUM', topic_id),
('weather', NULL, '/ˈweðər/', 'thời tiết', 'WORD', 43, 'HARD', topic_id),
('worldwide', NULL, '/ˈwɜːrldwaɪd/', 'toàn thế giới', 'WORD', 43, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('What is your work?', NULL, '/wɒt ɪz jɔːr wɜːrk?/', 'Công việc của bạn là gì?', 'SENTENCE', 43, 'EASY', topic_id),
('We work well.', NULL, '/wiː wɜːrk wel./', 'Chúng ta làm việc tốt.', 'SENTENCE', 43, 'EASY', topic_id),
('Where do you work?', NULL, '/weər duː juː wɜːrk?/', 'Bạn làm việc ở đâu?', 'SENTENCE', 43, 'MEDIUM', topic_id),
('We want to work with you.', NULL, '/wiː wɒnt tuː wɜːrk wɪð juː./', 'Chúng tôi muốn làm việc với bạn.', 'SENTENCE', 43, 'MEDIUM', topic_id),
('We were wondering about the new workflow.', NULL, '/wiː wər ˈwʌndərɪŋ əˈbaʊt ðə njuː ˈwɜːrkfləʊ./', 'Chúng tôi đang tự hỏi về quy trình làm việc mới.', 'SENTENCE', 43, 'HARD', topic_id),
('The worldwide web is where we work.', NULL, '/ðə ˈwɜːrldwaɪd web ɪz weər wiː wɜːrk./', 'Mạng lưới toàn cầu là nơi chúng ta làm việc.', 'SENTENCE', 43, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Technology' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('We have Wi-Fi. It works well. We watch videos.', NULL, '/wiː hæv ˈwaɪfaɪ. ɪt wɜːrks wel. wiː wɒtʃ ˈvɪdiəʊz./', 'Chúng tôi có Wi-Fi. Nó hoạt động tốt. Chúng tôi xem video.', 'PARAGRAPH', 43, 'EASY', topic_id),
('What is this? It is a new watch. It is white.', NULL, '/wɒt ɪz ðɪs? ɪt ɪz ə njuː wɒtʃ. ɪt ɪz waɪt./', 'Cái gì đây? Nó là một cái đồng hồ mới. Nó màu trắng.', 'PARAGRAPH', 43, 'EASY', topic_id),
('We want a new website. The old one was very weak. We will work with a web designer.', NULL, '/wiː wɒnt ə njuː ˈwebsaɪt. ðiː əʊld wʌn wɒz ˈveri wiːk. wiː wɪl wɜːrk wɪð ə web dɪˈzaɪnər./', 'Chúng tôi muốn một trang web mới. Cái cũ rất yếu. Chúng tôi sẽ làm việc với một nhà thiết kế web.', 'PARAGRAPH', 43, 'MEDIUM', topic_id),
('What is the weather? Wait, I will check my watch. The wind will be strong.', NULL, '/wɒt ɪz ðə ˈweðər? weɪt, aɪ wɪl tʃek maɪ wɒtʃ. ðə wɪnd wɪl biː strɒŋ./', 'Thời tiết thế nào? Đợi, tôi sẽ kiểm tra đồng hồ của mình. Gió sẽ mạnh.', 'PARAGRAPH', 43, 'MEDIUM', topic_id),
('Wireless technology works wonderfully. We were always wishing for this twenty years ago. Now, it''s everywhere.', NULL, '/ˈwaɪərləs tekˈnɒlədʒi wɜːrks ˈwʌndərfəli. wiː wər ˈɔːlweɪz ˈwɪʃɪŋ fɔːr ðɪs ˈtwenti jɪərz əˈɡəʊ. naʊ, ɪts ˈevriweər./', 'Công nghệ không dây hoạt động tuyệt vời. Chúng ta đã luôn mong ước điều này hai mươi năm trước. Bây giờ, nó ở khắp mọi nơi.', 'PARAGRAPH', 43, 'HARD', topic_id),
('We will require powerful hardware. The software must work without question. We are well aware of the work involved.', NULL, '/wiː wɪl rɪˈkwaɪər ˈpaʊərfəl ˈhɑːrdweər. ðə ˈsɒftweər mʌst wɜːrk wɪðˈaʊt ˈkwestʃən. wiː ɑːr wel əˈweər ɒv ðə wɜːrk ɪnˈvɒlvd./', 'Chúng ta sẽ yêu cầu phần cứng mạnh mẽ. Phần mềm phải hoạt động không có thắc mắc. Chúng tôi nhận thức rõ về công việc liên quan.', 'PARAGRAPH', 43, 'HARD', topic_id);
END $$;

-- === ID 44: /j/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('yes', NULL, '/jes/', 'vâng', 'WORD', 44, 'EASY', topic_id),
('you', NULL, '/juː/', 'bạn', 'WORD', 44, 'EASY', topic_id),
('year', NULL, '/jɪər/', 'năm', 'WORD', 44, 'MEDIUM', topic_id),
('young', NULL, '/jʌŋ/', 'trẻ', 'WORD', 44, 'MEDIUM', topic_id),
('university', NULL, '/ˌjuːnɪˈvɜːrsəti/', 'đại học', 'WORD', 44, 'HARD', topic_id),
('opinion', NULL, '/əˈpɪnjən/', 'ý kiến', 'WORD', 44, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('Yes, I like music.', NULL, '/jes, aɪ laɪk ˈmjuːzɪk./', 'Vâng, tôi thích âm nhạc.', 'SENTENCE', 44, 'EASY', topic_id),
('You are young.', NULL, '/juː ɑːr jʌŋ./', 'Bạn còn trẻ.', 'SENTENCE', 44, 'EASY', topic_id),
('What is your opinion?', NULL, '/wɒt ɪz jɔːr əˈpɪnjən?/', 'Ý kiến của bạn là gì?', 'SENTENCE', 44, 'MEDIUM', topic_id),
('The yellow violin is beautiful.', NULL, '/ðə ˈjeləʊ ˌvaɪəˈlɪn ɪz ˈbjuːtɪfəl./', 'Cây vĩ cầm màu vàng thật đẹp.', 'SENTENCE', 44, 'MEDIUM', topic_id),
('His unique perspective is beyond compare.', NULL, '/hɪz juːˈniːk pərˈspektɪv ɪz bɪˈjɒnd kəmˈpeər./', 'Quan điểm độc đáo của anh ấy là không thể so sánh được.', 'SENTENCE', 44, 'HARD', topic_id),
('The jury''s opinion was unanimous.', NULL, '/ðə ˈdʒʊəriz əˈpɪnjən wɒz juːˈnænɪməs./', 'Ý kiến của ban giám khảo là đồng nhất.', 'SENTENCE', 44, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('Yes, I will see you. I will see you next year. You are a good student.', NULL, '/jes, aɪ wɪl siː juː. aɪ wɪl siː juː nekst jɪər. juː ɑːr ə ɡʊd ˈstjuːdənt./', 'Vâng, tôi sẽ gặp bạn. Tôi sẽ gặp bạn vào năm sau. Bạn là một học sinh giỏi.', 'PARAGRAPH', 44, 'EASY', topic_id),
('Are you new here? Yes. I am a young student. I like it here.', NULL, '/ɑːr juː njuː hɪər? jes. aɪ æm ə jʌŋ ˈstjuːdənt. aɪ laɪk ɪt hɪər./', 'Bạn mới đến đây à? Vâng. Tôi là một sinh viên trẻ. Tôi thích ở đây.', 'PARAGRAPH', 44, 'EASY', topic_id),
('Next year, I will go to university. My parents are happy. Yes, I am excited about my future.', NULL, '/nekst jɪər, aɪ wɪl ɡəʊ tuː ˌjuːnɪˈvɜːrsəti. maɪ ˈpeərənts ɑːr ˈhæpi. jes, aɪ æm ɪkˈsaɪtɪd əˈbaʊt maɪ ˈfjuːtʃər./', 'Năm sau, tôi sẽ vào đại học. Bố mẹ tôi rất vui. Vâng, tôi rất hào hứng với tương lai của mình.', 'PARAGRAPH', 44, 'MEDIUM', topic_id),
('What is your opinion on my new project? Yes, I value your view. You always have unique ideas.', NULL, '/wɒt ɪz jɔːr əˈpɪnjən ɒn maɪ njuː ˈprɒdʒekt? jes, aɪ ˈvæljuː jɔːr vjuː. juː ˈɔːlweɪz hæv juːˈniːk aɪˈdɪəz./', 'Ý kiến của bạn về dự án mới của tôi là gì? Vâng, tôi đánh giá cao quan điểm của bạn. Bạn luôn có những ý tưởng độc đáo.', 'PARAGRAPH', 44, 'MEDIUM', topic_id),
('My future plans are, in my opinion, unique. I want to build a new university. Yes, it''s a huge undertaking.', NULL, '/maɪ ˈfjuːtʃər plænz ɑːr, ɪn maɪ əˈpɪnjən, juːˈniːk. aɪ wɒnt tuː bɪld ə njuː ˌjuːnɪˈvɜːrsəti. jes, ɪts ə hjuːdʒ ˌʌndərˈteɪkɪŋ./', 'Kế hoạch tương lai của tôi, theo tôi, là độc nhất. Tôi muốn xây một trường đại học mới. Vâng, đó là một công việc to lớn.', 'PARAGRAPH', 44, 'HARD', topic_id),
('Yesterday, the young entrepreneur unveiled his vision. His unique use of technology beyond the usual parameters yielded amazing results.', NULL, '/ˈjestərdeɪ, ðə jʌŋ ˌɒntrəprəˈnɜːr ʌnˈveɪld hɪz ˈvɪʒən. hɪz juːˈniːk juːs ɒv tekˈnɒlədʒi bɪˈjɒnd ðə ˈjuːʒuəl pəˈræmɪtərz ˈjiːldɪd əˈmeɪzɪŋ rɪˈzʌlts./', 'Hôm qua, doanh nhân trẻ đã tiết lộ tầm nhìn của mình. Việc sử dụng công nghệ độc đáo của anh ấy vượt ra ngoài các thông số thông thường đã mang lại kết quả đáng kinh ngạc.', 'PARAGRAPH', 44, 'HARD', topic_id);
END $$;

-- === ID 29: /f/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('if', NULL, '/ɪf/', 'nếu', 'WORD', 29, 'EASY', topic_id),
('fish', NULL, '/fɪʃ/', 'con cá', 'WORD', 29, 'EASY', topic_id),
('food', NULL, '/fuːd/', 'thức ăn', 'WORD', 29, 'MEDIUM', topic_id),
('fresh', NULL, '/freʃ/', 'tươi', 'WORD', 29, 'MEDIUM', topic_id),
('favorite', NULL, '/ˈfeɪvərɪt/', 'yêu thích', 'WORD', 29, 'HARD', topic_id),
('flavorful', NULL, '/ˈfleɪvərfəl/', 'đầy hương vị', 'WORD', 29, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('He is my father.', NULL, '/hiː ɪz maɪ ˈfɑːðər./', 'Ông ấy là bố tôi.', 'SENTENCE', 29, 'EASY', topic_id),
('I feel fine, thanks.', NULL, '/aɪ fiːl faɪn, θæŋks./', 'Tôi thấy ổn, cảm ơn.', 'SENTENCE', 29, 'EASY', topic_id),
('My family has five people.', NULL, '/maɪ ˈfæməli hæz faɪv ˈpiːpəl./', 'Gia đình tôi có năm người.', 'SENTENCE', 29, 'MEDIUM', topic_id),
('My father is a farmer.', NULL, '/maɪ ˈfɑːðər ɪz ə ˈfɑːrmər./', 'Bố tôi là một nông dân.', 'SENTENCE', 29, 'MEDIUM', topic_id),
('My father is a fantastic figure in my life.', NULL, '/maɪ ˈfɑːðər ɪz ə fænˈtæstɪk ˈfɪɡər ɪn maɪ laɪf./', 'Bố tôi là một hình mẫu tuyệt vời trong đời tôi.', 'SENTENCE', 29, 'HARD', topic_id),
('We often face difficulties, but we face them together.', NULL, '/wiː ˈɒfən feɪs ˈdɪfɪkəltiz, bʌt wiː feɪs ðem təˈɡeðər./', 'Chúng tôi thường đối mặt với khó khăn, nhưng chúng tôi đối mặt với chúng cùng nhau.', 'SENTENCE', 29, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I have a new phone. I feel fine. My friend is far away.', NULL, '/aɪ hæv ə njuː fəʊn. aɪ fiːl faɪn. maɪ frend ɪz fɑːr əˈweɪ./', 'Tôi có một chiếc điện thoại mới. Tôi cảm thấy ổn. Bạn tôi ở xa.', 'PARAGRAPH', 29, 'EASY', topic_id),
('My father has a farm. He has five fish. He finds food for them.', NULL, '/maɪ ˈfɑːðər hæz ə fɑːrm. hiː hæz faɪv fɪʃ. hiː faɪndz fuːd fɔːr ðem./', 'Bố tôi có một trang trại. Ông ấy có năm con cá. Ông ấy tìm thức ăn cho chúng.', 'PARAGRAPH', 29, 'EASY', topic_id),
('My future job is a software developer. I find it difficult, but full of fun. I feel I have found my passion.', NULL, '/maɪ ˈfjuːtʃər dʒɒb ɪz ə ˈsɒftweər dɪˈveləpər. aɪ faɪnd ɪt ˈdɪfɪkəlt, bʌt fʊl ɒv fʌn. aɪ fiːl aɪ hæv faʊnd maɪ ˈpæʃən./', 'Công việc tương lai của tôi là một nhà phát triển phần mềm. Tôi thấy nó khó, nhưng đầy niềm vui. Tôi cảm thấy tôi đã tìm thấy đam mê của mình.', 'PARAGRAPH', 29, 'MEDIUM', topic_id),
('I often feel afraid of failure. My father offers me advice. "Face your fears. Find your strength." I feel better after.', NULL, '/aɪ ˈɒfən fiːl əˈfreɪd ɒv ˈfeɪljər. maɪ ˈfɑːðər ˈɒfərz miː ədˈvaɪs. "feɪs jɔːr fɪərz. faɪnd jɔːr streŋθ." aɪ fiːl ˈbetər ˈɑːftər./', 'Tôi thường cảm thấy sợ hãi thất bại. Bố tôi cho tôi lời khuyên. "Hãy đối mặt với nỗi sợ của bạn. Tìm sức mạnh của bạn." Tôi cảm thấy tốt hơn sau đó.', 'PARAGRAPH', 29, 'MEDIUM', topic_id),
('Effective financial planning for future-facing fields is often difficult. Few feel fully confident, offering different, often conflicting, perspectives. Finding factual information is fundamental.', NULL, '/ɪˈfektɪv faɪˈnænʃəl ˈplænɪŋ fɔːr ˈfjuːtʃər-ˈfeɪsɪŋ fiːldz ɪz ˈɒfən ˈdɪfɪkəlt. fjuː fiːl ˈfʊli ˈkɒnfɪdənt, ˈɒfərɪŋ ˈdɪfrənt, ˈɒfən kənˈflɪktɪŋ, pərˈspektɪvz. ˈfaɪndɪŋ ˈfæktʃuəl ˌɪnfərˈmeɪʃən ɪz ˌfʌndəˈmentəl./', 'Lập kế hoạch tài chính hiệu quả cho các lĩnh vực hướng tới tương lai thường rất khó khăn. Rất ít người cảm thấy hoàn toàn tự tin, đưa ra những quan điểm khác nhau, thường mâu thuẫn. Tìm kiếm thông tin thực tế là cơ bản.', 'PARAGRAPH', 29, 'HARD', topic_id),
('Our firm''s focus is on financial derivatives. We frequently find ourselves facing stiff competition. Our future success depends on finding flexible, effective solutions.', NULL, '/aʊər fɜːrmz ˈfəʊkəs ɪz ɒn faɪˈnænʃəl dɪˈrɪvətɪvz. wiː ˈfriːkwəntli faɪnd aʊərˈselvz ˈfeɪsɪŋ stɪf ˌkɒmpɪˈtɪʃən. aʊər ˈfjuːtʃər səkˈses dɪˈpendz ɒn ˈfaɪndɪŋ ˈfleksəbəl, ɪˈfektɪv səˈluːʃənz./', 'Trọng tâm của công ty chúng tôi là về các công cụ tài chính phái sinh. Chúng tôi thường xuyên thấy mình phải đối mặt với sự cạnh tranh gay gắt. Thành công trong tương lai của chúng tôi phụ thuộc vào việc tìm kiếm các giải pháp linh hoạt, hiệu quả.', 'PARAGRAPH', 29, 'HARD', topic_id);
END $$;

-- === ID 30: /v/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('van', NULL, '/væn/', 'xe van', 'WORD', 30, 'EASY', topic_id),
('visit', NULL, '/ˈvɪzɪt/', 'thăm', 'WORD', 30, 'EASY', topic_id),
('very', NULL, '/ˈveri/', 'rất', 'WORD', 30, 'MEDIUM', topic_id),
('view', NULL, '/vjuː/', 'quang cảnh', 'WORD', 30, 'MEDIUM', topic_id),
('valuable', NULL, '/ˈvæljuəbəl/', 'có giá trị', 'WORD', 30, 'HARD', topic_id),
('various', NULL, '/ˈveəriəs/', 'đa dạng', 'WORD', 30, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I have a van.', NULL, '/aɪ hæv ə væn./', 'Tôi có một chiếc xe van.', 'SENTENCE', 30, 'EASY', topic_id),
('I love the view.', NULL, '/aɪ lʌv ðə vjuː./', 'Tôi yêu quang cảnh.', 'SENTENCE', 30, 'EASY', topic_id),
('He has a very nice voice.', NULL, '/hiː hæz ə ˈveri naɪs vɔɪs./', 'Anh ấy có một giọng nói rất hay.', 'SENTENCE', 30, 'MEDIUM', topic_id),
('We love watching videos.', NULL, '/wiː lʌv ˈwɒtʃɪŋ ˈvɪdiəʊz./', 'Chúng tôi thích xem video.', 'SENTENCE', 30, 'MEDIUM', topic_id),
('This violin is very valuable.', NULL, '/ðɪs ˌvaɪəˈlɪn ɪz ˈveri ˈvæljuəbəl./', 'Cây đàn vi-ô-lông này rất giá trị.', 'SENTENCE', 30, 'HARD', topic_id),
('His creative vision is evident in every movie.', NULL, '/hɪz kriːˈeɪtɪv ˈvɪʒən ɪz ˈevɪdənt ɪn ˈevri ˈmuːvi./', 'Tầm nhìn sáng tạo của ông ấy thể hiện rõ trong mỗi bộ phim.', 'SENTENCE', 30, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I have a van. I drive it. I feel very alive.', NULL, '/aɪ hæv ə væn. aɪ draɪv ɪt. aɪ fiːl ˈveri əˈlaɪv./', 'Tôi có một chiếc xe van. Tôi lái nó. Tôi cảm thấy rất sống động.', 'PARAGRAPH', 30, 'EASY', topic_id),
('I love vegetables. They are very good. I have them every day.', NULL, '/aɪ lʌv ˈvedʒtəbəlz. ðeɪ ɑːr ˈveri ɡʊd. aɪ hæv ðem ˈevri deɪ./', 'Tôi yêu rau củ. Chúng rất tốt. Tôi ăn chúng mỗi ngày.', 'PARAGRAPH', 30, 'EASY', topic_id),
('I have valuable advice. Visit your doctor every year. Vegetables are very important for a healthy life.', NULL, '/aɪ hæv ˈvæljuəbəl ədˈvaɪs. ˈvɪzɪt jɔːr ˈdɒktər ˈevri jɪər. ˈvedʒtəbəlz ɑːr ˈveri ɪmˈpɔːrtənt fɔːr ə ˈhelθi laɪf./', 'Tôi có lời khuyên quý giá. Hãy đi khám bác sĩ hàng năm. Rau củ rất quan trọng cho một cuộc sống khỏe mạnh.', 'PARAGRAPH', 30, 'MEDIUM', topic_id),
('We visited a new village. The view was very beautiful. We loved our vacation very much.', NULL, '/wiː ˈvɪzɪtɪd ə njuː ˈvɪlɪdʒ. ðə vjuː wɒz ˈveri ˈbjuːtɪfəl. wiː lʌvd aʊər vəˈkeɪʃən ˈveri mʌtʃ./', 'Chúng tôi đã đến thăm một ngôi làng mới. Quang cảnh rất đẹp. Chúng tôi rất yêu kỳ nghỉ của mình.', 'PARAGRAPH', 30, 'MEDIUM', topic_id),
('His recovery from the severe virus was perceived as a victory. The valuable advice he received from various specialists proved vital. He avoided a very grave outcome.', NULL, '/hɪz rɪˈkʌvəri frɒm ðə sɪˈvɪər ˈvaɪrəs wɒz pərˈsiːvd æz ə ˈvɪktəri. ðə ˈvæljuəbəl ədˈvaɪs hiː rɪˈsiːvd frɒm ˈveəriəs ˈspeʃəlɪsts pruːvd ˈvaɪtəl. hiː əˈvɔɪdɪd ə ˈveri ɡreɪv ˈaʊtkʌm./', 'Việc anh ấy hồi phục sau con vi-rút nghiêm trọng được coi là một chiến thắng. Lời khuyên quý giá mà anh ấy nhận được từ các chuyên gia khác nhau đã chứng tỏ là sống còn. Anh ấy đã tránh được một kết cục rất nghiêm trọng.', 'PARAGRAPH', 30, 'HARD', topic_id),
('We are investigating the vaccine''s effectiveness. We have reviewed various studies. The available evidence suggests it provides very robust protection.', NULL, '/wiː ɑːr ɪnˈvestɪɡeɪtɪŋ ðə ˈvæksiːnz ɪˈfektɪvnəs. wiː hæv rɪˈvjuːd ˈveəriəs ˈstʌdiz. ðiː əˈveɪləbəl ˈevɪdəns səgˈdʒests ɪt prəˈvaɪdz ˈveri rəʊˈbʌst prəˈtekʃən./', 'Chúng tôi đang điều tra hiệu quả của vắc-xin. Chúng tôi đã xem xét các nghiên cứu khác nhau. Bằng chứng có sẵn cho thấy nó cung cấp sự bảo vệ rất mạnh mẽ.', 'PARAGRAPH', 30, 'HARD', topic_id);
END $$;

-- === ID 1: /ɪ/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('sit', NULL, '/sɪt/', 'ngồi', 'WORD', 1, 'EASY', topic_id),
('big', NULL, '/bɪɡ/', 'to', 'WORD', 1, 'EASY', topic_id),
('sister', NULL, '/ˈsɪstər/', 'chị gái', 'WORD', 1, 'MEDIUM', topic_id),
('kitchen', NULL, '/ˈkɪtʃɪn/', 'nhà bếp', 'WORD', 1, 'MEDIUM', topic_id),
('difficult', NULL, '/ˈdɪfɪkəlt/', 'khó', 'WORD', 1, 'HARD', topic_id),
('inhabitant', NULL, '/ɪnˈhæbɪtənt/', 'cư dân', 'WORD', 1, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('This is a big pig.', NULL, '/ðɪs ɪz ə bɪɡ pɪɡ./', 'Đây là một con lợn to.', 'SENTENCE', 1, 'EASY', topic_id),
('The fish is little.', NULL, '/ðə fɪʃ ɪz ˈlɪtəl./', 'Con cá thì nhỏ.', 'SENTENCE', 1, 'EASY', topic_id),
('I think this kitten is sick.', NULL, '/aɪ θɪŋk ðɪs ˈkɪtən ɪz sɪk./', 'Tôi nghĩ con mèo con này bị ốm.', 'SENTENCE', 1, 'MEDIUM', topic_id),
('Did you visit the reptile exhibit?', NULL, '/dɪd juː ˈvɪzɪt ðə ˈreptaɪl ɪɡˈzɪbɪt?/', 'Bạn đã thăm triển lãm bò sát chưa?', 'SENTENCE', 1, 'MEDIUM', topic_id),
('This indigenous species exhibits distinct characteristics.', NULL, '/ðɪs ɪnˈdɪdʒɪnəs ˈspiːʃiːz ɪɡˈzɪbɪts dɪˈstɪŋkt ˌkærəktəˈrɪstɪks./', 'Loài bản địa này thể hiện những đặc điểm riêng biệt.', 'SENTENCE', 1, 'HARD', topic_id),
('The diminishing habitat is a significant issue for this timid animal.', NULL, '/ðə dɪˈmɪnɪʃɪŋ ˈhæbɪtæt ɪz ə sɪɡˈnɪfɪkənt ˈɪʃuː fɔːr ðɪs ˈtɪmɪd ˈænɪməl./', 'Môi trường sống bị thu hẹp là một vấn đề đáng kể đối với loài động vật nhút nhát này.', 'SENTENCE', 1, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('This is Tim. He is my big brother. We sit and read big books.', NULL, '/ðɪs ɪz tɪm. hiː ɪz maɪ bɪɡ ˈbrʌðər. wiː sɪt ænd riːd bɪɡ bʊks./', 'Đây là Tim. Anh ấy là anh trai tôi. Chúng tôi ngồi và đọc những cuốn sách lớn.', 'PARAGRAPH', 1, 'EASY', topic_id),
('I sit in class. I have a big book. English is not difficult. I think it is interesting.', NULL, '/aɪ sɪt ɪn klɑːs. aɪ hæv ə bɪɡ bʊk. ˈɪŋɡlɪʃ ɪz nɒt ˈdɪfɪkəlt. aɪ θɪŋk ɪt ɪz ˈɪntrəstɪŋ./', 'Tôi ngồi trong lớp. Tôi có một quyển sách to. Tiếng Anh không khó. Tôi nghĩ nó thú vị.', 'PARAGRAPH', 1, 'EASY', topic_id),
('In our history class, we discussed a significant event. The information was interesting. Our teacher, Mr. Smith, gave us a list of things to read.', NULL, '/ɪn aʊər ˈhɪstəri klɑːs, wiː dɪˈskʌst ə sɪɡˈnɪfɪkənt ɪˈvent. ðiː ˌɪnfərˈmeɪʃən wɒz ˈɪntrəstɪŋ. aʊər ˈtiːtʃər, ˈmɪstər smɪθ, ɡeɪv ʌs ə lɪst ɒv θɪŋz tuː riːd./', 'Trong giờ lịch sử, chúng tôi đã thảo luận về một sự kiện quan trọng. Thông tin rất thú vị. Thầy Smith đã cho chúng tôi một danh sách những thứ cần đọc.', 'PARAGRAPH', 1, 'MEDIUM', topic_id),
('Kim is in the library with his sister. They are finishing their physics homework. It is a bit difficult, but they think they can finish it.', NULL, '/kɪm ɪz ɪn ðə ˈlaɪbrəri wɪð hɪz ˈsɪstər. ðeɪ ɑːr ˈfɪnɪʃɪŋ ðeər ˈfɪzɪks ˈhəʊmwɜːrk. ɪt ɪz ə bɪt ˈdɪfɪkəlt, bʌt ðeɪ θɪŋk ðeɪ kæn ˈfɪnɪʃ ɪt./', 'Kim đang ở thư viện với chị gái. Họ đang hoàn thành bài tập vật lý. Nó hơi khó, nhưng họ nghĩ họ có thể hoàn thành nó.', 'PARAGRAPH', 1, 'MEDIUM', topic_id),
('Linguistics is an intricate field. It involves the critical analysis of syntax, phonology, and morphology. This distinction is significant for any aspiring linguist.', NULL, '/lɪŋˈɡwɪstɪks ɪz ən ˈɪntrɪkət fiːld. ɪt ɪnˈvɒlvz ðə ˈkrɪtɪkəl əˈnæləsɪs ɒv ˈsɪntæks, fəˈnɒlədʒi, ænd mɔːrˈfɒlədʒi. ðɪs dɪˈstɪŋkʃən ɪz sɪɡˈnɪfɪkənt fɔːr ˈeni əˈspaɪərɪŋ ˈlɪŋɡwɪst./', 'Ngôn ngữ học là một lĩnh vực phức tạp. Nó bao gồm việc phân tích phê bình cú pháp, âm vị học và hình thái học. Sự phân biệt này rất quan trọng đối với bất kỳ nhà ngôn ngữ học nào.', 'PARAGRAPH', 1, 'HARD', topic_id),
('The institute’s initiative to digitalize historical scripts is ambitious. It requires significant financial backing and meticulous technical implementation to mitigate risks.', NULL, '/ðiː ˈɪnstɪtjuːts ɪˈnɪʃətɪv tuː ˈdɪdʒɪtəlaɪz hɪˈstɒrɪkəl skrɪpts ɪz æmˈbɪʃəs. ɪt rɪˈkwaɪərz sɪɡˈnɪfɪkənt faɪˈnænʃəl ˈbækɪŋ ænd mɪˈtɪkjələs ˈteknɪkəl ˌɪmplɪmenˈteɪʃən tuː ˈmɪtɪɡeɪt rɪsks./', 'Sáng kiến số hóa các bản thảo lịch sử của viện là rất tham vọng. Nó đòi hỏi sự hỗ trợ tài chính đáng kể và triển khai kỹ thuật tỉ mỉ để giảm thiểu rủi ro.', 'PARAGRAPH', 1, 'HARD', topic_id);
END $$;

---

-- === ID 2: /i:/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('eat', NULL, '/iːt/', 'ăn', 'WORD', 2, 'EASY', topic_id),
('tea', NULL, '/tiː/', 'trà', 'WORD', 2, 'EASY', topic_id),
('green', NULL, '/ɡriːn/', 'màu xanh', 'WORD', 2, 'MEDIUM', topic_id),
('cheese', NULL, '/tʃiːz/', 'phô mai', 'WORD', 2, 'MEDIUM', topic_id),
('caffeine', NULL, '/ˈkæfiːn/', 'caffeine', 'WORD', 2, 'HARD', topic_id),
('cuisine', NULL, '/kwɪˈziːn/', 'ẩm thực', 'WORD', 2, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I like to read.', NULL, '/aɪ laɪk tuː riːd./', 'Tôi thích đọc sách.', 'SENTENCE', 2, 'EASY', topic_id),
('We see the green trees.', NULL, '/wiː siː ðə ɡriːn triːz./', 'Chúng tôi thấy những cái cây xanh.', 'SENTENCE', 2, 'EASY', topic_id),
('She believes reading is deeply relaxing.', NULL, '/ʃiː bɪˈliːvz ˈriːdɪŋ ɪz ˈdiːpli rɪˈlæksɪŋ./', 'Cô ấy tin rằng đọc sách giúp thư giãn sâu.', 'SENTENCE', 2, 'MEDIUM', topic_id),
('He needs to be free to ski.', NULL, '/hiː niːdz tuː biː friː tuː skiː./', 'Anh ấy cần được tự do để trượt tuyết.', 'SENTENCE', 2, 'MEDIUM', topic_id),
('We agreed to meet for the museum screening.', NULL, '/wiː əˈɡriːd tuː miːt fɔːr ðə mjuːˈziəm ˈskriːnɪŋ./', 'Chúng tôi đã đồng ý gặp nhau ở buổi chiếu phim của bảo tàng.', 'SENTENCE', 2, 'HARD', topic_id),
('He feels serene when he is deep in his reading.', NULL, '/hiː fiːlz səˈriːn wen hiː ɪz diːp ɪn hɪz ˈriːdɪŋ./', 'Anh ấy cảm thấy thanh thản khi đắm chìm vào việc đọc.', 'SENTENCE', 2, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('We need to eat. We eat meat. We drink tea. I feel great.', NULL, '/wiː niːd tuː iːt. wiː iːt miːt. wiː drɪŋk tiː. aɪ fiːl ɡreɪt./', 'Chúng ta cần ăn. Chúng ta ăn thịt. Chúng ta uống trà. Tôi cảm thấy tuyệt.', 'PARAGRAPH', 2, 'EASY', topic_id),
('We need to sleep. Sleep is key. I sleep for three hours. I need deep sleep.', NULL, '/wiː niːd tuː sliːp. sliːp ɪz kiː. aɪ sliːp fɔːr θriː aʊərz. aɪ niːd diːp sliːp./', 'Chúng ta cần ngủ. Giấc ngủ là chìa khóa. Tôi ngủ ba tiếng. Tôi cần ngủ sâu.', 'PARAGRAPH', 2, 'EASY', topic_id),
('He feels weak. He needs to eat some meat and green beans. A healthy meal will make him feel deep relief.', NULL, '/hiː fiːlz wiːk. hiː niːdz tuː iːt sʌm miːt ænd ɡriːn biːnz. ə ˈhelθi miːl wɪl meɪk hɪm fiːl diːp rɪˈliːf./', 'Anh ấy cảm thấy yếu. Anh ấy cần ăn thịt và đậu xanh. Một bữa ăn lành mạnh sẽ làm anh ấy cảm thấy nhẹ nhõm sâu sắc.', 'PARAGRAPH', 2, 'MEDIUM', topic_id),
('She believes in eating clean. She avoids processed ingredients. Her dream is to teach people about healthy eating. She feels it is her duty.', NULL, '/ʃiː bɪˈliːvz ɪn ˈiːtɪŋ kliːn. ʃiː əˈvɔɪdz ˈprəʊsest ɪnˈɡriːdiənts. hɜːr driːm ɪz tuː tiːtʃ ˈpiːpəl əˈbaʊt ˈhelθi ˈiːtɪŋ. ʃiː fiːlz ɪt ɪz hɜːr ˈdjuːti./', 'Cô ấy tin vào việc ăn sạch. Cô ấy tránh các thành phần chế biến sẵn. Ước mơ của cô là dạy mọi người về ăn uống lành mạnh. Cô ấy cảm thấy đó là nghĩa vụ của mình.', 'PARAGRAPH', 2, 'MEDIUM', topic_id),
('Achieving peak physical condition requires esteem, belief, and weekly dedication. One must eat lean proteins, green vegetables, and decrease needless caffeine intake.', NULL, '/əˈtʃiːvɪŋ piːk ˈfɪzɪkəl kənˈdɪʃən rɪˈkwaɪərz ɪˈstiːm, bɪˈliːf, ænd ˈwiːkli ˌdedɪˈkeɪʃən. wʌn mʌst iːt liːn ˈprəʊtiːnz, ɡriːn ˈvedʒtəbəlz, ænd dɪˈkriːs ˈniːdləs ˈkæfiːn ˈɪnteɪk./', 'Đạt được tình trạng thể chất đỉnh cao đòi hỏi lòng tự trọng, niềm tin và sự cống hiến hàng tuần. Người ta phải ăn protein nạc, rau xanh và giảm lượng caffeine không cần thiết.', 'PARAGRAPH', 2, 'HARD', topic_id),
('This new dietary regime frequently receives critiques. People feel it''s too extreme and elitist. However, preliminary studies reveal intriguing, albeit inconclusive, results.', NULL, '/ðɪs njuː ˈdaɪətəri reɪˈʒiːm ˈfriːkwəntli rɪˈsiːvz krɪˈtiːks. ˈpiːpəl fiːl ɪts tuː ɪkˈstriːm ænd ɪˈliːtɪst. haʊˈevər, prɪˈlɪmɪnəri ˈstʌdiz rɪˈviːl ɪnˈtriːɡɪŋ, ɔːlˈbiːɪt ˌɪnkənˈkluːsɪv, rɪˈzʌlts./', 'Chế độ ăn kiêng mới này thường xuyên nhận được những lời chỉ trích. Mọi người cảm thấy nó quá cực đoan và tinh hoa. Tuy nhiên, các nghiên cứu sơ bộ cho thấy những kết quả hấp dẫn, mặc dù không kết luận.', 'PARAGRAPH', 2, 'HARD', topic_id);
END $$;

---

-- === ID 3: /e/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('bed', NULL, '/bed/', 'giường', 'WORD', 3, 'EASY', topic_id),
('ten', NULL, '/ten/', 'mười', 'WORD', 3, 'EASY', topic_id),
('get', NULL, '/ɡet/', 'nhận', 'WORD', 3, 'MEDIUM', topic_id),
('check', NULL, '/tʃek/', 'kiểm tra', 'WORD', 3, 'MEDIUM', topic_id),
('schedule', NULL, '/ˈʃedjuːl/', '(lịch) trình', 'WORD', 3, 'HARD', topic_id),
('efficient', NULL, '/ɪˈfɪʃənt/', 'hiệu quả', 'WORD', 3, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('The weather is wet.', NULL, '/ðə ˈweðər ɪz wet./', 'Thời tiết ẩm ướt.', 'SENTENCE', 3, 'EASY', topic_id),
('Get the red umbrella.', NULL, '/ɡet ðə red ʌmˈbrelə./', 'Lấy cái ô màu đỏ.', 'SENTENCE', 3, 'EASY', topic_id),
('My friend said the weather will be wet again.', NULL, '/maɪ frend sed ðə ˈweðər wɪl biː wet əˈɡen./', 'Bạn tôi nói thời tiết sẽ lại ẩm ướt.', 'SENTENCE', 3, 'MEDIUM', topic_id),
('We expect heavy rain.', NULL, '/wiː ɪkˈspekt ˈhevi reɪn./', 'Chúng tôi dự đoán mưa lớn.', 'SENTENCE', 3, 'MEDIUM', topic_id),
('The weather presentation mentioned extensive pressure systems.', NULL, '/ðə ˈweðər ˌprezənˈteɪʃən ˈmenʃənd ɪkˈstensɪv ˈpreʃər ˈsɪstəmz./', 'Bài thuyết trình thời tiết đã đề cập đến các hệ thống áp suất rộng lớn.', 'SENTENCE', 3, 'HARD', topic_id),
('Experts expect the temperature to descend gently.', NULL, '/ˈekspɜːrts ɪkˈspekt ðə ˈtemprətʃər tuː dɪˈsend ˈdʒentli./', 'Các chuyên gia dự đoán nhiệt độ sẽ giảm nhẹ nhàng.', 'SENTENCE', 3, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I get up at ten. I get dressed. I go to work. I meet my friend Ben.', NULL, '/aɪ ɡet ʌp æt ten. aɪ ɡet drest. aɪ ɡəʊ tuː wɜːrk. aɪ miːt maɪ frend ben./', 'Tôi thức dậy lúc mười giờ. Tôi mặc quần áo. Tôi đi làm. Tôi gặp bạn tôi là Ben.', 'PARAGRAPH', 3, 'EASY', topic_id),
('Ben has a new job. He is a vet. He helps many pets. He went to bed at ten yesterday.', NULL, '/ben hæz ə njuː dʒɒb. hiː ɪz ə vet. hiː helps ˈmeni pets. hiː went tuː bed æt ten ˈjestərdeɪ./', 'Ben có công việc mới. Anh ấy là bác sĩ thú y. Anh ấy giúp nhiều thú cưng. Anh ấy đi ngủ lúc 10 giờ hôm qua.', 'PARAGRAPH', 3, 'EASY', topic_id),
('My friend, Ben, presented his project yesterday. He was excellent. Everyone in the office was impressed. He deserves credit for his effort.', NULL, '/maɪ frend, ben, prɪˈzentɪd hɪz ˈprɒdʒekt ˈjestərdeɪ. hiː wɒz ˈeksələnt. ˈevriwʌn ɪn ðiː ˈɒfɪs wɒz ɪmˈprest. hiː dɪˈzɜːrvz ˈkredɪt fɔːr hɪz ˈefərt./', 'Bạn tôi, Ben, đã trình bày dự án của mình hôm qua. Anh ấy rất xuất sắc. Mọi người trong văn phòng đều ấn tượng. Anh ấy xứng đáng được ghi nhận cho nỗ lực của mình.', 'PARAGRAPH', 3, 'MEDIUM', topic_id),
('I sent ten emails before ten AM. My head felt stressed. I went for a walk to get some fresh air. Then I felt better.', NULL, '/aɪ sent ten ˈiːmeɪlz bɪˈfɔːr ten eɪˈem. maɪ hed felt strest. aɪ went fɔːr ə wɔːk tuː ɡet sʌm freʃ eər. ðen aɪ felt ˈbetər./', 'Tôi đã gửi mười email trước mười giờ sáng. Đầu tôi cảm thấy căng thẳng. Tôi đã đi dạo để hít thở không khí trong lành. Sau đó tôi cảm thấy khá hơn.', 'PARAGRAPH', 3, 'MEDIUM', topic_id),
('The presentation deadline is impending. Everyone feels the pressure. We must present our extensive research effectively and elegantly.', NULL, '/ðə ˌprezənˈteɪʃən ˈdedlaɪn ɪz ɪmˈpendɪŋ. ˈevriwʌn fiːlz ðə ˈpreʃər. wiː mʌst prɪˈzent aʊər ɪkˈstensɪv rɪˈsɜːrtʃ ɪˈfektɪvli ænd ˈelɪɡəntli./', 'Hạn chót của bài thuyết trình đang đến gần. Mọi người đều cảm thấy áp lực. Chúng ta phải trình bày nghiên cứu sâu rộng của mình một cách hiệu quả và thanh lịch.', 'PARAGRAPH', 3, 'HARD', topic_id),
('He presented an excellent, comprehensive strategy. Nevertheless, management expressed reservations, requesting several amendments before the next meeting.', NULL, '/hiː prɪˈzentɪd ən ˈeksələnt, ˌkɒmprɪˈhensɪv ˈstrætədʒi. ˌnevərðəˈles, ˈmænɪdʒmənt ɪkˈsprest ˌrezərˈveɪʃənz, rɪˈkwestɪŋ ˈsevrəl əˈmendmənts bɪˈfɔːr ðə nekst ˈmiːtɪŋ./', 'Ông đã trình bày một chiến lược xuất sắc, toàn diện. Tuy nhiên, ban quản lý đã bày tỏ sự dè dặt, yêu cầu một số sửa đổi trước cuộc họp tiếp theo.', 'PARAGRAPH', 3, 'HARD', topic_id);
END $$;

---

-- === ID 4: /ə/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('a', NULL, '/ə/', 'một', 'WORD', 4, 'EASY', topic_id),
('sofa', NULL, '/ˈsəʊfə/', 'ghế sofa', 'WORD', 4, 'EASY', topic_id),
('about', NULL, '/əˈbaʊt/', 'về', 'WORD', 4, 'MEDIUM', topic_id),
('banana', NULL, '/bəˈnɑːnə/', 'chuối', 'WORD', 4, 'MEDIUM', topic_id),
('culture', NULL, '/ˈkʌltʃər/', 'văn hóa', 'WORD', 4, 'HARD', topic_id),
('tradition', NULL, '/trəˈdɪʃən/', 'truyền thống', 'WORD', 4, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Transportation' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I see a bus.', NULL, '/aɪ siː ə bʌs./', 'Tôi thấy một chiếc xe buýt.', 'SENTENCE', 4, 'EASY', topic_id),
('I go on a train.', NULL, '/aɪ ɡəʊ ɒn ə treɪn./', 'Tôi đi trên một chuyến tàu.', 'SENTENCE', 4, 'EASY', topic_id),
('The driver is on the bus.', NULL, '/ðə ˈdraɪvər ɪz ɒn ðə bʌs./', 'Người tài xế ở trên xe buýt.', 'SENTENCE', 4, 'MEDIUM', topic_id),
('I will arrive at about ten.', NULL, '/aɪ wɪl əˈraɪv æt əˈbaʊt ten./', 'Tôi sẽ đến vào khoảng mười giờ.', 'SENTENCE', 4, 'MEDIUM', topic_id),
('A moment ago, the bus was delayed.', NULL, '/ə ˈməʊmənt əˈɡəʊ, ðə bʌs wɒz dɪˈleɪd./', 'Một lúc trước, xe buýt đã bị hoãn.', 'SENTENCE', 4, 'HARD', topic_id),
('The photographer took a picture of the train.', NULL, '/ðə fəˈtɒɡrəfər tʊk ə ˈpɪktʃər ɒv ðə treɪn./', 'Người thợ chụp ảnh đã chụp một bức ảnh về đoàn tàu.', 'SENTENCE', 4, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I have a banana. I see a sofa. I will eat the banana on the sofa.', NULL, '/aɪ hæv ə bəˈnɑːnə. aɪ siː ə ˈsəʊfə. aɪ wɪl iːt ðə bəˈnɑːnə ɒn ðə ˈsəʊfə./', 'Tôi có một quả chuối. Tôi thấy một cái ghế sofa. Tôi sẽ ăn chuối trên ghế sofa.', 'PARAGRAPH', 4, 'EASY', topic_id),
('I have a cup of tea. My sister has a glass of water. We are on the sofa.', NULL, '/aɪ hæv ə kʌp ɒv tiː. maɪ ˈsɪstər hæz ə ɡlɑːs ɒv ˈwɔːtər. wiː ɑːr ɒn ðə ˈsəʊfə./', 'Tôi có một tách trà. Chị tôi có một cốc nước. Chúng tôi đang ở trên ghế sofa.', 'PARAGRAPH', 4, 'EASY', topic_id),
('Today, I am eating alone. I have a banana and an apple. My sister is at a restaurant about a mile away.', NULL, '/təˈdeɪ, aɪ æm ˈiːtɪŋ əˈləʊn. aɪ hæv ə bəˈnɑːnə ænd ən ˈæpəl. maɪ ˈsɪstər ɪz æt ə ˈrestrɒnt əˈbaʊt ə maɪl əˈweɪ./', 'Hôm nay, tôi ăn một mình. Tôi có một quả chuối và một quả táo. Chị tôi đang ở một nhà hàng cách đây khoảng một dặm.', 'PARAGRAPH', 4, 'MEDIUM', topic_id),
('A good breakfast is important. I usually have toast and a banana. My mother, a doctor, agrees.', NULL, '/ə ɡʊd ˈbrekfəst ɪz ɪmˈpɔːrtənt. aɪ ˈjuːʒuəli hæv təʊst ænd ə bəˈnɑːnə. maɪ ˈmʌðər, ə ˈdɒktər, əˈɡriːz./', 'Một bữa sáng tốt là rất quan trọng. Tôi thường ăn bánh mì nướng và một quả chuối. Mẹ tôi, một bác sĩ, đồng ý.', 'PARAGRAPH', 4, 'MEDIUM', topic_id),
('A traditional breakfast in America is often substantial. It consists of eggs, bacon, and perhaps a pancake. A glass of orange juice is a familiar accompaniment.', NULL, '/ə trəˈdɪʃənəl ˈbrekfəst ɪn əˈmerɪkə ɪz ˈɒfən səbˈstænʃəl. ɪt kənˈsɪsts ɒv eɡz, ˈbeɪkən, ænd pərˈhæps ə ˈpænkeɪk. ə ɡlɑːs ɒv ˈɒrɪndʒ dʒuːs ɪz ə fəˈmɪliər əˈkʌmpənɪmənt./', 'Một bữa sáng truyền thống ở Mỹ thường rất thịnh soạn. Nó bao gồm trứng, thịt xông khói, và có thể là bánh kếp. Một ly nước cam là một món ăn kèm quen thuộc.', 'PARAGRAPH', 4, 'HARD', topic_id),
('The famous photographer took a picture of a banana. It was an amazing photograph. The colors were spectacular, and the composition was superb.', NULL, '/ðə ˈfeɪməs fəˈtɒɡrəfər tʊk ə ˈpɪktʃər ɒv ə bəˈnɑːnə. ɪt wɒz ən əˈmeɪzɪŋ ˈfəʊtəɡrɑːf. ðə ˈkʌlərz wər spekˈtækjələr, ænd ðə ˌkɒmpəˈzɪʃən wɒz suːˈpɜːrb./', 'Nhiếp ảnh gia nổi tiếng đã chụp một bức ảnh quả chuối. Đó là một bức ảnh tuyệt vời. Màu sắc thật ngoạn mục và bố cục thật tuyệt vời.', 'PARAGRAPH', 4, 'HARD', topic_id);
END $$;

---

-- === ID 5: /ɜ:/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('bird', NULL, '/bɜːrd/', 'con chim', 'WORD', 5, 'EASY', topic_id),
('fur', NULL, '/fɜːr/', 'lông', 'WORD', 5, 'EASY', topic_id),
('first', NULL, '/fɜːrst/', 'đầu tiên', 'WORD', 5, 'MEDIUM', topic_id),
('world', NULL, '/wɜːrld/', 'thế giới', 'WORD', 5, 'MEDIUM', topic_id),
('research', NULL, '/rɪˈsɜːrtʃ/', 'nghiên cứu', 'WORD', 5, 'HARD', topic_id),
('urban', NULL, '/ˈɜːrbən/', 'đô thị', 'WORD', 5, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I learn to surf.', NULL, '/aɪ lɜːrn tuː sɜːrf./', 'Tôi học lướt sóng.', 'SENTENCE', 5, 'EASY', topic_id),
('I draw a bird.', NULL, '/aɪ drɔː ə bɜːrd./', 'Tôi vẽ một con chim.', 'SENTENCE', 5, 'EASY', topic_id),
('I prefer to learn early in the morning.', NULL, '/aɪ prɪˈfɜːr tuː lɜːrn ˈɜːrli ɪn ðə ˈmɔːrnɪŋ./', 'Tôi thích học vào sáng sớm.', 'SENTENCE', 5, 'MEDIUM', topic_id),
('I am learning German verbs.', NULL, '/aɪ æm ˈlɜːrnɪŋ ˈdʒɜːrmən vɜːrbz./', 'Tôi đang học động từ tiếng Đức.', 'SENTENCE', 5, 'MEDIUM', topic_id),
('Her research is about early German literature.', NULL, '/hɜːr rɪˈsɜːrtʃ ɪz əˈbaʊt ˈɜːrli ˈdʒɜːrmən ˈlɪtərətʃər./', 'Nghiên cứu của cô ấy là về văn học Đức thời kỳ đầu.', 'SENTENCE', 5, 'HARD', topic_id),
('She is the first person to learn this technique.', NULL, '/ʃiː ɪz ðə fɜːrst ˈpɜːrsən tuː lɜːrn ðɪs tekˈniːk./', 'Cô ấy là người đầu tiên học kỹ thuật này.', 'SENTENCE', 5, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I work early. My work is hard. I am a nurse. I learn every day.', NULL, '/aɪ wɜːrk ˈɜːrli. maɪ wɜːrk ɪz hɑːrd. aɪ æm ə nɜːrs. aɪ lɜːrn ˈevri deɪ./', 'Tôi làm việc sớm. Công việc của tôi vất vả. Tôi là một y tá. Tôi học mỗi ngày.', 'PARAGRAPH', 5, 'EASY', topic_id),
('My first word was bird. I work at a zoo. I learn about birds. I work with a girl with curly hair.', NULL, '/maɪ fɜːrst wɜːrd wɒz bɜːrd. aɪ wɜːrk æt ə zuː. aɪ lɜːrn əˈbaʊt bɜːrdz. aɪ wɜːrk wɪð ə ɡɜːrl wɪð ˈkɜːrli heər./', 'Từ đầu tiên của tôi là con chim. Tôi làm việc ở sở thú. Tôi học về các loài chim. Tôi làm việc với một cô gái tóc xoăn.', 'PARAGRAPH', 5, 'EASY', topic_id),
('My work requires me to learn new things. I am a researcher. I work early and finish late. I am a very determined person.', NULL, '/maɪ wɜːrk rɪˈkwaɪərz miː tuː lɜːrn njuː θɪŋz. aɪ æm ə rɪˈsɜːrtʃər. aɪ wɜːrk ˈɜːrli ænd ˈfɪnɪʃ leɪt. aɪ æm ə ˈveri dɪˈtɜːrmɪnd ˈpɜːrsən./', 'Công việc của tôi đòi hỏi tôi phải học những điều mới. Tôi là một nhà nghiên cứu. Tôi làm việc sớm và kết thúc muộn. Tôi là một người rất quyết tâm.', 'PARAGRAPH', 5, 'MEDIUM', topic_id),
('The girl with the curly hair works at a shirt factory. She prefers to work early on Thursdays. Her work is her first priority.', NULL, '/ðə ɡɜːrl wɪð ðə ˈkɜːrli heər wɜːrks æt ə ʃɜːrt ˈfæktəri. ʃiː prɪˈfɜːrz tuː wɜːrk ˈɜːrli ɒn ˈθɜːrzdeɪz. hɜːr wɜːrk ɪz hɜːr fɜːrst praɪˈɒrəti./', 'Cô gái tóc xoăn làm việc tại một nhà máy áo sơ mi. Cô ấy thích làm việc sớm vào các ngày thứ Năm. Công việc là ưu tiên hàng đầu của cô ấy.', 'PARAGRAPH', 5, 'MEDIUM', topic_id),
('Her research paper concerns the migratory patterns of urban birds. She''s the first person to earn a distinction in her department for this work.', NULL, '/hɜːr rɪˈsɜːrtʃ ˈpeɪpər kənˈsɜːrnz ðə ˈmaɪɡrətəri ˈpætərnz ɒv ˈɜːrbən bɜːrdz. ʃiːz ðə fɜːrst ˈpɜːrsən tuː ɜːrn ə dɪˈstɪŋkʃən ɪn hɜːr dɪˈpɑːrtmənt fɔːr ðɪs wɜːrk./', 'Bài nghiên cứu của cô ấy liên quan đến mô hình di cư của các loài chim đô thị. Cô ấy là người đầu tiên giành được bằng khen trong khoa của mình cho công trình này.', 'PARAGRAPH', 5, 'HARD', topic_id),
('We were researching German verbs for our university work. It was hard, purposeful work. Our teacher, Mr. Burns, certainly deserves a break after this term.', NULL, '/wiː wər rɪˈsɜːrtʃɪŋ ˈdʒɜːrmən vɜːrbz fɔːr aʊər ˌjuːnɪˈvɜːrsəti wɜːrk. ɪt wɒz hɑːrd, ˈpɜːrpəsfəl wɜːrk. aʊər ˈtiːtʃər, ˈmɪstər bɜːrnz, ˈsɜːrtənli dɪˈzɜːrvz ə breɪk ˈɑːftər ðɪs tɜːrm./', 'Chúng tôi đang nghiên cứu động từ tiếng Đức cho bài tập đại học. Đó là công việc vất vả, có mục đích. Giáo viên của chúng tôi, ông Burns, chắc chắn xứng đáng được nghỉ ngơi sau học kỳ này.', 'PARAGRAPH', 5, 'HARD', topic_id);
END $$;

---

-- === ID 6: /ʊ/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('book', NULL, '/bʊk/', 'sách', 'WORD', 6, 'EASY', topic_id),
('look', NULL, '/lʊk/', 'nhìn', 'WORD', 6, 'EASY', topic_id),
('good', NULL, '/ɡʊd/', 'tốt', 'WORD', 6, 'MEDIUM', topic_id),
('put', NULL, '/pʊt/', 'đặt', 'WORD', 6, 'MEDIUM', topic_id),
('cushion', NULL, '/ˈkʊʃən/', 'cái nệm', 'WORD', 6, 'HARD', topic_id),
('butcher', NULL, '/ˈbʊtʃər/', 'người bán thịt', 'WORD', 6, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('Look at the book.', NULL, '/lʊk æt ðə bʊk./', 'Nhìn quyển sách kìa.', 'SENTENCE', 6, 'EASY', topic_id),
('This is a good cookie.', NULL, '/ðɪs ɪz ə ɡʊd ˈkʊki./', 'Đây là một cái bánh quy ngon.', 'SENTENCE', 6, 'EASY', topic_id),
('You should not put your foot on the table.', NULL, '/juː ʃʊd nɒt pʊt jɔːr fʊt ɒn ðə ˈteɪbəl./', 'Bạn không nên đặt chân lên bàn.', 'SENTENCE', 6, 'MEDIUM', topic_id),
('I am reading a good book about cooking.', NULL, '/aɪ æm ˈriːdɪŋ ə ɡʊd bʊk əˈbaʊt ˈkʊkɪŋ./', 'Tôi đang đọc một quyển sách hay về nấu ăn.', 'SENTENCE', 6, 'MEDIUM', topic_id),
('This cookbook has good recipes for sugar cookies.', NULL, '/ðɪs ˈkʊkbʊk hæz ɡʊd ˈresəpiːz fɔːr ˈʃʊɡər ˈkʊkiːz./', 'Quyển sách nấu ăn này có nhiều công thức hay cho bánh quy đường.', 'SENTENCE', 6, 'HARD', topic_id),
('Look, the butcher put the meat on the hook.', NULL, '/lʊk, ðə ˈbʊtʃər pʊt ðə miːt ɒn ðə hʊk./', 'Nhìn kìa, người bán thịt đã đặt thịt lên móc.', 'SENTENCE', 6, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I look at a book. It is a good book. I put it in my bag. I will buy the book.', NULL, '/aɪ lʊk æt ə bʊk. ɪt ɪz ə ɡʊd bʊk. aɪ pʊt ɪt ɪn maɪ bæɡ. aɪ wɪl baɪ ðə bʊk./', 'Tôi nhìn một cuốn sách. Đó là một cuốn sách hay. Tôi đặt nó vào túi của mình. Tôi sẽ mua cuốn sách.', 'PARAGRAPH', 6, 'EASY', topic_id),
('Look at my new shoes. I got them from a shop. I put them in a box. They look good.', NULL, '/lʊk æt maɪ njuː ʃuːz. aɪ ɡɒt ðem frɒm ə ʃɒp. aɪ pʊt ðem ɪn ə bɒks. ðeɪ lʊk ɡʊd./', 'Nhìn đôi giày mới của tôi này. Tôi mua chúng từ một cửa hàng. Tôi đặt chúng trong một cái hộp. Chúng trông đẹp.', 'PARAGRAPH', 6, 'EASY', topic_id),
('I am looking for a good book. This bookshop is full of them. I should ask the woman for help. She looks kind and helpful.', NULL, '/aɪ æm ˈlʊkɪŋ fɔːr ə ɡʊd bʊk. ðɪs ˈbʊkʃɒp ɪz fʊl ɒv ðem. aɪ ʃʊd ɑːsk ðə ˈwʊmən fɔːr help. ʃiː lʊks kaɪnd ænd ˈhelpfəl./', 'Tôi đang tìm một cuốn sách hay. Hiệu sách này có đầy chúng. Tôi nên nhờ người phụ nữ giúp đỡ. Cô ấy trông tốt bụng và hay giúp đỡ.', 'PARAGRAPH', 6, 'MEDIUM', topic_id),
('The woman stood and looked. She shook her head. She would not put up with this poor quality. The wool felt rough.', NULL, '/ðə ˈwʊmən stʊd ænd lʊkt. ʃiː ʃʊk hɜːr hed. ʃiː wʊd nɒt pʊt ʌp wɪð ðɪs pʊər ˈkwɒlɪti. ðə wʊl felt rʌf./', 'Người phụ nữ đứng và nhìn. Cô ấy lắc đầu. Cô ấy sẽ không chịu đựng chất lượng kém này. Chất liệu len sờ vào thấy thô ráp.', 'PARAGRAPH', 6, 'MEDIUM', topic_id),
('I couldn''t find the book. I looked everywhere. I looked in the bookshelf, on the cushion, and in my room. It was gone.', NULL, '/aɪ ˈkʊdənt faɪnd ðə bʊk. aɪ lʊkt ˈevriweər. aɪ lʊkt ɪn ðə ˈbʊkʃelf, ɒn ðə ˈkʊʃən, ænd ɪn maɪ ruːm. ɪt wɒz ɡɒn./', 'Tôi không thể tìm thấy cuốn sách. Tôi đã nhìn khắp mọi nơi. Tôi đã nhìn trong kệ sách, trên đệm, và trong phòng tôi. Nó đã biến mất.', 'PARAGRAPH', 6, 'HARD', topic_id),
('He put the book on the cushion. He took a good look at the sugar bowl. It was full of sugar cubes. He shouldn''t eat so much sugar.', NULL, '/hiː pʊt ðə bʊk ɒn ðə ˈkʊʃən. hiː tʊk ə ɡʊd lʊk æt ðə ˈʃʊɡər bəʊl. ɪt wɒz fʊl ɒv ˈʃʊɡər kjuːbz. hiː ˈʃʊdənt iːt səʊ mʌtʃ ˈʃʊɡər./', 'Anh ấy đặt cuốn sách lên đệm. Anh ấy nhìn kỹ vào bát đường. Nó đầy đường viên. Anh ấy không nên ăn nhiều đường như vậy.', 'PARAGRAPH', 6, 'HARD', topic_id);
END $$;

---

-- === ID 7: /u:/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('you', NULL, '/juː/', 'bạn', 'WORD', 7, 'EASY', topic_id),
('school', NULL, '/skuːl/', 'trường học', 'WORD', 7, 'EASY', topic_id),
('blue', NULL, '/bluː/', 'màu xanh', 'WORD', 7, 'MEDIUM', topic_id),
('group', NULL, '/ɡruːp/', 'nhóm', 'WORD', 7, 'MEDIUM', topic_id),
('student', NULL, '/ˈstjuːdənt/', 'học sinh', 'WORD', 7, 'HARD', topic_id),
('conclude', NULL, '/kənˈkluːd/', 'kết luận', 'WORD', 7, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('Who are you?', NULL, '/huː ɑːr juː?/', 'Bạn là ai?', 'SENTENCE', 7, 'EASY', topic_id),
('The music is cool.', NULL, '/ðə ˈmjuːzɪk ɪz kuːl./', 'Âm nhạc thật ngầu.', 'SENTENCE', 7, 'EASY', topic_id),
('Do you like this music?', NULL, '/duː juː laɪk ðɪs ˈmjuːzɪk?/', 'Bạn có thích thể loại nhạc này không?', 'SENTENCE', 7, 'MEDIUM', topic_id),
('The new group is very cool.', NULL, '/ðə njuː ɡruːp ɪz ˈveri kuːl./', 'Nhóm nhạc mới rất ngầu.', 'SENTENCE', 7, 'MEDIUM', topic_id),
('This movie review is beautifully written.', NULL, '/ðɪs ˈmuːvi rɪˈvjuː ɪz ˈbjuːtɪfəli ˈrɪtən./', 'Bài đánh giá phim này được viết rất hay.', 'SENTENCE', 7, 'HARD', topic_id),
('The two musicians produced a beautiful new tune.', NULL, '/ðə tuː mjuːˈzɪʃənz prəˈdjuːst ə ˈbjuːtɪfəl njuː tjuːn./', 'Hai nhạc sĩ đã tạo ra một giai điệu mới tuyệt đẹp.', 'SENTENCE', 7, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('The food is good. I like soup. You like soup, too.', NULL, '/ðə fuːd ɪz ɡʊd. aɪ laɪk suːp. juː laɪk suːp, tuː./', 'Thức ăn ngon. Tôi thích súp. Bạn cũng thích súp.', 'PARAGRAPH', 7, 'EASY', topic_id),
('Do you want juice? The juice is cool. I have two cups.', NULL, '/duː juː wɒnt dʒuːs? ðə dʒuːs ɪz kuːl. aɪ hæv tuː kʌps./', 'Bạn có muốn nước ép không? Nước ép mát lạnh. Tôi có hai cốc.', 'PARAGRAPH', 7, 'EASY', topic_id),
('Do you like Vietnamese food? I usually choose beef noodle soup. It has a beautiful blue bowl. You should try it soon.', NULL, '/duː juː laɪk ˌviːetnəˈmiːz fuːd? aɪ ˈjuːʒuəli tʃuːz biːf ˈnuːdəl suːp. ɪt hæz ə ˈbjuːtɪfəl bluː bəʊl. juː ʃʊd traɪ ɪt suːn./', 'Bạn có thích đồ ăn Việt Nam không? Tôi thường chọn phở bò. Nó có một cái bát màu xanh đẹp. Bạn nên thử nó sớm.', 'PARAGRAPH', 7, 'MEDIUM', topic_id),
('Our group flew to a new restaurant. The food was truly amazing. We were in a good mood. We choose to go again soon.', NULL, '/aʊər ɡruːp fluː tuː ə njuː ˈrestrɒnt. ðə fuːd wɒz ˈtruːli əˈmeɪzɪŋ. wiː wər ɪn ə ɡʊd muːd. wiː tʃuːz tuː ɡəʊ əˈɡen suːn./', 'Nhóm chúng tôi đã bay đến một nhà hàng mới. Thức ăn thật sự tuyệt vời. Chúng tôi đã có tâm trạng tốt. Chúng tôi chọn sẽ sớm quay lại.', 'PARAGRAPH', 7, 'MEDIUM', topic_id),
('This new smoothie includes blue spirulina. It''s truly a superfood. Many nutritional experts approve of its use.', NULL, '/ðɪs njuː ˈsmuːði ɪnˈkluːdz bluː ˌspɪrʊˈliːnə. ɪts ˈtruːli ə ˈsuːpərfuːd. ˈmeni njuːˈtrɪʃənəl ˈekspɜːrts əˈpruːv ɒv ɪts juːs./', 'Món sinh tố mới này bao gồm tảo xoắn màu xanh. Nó thực sự là một siêu thực phẩm. Nhiều chuyên gia dinh dưỡng chấp thuận việc sử dụng nó.', 'PARAGRAPH', 7, 'HARD', topic_id),
('Concluding the review, the new restaurant''s fusion cuisine is superb. The beautiful presentation, coupled with unique flavors, is truly noteworthy.', NULL, '/kənˈkluːdɪŋ ðə rɪˈvjuː, ðə njuː ˈrestrɒnts ˈfjuːʒən kwɪˈziːn ɪz suːˈpɜːrb. ðə ˈbjuːtɪfəl ˌprezənˈteɪʃən, ˈkʌpəld wɪð juːˈniːk ˈfleɪvərz, ɪz ˈtruːli ˈnəʊtwɜːrði./', 'Kết luận bài đánh giá, ẩm thực kết hợp của nhà hàng mới thật tuyệt vời. Cách trình bày đẹp mắt, cùng với hương vị độc đáo, thực sự đáng chú ý.', 'PARAGRAPH', 7, 'HARD', topic_id);
END $$;

---

-- === ID 8: /ɒ/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('hot', NULL, '/hɒt/', 'nóng', 'WORD', 8, 'EASY', topic_id),
('box', NULL, '/bɒks/', 'cái hộp', 'WORD', 8, 'EASY', topic_id),
('shop', NULL, '/ʃɒp/', 'cửa hàng', 'WORD', 8, 'MEDIUM', topic_id),
('on', NULL, '/ɒn/', 'trên', 'WORD', 8, 'MEDIUM', topic_id),
('quality', NULL, '/ˈkwɒlɪti/', 'chất lượng', 'WORD', 8, 'HARD', topic_id),
('product', NULL, '/ˈprɒdʌkt/', 'sản phẩm', 'WORD', 8, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I got a job.', NULL, '/aɪ ɡɒt ə dʒɒb./', 'Tôi có một công việc.', 'SENTENCE', 8, 'EASY', topic_id),
('My boss is hot.', NULL, '/maɪ bɒs ɪz hɒt./', 'Sếp của tôi đang nóng (giận).', 'SENTENCE', 8, 'EASY', topic_id),
('This is a common problem.', NULL, '/ðɪs ɪz ə ˈkɒmən ˈprɒbləm./', 'Đây là một vấn đề phổ biến.', 'SENTENCE', 8, 'MEDIUM', topic_id),
('I have a lot of work.', NULL, '/aɪ hæv ə lɒt ɒv wɜːrk./', 'Tôi có rất nhiều việc.', 'SENTENCE', 8, 'MEDIUM', topic_id),
('Honestly, the policy is not logical.', NULL, '/ˈɒnɪstli, ðə ˈpɒləsi ɪz nɒt ˈlɒdʒɪkəl./', 'Thật lòng mà nói, chính sách này không hợp lý.', 'SENTENCE', 8, 'HARD', topic_id),
('This product is of horrible quality.', NULL, '/ðɪs ˈprɒdʌkt ɪz ɒv ˈhɒrəbəl ˈkwɒlɪti./', 'Sản phẩm này có chất lượng kinh khủng.', 'SENTENCE', 8, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Holidays' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I am on holiday. It is hot. I am on a boat. I lost my dog.', NULL, '/aɪ æm ɒn ˈhɒlədeɪ. ɪt ɪz hɒt. aɪ æm ɒn ə bəʊt. aɪ lɒst maɪ dɒɡ./', 'Tôi đang đi nghỉ. Trời nóng. Tôi đang ở trên thuyền. Tôi bị lạc mất con chó.', 'PARAGRAPH', 8, 'EASY', topic_id),
('I got a box. What is in the box? It is a doll.', NULL, '/aɪ ɡɒt ə bɒks. wɒt ɪz ɪn ðə bɒks? ɪt ɪz ə dɒl./', 'Tôi có một cái hộp. Có gì trong hộp? Đó là một con búp bê.', 'PARAGRAPH', 8, 'EASY', topic_id),
('John wants a relaxing holiday. He does not want a stressful job. He wants to lie on a hot beach and watch the clock.', NULL, '/dʒɒn wɒnts ə rɪˈlæksɪŋ ˈhɒlədeɪ. hiː dəz nɒt wɒnt ə ˈstresfəl dʒɒb. hiː wɒnts tuː laɪ ɒn ə hɒt biːtʃ ænd wɒtʃ ðə klɒk./', 'John muốn một kỳ nghỉ thư giãn. Anh ấy không muốn một công việc căng thẳng. Anh ấy muốn nằm trên bãi biển nóng và nhìn đồng hồ.', 'PARAGRAPH', 8, 'MEDIUM', topic_id),
('I bought a lot of clocks from the shop. They are in a strong box. Honestly, I do not know what to do with them. It was not my holiday plan.', NULL, '/aɪ bɔːt ə lɒt ɒv klɒks frɒm ðə ʃɒp. ðeɪ ɑːr ɪn ə strɒŋ bɒks. ˈɒnɪstli, aɪ duː nɒt nəʊ wɒt tuː duː wɪð ðem. ɪt wɒz nɒt maɪ ˈhɒlədeɪ plæn./', 'Tôi đã mua rất nhiều đồng hồ từ cửa hàng. Chúng ở trong một cái hộp chắc chắn. Thực lòng, tôi không biết phải làm gì với chúng. Đó không phải là kế hoạch nghỉ lễ của tôi.', 'PARAGRAPH', 8, 'MEDIUM', topic_id),
('The blossoming economy of the small island is obvious. It''s no longer an isolated spot. It''s often populated by throngs of tourists.', NULL, '/ðə ˈblɒsəmɪŋ ɪˈkɒnəmi ɒv ðə smɔːl ˈaɪlənd ɪz ˈɒbviəs. ɪts nəʊ ˈlɒŋɡər ən ˈaɪsəleɪtɪd spɒt. ɪts ˈɒfən ˈpɒpjəleɪtɪd baɪ θrɒŋz ɒv ˈtʊərɪsts./', 'Nền kinh tế đang nở rộ của hòn đảo nhỏ là điều hiển nhiên. Nó không còn là một điểm bị cô lập. Nó thường xuyên đông đúc bởi đám đông khách du lịch.', 'PARAGRAPH', 8, 'HARD', topic_id),
('Our holiday policy is not complicated. We offer a lot of options. We respond to all correspondence promptly.', NULL, '/aʊər ˈhɒlədeɪ ˈpɒləsi ɪz nɒt ˈkɒmplɪkeɪtɪd. wiː ˈɒfər ə lɒt ɒv ˈɒpʃənz. wiː rɪˈspɒnd tuː ɔːl ˌkɒrɪˈspɒndəns ˈprɒmptli./', 'Chính sách nghỉ lễ của chúng tôi không phức tạp. Chúng tôi cung cấp rất nhiều lựa chọn. Chúng tôi phản hồi mọi thư từ kịp thời.', 'PARAGRAPH', 8, 'HARD', topic_id);
END $$;

---

-- === ID 9: /ɔ:/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Sports' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('all', NULL, '/ɔːl/', 'tất cả', 'WORD', 9, 'EASY', topic_id),
('ball', NULL, '/bɔːl/', 'quả bóng', 'WORD', 9, 'EASY', topic_id),
('sport', NULL, '/spɔːrt/', 'thể thao', 'WORD', 9, 'MEDIUM', topic_id),
('tall', NULL, '/tɔːl/', 'cao', 'WORD', 9, 'MEDIUM', topic_id),
('bought', NULL, '/bɔːt/', 'đã mua', 'WORD', 9, 'HARD', topic_id),
('caught', NULL, '/kɔːt/', 'đã bắt', 'WORD', 9, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Transportation' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('The car is small.', NULL, '/ðə kɑːr ɪz smɔːl./', 'Chiếc xe hơi nhỏ.', 'SENTENCE', 9, 'EASY', topic_id),
('I walk on the road.', NULL, '/aɪ wɔːk ɒn ðə rəʊd./', 'Tôi đi bộ trên đường.', 'SENTENCE', 9, 'EASY', topic_id),
('All cars must stop.', NULL, '/ɔːl kɑːrz mʌst stɒp./', 'Tất cả xe hơi phải dừng lại.', 'SENTENCE', 9, 'MEDIUM', topic_id),
('I bought a ticket.', NULL, '/aɪ bɔːt ə ˈtɪkɪt./', 'Tôi đã mua một cái vé.', 'SENTENCE', 9, 'MEDIUM', topic_id),
('The tall building is near the port.', NULL, '/ðə tɔːl ˈbɪldɪŋ ɪz nɪər ðə pɔːrt./', 'Tòa nhà cao tầng ở gần cảng.', 'SENTENCE', 9, 'HARD', topic_id),
('He caught the morning train.', NULL, '/hiː kɔːt ðə ˈmɔːrnɪŋ treɪn./', 'Anh ấy đã bắt chuyến tàu buổi sáng.', 'SENTENCE', 9, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I walk my dog. He is small. We walk in the morning.', NULL, '/aɪ wɔːk maɪ dɒɡ. hiː ɪz smɔːl. wiː wɔːk ɪn ðə ˈmɔːrnɪŋ./', 'Tôi dắt chó đi dạo. Nó nhỏ. Chúng tôi đi dạo vào buổi sáng.', 'PARAGRAPH', 9, 'EASY', topic_id),
('My daughter is tall. She likes to draw. She draws on the wall.', NULL, '/maɪ ˈdɔːtər ɪz tɔːl. ʃiː laɪks tuː drɔː. ʃiː drɔːz ɒn ðə wɔːl./', 'Con gái tôi cao. Nó thích vẽ. Nó vẽ lên tường.', 'PARAGRAPH', 9, 'EASY', topic_id),
('Paul saw his daughter in the hall. She was drawing on the wall. He called her, "Stop drawing on the wall!"', NULL, '/pɔːl sɔː hɪz ˈdɔːtər ɪn ðə hɔːl. ʃiː wɒz ˈdrɔːɪŋ ɒn ðə wɔːl. hiː kɔːld hɜːr, "stɒp ˈdrɔːɪŋ ɒn ðə wɔːl!"/', 'Paul thấy con gái mình ở hành lang. Cô bé đang vẽ lên tường. Anh ấy gọi cô bé, "Dừng vẽ lên tường!"', 'PARAGRAPH', 9, 'MEDIUM', topic_id),
('I always wake up before four in the morning. I walk for a short while. Then I start my work.', NULL, '/aɪ ˈɔːlweɪz weɪk ʌp bɪˈfɔːr fɔːr ɪn ðə ˈmɔːrnɪŋ. aɪ wɔːk fɔːr ə ʃɔːrt waɪl. ðen aɪ stɑːrt maɪ wɜːrk./', 'Tôi luôn thức dậy trước bốn giờ sáng. Tôi đi bộ một lúc. Sau đó tôi bắt đầu công việc của mình.', 'PARAGRAPH', 9, 'MEDIUM', topic_id),
('I woke up before dawn. I saw the autumn fog. It was all over the lawn. I thought I should call my boss.', NULL, '/aɪ wəʊk ʌp bɪˈfɔːr dɔːn. aɪ sɔː ðiː ˈɔːtəm fɒɡ. ɪt wɒz ɔːl ˈəʊvər ðə lɔːn. aɪ θɔːt aɪ ʃʊd kɔːl maɪ bɒs./', 'Tôi thức dậy trước bình minh. Tôi thấy sương mù mùa thu. Nó ở khắp bãi cỏ. Tôi nghĩ mình nên gọi cho sếp.', 'PARAGRAPH', 9, 'HARD', topic_id),
('All of our organizational flaws were brought to light. The board called for a thorough audit. It was an awful morning.', NULL, '/ɔːl ɒv aʊər ˌɔːrɡənaɪˈzeɪʃənəl flɔːz wər brɔːt tuː laɪt. ðə bɔːrd kɔːld fɔːr ə ˈθʌrəʊ ˈɔːdɪt. ɪt wɒz ən ˈɔːfəl ˈmɔːrnɪŋ./', 'Tất cả các sai sót tổ chức của chúng tôi đã được đưa ra ánh sáng. Hội đồng quản trị đã yêu cầu một cuộc kiểm toán kỹ lưỡng. Đó là một buổi sáng tồi tệ.', 'PARAGRAPH', 9, 'HARD', topic_id);
END $$;

---

-- === ID 10: /ʌ/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('cup', NULL, '/kʌp/', 'cái cốc', 'WORD', 10, 'EASY', topic_id),
('sun', NULL, '/sʌn/', 'mặt trời', 'WORD', 10, 'EASY', topic_id),
('love', NULL, '/lʌv/', 'yêu', 'WORD', 10, 'MEDIUM', topic_id),
('mother', NULL, '/ˈmʌðər/', 'mẹ', 'WORD', 10, 'MEDIUM', topic_id),
('cousin', NULL, '/ˈkʌzən/', 'anh chị em họ', 'WORD', 10, 'HARD', topic_id),
('wonderful', NULL, '/ˈwʌndərfəl/', 'tuyệt vời', 'WORD', 10, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('The sun is up.', NULL, '/ðə sʌn ɪz ʌp./', 'Mặt trời đã lên.', 'SENTENCE', 10, 'EASY', topic_id),
('I love the sun.', NULL, '/aɪ lʌv ðə sʌn./', 'Tôi yêu mặt trời.', 'SENTENCE', 10, 'EASY', topic_id),
('The sun is wonderful.', NULL, '/ðə sʌn ɪz ˈwʌndərfəl./', 'Mặt trời thật tuyệt vời.', 'SENTENCE', 10, 'MEDIUM', topic_id),
('It''s sunny, not cloudy.', NULL, '/ɪts ˈsʌni, nɒt ˈklaʊdi./', 'Trời nắng, không mây.', 'SENTENCE', 10, 'MEDIUM', topic_id),
('Nothing is better than a run under the sun.', NULL, '/ˈnʌθɪŋ ɪz ˈbetər ðæn ə rʌn ˈʌndər ðə sʌn./', 'Không gì tuyệt hơn là chạy dưới ánh mặt trời.', 'SENTENCE', 10, 'HARD', topic_id),
('A month of sun is just enough.', NULL, '/ə mʌnθ ɒv sʌn ɪz dʒʌst ɪˈnʌf./', 'Một tháng trời nắng là vừa đủ.', 'SENTENCE', 10, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I have one cup. My son has one cup. We love to drink.', NULL, '/aɪ hæv wʌn kʌp. maɪ sʌn hæz wʌn kʌp. wiː lʌv tuː drɪŋk./', 'Tôi có một cái cốc. Con trai tôi có một cái cốc. Chúng tôi thích uống.', 'PARAGRAPH', 10, 'EASY', topic_id),
('My mother is fun. She loves nuts. She loves to run.', NULL, '/maɪ ˈmʌðər ɪz fʌn. ʃiː lʌvz nʌts. ʃiː lʌvz tuː rʌn./', 'Mẹ tôi rất vui tính. Bà ấy thích các loại hạt. Bà ấy thích chạy.', 'PARAGRAPH', 10, 'EASY', topic_id),
('My mother and my brother come for lunch. They love my cooking. Today, we have curry and some nuts. It''s fun.', NULL, '/maɪ ˈmʌðər ænd maɪ ˈbrʌðər kʌm fɔːr lʌntʃ. ðeɪ lʌv maɪ ˈkʊkɪŋ. təˈdeɪ, wiː hæv ˈkʌri ænd sʌm nʌts. ɪts fʌn./', 'Mẹ và anh trai tôi đến ăn trưa. Họ thích món tôi nấu. Hôm nay, chúng tôi có cà ri và một ít hạt. Thật là vui.', 'PARAGRAPH', 10, 'MEDIUM', topic_id),
('I have a lovely brunch under the sun. Nothing is better. I have a cup of tea and a bun. My cousin is coming.', NULL, '/aɪ hæv ə ˈlʌvli brʌntʃ ˈʌndər ðə sʌn. ˈnʌθɪŋ ɪz ˈbetər. aɪ hæv ə kʌp ɒv tiː ænd ə bʌn. maɪ ˈkʌzən ɪz ˈkʌmɪŋ./', 'Tôi có một bữa nửa buổi đáng yêu dưới ánh mặt trời. Không có gì tốt hơn. Tôi có một tách trà và một cái bánh. Anh họ tôi đang đến.', 'PARAGRAPH', 10, 'MEDIUM', topic_id),
('My uncle loves onions. He puts honey on them. It''s a disgusting combination, if you ask my mother.', NULL, '/maɪ ˈʌŋkəl lʌvz ˈʌnjənz. hiː pʊts ˈhʌni ɒn ðem. ɪts ə dɪsˈɡʌstɪŋ ˌkɒmbɪˈneɪʃən, ɪf juː ɑːsk maɪ ˈmʌðər./', 'Chú tôi thích hành tây. Ông ấy cho mật ong lên chúng. Đó là một sự kết hợp kinh tởm, nếu bạn hỏi mẹ tôi.', 'PARAGRAPH', 10, 'HARD', topic_id),
('He won a ton of money. He is so lucky. Now he has enough funds to study in London for a month.', NULL, '/hiː wʌn ə tʌn ɒv ˈmʌni. hiː ɪz səʊ ˈlʌki. naʊ hiː hæz ɪˈnʌf fʌndz tuː ˈstʌdi ɪn ˈlʌndən fɔːr ə mʌnθ./', 'Anh ấy đã thắng một tấn tiền. Anh ấy thật may mắn. Bây giờ anh ấy có đủ tiền để học ở London trong một tháng.', 'PARAGRAPH', 10, 'HARD', topic_id);
END $$;

---

-- === ID 11: /ɑ:/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Transportation' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('car', NULL, '/kɑːr/', 'xe hơi', 'WORD', 11, 'EASY', topic_id),
('park', NULL, '/pɑːrk/', 'công viên, đỗ xe', 'WORD', 11, 'EASY', topic_id),
('far', NULL, '/fɑːr/', 'xa', 'WORD', 11, 'MEDIUM', topic_id),
('start', NULL, '/stɑːrt/', 'bắt đầu', 'WORD', 11, 'MEDIUM', topic_id),
('traffic', NULL, '/ˈtræfɪk/', 'giao thông', 'WORD', 11, 'HARD', topic_id),
('guardian', NULL, '/ˈɡɑːrdiən/', 'người bảo vệ', 'WORD', 11, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('My father has a car.', NULL, '/maɪ ˈfɑːðər hæz ə kɑːr./', 'Bố tôi có một chiếc xe hơi.', 'SENTENCE', 11, 'EASY', topic_id),
('The park is far.', NULL, '/ðə pɑːrk ɪz fɑːr./', 'Công viên ở xa.', 'SENTENCE', 11, 'EASY', topic_id),
('We can start the car.', NULL, '/wiː kæn stɑːrt ðə kɑːr./', 'Chúng ta có thể khởi động xe.', 'SENTENCE', 11, 'MEDIUM', topic_id),
('My father parks the car.', NULL, '/maɪ ˈfɑːðər pɑːrks ðə kɑːr./', 'Bố tôi đỗ xe.', 'SENTENCE', 11, 'MEDIUM', topic_id),
('My father is a smart artist.', NULL, '/maɪ ˈfɑːðər ɪz ə smɑːrt ˈɑːrtɪst./', 'Bố tôi là một nghệ sĩ thông minh.', 'SENTENCE', 11, 'HARD', topic_id),
('The garden is large.', NULL, '/ðə ˈɡɑːrdən ɪz lɑːrdʒ./', 'Khu vườn thì rộng.', 'SENTENCE', 11, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I draw a star. I use a marker. The star is large.', NULL, '/aɪ drɔː ə stɑːr. aɪ juːz ə ˈmɑːrkər. ðə stɑːr ɪz lɑːrdʒ./', 'Tôi vẽ một ngôi sao. Tôi dùng bút đánh dấu. Ngôi sao rất lớn.', 'PARAGRAPH', 11, 'EASY', topic_id),
('My father has a car. We go to the park. The park is far. We love our car.', NULL, '/maɪ ˈfɑːðər hæz ə kɑːr. wiː ɡəʊ tuː ðə pɑːrk. ðə pɑːrk ɪz fɑːr. wiː lʌv aʊər kɑːr./', 'Bố tôi có một chiếc xe hơi. Chúng tôi đi đến công viên. Công viên ở xa. Chúng tôi yêu chiếc xe của mình.', 'PARAGRAPH', 11, 'EASY', topic_id),
('We are starting a new art class. My master is a smart artist. He taught us how to draw a heart.', NULL, '/wiː ɑːr ˈstɑːrtɪŋ ə njuː ɑːrt klɑːs. maɪ ˈmɑːstər ɪz ə smɑːrt ˈɑːrtɪst. hiː tɔːt ʌs haʊ tuː drɔː ə hɑːrt./', 'Chúng tôi đang bắt đầu một lớp học nghệ thuật mới. Thầy của tôi là một nghệ sĩ thông minh. Ông ấy dạy chúng tôi cách vẽ một trái tim.', 'PARAGRAPH', 11, 'MEDIUM', topic_id),
('My father and my partner are in the garden. They are planting a large plant. It''s hard work. After that, they will go to the bar.', NULL, '/maɪ ˈfɑːðər ænd maɪ ˈpɑːrtnər ɑːr ɪn ðə ˈɡɑːrdən. ðeɪ ɑːr ˈplæntɪŋ ə lɑːrdʒ plænt. ɪts hɑːrd wɜːrk. ˈɑːftər ðæt, ðeɪ wɪl ɡəʊ tuː ðə bɑːr./', 'Bố tôi và cộng sự của tôi đang ở trong vườn. Họ đang trồng một cái cây lớn. Đó là công việc vất vả. Sau đó, họ sẽ đến quán bar.', 'PARAGRAPH', 11, 'MEDIUM', topic_id),
('I can''t find my car keys. I think I left them in the staff room. It''s very dark in that part of the building. It''s a hard problem.', NULL, '/aɪ kɑːnt faɪnd maɪ kɑːr kiːz. aɪ θɪŋk aɪ left ðem ɪn ðə stɑːf ruːm. ɪts ˈveri dɑːrk ɪn ðæt pɑːrt ɒv ðə ˈbɪldɪŋ. ɪts ə hɑːrd ˈprɒbləm./', 'Tôi không thể tìm thấy chìa khóa xe. Tôi nghĩ mình đã để chúng trong phòng nhân viên. Rất tối ở khu vực đó của tòa nhà. Đó là một vấn đề khó khăn.', 'PARAGRAPH', 11, 'HARD', topic_id),
('The artist''s masterpiece depicted a vast, dark landscape. The stark contrast and sharp angles were remarkable. It''s arguably his hardest work.', NULL, '/ðiː ˈɑːrtɪsts ˈmɑːstərpiːs dɪˈpɪktɪd ə vɑːst, dɑːrk ˈlændskeɪp. ðə stɑːrk ˈkɒntræst ænd ʃɑːrp ˈæŋɡəlz wər rɪˈmɑːrkəbəl. ɪts ˈɑːrɡjuəbli hɪz ˈhɑːrdɪst wɜːrk./', 'Kiệt tác của người nghệ sĩ mô tả một phong cảnh rộng lớn, tối tăm. Sự tương phản rõ rệt và các góc cạnh sắc nét thật đáng chú ý. Có thể cho rằng đây là tác phẩm khó nhất của ông ấy.', 'PARAGRAPH', 11, 'HARD', topic_id);
END $$;

---

-- === ID 12: /æ/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('cat', NULL, '/kæt/', 'con mèo', 'WORD', 12, 'EASY', topic_id),
('hat', NULL, '/hæt/', 'cái mũ', 'WORD', 12, 'EASY', topic_id),
('animal', NULL, '/ˈænɪməl/', 'động vật', 'WORD', 12, 'MEDIUM', topic_id),
('black', NULL, '/blæk/', 'màu đen', 'WORD', 12, 'MEDIUM', topic_id),
('rabbit', NULL, '/ˈræbɪt/', 'con thỏ', 'WORD', 12, 'HARD', topic_id),
('habitat', NULL, '/ˈhæbɪtæt/', 'môi trường sống', 'WORD', 12, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I have a bag.', NULL, '/aɪ hæv ə bæɡ./', 'Tôi có một cái túi.', 'SENTENCE', 12, 'EASY', topic_id),
('I have a map.', NULL, '/aɪ hæv ə mæp./', 'Tôi có một bản đồ.', 'SENTENCE', 12, 'EASY', topic_id),
('I am packing my bag.', NULL, '/aɪ æm ˈpækɪŋ maɪ bæɡ./', 'Tôi đang đóng gói túi của mình.', 'SENTENCE', 12, 'MEDIUM', topic_id),
('I ran to catch the taxi.', NULL, '/aɪ ræn tuː kætʃ ðə ˈtæksi./', 'Tôi đã chạy để bắt taxi.', 'SENTENCE', 12, 'MEDIUM', topic_id),
('I am planning to travel to Amsterdam.', NULL, '/aɪ æm ˈplænɪŋ tuː ˈtrævəl tuː ˈæmstərdæm./', 'Tôi đang lên kế hoạch đi du lịch đến Amsterdam.', 'SENTENCE', 12, 'HARD', topic_id),
('That travel plan is rather bad.', NULL, '/ðæt ˈtrævəl plæn ɪz ˈrɑːðər bæd./', 'Kế hoạch du lịch đó khá tệ.', 'SENTENCE', 12, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('Dan has a black cat. The cat is fat. The cat sat on the mat.', NULL, '/dæn hæz ə blæk kæt. ðə kæt ɪz fæt. ðə kæt sæt ɒn ðə mæt./', 'Dan có một con mèo đen. Con mèo béo. Con mèo ngồi trên tấm thảm.', 'PARAGRAPH', 12, 'EASY', topic_id),
('I have a plan. I have a map. I will travel by taxi. I am happy.', NULL, '/aɪ hæv ə plæn. aɪ hæv ə mæp. aɪ wɪl ˈtrævəl baɪ ˈtæksi. aɪ æm ˈhæpi./', 'Tôi có một kế hoạch. Tôi có một bản đồ. Tôi sẽ đi du lịch bằng taxi. Tôi hạnh phúc.', 'PARAGRAPH', 12, 'EASY', topic_id),
('My manager, Jack, is a happy man. He has a plan for the company. He is a fantastic manager.', NULL, '/maɪ ˈmænɪdʒər, dʒæk, ɪz ə ˈhæpi mæn. hiː hæz ə plæn fɔːr ðə ˈkʌmpəni. hiː ɪz ə fænˈtæstɪk ˈmænɪdʒər./', 'Quản lý của tôi, Jack, là một người đàn ông vui vẻ. Ông ấy có một kế hoạch cho công ty. Ông ấy là một quản lý tuyệt vời.', 'PARAGRAPH', 12, 'MEDIUM', topic_id),
('The man ran after the taxi. He was carrying a heavy bag. He looked very sad. He had a map in his hand.', NULL, '/ðə mæn ræn ˈɑːftər ðə ˈtæksi. hiː wɒz ˈkæriɪŋ ə ˈhevi bæɡ. hiː lʊkt ˈveri sæd. hiː hæd ə mæp ɪn hɪz hænd./', 'Người đàn ông chạy theo taxi. Anh ta đang mang một cái túi nặng. Anh ta trông rất buồn. Anh ta có một bản đồ trong tay.', 'PARAGRAPH', 12, 'MEDIUM', topic_id),
('The applicant had a background in financial analysis. His capacity to analyze complex data was apparent. He was a fantastic candidate.', NULL, '/ðiː ˈæplɪkənt hæd ə ˈbækɡraʊnd ɪn faɪˈnænʃəl əˈnæləsɪs. hɪz kəˈpæsəti tuː ˈænəlaɪz ˈkɒmpleks ˈdeɪtə wɒz əˈpærənt. hiː wɒz ə fænˈtæstɪk ˈkændɪdeɪt./', 'Ứng viên có nền tảng về phân tích tài chính. Năng lực phân tích dữ liệu phức tạp của anh ấy rất rõ ràng. Anh ấy là một ứng cử viên tuyệt vời.', 'PARAGRAPH', 12, 'HARD', topic_id),
('That manager has a rather relaxed attitude. In fact, his staff has been complaining about his lack of planning. It''s a sad situation.', NULL, '/ðæt ˈmænɪdʒər hæz ə ˈrɑːðər rɪˈlækst ˈætɪtjuːd. ɪn fækt, hɪz stɑːf hæz bɪn kəmˈpleɪnɪŋ əˈbaʊt hɪz læk ɒv ˈplænɪŋ. ɪts ə sæd ˌsɪtʃuˈeɪʃən./', 'Người quản lý đó có thái độ khá thoải mái. Thực tế, nhân viên của ông ta đã phàn nàn về việc ông ta thiếu kế hoạch. Đó là một tình huống đáng buồn.', 'PARAGRAPH', 12, 'HARD', topic_id);
END $$;

---

-- === ID 13: /ɪə/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('here', NULL, '/hɪər/', 'ở đây', 'WORD', 13, 'EASY', topic_id),
('near', NULL, '/nɪər/', 'gần', 'WORD', 13, 'EASY', topic_id),
('year', NULL, '/jɪər/', 'năm', 'WORD', 13, 'MEDIUM', topic_id),
('dear', NULL, '/dɪər/', 'thân mến', 'WORD', 13, 'MEDIUM', topic_id),
('souvenir', NULL, '/ˌsuːvəˈnɪər/', 'quà lưu niệm', 'WORD', 13, 'HARD', topic_id),
('atmosphere', NULL, '/ˈætməsfɪər/', 'bầu không khí', 'WORD', 13, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('Are you here?', NULL, '/ɑːr juː hɪər?/', 'Bạn ở đây à?', 'SENTENCE', 13, 'EASY', topic_id),
('I hear the music.', NULL, '/aɪ hɪər ðə ˈmjuːzɪk./', 'Tôi nghe thấy tiếng nhạc.', 'SENTENCE', 13, 'EASY', topic_id),
('Is the theater near here?', NULL, '/ɪz ðə ˈθɪətər nɪər hɪər?/', 'Rạp hát có gần đây không?', 'SENTENCE', 13, 'MEDIUM', topic_id),
('We go to the theater every year.', NULL, '/wiː ɡəʊ tuː ðə ˈθɪətər ˈevri jɪər./', 'Chúng tôi đi xem kịch mỗi năm.', 'SENTENCE', 13, 'MEDIUM', topic_id),
('The atmosphere in the theater was electric.', NULL, '/ðiː ˈætməsfɪər ɪn ðə ˈθɪətər wɒz ɪˈlektrɪk./', 'Không khí trong rạp hát thật sôi động.', 'SENTENCE', 13, 'HARD', topic_id),
('We fear the premiere will be a dreary affair.', NULL, '/wiː fɪər ðə ˈpremiər wɪl biː ə ˈdrɪəri əˈfeər./', 'Chúng tôi e rằng buổi ra mắt sẽ là một sự kiện ảm đạm.', 'SENTENCE', 13, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I am here. My friend is near. We can hear the teacher.', NULL, '/aɪ æm hɪər. maɪ frend ɪz nɪər. wiː kæn hɪər ðə ˈtiːtʃər./', 'Tôi ở đây. Bạn tôi ở gần. Chúng tôi có thể nghe thấy giáo viên.', 'PARAGRAPH', 13, 'EASY', topic_id),
('My dear friend is here. We are in the same year. We have no fears.', NULL, '/maɪ dɪər frend ɪz hɪər. wiː ɑːr ɪn ðə seɪm jɪər. wiː hæv nəʊ fɪərz./', 'Người bạn thân của tôi ở đây. Chúng tôi học cùng năm. Chúng tôi không có nỗi sợ hãi nào.', 'PARAGRAPH', 13, 'EASY', topic_id),
('We are here, near the library. It is clear that we need to study. The exams are near.', NULL, '/wiː ɑːr hɪər, nɪər ðə ˈlaɪbrəri. ɪt ɪz klɪər ðæt wiː niːd tuː ˈstʌdi. ðiː ɪɡˈzæmz ɑːr nɪər./', 'Chúng tôi ở đây, gần thư viện. Rõ ràng là chúng tôi cần học. Các kỳ thi đã gần kề.', 'PARAGRAPH', 13, 'MEDIUM', topic_id),
('My dear friend, I fear I have bad news. The engineer who lives near here has disappeared. I hear he was in my year.', NULL, '/maɪ dɪər frend, aɪ fɪər aɪ hæv bæd njuːz. ðiː ˌendʒɪˈnɪər huː lɪvz nɪər hɪər hæz ˌdɪsəˈpɪərd. aɪ hɪər hiː wɒz ɪn maɪ jɪər./', 'Bạn thân mến, tôi e là tôi có tin xấu. Vị kỹ sư sống gần đây đã biến mất. Tôi nghe nói anh ấy học cùng năm với tôi.', 'PARAGRAPH', 13, 'MEDIUM', topic_id),
('Here is a glass of beer. Cheers to the new year! We really need to be more sincere in our studies.', NULL, '/hɪər ɪz ə ɡlɑːs ɒv bɪər. tʃɪərz tuː ðə njuː jɪər! wiː ˈriːəli niːd tuː biː mɔːr sɪnˈsɪər ɪn aʊər ˈstʌdiz./', 'Đây là một cốc bia. Chúc mừng năm mới! Chúng ta thực sự cần phải chân thành hơn trong học tập.', 'PARAGRAPH', 13, 'HARD', topic_id),
('The atmosphere here is really dreary. It''s clear my peers are feeling the pressure from the end-of-year exams.', NULL, '/ðiː ˈætməsfɪər hɪər ɪz ˈriːəli ˈdrɪəri. ɪts klɪər maɪ pɪərz ɑːr ˈfiːlɪŋ ðə ˈpreʃər frɒm ðiː end-ɒv-jɪər ɪɡˈzæmz./', 'Không khí ở đây thật ảm đạm. Rõ ràng là các bạn đồng trang lứa của tôi đang cảm thấy áp lực từ các kỳ thi cuối năm.', 'PARAGRAPH', 13, 'HARD', topic_id);
END $$;

-- === ID 14: /eə/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('pair', NULL, '/peər/', 'đôi', 'WORD', 14, 'EASY', topic_id),
('where', NULL, '/weər/', 'ở đâu', 'WORD', 14, 'EASY', topic_id),
('compare', NULL, '/kəmˈpeər/', 'so sánh', 'WORD', 14, 'MEDIUM', topic_id),
('rare', NULL, '/reər/', 'hiếm', 'WORD', 14, 'MEDIUM', topic_id),
('questionnaire', NULL, '/ˌkwestʃəˈneər/', 'bản câu hỏi', 'WORD', 14, 'HARD', topic_id),
('unaware', NULL, '/ˌʌnəˈweər/', 'không biết', 'WORD', 14, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Transportation' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('Where is the stair?', NULL, '/weər ɪz ðə steər?/', 'Cầu thang ở đâu?', 'SENTENCE', 14, 'EASY', topic_id),
('Look at the air!', NULL, '/lʊk æt ðiː eər!/', 'Nhìn không khí kìa!', 'SENTENCE', 14, 'EASY', topic_id),
('I need to repair my chair.', NULL, '/aɪ niːd tuː rɪˈpeər maɪ tʃeər./', 'Tôi cần sửa cái ghế của mình.', 'SENTENCE', 14, 'MEDIUM', topic_id),
('He paid the train fare.', NULL, '/hiː peɪd ðə treɪn feər./', 'Anh ấy đã trả vé tàu.', 'SENTENCE', 14, 'MEDIUM', topic_id),
('They were unaware of the airplane''s delay.', NULL, '/ðeɪ wər ˌʌnəˈweər ɒv ðiː ˈeərpleɪnz dɪˈleɪ./', 'Họ không biết về sự chậm trễ của máy bay.', 'SENTENCE', 14, 'HARD', topic_id),
('The questionnaire is about air travel.', NULL, '/ðə ˌkwestʃəˈneər ɪz əˈbaʊt eər ˈtrævəl./', 'Bản câu hỏi này là về du lịch hàng không.', 'SENTENCE', 14, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('Where is my pear? I left it there. I care for my pear.', NULL, '/weər ɪz maɪ peər? aɪ left ɪt ðeər. aɪ keər fɔːr maɪ peər./', 'Quả lê của tôi đâu? Tôi đã để nó ở đó. Tôi quan tâm đến quả lê của mình.', 'PARAGRAPH', 14, 'EASY', topic_id),
('I sit on my chair. I look at the air. I comb my hair.', NULL, '/aɪ sɪt ɒn maɪ tʃeər. aɪ lʊk æt ðiː eər. aɪ kəʊm maɪ heər./', 'Tôi ngồi trên ghế. Tôi nhìn không khí. Tôi chải tóc.', 'PARAGRAPH', 14, 'EASY', topic_id),
('Mary is careful with her hair. She wears a rare pin. She doesn''t share her hairbrush.', NULL, '/ˈmeəri ɪz ˈkeərfəl wɪð hɜːr heər. ʃiː weərz ə reər pɪn. ʃiː ˈdʌzənt ʃeər hɜːr ˈheərbrʌʃ./', 'Mary cẩn thận với mái tóc của mình. Cô ấy đeo một chiếc ghim hiếm. Cô ấy không chia sẻ lược của mình.', 'PARAGRAPH', 14, 'MEDIUM', topic_id),
('Where is the spare chair? We need to share the space. Please be fair.', NULL, '/weər ɪz ðə speər tʃeər? wiː niːd tuː ʃeər ðə speɪs. pliːz biː feər./', 'Ghế dự phòng ở đâu? Chúng ta cần chia sẻ không gian. Xin hãy công bằng.', 'PARAGRAPH', 14, 'MEDIUM', topic_id),
('They were barely aware of the acrid air. The repairmen shared their concerns about the air quality in the stairwell.', NULL, '/ðeɪ wər ˈbeərli əˈweər ɒv ðiː ˈækrɪd eər. ðə rɪˈpeərmen ʃeərd ðeər kənˈsɜːrnz əˈbaʊt ðiː eər ˈkwɒlɪti ɪn ðə ˈsteərwel./', 'Họ hầu như không nhận thức được không khí hăng. Những người thợ sửa chữa đã chia sẻ mối quan ngại của họ về chất lượng không khí ở cầu thang.', 'PARAGRAPH', 14, 'HARD', topic_id),
('Preparing the questionnaire was a careful affair. We compared various formats to ensure clarity, aware of the potential for misinterpretation.', NULL, '/prɪˈpeərɪŋ ðə ˌkwestʃəˈneər wɒz ə ˈkeərfəl əˈfeər. wiː kəmˈpeərd ˈveəriəs ˈfɔːrmæts tuː ɪnˈʃʊər ˈklærɪti, əˈweər ɒv ðə pəˈtenʃəl fɔːr ˌmɪsɪntɜːrprɪˈteɪʃən./', 'Việc chuẩn bị bản câu hỏi là một công việc cẩn thận. Chúng tôi đã so sánh các định dạng khác nhau để đảm bảo sự rõ ràng, nhận thức được khả năng diễn giải sai.', 'PARAGRAPH', 14, 'HARD', topic_id);
END $$;

-- === ID 15: /eɪ/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('day', NULL, '/deɪ/', 'ngày', 'WORD', 15, 'EASY', topic_id),
('play', NULL, '/pleɪ/', 'chơi', 'WORD', 15, 'EASY', topic_id),
('name', NULL, '/neɪm/', 'tên', 'WORD', 15, 'MEDIUM', topic_id),
('grade', NULL, '/ɡreɪd/', 'điểm số', 'WORD', 15, 'MEDIUM', topic_id),
('explain', NULL, '/ɪkˈspleɪn/', 'giải thích', 'WORD', 15, 'HARD', topic_id),
('mistake', NULL, '/mɪˈsteɪk/', 'lỗi lầm', 'WORD', 15, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I will play today.', NULL, '/aɪ wɪl pleɪ təˈdeɪ./', 'Tôi sẽ chơi hôm nay.', 'SENTENCE', 15, 'EASY', topic_id),
('Wait for a great day.', NULL, '/weɪt fɔːr ə ɡreɪt deɪ./', 'Hãy chờ một ngày tuyệt vời.', 'SENTENCE', 15, 'EASY', topic_id),
('I may change my major.', NULL, '/aɪ meɪ tʃeɪndʒ maɪ ˈmeɪdʒər./', 'Tôi có thể đổi chuyên ngành.', 'SENTENCE', 15, 'MEDIUM', topic_id),
('We aim to graduate in May.', NULL, '/wiː eɪm tuː ˈɡrædʒuət ɪn meɪ./', 'Chúng tôi nhắm tốt nghiệp vào tháng Năm.', 'SENTENCE', 15, 'MEDIUM', topic_id),
('They aim to explain their graduation project.', NULL, '/ðeɪ eɪm tuː ɪkˈspleɪn ðeər ˌɡrædʒuˈeɪʃən ˈprɒdʒekt./', 'Họ nhắm mục đích giải thích dự án tốt nghiệp của mình.', 'SENTENCE', 15, 'HARD', topic_id),
('He remains steadfast in his aim to change.', NULL, '/hiː rɪˈmeɪnz ˈstedfɑːst ɪn hɪz eɪm tuː tʃeɪndʒ./', 'Anh ấy vẫn kiên định với mục tiêu thay đổi của mình.', 'SENTENCE', 15, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('My name is James. I came today. I will not be late.', NULL, '/maɪ neɪm ɪz dʒeɪmz. aɪ keɪm təˈdeɪ. aɪ wɪl nɒt biː leɪt./', 'Tên tôi là James. Tôi đã đến hôm nay. Tôi sẽ không bị trễ.', 'PARAGRAPH', 15, 'EASY', topic_id),
('I paint all day. I get good pay. It is a great day.', NULL, '/aɪ peɪnt ɔːl deɪ. aɪ ɡet ɡʊd peɪ. ɪt ɪz ə ɡreɪt deɪ./', 'Tôi vẽ cả ngày. Tôi được trả lương tốt. Đó là một ngày tuyệt vời.', 'PARAGRAPH', 15, 'EASY', topic_id),
('Jane is a great manager. She came in late today because the train was delayed. She explained the situation.', NULL, '/dʒeɪn ɪz ə ɡreɪt ˈmænɪdʒər. ʃiː keɪm ɪn leɪt təˈdeɪ bɪˈkɒz ðə treɪn wɒz dɪˈleɪd. ʃiː ɪkˈspleɪnd ðə ˌsɪtʃuˈeɪʃən./', 'Jane là một quản lý tuyệt vời. Cô ấy đến muộn hôm nay vì tàu bị trễ. Cô ấy đã giải thích tình hình.', 'PARAGRAPH', 15, 'MEDIUM', topic_id),
('My main aim is to gain a promotion. I work on the same data every day. I am waiting for a change.', NULL, '/maɪ meɪn eɪm ɪz tuː ɡeɪn ə prəˈməʊʃən. aɪ wɜːrk ɒn ðə seɪm ˈdeɪtə ˈevri deɪ. aɪ æm ˈweɪtɪŋ fɔːr ə tʃeɪndʒ./', 'Mục tiêu chính của tôi là được thăng chức. Tôi làm việc với cùng một dữ liệu mỗi ngày. Tôi đang chờ đợi một sự thay đổi.', 'PARAGRAPH', 15, 'MEDIUM', topic_id),
('The stakeholder presentation was delayed. We had to explain the same data, emphasizing the main constraints and the changes we aim to make.', NULL, '/ðə ˈsteɪkhəʊldər ˌprezənˈteɪʃən wɒz dɪˈleɪd. wiː hæd tuː ɪkˈspleɪn ðə seɪm ˈdeɪtə, ˈemfəsaɪzɪŋ ðə meɪn kənˈstreɪnts ænd ðə ˈtʃeɪndʒɪz wiː eɪm tuː meɪk./', 'Bài thuyết trình cho các bên liên quan đã bị trì hoãn. Chúng tôi phải giải thích cùng một dữ liệu, nhấn mạnh những hạn chế chính và những thay đổi chúng tôi mong muốn thực hiện.', 'PARAGRAPH', 15, 'HARD', topic_id),
('They failed to explain the greater implications of the data breach. The prevailing situation remains unchanged, creating a dangerous stasis.', NULL, '/ðeɪ feɪld tuː ɪkˈspleɪn ðə ˈɡreɪtər ˌɪmplɪˈkeɪʃənz ɒv ðə ˈdeɪtə briːtʃ. ðə prɪˈveɪlɪŋ ˌsɪtʃuˈeɪʃən rɪˈmeɪnz ʌnˈtʃeɪndʒd, kriːˈeɪtɪŋ ə ˈdeɪndʒərəs ˈsteɪsɪs./', 'Họ đã không giải thích được những tác động lớn hơn của vụ vi phạm dữ liệu. Tình hình hiện tại vẫn không thay đổi, tạo ra một sự bế tắc nguy hiểm.', 'PARAGRAPH', 15, 'HARD', topic_id);
END $$;

-- === ID 16: /ɔɪ/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('toy', NULL, '/tɔɪ/', 'đồ chơi', 'WORD', 16, 'EASY', topic_id),
('boy', NULL, '/bɔɪ/', 'cậu bé', 'WORD', 16, 'EASY', topic_id),
('choice', NULL, '/tʃɔɪs/', 'lựa chọn', 'WORD', 16, 'MEDIUM', topic_id),
('noise', NULL, '/nɔɪz/', 'tiếng ồn', 'WORD', 16, 'MEDIUM', topic_id),
('enjoyable', NULL, '/ɪnˈdʒɔɪəbəl/', 'thú vị', 'WORD', 16, 'HARD', topic_id),
('join', NULL, '/dʒɔɪn/', 'tham gia', 'WORD', 16, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('The boy has a toy.', NULL, '/ðə bɔɪ hæz ə tɔɪ./', 'Cậu bé có một món đồ chơi.', 'SENTENCE', 16, 'EASY', topic_id),
('I like soy sauce.', NULL, '/aɪ laɪk sɔɪ sɔːs./', 'Tôi thích nước tương.', 'SENTENCE', 16, 'EASY', topic_id),
('Boil the water.', NULL, '/bɔɪl ðə ˈwɔːtər./', 'Đun sôi nước.', 'SENTENCE', 16, 'MEDIUM', topic_id),
('This is a good choice of oil.', NULL, '/ðɪs ɪz ə ɡʊd tʃɔɪs ɒv ɔɪl./', 'Đây là một lựa chọn dầu tốt.', 'SENTENCE', 16, 'MEDIUM', topic_id),
('I enjoy the flavor of broiled oysters.', NULL, '/aɪ ɪnˈdʒɔɪ ðə ˈfleɪvər ɒv brɔɪld ˈɔɪstərz./', 'Tôi thích hương vị của hàu nướng.', 'SENTENCE', 16, 'HARD', topic_id),
('The choice of oil is pivotal for this recipe.', NULL, '/ðə tʃɔɪs ɒv ɔɪl ɪz ˈpɪvətəl fɔːr ðɪs ˈresɪpi./', 'Lựa chọn dầu là mấu chốt cho công thức này.', 'SENTENCE', 16, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'News and Media' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('The boy made a noise. He has a new toy. He has much joy.', NULL, '/ðə bɔɪ meɪd ə nɔɪz. hiː hæz ə njuː tɔɪ. hiː hæz mʌtʃ dʒɔɪ./', 'Cậu bé làm ồn. Cậu có đồ chơi mới. Cậu rất vui.', 'PARAGRAPH', 16, 'EASY', topic_id),
('I hear his voice. He has a choice. He will join the team.', NULL, '/aɪ hɪər hɪz vɔɪs. hiː hæz ə tʃɔɪs. hiː wɪl dʒɔɪn ðə tiːm./', 'Tôi nghe giọng nói của anh ấy. Anh ấy có một lựa chọn. Anh ấy sẽ tham gia đội.', 'PARAGRAPH', 16, 'EASY', topic_id),
('The noisy boys made a choice. They decided to join the choir. Their voices were surprisingly good.', NULL, '/ðə ˈnɔɪzi bɔɪz meɪd ə tʃɔɪs. ðeɪ dɪˈsaɪdɪd tuː dʒɔɪn ðə ˈkwaɪər. ðeər ˈvɔɪsɪz wər sərˈpraɪzɪŋli ɡʊd./', 'Những cậu bé ồn ào đã đưa ra lựa chọn. Họ quyết định tham gia dàn hợp xướng. Giọng của họ hay một cách đáng ngạc nhiên.', 'PARAGRAPH', 16, 'MEDIUM', topic_id),
('The political debate was just a lot of noise. The candidates avoided the main points. The voters had a difficult choice.', NULL, '/ðə pəˈlɪtɪkəl dɪˈbeɪt wɒz dʒʌst ə lɒt ɒv nɔɪz. ðə ˈkændɪdeɪts əˈvɔɪdɪd ðə meɪn pɔɪnts. ðə ˈvəʊtərz hæd ə ˈdɪfɪkəlt tʃɔɪs./', 'Cuộc tranh luận chính trị chỉ là rất nhiều ồn ào. Các ứng cử viên đã tránh các điểm chính. Cử tri đã có một lựa chọn khó khăn.', 'PARAGRAPH', 16, 'MEDIUM', topic_id),
('The reporter''s voice cut through the noise. He pointedly asked about the allegations, giving the politician no choice but to respond.', NULL, '/ðə rɪˈpɔːrtərz vɔɪs kʌt θruː ðə nɔɪz. hiː ˈpɔɪntɪdli ɑːskt əˈbaʊt ðiː ˌæləˈɡeɪʃənz, ˈɡɪvɪŋ ðə ˌpɒlɪˈtɪʃən nəʊ tʃɔɪs bʌt tuː rɪˈspɒnd./', 'Giọng của phóng viên vang qua tiếng ồn. Anh ta đã hỏi thẳng về các cáo buộc, khiến chính trị gia không có lựa chọn nào khác ngoài việc trả lời.', 'PARAGRAPH', 16, 'HARD', topic_id),
('Enjoying the royal appointment, the envoy avoided the boisterous noise. His diplomatic poise was his greatest asset.', NULL, '/ɪnˈdʒɔɪɪŋ ðə ˈrɔɪəl əˈpɔɪntmənt, ðiː ˈenvɔɪ əˈvɔɪdɪd ðə ˈbɔɪstərəs nɔɪz. hɪz ˌdɪpləˈmætɪk pɔɪz wɒz hɪz ˈɡreɪtɪst ˈæset./', 'Thích thú với việc bổ nhiệm của hoàng gia, đặc phái viên đã tránh tiếng ồn ào náo nhiệt. Sự đĩnh đạc ngoại giao của ông là tài sản lớn nhất của ông.', 'PARAGRAPH', 16, 'HARD', topic_id);
END $$;

-- === ID 17: /aɪ/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Technology' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('my', NULL, '/maɪ/', 'của tôi', 'WORD', 17, 'EASY', topic_id),
('by', NULL, '/baɪ/', 'bởi', 'WORD', 17, 'EASY', topic_id),
('time', NULL, '/taɪm/', 'thời gian', 'WORD', 17, 'MEDIUM', topic_id),
('like', NULL, '/laɪk/', 'thích', 'WORD', 17, 'MEDIUM', topic_id),
('design', NULL, '/dɪˈzaɪn/', 'thiết kế', 'WORD', 17, 'HARD', topic_id),
('device', NULL, '/dɪˈvaɪs/', 'thiết bị', 'WORD', 17, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I like my new bike.', NULL, '/aɪ laɪk maɪ njuː baɪk./', 'Tôi thích chiếc xe đạp mới của mình.', 'SENTENCE', 17, 'EASY', topic_id),
('The price is high.', NULL, '/ðə praɪs ɪz haɪ./', 'Giá cao.', 'SENTENCE', 17, 'EASY', topic_id),
('What size do I need?', NULL, '/wɒt saɪz duː aɪ niːd?/', 'Tôi cần cỡ nào?', 'SENTENCE', 17, 'MEDIUM', topic_id),
('I will buy this online.', NULL, '/aɪ wɪl baɪ ðɪs ˈɒnlaɪn./', 'Tôi sẽ mua cái này trực tuyến.', 'SENTENCE', 17, 'MEDIUM', topic_id),
('The design of this item is high-quality.', NULL, '/ðə dɪˈzaɪn ɒv ðɪs ˈaɪtəm ɪz haɪ-ˈkwɒlɪti./', 'Thiết kế của món hàng này có chất lượng cao.', 'SENTENCE', 17, 'HARD', topic_id),
('I''d like to highlight the fine print of the warranty.', NULL, '/aɪd laɪk tuː ˈhaɪlaɪt ðə faɪn prɪnt ɒv ðə ˈwɒrənti./', 'Tôi muốn nhấn mạnh phần in chữ nhỏ của bảo hành.', 'SENTENCE', 17, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I ride my bike. I have a good time. I like my life.', NULL, '/aɪ raɪd maɪ baɪk. aɪ hæv ə ɡʊd taɪm. aɪ laɪk maɪ laɪf./', 'Tôi đạp xe. Tôi có một thời gian vui vẻ. Tôi thích cuộc sống của tôi.', 'PARAGRAPH', 17, 'EASY', topic_id),
('At night, I see the sky. The light is white. I feel fine.', NULL, '/æt naɪt, aɪ siː ðə skaɪ. ðə laɪt ɪz waɪt. aɪ fiːl faɪn./', 'Vào ban đêm, tôi thấy bầu trời. Ánh sáng màu trắng. Tôi cảm thấy ổn.', 'PARAGRAPH', 17, 'EASY', topic_id),
('My daily routine is fine. I wake up at nine, ride my bike, and buy iced coffee. I like to take my time in the morning.', NULL, '/maɪ ˈdeɪli ruːˈtiːn ɪz faɪn. aɪ weɪk ʌp æt naɪn, raɪd maɪ baɪk, ænd baɪ aɪst ˈkɒfi. aɪ laɪk tuː teɪk maɪ taɪm ɪn ðə ˈmɔːrnɪŋ./', 'Thói quen hàng ngày của tôi ổn. Tôi thức dậy lúc chín giờ, đạp xe và mua cà phê đá. Tôi thích thong thả vào buổi sáng.', 'PARAGRAPH', 17, 'MEDIUM', topic_id),
('I try to find time to write. I have a bright idea for a novel. My writing time is at night.', NULL, '/aɪ traɪ tuː faɪnd taɪm tuː raɪt. aɪ hæv ə braɪt aɪˈdɪə fɔːr ə ˈnɒvəl. maɪ ˈraɪtɪŋ taɪm ɪz æt naɪt./', 'Tôi cố gắng tìm thời gian để viết. Tôi có một ý tưởng hay cho một cuốn tiểu thuyết. Thời gian viết của tôi là vào ban đêm.', 'PARAGRAPH', 17, 'MEDIUM', topic_id),
('I find it''s wise to design my schedule with precision. I prioritize high-impact items. My time is my most vital resource, and I decline to waste it.', NULL, '/aɪ faɪnd ɪts waɪz tuː dɪˈzaɪn maɪ ˈʃedjuːl wɪð prɪˈsɪʒən. aɪ praɪˈɒrɪtaɪz haɪ-ˈɪmpækt ˈaɪtəmz. maɪ taɪm ɪz maɪ məʊst ˈvaɪtəl rɪˈsɔːrs, ænd aɪ dɪˈklaɪn tuː weɪst ɪt./', 'Tôi thấy thật khôn ngoan khi thiết kế lịch trình của mình một cách chính xác. Tôi ưu tiên các mục có tác động cao. Thời gian của tôi là nguồn lực quan trọng nhất của tôi, và tôi từ chối lãng phí nó.', 'PARAGRAPH', 17, 'HARD', topic_id),
('My client arrives at nine. I provided precise guidelines for the project. We signed the required documents, aligning our interests for the ninth time.', NULL, '/maɪ ˈklaɪənt əˈraɪvz æt naɪn. aɪ prəˈvaɪdɪd prɪˈsaɪs ˈɡaɪdlaɪnz fɔːr ðə ˈprɒdʒekt. wiː saɪnd ðə rɪˈkwaɪərd ˈdɒkjəmənts, əˈlaɪnɪŋ aʊər ˈɪntrəsts fɔːr ðə naɪnθ taɪm./', 'Khách hàng của tôi đến lúc chín giờ. Tôi đã cung cấp các hướng dẫn chính xác cho dự án. Chúng tôi đã ký các tài liệu cần thiết, thống nhất lợi ích của chúng tôi lần thứ chín.', 'PARAGRAPH', 17, 'HARD', topic_id);
END $$;

-- === ID 18: /əʊ/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('go', NULL, '/ɡəʊ/', 'đi', 'WORD', 18, 'EASY', topic_id),
('no', NULL, '/nəʊ/', 'không', 'WORD', 18, 'EASY', topic_id),
('home', NULL, '/həʊm/', 'nhà', 'WORD', 18, 'MEDIUM', topic_id),
('slow', NULL, '/sləʊ/', 'chậm', 'WORD', 18, 'MEDIUM', topic_id),
('moment', NULL, '/ˈməʊmənt/', 'khoảnh khắc', 'WORD', 18, 'HARD', topic_id),
('although', NULL, '/ɔːlˈðəʊ/', 'mặc dù', 'WORD', 18, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Transportation' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I go by bus.', NULL, '/aɪ ɡəʊ baɪ bʌs./', 'Tôi đi bằng xe buýt.', 'SENTENCE', 18, 'EASY', topic_id),
('Do not go so slow.', NULL, '/duː nɒt ɡəʊ səʊ sləʊ./', 'Đừng đi quá chậm.', 'SENTENCE', 18, 'EASY', topic_id),
('My home is on this road.', NULL, '/maɪ həʊm ɪz ɒn ðɪs rəʊd./', 'Nhà tôi ở trên con đường này.', 'SENTENCE', 18, 'MEDIUM', topic_id),
('The old boat is slow.', NULL, '/ðiː əʊld bəʊt ɪz sləʊ./', 'Con thuyền cũ thì chậm.', 'SENTENCE', 18, 'MEDIUM', topic_id),
('Although the road is open, you should go slowly.', NULL, '/ɔːlˈðəʊ ðə rəʊd ɪz ˈəʊpən, juː ʃʊd ɡəʊ ˈsləʊli./', 'Mặc dù đường đang mở, bạn nên đi chậm.', 'SENTENCE', 18, 'HARD', topic_id),
('He phoned to say the traffic flow was hopeless.', NULL, '/hiː fəʊnd tuː seɪ ðə ˈtræfɪk fləʊ wɒz ˈhəʊpləs./', 'Anh ấy đã gọi điện để nói rằng luồng giao thông thật vô vọng.', 'SENTENCE', 18, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Future Plans' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I will go home. I hope I am not slow. I will follow the road.', NULL, '/aɪ wɪl ɡəʊ həʊm. aɪ həʊp aɪ æm nɒt sləʊ. aɪ wɪl ˈfɒləʊ ðə rəʊd./', 'Tôi sẽ về nhà. Tôi hy vọng tôi không chậm. Tôi sẽ đi theo con đường.', 'PARAGRAPH', 18, 'EASY', topic_id),
('Do not go alone. Take the phone. I hope you know the way.', NULL, '/duː nɒt ɡəʊ əˈləʊn. teɪk ðə fəʊn. aɪ həʊp juː nəʊ ðə weɪ./', 'Đừng đi một mình. Hãy mang theo điện thoại. Tôi hy vọng bạn biết đường.', 'PARAGRAPH', 18, 'EASY', topic_id),
('My only goal is to go home. I know the road is covered in snow. I suppose I will have to go slow.', NULL, '/maɪ ˈəʊnli ɡəʊl ɪz tuː ɡəʊ həʊm. aɪ nəʊ ðə rəʊd ɪz ˈkʌvərd ɪn snəʊ. aɪ səˈpəʊz aɪ wɪl hæv tuː ɡəʊ sləʊ./', 'Mục tiêu duy nhất của tôi là về nhà. Tôi biết con đường bị tuyết bao phủ. Tôi cho rằng tôi sẽ phải đi chậm.', 'PARAGRAPH', 18, 'MEDIUM', topic_id),
('I don''t know where to go for my future. I suppose I will follow my chosen path, even though it is slow.', NULL, '/aɪ dəʊnt nəʊ weər tuː ɡəʊ fɔːr maɪ ˈfjuːtʃər. aɪ səˈpəʊz aɪ wɪl ˈfɒləʊ maɪ ˈtʃəʊzən pɑːθ, ˈiːvən ðəʊ ɪt ɪz sləʊ./', 'Tôi không biết đi đâu về tương lai của mình. Tôi cho rằng tôi sẽ đi theo con đường đã chọn, mặc dù nó chậm.', 'PARAGRAPH', 18, 'MEDIUM', topic_id),
('Although I proposed the motion, I don''t hold out much hope. The opponents are vocal. I suppose we will know the outcome tomorrow.', NULL, '/ɔːlˈðəʊ aɪ prəˈpəʊzd ðə ˈməʊʃən, aɪ dəʊnt həʊld aʊt mʌtʃ həʊp. ðiː əˈpəʊnənts ɑːr ˈvəʊkəl. aɪ səˈpəʊz wiː wɪl nəʊ ðiː ˈaʊtkʌm təˈmɒrəʊ./', 'Mặc dù tôi đã đề xuất kiến ​​nghị, tôi không hy vọng nhiều. Các đối thủ rất lớn tiếng. Tôi cho rằng chúng ta sẽ biết kết quả vào ngày mai.', 'PARAGRAPH', 18, 'HARD', topic_id),
('My goal is to develop a global platform. I know the road is long, but I won''t go slow. I am focusing on this one moment.', NULL, '/maɪ ɡəʊl ɪz tuː dɪˈveləp ə ˈɡləʊbəl ˈplætfɔːm. aɪ nəʊ ðə rəʊd ɪz lɒŋ, bʌt aɪ wəʊnt ɡəʊ sləʊ. aɪ æm ˈfəʊkəsɪŋ ɒn ðɪs wʌn ˈməʊmənt./', 'Mục tiêu của tôi là phát triển một nền tảng toàn cầu. Tôi biết con đường còn dài, nhưng tôi sẽ không đi chậm. Tôi đang tập trung vào khoảnh khắc này.', 'PARAGRAPH', 18, 'HARD', topic_id);
END $$;

-- === ID 19: /aʊ/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('how', NULL, '/haʊ/', 'như thế nào', 'WORD', 19, 'EASY', topic_id),
('now', NULL, '/naʊ/', 'bây giờ', 'WORD', 19, 'EASY', topic_id),
('house', NULL, '/haʊs/', 'ngôi nhà', 'WORD', 19, 'MEDIUM', topic_id),
('our', NULL, '/aʊər/', 'của chúng ta', 'WORD', 19, 'MEDIUM', topic_id),
('around', NULL, '/əˈraʊnd/', 'xung quanh', 'WORD', 19, 'HARD', topic_id),
('thousand', NULL, '/ˈθaʊzənd/', 'nghìn', 'WORD', 19, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Weather' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('How is the weather now?', NULL, '/haʊ ɪz ðə ˈweðər naʊ?/', 'Thời tiết bây giờ thế nào?', 'SENTENCE', 19, 'EASY', topic_id),
('Our house is brown.', NULL, '/aʊər haʊs ɪz braʊn./', 'Nhà của chúng tôi màu nâu.', 'SENTENCE', 19, 'EASY', topic_id),
('Look at the clouds now.', NULL, '/lʊk æt ðə klaʊdz naʊ./', 'Hãy nhìn những đám mây bây giờ.', 'SENTENCE', 19, 'MEDIUM', topic_id),
('The rain is loud and pouring down.', NULL, '/ðə reɪn ɪz laʊd ænd ˈpɔːrɪŋ daʊn./', 'Cơn mưa ồn ào và đang trút xuống.', 'SENTENCE', 19, 'MEDIUM', topic_id),
('A thousand clouds are covering the town.', NULL, '/ə ˈθaʊzənd klaʊdz ɑːr ˈkʌvərɪŋ ðə taʊn./', 'Một ngàn đám mây đang bao phủ thị trấn.', 'SENTENCE', 19, 'HARD', topic_id),
('A powerful shower is coming down now.', NULL, '/ə ˈpaʊərfəl ˈʃaʊər ɪz ˈkʌmɪŋ daʊn naʊ./', 'Một cơn mưa rào mạnh đang trút xuống.', 'SENTENCE', 19, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('We are out. We are in a new town. How do we get around?', NULL, '/wiː ɑːr aʊt. wiː ɑːr ɪn ə njuː taʊn. haʊ duː wiː ɡet əˈraʊnd?/', 'Chúng ta đang ở ngoài. Chúng ta đang ở một thị trấn mới. Làm thế nào để chúng ta đi xung quanh?', 'PARAGRAPH', 19, 'EASY', topic_id),
('Our house is brown. Let''s go downtown. Let''s go now.', NULL, '/aʊər haʊs ɪz braʊn. lets ɡəʊ ˈdaʊntaʊn. lets ɡəʊ naʊ./', 'Nhà của chúng ta màu nâu. Hãy đi xuống trung tâm thành phố. Đi nào.', 'PARAGRAPH', 19, 'EASY', topic_id),
('How do we get to the town? We need to go south for about an hour. Our house is far from here now.', NULL, '/haʊ duː wiː ɡet tuː ðə taʊn? wiː niːd tuː ɡəʊ saʊθ fɔːr əˈbaʊt ən aʊər. aʊər haʊs ɪz fɑːr frɒm hɪər naʊ./', 'Làm thế nào để chúng ta đến thị trấn? Chúng ta cần đi về phía nam khoảng một giờ. Nhà của chúng ta bây giờ ở xa đây.', 'PARAGRAPH', 19, 'MEDIUM', topic_id),
('We found a house to rent. It is about a thousand pounds. It is in the middle of town, so it is quite loud.', NULL, '/wiː faʊnd ə haʊs tuː rent. ɪt ɪz əˈbaʊt ə ˈθaʊzənd paʊndz. ɪt ɪz ɪn ðə ˈmɪdəl ɒv taʊn, səʊ ɪt ɪz kwaɪt laʊd./', 'Chúng tôi tìm thấy một ngôi nhà để thuê. Giá khoảng một nghìn bảng. Nó ở giữa thị trấn, nên khá ồn ào.', 'PARAGRAPH', 19, 'MEDIUM', topic_id),
('Our allowance was about a thousand pounds. We found a guesthouse downtown, surrounded by mountains. The sounds of the town were loud, even from our house.', NULL, '/aʊər əˈlaʊəns wɒz əˈbaʊt ə ˈθaʊzənd paʊndz. wiː faʊnd ə ˈɡesthaʊs ˈdaʊntaʊn, səˈraʊndɪd baɪ ˈmaʊntɪnz. ðə saʊndz ɒv ðə taʊn wər laʊd, ˈiːvən frɒm aʊər haʊs./', 'Tiền trợ cấp của chúng tôi khoảng một nghìn bảng. Chúng tôi tìm thấy một nhà khách ở trung tâm thành phố, bao quanh bởi núi. Âm thanh của thị trấn rất ồn ào, ngay cả từ nhà của chúng tôi.', 'PARAGRAPH', 19, 'HARD', topic_id),
('We are now approaching the tower. From this vantage point, you can see the entire surrounding countryside for countless miles around. How amazing is that?', NULL, '/wiː ɑːr naʊ əˈprəʊtʃɪŋ ðə ˈtaʊər. frɒm ðɪs ˈvɑːntɪdʒ pɔɪnt, juː kæn siː ðiː ɪnˈtaɪər səˈraʊndɪŋ ˈkʌntrisaɪd fɔːr ˈkaʊntləs maɪlz əˈraʊnd. haʊ əˈmeɪzɪŋ ɪz ðæt?/', 'Bây giờ chúng ta đang đến gần tòa tháp. Từ điểm thuận lợi này, bạn có thể nhìn thấy toàn bộ vùng nông thôn xung quanh hàng dặm. Thật tuyệt vời phải không?', 'PARAGRAPH', 19, 'HARD', topic_id);
END $$;

-- === ID 20: /ʊə/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('tour', NULL, '/tʊər/', 'chuyến du lịch', 'WORD', 20, 'EASY', topic_id),
('sure', NULL, '/ʃʊər/', 'chắc chắn', 'WORD', 20, 'EASY', topic_id),
('poor', NULL, '/pʊər/', 'nghèo', 'WORD', 20, 'MEDIUM', topic_id),
('during', NULL, '/ˈdjʊərɪŋ/', 'trong suốt', 'WORD', 20, 'MEDIUM', topic_id),
('tourist', NULL, '/ˈtʊərɪst/', 'du khách', 'WORD', 20, 'HARD', topic_id),
('security', NULL, '/sɪˈkjʊərɪti/', 'an ninh', 'WORD', 20, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Health' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('Are you sure?', NULL, '/ɑːr juː ʃʊər?/', 'Bạn có chắc không?', 'SENTENCE', 20, 'EASY', topic_id),
('He is a poor man.', NULL, '/hiː ɪz ə pʊər mæn./', 'Anh ấy là một người đàn ông tội nghiệp.', 'SENTENCE', 20, 'EASY', topic_id),
('He needs a cure.', NULL, '/hiː niːdz ə kjʊər./', 'Anh ấy cần một phương thuốc.', 'SENTENCE', 20, 'MEDIUM', topic_id),
('Is the water pure?', NULL, '/ɪz ðə ˈwɔːtər pjʊər?/', 'Nước có tinh khiết không?', 'SENTENCE', 20, 'MEDIUM', topic_id),
('I need assurance from my doctor.', NULL, '/aɪ niːd əˈʃʊərəns frɒm maɪ ˈdɒktər./', 'Tôi cần sự đảm bảo từ bác sĩ của mình.', 'SENTENCE', 20, 'HARD', topic_id),
('The cure is not yet mature.', NULL, '/ðə kjʊər ɪz nɒt jet məˈtjʊər./', 'Phương thuốc vẫn chưa hoàn thiện.', 'SENTENCE', 20, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Culture' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I am on a tour. I am not sure where to go. The guide is poor.', NULL, '/aɪ æm ɒn ə tʊər. aɪ æm nɒt ʃʊər weər tuː ɡəʊ. ðə ɡaɪd ɪz pʊər./', 'Tôi đang đi tour. Tôi không chắc nên đi đâu. Hướng dẫn viên rất tệ.', 'PARAGRAPH', 20, 'EASY', topic_id),
('Are you sure this is pure? It looks poor. I am curious.', NULL, '/ɑːr juː ʃʊər ðɪs ɪz pjʊər? ɪt lʊks pʊər. aɪ æm ˈkjʊəriəs./', 'Bạn có chắc đây là đồ nguyên chất không? Trông nó có vẻ kém. Tôi tò mò.', 'PARAGRAPH', 20, 'EASY', topic_id),
('The tourist is curious about the local culture. He is on a guided tour. He wants to be sure he sees everything.', NULL, '/ðə ˈtʊərɪst ɪz ˈkjʊəriəs əˈbaʊt ðə ˈləʊkəl ˈkʌltʃər. hiː ɪz ɒn ə ˈɡaɪdɪd tʊər. hiː wɒnts tuː biː ʃʊər hiː siːz ˈevriθɪŋ./', 'Du khách tò mò về văn hóa địa phương. Anh ấy đang trong một chuyến tham quan có hướng dẫn. Anh ấy muốn chắc chắn rằng anh ấy nhìn thấy mọi thứ.', 'PARAGRAPH', 20, 'MEDIUM', topic_id),
('During the tour, we saw the poor conditions. The guide assured us things were improving. I am not so sure.', NULL, '/ˈdjʊərɪŋ ðə tʊər, wiː sɔː ðə pʊər kənˈdɪʃənz. ðə ɡaɪd əˈʃʊərd ʌs θɪŋz wər ɪmˈpruːvɪŋ. aɪ æm nɒt səʊ ʃʊər./', 'Trong suốt chuyến tham quan, chúng tôi đã thấy điều kiện tồi tàn. Hướng dẫn viên đảm bảo với chúng tôi mọi thứ đang được cải thiện. Tôi không chắc lắm.', 'PARAGRAPH', 20, 'MEDIUM', topic_id),
('The curator assured the tourists that the artifact was pure, not a replica. During the tour, he provided further assurances of its provenance.', NULL, '/ðə kjʊəˈreɪtər əˈʃʊərd ðə ˈtʊərɪsts ðæt ðiː ˈɑːrtɪfækt wɒz pjʊər, nɒt ə ˈreplɪkə. ˈdjʊərɪŋ ðə tʊər, hiː prəˈvaɪdɪd ˈfɜːrðər əˈʃʊərənsɪz ɒv ɪts ˈprɒvənəns./', 'Người phụ trách đã đảm bảo với khách du lịch rằng hiện vật là nguyên chất, không phải là bản sao. Trong suốt chuyến tham quan, ông đã cung cấp thêm các đảm bảo về nguồn gốc của nó.', 'PARAGRAPH', 20, 'HARD', topic_id),
('The jury is still out on whether this new policy will cure the underlying issues. We need to be sure before committing fully.', NULL, '/ðə ˈdʒʊəri ɪz stɪl aʊt ɒn ˈweðər ðɪs njuː ˈpɒlɪsi wɪl kjʊər ðiː ˌʌndərˈlaɪɪŋ ˈɪʃuːz. wiː niːd tuː biː ʃʊər bɪˈfɔːr kəˈmɪtɪŋ ˈfʊli./', 'Ban giám khảo vẫn chưa quyết định liệu chính sách mới này có chữa được các vấn đề cơ bản hay không. Chúng ta cần phải chắc chắn trước khi cam kết hoàn toàn.', 'PARAGRAPH', 20, 'HARD', topic_id);
END $$;
-- === ID 21: /p/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Shopping' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('pen', NULL, '/pen/', 'cái bút', 'WORD', 21, 'EASY', topic_id),
('pay', NULL, '/peɪ/', 'trả tiền', 'WORD', 21, 'EASY', topic_id),
('paper', NULL, '/ˈpeɪpər/', 'giấy', 'WORD', 21, 'MEDIUM', topic_id),
('price', NULL, '/praɪs/', 'giá cả', 'WORD', 21, 'MEDIUM', topic_id),
('popular', NULL, '/ˈpɒpjələr/', 'phổ biến', 'WORD', 21, 'HARD', topic_id),
('appropriate', NULL, '/əˈprəʊpriət/', 'thích hợp', 'WORD', 21, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('Pass the plate, please.', NULL, '/pɑːs ðə pleɪt, pliːz./', 'Làm ơn đưa cái đĩa.', 'SENTENCE', 21, 'EASY', topic_id),
('Put pepper on the soup.', NULL, '/pʊt ˈpepər ɒn ðə suːp./', 'Cho tiêu vào súp.', 'SENTENCE', 21, 'EASY', topic_id),
('Perhaps we should prepare apple pie.', NULL, '/pərˈhæps wiː ʃʊd prɪˈpeər ˈæpəl paɪ./', 'Có lẽ chúng ta nên chuẩn bị bánh táo.', 'SENTENCE', 21, 'MEDIUM', topic_id),
('People prefer pepperoni pizza.', NULL, '/ˈpiːpəl prɪˈfɜːr ˌpepəˈrəʊni ˈpiːtsə./', 'Mọi người thích pizza pepperoni.', 'SENTENCE', 21, 'MEDIUM', topic_id),
('Preparing palatable plates requires practice.', NULL, '/prɪˈpeərɪŋ ˈpælətəbəl pleɪts rɪˈkwaɪərz ˈpræktɪs./', 'Chuẩn bị những đĩa thức ăn ngon miệng đòi hỏi sự luyện tập.', 'SENTENCE', 21, 'HARD', topic_id),
('Proper preparation prevents poor performance, especially with pastry.', NULL, '/ˈprɒpər ˌprepəˈreɪʃən prɪˈvents pʊər pərˈfɔːrməns, ɪˈspeʃəli wɪð ˈpeɪstri./', 'Sự chuẩn bị đúng cách ngăn ngừa hiệu suất kém, đặc biệt là với bánh ngọt.', 'SENTENCE', 21, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('Peter has a pen. He puts it on paper. This is his plan.', NULL, '/ˈpiːtər hæz ə pen. hiː pʊts ɪt ɒn ˈpeɪpər. ðɪs ɪz hɪz plæn./', 'Peter có một cái bút. Anh ấy đặt nó lên giấy. Đây là kế hoạch của anh ấy.', 'PARAGRAPH', 21, 'EASY', topic_id),
('My job pays well. People are happy. I am part of the team.', NULL, '/maɪ dʒɒb peɪz wel. ˈpiːpəl ɑːr ˈhæpi. aɪ æm pɑːrt ɒv ðə tiːm./', 'Công việc của tôi trả lương tốt. Mọi người vui vẻ. Tôi là một phần của đội.', 'PARAGRAPH', 21, 'EASY', topic_id),
('Preparing presentations is part of my job. I spend plenty of time practicing. My supervisor expects proper preparation.', NULL, '/prɪˈpeərɪŋ ˌprezənˈteɪʃənz ɪz pɑːrt ɒv maɪ dʒɒb. aɪ spend ˈplenti ɒv taɪm ˈpræktɪsɪŋ. maɪ ˈsuːpərvaɪzər ɪkˈspekts ˈprɒpər ˌprepəˈreɪʃən./', 'Chuẩn bị bài thuyết trình là một phần công việc của tôi. Tôi dành nhiều thời gian để luyện tập. Giám sát của tôi mong đợi sự chuẩn bị đúng cách.', 'PARAGRAPH', 21, 'MEDIUM', topic_id),
('Many people apply for this popular position. Perhaps I need help preparing my application. Competition is palpable.', NULL, '/ˈmeni ˈpiːpəl əˈplaɪ fɔːr ðɪs ˈpɒpjələr pəˈzɪʃən. pərˈhæps aɪ niːd help prɪˈpeərɪŋ maɪ ˌæplɪˈkeɪʃən. ˌkɒmpɪˈtɪʃən ɪz ˈpælpəbəl./', 'Nhiều người ứng tuyển vào vị trí phổ biến này. Có lẽ tôi cần giúp đỡ chuẩn bị hồ sơ. Sự cạnh tranh là rõ ràng.', 'PARAGRAPH', 21, 'MEDIUM', topic_id),
('The principal purpose of this project is to improve operational procedures. People participate proactively, proposing perceptive plans.', NULL, '/ðə ˈprɪnsəpəl ˈpɜːrpəs ɒv ðɪs ˈprɒdʒekt ɪz tuː ɪmˈpruːv ˌɒpəˈreɪʃənəl prəˈsiːdʒərz. ˈpiːpəl pɑːrˈtɪsɪpeɪt prəʊˈæktɪvli, prəˈpəʊzɪŋ pərˈseptɪv plænz./', 'Mục đích chính của dự án này là cải thiện các quy trình hoạt động. Mọi người tham gia một cách chủ động, đề xuất các kế hoạch sâu sắc.', 'PARAGRAPH', 21, 'HARD', topic_id),
('Appropriate professional development opportunities empower employees. People appreciate platforms for personal progress and participation.', NULL, '/əˈprəʊpriət prəˈfeʃənəl dɪˈveləpmənt ˌɒpərˈtjuːnətiz ɪmˈpaʊər ˌemplɔɪˈiːz. ˈpiːpəl əˈpriːʃieɪt ˈplætfɔːrmz fɔːr ˈpɜːrsənəl ˈprəʊɡres ænd pɑːrˌtɪsɪˈpeɪʃən./', 'Các cơ hội phát triển chuyên môn phù hợp trao quyền cho nhân viên. Mọi người đánh giá cao các nền tảng cho sự tiến bộ và tham gia cá nhân.', 'PARAGRAPH', 21, 'HARD', topic_id);
END $$;

-- === ID 22: /b/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('boy', NULL, '/bɔɪ/', 'cậu bé', 'WORD', 22, 'EASY', topic_id),
('big', NULL, '/bɪɡ/', 'to', 'WORD', 22, 'EASY', topic_id),
('baby', NULL, '/ˈbeɪbi/', 'em bé', 'WORD', 22, 'MEDIUM', topic_id),
('brother', NULL, '/ˈbrʌðər/', 'anh/em trai', 'WORD', 22, 'MEDIUM', topic_id),
('beautiful', NULL, '/ˈbjuːtɪfəl/', 'xinh đẹp', 'WORD', 22, 'HARD', topic_id),
('remember', NULL, '/rɪˈmembər/', 'nhớ', 'WORD', 22, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('Bob has a blue ball.', NULL, '/bɒb hæz ə bluː bɔːl./', 'Bob có một quả bóng xanh.', 'SENTENCE', 22, 'EASY', topic_id),
('The big book is black.', NULL, '/ðə bɪɡ bʊk ɪz blæk./', 'Quyển sách lớn màu đen.', 'SENTENCE', 22, 'EASY', topic_id),
('My brother loves building blocks.', NULL, '/maɪ ˈbrʌðər lʌvz ˈbɪldɪŋ blɒks./', 'Em trai tôi thích xây dựng khối.', 'SENTENCE', 22, 'MEDIUM', topic_id),
('Barbara bakes brown bread.', NULL, '/ˈbɑːrbərə beɪks braʊn bred./', 'Barbara nướng bánh mì nâu.', 'SENTENCE', 22, 'MEDIUM', topic_id),
('Building beautiful birdhouses became his beloved hobby.', NULL, '/ˈbɪldɪŋ ˈbjuːtɪfəl ˈbɜːrdhaʊzɪz bɪˈkeɪm hɪz bɪˈlʌvɪd ˈhɒbi./', 'Xây dựng những ngôi nhà chim xinh đẹp đã trở thành sở thích yêu quý của anh ấy.', 'SENTENCE', 22, 'HARD', topic_id),
('He believes baking brings both balance and bliss.', NULL, '/hiː bɪˈliːvz ˈbeɪkɪŋ brɪŋz bəʊθ ˈbæləns ænd blɪs./', 'Anh ấy tin rằng làm bánh mang lại cả sự cân bằng và hạnh phúc.', 'SENTENCE', 22, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('Bob bought a bag. It is big and blue. Bob is happy.', NULL, '/bɒb bɔːt ə bæɡ. ɪt ɪz bɪɡ ænd bluː. bɒb ɪz ˈhæpi./', 'Bob đã mua một cái túi. Nó to và màu xanh. Bob đang vui.', 'PARAGRAPH', 22, 'EASY', topic_id),
('I have a big boat. I bring my brother. We both love boats.', NULL, '/aɪ hæv ə bɪɡ bəʊt. aɪ brɪŋ maɪ ˈbrʌðər. wiː bəʊθ lʌv bəʊts./', 'Tôi có một chiếc thuyền lớn. Tôi đưa em trai tôi đi cùng. Cả hai chúng tôi đều yêu thuyền.', 'PARAGRAPH', 22, 'EASY', topic_id),
('Barbara booked a bus trip. She brought her big blue bag. She is excited about visiting Boston.', NULL, '/ˈbɑːrbərə bʊkt ə bʌs trɪp. ʃiː brɔːt hɜːr bɪɡ bluː bæɡ. ʃiː ɪz ɪkˈsaɪtɪd əˈbaʊt ˈvɪzɪtɪŋ ˈbɒstən./', 'Barbara đã đặt một chuyến đi xe buýt. Cô ấy mang theo chiếc túi lớn màu xanh của mình. Cô ấy rất hào hứng về việc thăm Boston.', 'PARAGRAPH', 22, 'MEDIUM', topic_id),
('Before boarding the boat, remember to buy your ticket. The bay is beautiful, especially in the bright morning sun.', NULL, '/bɪˈfɔːr ˈbɔːrdɪŋ ðə bəʊt, rɪˈmembər tuː baɪ jɔːr ˈtɪkɪt. ðə beɪ ɪz ˈbjuːtɪfəl, ɪˈspeʃəli ɪn ðə braɪt ˈmɔːrnɪŋ sʌn./', 'Trước khi lên thuyền, hãy nhớ mua vé. Vịnh rất đẹp, đặc biệt là dưới ánh nắng ban mai rực rỡ.', 'PARAGRAPH', 22, 'MEDIUM', topic_id),
('Booking believable budget accommodation abroad is becoming burdensome. Backpackers brave basic B&Bs, balancing budgets beautifully.', NULL, '/ˈbʊkɪŋ bɪˈliːvəbəl ˈbʌdʒɪt əˌkɒməˈdeɪʃən əˈbrɔːd ɪz bɪˈkʌmɪŋ ˈbɜːrdənsəm. ˈbækˌpækərz breɪv ˈbeɪsɪk biː ænd biːz, ˈbælənsɪŋ ˈbʌdʒɪts ˈbjuːtɪfəli./', 'Việc đặt chỗ ở bình dân đáng tin cậy ở nước ngoài đang trở nên nặng nề. Những người đi du lịch bụi dũng cảm chọn những nhà nghỉ B&B cơ bản, cân bằng ngân sách một cách tuyệt đẹp.', 'PARAGRAPH', 22, 'HARD', topic_id),
('Beyond the bustling boulevards, beautiful botanical gardens beckon. Be sure to bring binoculars; observing vibrant birdlife is bliss.', NULL, '/bɪˈjɒnd ðə ˈbʌsəlɪŋ ˈbuːləvɑːrdz, ˈbjuːtɪfəl bəˈtænɪkəl ˈɡɑːrdənz ˈbekən. biː ʃʊər tuː brɪŋ bɪˈnɒkjələrz; əbˈzɜːrvɪŋ ˈvaɪbrənt ˈbɜːrdlaɪf ɪz blɪs./', 'Bên ngoài những đại lộ nhộn nhịp, những vườn bách thảo xinh đẹp đang vẫy gọi. Hãy chắc chắn mang theo ống nhòm; quan sát đời sống chim sôi động là niềm hạnh phúc.', 'PARAGRAPH', 22, 'HARD', topic_id);
END $$;

-- === ID 23: /t/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('it', NULL, '/ɪt/', 'nó', 'WORD', 23, 'EASY', topic_id),
('ten', NULL, '/ten/', 'mười', 'WORD', 23, 'EASY', topic_id),
('teacher', NULL, '/ˈtiːtʃər/', 'giáo viên', 'WORD', 23, 'MEDIUM', topic_id),
('student', NULL, '/ˈstjuːdənt/', 'học sinh', 'WORD', 23, 'MEDIUM', topic_id),
('important', NULL, '/ɪmˈpɔːrtənt/', 'quan trọng', 'WORD', 23, 'HARD', topic_id),
('intelligent', NULL, '/ɪnˈtelɪdʒənt/', 'thông minh', 'WORD', 23, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I eat toast.', NULL, '/aɪ iːt təʊst./', 'Tôi ăn bánh mì nướng.', 'SENTENCE', 23, 'EASY', topic_id),
('Sit at the table.', NULL, '/sɪt æt ðə ˈteɪbəl./', 'Ngồi vào bàn.', 'SENTENCE', 23, 'EASY', topic_id),
('The tea tastes great.', NULL, '/ðə tiː teɪsts ɡreɪt./', 'Trà vị rất ngon.', 'SENTENCE', 23, 'MEDIUM', topic_id),
('Try the tomato soup.', NULL, '/traɪ ðə təˈmɑːtəʊ suːp./', 'Hãy thử món súp cà chua.', 'SENTENCE', 23, 'MEDIUM', topic_id),
('This restaurant has consistently tasty vegetarian options.', NULL, '/ðɪs ˈrestrɒnt hæz kənˈsɪstəntli ˈteɪsti ˌvedʒɪˈteəriən ˈɒpʃənz./', 'Nhà hàng này có các lựa chọn đồ chay luôn ngon.', 'SENTENCE', 23, 'HARD', topic_id),
('It takes talent to create truly outstanding taste combinations.', NULL, '/ɪt teɪks ˈtælənt tuː kriːˈeɪt ˈtruːli ˌaʊtˈstændɪŋ teɪst ˌkɒmbɪˈneɪʃənz./', 'Cần có tài năng để tạo ra sự kết hợp hương vị thực sự nổi bật.', 'SENTENCE', 23, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('Tom has a job. It is not bad. He starts at ten.', NULL, '/tɒm hæz ə dʒɒb. ɪt ɪz nɒt bæd. hiː stɑːrts æt ten./', 'Tom có một công việc. Nó không tệ. Anh ấy bắt đầu lúc mười giờ.', 'PARAGRAPH', 23, 'EASY', topic_id),
('It is time for tea. Take a break. Sit down.', NULL, '/ɪt ɪz taɪm fɔːr tiː. teɪk ə breɪk. sɪt daʊn./', 'Đã đến giờ uống trà. Hãy nghỉ ngơi. Ngồi xuống.', 'PARAGRAPH', 23, 'EASY', topic_id),
('My teacher told me to take the test. It is quite difficult. I intend to study tonight.', NULL, '/maɪ ˈtiːtʃər təʊld miː tuː teɪk ðə test. ɪt ɪz kwaɪt ˈdɪfɪkəlt. aɪ ɪnˈtend tuː ˈstʌdi təˈnaɪt./', 'Giáo viên của tôi bảo tôi làm bài kiểm tra. Nó khá khó. Tôi dự định học tối nay.', 'PARAGRAPH', 23, 'MEDIUM', topic_id),
('Kate wants to be a writer. She writes short stories. It takes a lot of time and talent.', NULL, '/keɪt wɒnts tuː biː ə ˈraɪtər. ʃiː raɪts ʃɔːrt ˈstɔːriz. ɪt teɪks ə lɒt ɒv taɪm ænd ˈtælənt./', 'Kate muốn trở thành nhà văn. Cô ấy viết truyện ngắn. Nó tốn rất nhiều thời gian và tài năng.', 'PARAGRAPH', 23, 'MEDIUM', topic_id),
('Attention to detail is important in this technical field. Intelligent students often thrive, but consistent effort matters most.', NULL, '/əˈtenʃən tuː ˈdiːteɪl ɪz ɪmˈpɔːrtənt ɪn ðɪs ˈteknɪkəl fiːld. ɪnˈtelɪdʒənt ˈstjuːdənts ˈɒfən θraɪv, bʌt kənˈsɪstənt ˈefərt ˈmætərz məʊst./', 'Chú ý đến chi tiết là quan trọng trong lĩnh vực kỹ thuật này. Những sinh viên thông minh thường phát triển mạnh, nhưng nỗ lực nhất quán mới là quan trọng nhất.', 'PARAGRAPH', 23, 'HARD', topic_id),
('It is tough to start a technology company. Talent retention is a constant battle. You must anticipate future trends to stay competitive.', NULL, '/ɪt ɪz tʌf tuː stɑːrt ə tekˈnɒlədʒi ˈkʌmpəni. ˈtælənt rɪˈtenʃən ɪz ə ˈkɒnstənt ˈbætəl. juː mʌst ænˈtɪsɪpeɪt ˈfjuːtʃər trendz tuː steɪ kəmˈpetɪtɪv./', 'Thật khó để bắt đầu một công ty công nghệ. Giữ chân nhân tài là một cuộc chiến không ngừng. Bạn phải dự đoán các xu hướng tương lai để duy trì tính cạnh tranh.', 'PARAGRAPH', 23, 'HARD', topic_id);
END $$;

-- === ID 24: /d/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('dog', NULL, '/dɒɡ/', 'con chó', 'WORD', 24, 'EASY', topic_id),
('bad', NULL, '/bæd/', 'tệ', 'WORD', 24, 'EASY', topic_id),
('sad', NULL, '/sæd/', 'buồn', 'WORD', 24, 'MEDIUM', topic_id),
('food', NULL, '/fuːd/', 'thức ăn', 'WORD', 24, 'MEDIUM', topic_id),
('indeed', NULL, '/ɪnˈdiːd/', 'thật vậy', 'WORD', 24, 'HARD', topic_id),
('endangered', NULL, '/ɪnˈdeɪndʒərd/', 'có nguy cơ tuyệt chủng', 'WORD', 24, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Family' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('My dad is good.', NULL, '/maɪ dæd ɪz ɡʊd./', 'Bố tôi tốt.', 'SENTENCE', 24, 'EASY', topic_id),
('The dog needs food.', NULL, '/ðə dɒɡ niːdz fuːd./', 'Con chó cần thức ăn.', 'SENTENCE', 24, 'EASY', topic_id),
('David did a good deed.', NULL, '/ˈdeɪvɪd dɪd ə ɡʊd diːd./', 'David đã làm một việc tốt.', 'SENTENCE', 24, 'MEDIUM', topic_id),
('Don''t be sad, Dad.', NULL, '/dəʊnt biː sæd, dæd./', 'Đừng buồn, Bố.', 'SENTENCE', 24, 'MEDIUM', topic_id),
('Dedicated dads indeed deserve admiration.', NULL, '/ˈdedɪkeɪtɪd dædz ɪnˈdiːd dɪˈzɜːrv ˌædmɪˈreɪʃən./', 'Những người cha tận tụy thực sự xứng đáng được ngưỡng mộ.', 'SENTENCE', 24, 'HARD', topic_id),
('David decided to adopt the abandoned dog.', NULL, '/ˈdeɪvɪd dɪˈsaɪdɪd tuː əˈdɒpt ðiː əˈbændənd dɒɡ./', 'David đã quyết định nhận nuôi con chó bị bỏ rơi.', 'SENTENCE', 24, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('My dog had a bad day. He dug a hole. Dad was sad.', NULL, '/maɪ dɒɡ hæd ə bæd deɪ. hiː dʌɡ ə həʊl. dæd wɒz sæd./', 'Con chó của tôi đã có một ngày tồi tệ. Nó đào một cái hố. Bố đã buồn.', 'PARAGRAPH', 24, 'EASY', topic_id),
('I did my work. I read a good book. I went to bed.', NULL, '/aɪ dɪd maɪ wɜːrk. aɪ red ə ɡʊd bʊk. aɪ went tuː bed./', 'Tôi đã làm việc của mình. Tôi đã đọc một cuốn sách hay. Tôi đã đi ngủ.', 'PARAGRAPH', 24, 'EASY', topic_id),
('David decided to tidy his desk. It needed doing. He found old drawings and discarded them.', NULL, '/ˈdeɪvɪd dɪˈsaɪdɪd tuː ˈtaɪdi hɪz desk. ɪt ˈniːdɪd ˈduːɪŋ. hiː faʊnd əʊld ˈdrɔːɪŋz ænd dɪsˈkɑːrdɪd ðem./', 'David quyết định dọn dẹp bàn làm việc của mình. Nó cần được làm. Anh ấy tìm thấy những bức vẽ cũ và loại bỏ chúng.', 'PARAGRAPH', 24, 'MEDIUM', topic_id),
('Diana dreads doing dishes. Today, she decided she would do them immediately after dinner. It made a big difference.', NULL, '/daɪˈænə dredz ˈduːɪŋ ˈdɪʃɪz. təˈdeɪ, ʃiː dɪˈsaɪdɪd ʃiː wʊd duː ðem ɪˈmiːdiətli ˈɑːftər ˈdɪnər. ɪt meɪd ə bɪɡ ˈdɪfrəns./', 'Diana sợ rửa bát. Hôm nay, cô quyết định sẽ rửa chúng ngay sau bữa tối. Điều đó tạo ra sự khác biệt lớn.', 'PARAGRAPH', 24, 'MEDIUM', topic_id),
('Dedicated individuals understand the profound dividends of daily discipline. Indeed, developing dependable habits avoids needless deadline dread.', NULL, '/ˈdedɪkeɪtɪd ˌɪndɪˈvɪdʒuəlz ˌʌndərˈstænd ðə prəˈfaʊnd ˈdɪvɪdendz ɒv ˈdeɪli ˈdɪsəplɪn. ɪnˈdiːd, dɪˈveləpɪŋ dɪˈpendəbəl ˈhæbɪts əˈvɔɪdz ˈniːdləs ˈdedlaɪn dred./', 'Những cá nhân tận tụy hiểu được lợi ích sâu sắc của kỷ luật hàng ngày. Thật vậy, việc phát triển những thói quen đáng tin cậy sẽ tránh được nỗi sợ hãi hạn chót không cần thiết.', 'PARAGRAPH', 24, 'HARD', topic_id),
('Despite the dreadful downpour, David didn''t deviate from his dedicated daily jog. Determined, he donned waterproof gear and headed outdoors.', NULL, '/dɪˈspaɪt ðə ˈdredfəl ˈdaʊnpɔːr, ˈdeɪvɪd ˈdɪdənt ˈdiːvieɪt frɒm hɪz ˈdedɪkeɪtɪd ˈdeɪli dʒɒɡ. dɪˈtɜːrmɪnd, hiː dɒnd ˈwɔːtərpruːf ɡɪər ænd ˈhedɪd ˌaʊtˈdɔːrz./', 'Bất chấp cơn mưa tầm tã khủng khiếp, David đã không đi chệch khỏi đường chạy bộ hàng ngày tận tụy của mình. Quyết tâm, anh ấy mặc đồ chống thấm nước và đi ra ngoài trời.', 'PARAGRAPH', 24, 'HARD', topic_id);
END $$;

-- === ID 25: /tʃ/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'School Life' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('each', NULL, '/iːtʃ/', 'mỗi', 'WORD', 25, 'EASY', topic_id),
('chair', NULL, '/tʃeər/', 'cái ghế', 'WORD', 25, 'EASY', topic_id),
('teacher', NULL, '/ˈtiːtʃər/', 'giáo viên', 'WORD', 25, 'MEDIUM', topic_id),
('choose', NULL, '/tʃuːz/', 'chọn', 'WORD', 25, 'MEDIUM', topic_id),
('challenge', NULL, '/ˈtʃælɪndʒ/', 'thử thách', 'WORD', 25, 'HARD', topic_id),
('achievement', NULL, '/əˈtʃiːvmənt/', 'thành tích', 'WORD', 25, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Entertainment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I watch the match.', NULL, '/aɪ wɒtʃ ðə mætʃ./', 'Tôi xem trận đấu.', 'SENTENCE', 25, 'EASY', topic_id),
('Which chair is cheap?', NULL, '/wɪtʃ tʃeər ɪz tʃiːp?/', 'Cái ghế nào rẻ?', 'SENTENCE', 25, 'EASY', topic_id),
('He watches chess matches.', NULL, '/hiː ˈwɒtʃɪz tʃes ˈmætʃɪz./', 'Anh ấy xem các trận cờ vua.', 'SENTENCE', 25, 'MEDIUM', topic_id),
('Choose a channel to watch.', NULL, '/tʃuːz ə ˈtʃænəl tuː wɒtʃ./', 'Chọn một kênh để xem.', 'SENTENCE', 25, 'MEDIUM', topic_id),
('The championship match was a major achievement.', NULL, '/ðə ˈtʃæmpiənʃɪp mætʃ wɒz ə ˈmeɪdʒər əˈtʃiːvmənt./', 'Trận đấu vô địch là một thành tích lớn.', 'SENTENCE', 25, 'HARD', topic_id),
('Choosing the right channel presents a unique challenge.', NULL, '/ˈtʃuːzɪŋ ðə raɪt ˈtʃænəl prɪˈzents ə juːˈniːk ˈtʃælɪndʒ./', 'Chọn đúng kênh đặt ra một thách thức độc đáo.', 'SENTENCE', 25, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I will eat lunch. I choose chicken. It is cheap.', NULL, '/aɪ wɪl iːt lʌntʃ. aɪ tʃuːz ˈtʃɪkɪn. ɪt ɪz tʃiːp./', 'Tôi sẽ ăn trưa. Tôi chọn gà. Nó rẻ.', 'PARAGRAPH', 25, 'EASY', topic_id),
('Each child has a cherry. Put it on the chair. Watch the child.', NULL, '/iːtʃ tʃaɪld hæz ə ˈtʃeri. pʊt ɪt ɒn ðə tʃeər. wɒtʃ ðə tʃaɪld./', 'Mỗi đứa trẻ có một quả anh đào. Đặt nó lên ghế. Quan sát đứa trẻ.', 'PARAGRAPH', 25, 'EASY', topic_id),
('The teacher is in the kitchen. She is checking the children''s lunch choices. Each child chose either chicken or cheese sandwiches.', NULL, '/ðə ˈtiːtʃər ɪz ɪn ðə ˈkɪtʃɪn. ʃiː ɪz ˈtʃekɪŋ ðə ˈtʃɪldrənz lʌntʃ ˈtʃɔɪsɪz. iːtʃ tʃaɪld tʃəʊz ˈaɪðər ˈtʃɪkɪn ɔːr tʃiːz ˈsænwɪdʒɪz./', 'Cô giáo đang ở trong bếp. Cô ấy đang kiểm tra lựa chọn bữa trưa của bọn trẻ. Mỗi đứa trẻ đã chọn bánh mì kẹp thịt gà hoặc phô mai.', 'PARAGRAPH', 25, 'MEDIUM', topic_id),
('Which sandwich did you choose? I chose the cheese. The chicken looked much too chewy for my lunch.', NULL, '/wɪtʃ ˈsænwɪdʒ dɪd juː tʃuːz? aɪ tʃəʊz ðə tʃiːz. ðə ˈtʃɪkɪn lʊkt mʌtʃ tuː ˈtʃuːi fɔːr maɪ lʌntʃ./', 'Bạn đã chọn cái bánh sandwich nào? Tôi đã chọn phô mai. Thịt gà trông quá dai cho bữa trưa của tôi.', 'PARAGRAPH', 25, 'MEDIUM', topic_id),
('Choosing the appropriate kitchen equipment is a challenge. Each chef has their preferences, which influences their culinary achievements.', NULL, '/ˈtʃuːzɪŋ ðiː əˈprəʊpriət ˈkɪtʃɪn ɪˈkwɪpmənt ɪz ə ˈtʃælɪndʒ. iːtʃ ʃef hæz ðeər ˈprefrənsɪz, wɪtʃ ˈɪnfluənsɪz ðeər ˈkʌlɪnəri əˈtʃiːvmənts./', 'Chọn thiết bị nhà bếp phù hợp là một thách thức. Mỗi đầu bếp có sở thích riêng, điều này ảnh hưởng đến thành tựu ẩm thực của họ.', 'PARAGRAPH', 25, 'HARD', topic_id),
('The celebrated chef faces the challenge of matching previous achievements. Each new dish is scrutinized, potentially changing his future prospects.', NULL, '/ðə ˈselɪbreɪtɪd ʃef ˈfeɪsɪz ðə ˈtʃælɪndʒ ɒv ˈmætʃɪŋ ˈpriːviəs əˈtʃiːvmənts. iːtʃ njuː dɪʃ ɪz ˈskruːtɪnaɪzd, pəˈtenʃəli ˈtʃeɪndʒɪŋ hɪz ˈfjuːtʃər ˈprɒspekts./', 'Đầu bếp nổi tiếng đối mặt với thách thức phải sánh ngang với những thành tích trước đó. Mỗi món ăn mới đều được xem xét kỹ lưỡng, có khả năng thay đổi triển vọng tương lai của ông.', 'PARAGRAPH', 25, 'HARD', topic_id);
END $$;

-- === ID 26: /dʒ/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Jobs and Careers' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('job', NULL, '/dʒɒb/', 'công việc', 'WORD', 26, 'EASY', topic_id),
('just', NULL, '/dʒʌst/', 'chỉ', 'WORD', 26, 'EASY', topic_id),
('large', NULL, '/lɑːrdʒ/', 'lớn', 'WORD', 26, 'MEDIUM', topic_id),
('join', NULL, '/dʒɔɪn/', 'tham gia', 'WORD', 26, 'MEDIUM', topic_id),
('manager', NULL, '/ˈmænɪdʒər/', 'quản lý', 'WORD', 26, 'HARD', topic_id),
('objective', NULL, '/əbˈdʒektɪv/', 'mục tiêu', 'WORD', 26, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Food and Drinks' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I like juice.', NULL, '/aɪ laɪk dʒuːs./', 'Tôi thích nước ép.', 'SENTENCE', 26, 'EASY', topic_id),
('Just a little jam.', NULL, '/dʒʌst ə ˈlɪtəl dʒæm./', 'Chỉ một chút mứt thôi.', 'SENTENCE', 26, 'EASY', topic_id),
('George likes orange juice.', NULL, '/dʒɔːrdʒ laɪks ˈɒrɪndʒ dʒuːs./', 'George thích nước cam.', 'SENTENCE', 26, 'MEDIUM', topic_id),
('This is a large jar of jam.', NULL, '/ðɪs ɪz ə lɑːrdʒ dʒɑːr ɒv dʒæm./', 'Đây là một lọ mứt lớn.', 'SENTENCE', 26, 'MEDIUM', topic_id),
('Judging by the ingredients, this juice is genuinely healthy.', NULL, '/ˈdʒʌdʒɪŋ baɪ ðiː ɪnˈɡriːdiənts, ðɪs dʒuːs ɪz ˈdʒenjuɪnli ˈhelθi./', 'Đánh giá qua thành phần, loại nước ép này thực sự tốt cho sức khỏe.', 'SENTENCE', 26, 'HARD', topic_id),
('The objective is to create a juicy, gigantic burger.', NULL, '/ðiː əbˈdʒektɪv ɪz tuː kriːˈeɪt ə ˈdʒuːsi, dʒaɪˈɡæntɪk ˈbɜːrɡər./', 'Mục tiêu là tạo ra một chiếc bánh burger khổng lồ, mọng nước.', 'SENTENCE', 26, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Travel' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('John has a job. He drives a large jeep. He just enjoys it.', NULL, '/dʒɒn hæz ə dʒɒb. hiː draɪvz ə lɑːrdʒ dʒiːp. hiː dʒʌst ɪnˈdʒɔɪz ɪt./', 'John có một công việc. Anh ấy lái một chiếc xe jeep lớn. Anh ấy chỉ thích nó thôi.', 'PARAGRAPH', 26, 'EASY', topic_id),
('Jane will join us. Just wait for Jane. The journey is long.', NULL, '/dʒeɪn wɪl dʒɔɪn ʌs. dʒʌst weɪt fɔːr dʒeɪn. ðə ˈdʒɜːrni ɪz lɒŋ./', 'Jane sẽ tham gia cùng chúng ta. Chỉ cần đợi Jane thôi. Hành trình rất dài.', 'PARAGRAPH', 26, 'EASY', topic_id),
('George is planning a journey to Japan. He just needs to manage his budget. He is joining a large tour group.', NULL, '/dʒɔːrdʒ ɪz ˈplænɪŋ ə ˈdʒɜːrni tuː dʒəˈpæn. hiː dʒʌst niːdz tuː ˈmænɪdʒ hɪz ˈbʌdʒɪt. hiː ɪz ˈdʒɔɪnɪŋ ə lɑːrdʒ tʊər ɡruːp./', 'George đang lên kế hoạch cho một chuyến đi đến Nhật Bản. Anh ấy chỉ cần quản lý ngân sách của mình. Anh ấy đang tham gia một nhóm du lịch lớn.', 'PARAGRAPH', 26, 'MEDIUM', topic_id),
('The jungle tour involves a jeep journey. It is generally safe, but be aware of dangers. Just follow the guide''s instructions.', NULL, '/ðə ˈdʒʌŋɡəl tʊər ɪnˈvɒlvz ə dʒiːp ˈdʒɜːrni. ɪt ɪz ˈdʒenərəli seɪf, bʌt biː əˈweər ɒv ˈdeɪndʒərz. dʒʌst ˈfɒləʊ ðə ɡaɪdz ɪnˈstrʌkʃənz./', 'Chuyến tham quan rừng rậm bao gồm một hành trình bằng xe jeep. Nó nói chung là an toàn, nhưng hãy nhận thức về những nguy hiểm. Chỉ cần làm theo hướng dẫn của hướng dẫn viên.', 'PARAGRAPH', 26, 'MEDIUM', topic_id),
('The objective of the geological journey was to judge the region''s resources. The project manager acknowledged the logistical challenges.', NULL, '/ðiː əbˈdʒektɪv ɒv ðə ˌdʒiːəˈlɒdʒɪkəl ˈdʒɜːrni wɒz tuː dʒʌdʒ ðə ˈriːdʒənz rɪˈsɔːrsɪz. ðə ˈprɒdʒekt ˈmænɪdʒər ækˈnɒlɪdʒd ðə ləˈdʒɪstɪkəl ˈtʃælɪndʒɪz./', 'Mục tiêu của chuyến đi địa chất là đánh giá tài nguyên của khu vực. Giám đốc dự án đã thừa nhận những thách thức về hậu cần.', 'PARAGRAPH', 26, 'HARD', topic_id),
('Joining the expedition requires justification. The judged dangers are genuine. Potential participants must be judicious and objective.', NULL, '/ˈdʒɔɪnɪŋ ðiː ˌekspɪˈdɪʃən rɪˈkwaɪərz ˌdʒʌstɪfɪˈkeɪʃən. ðə dʒʌdʒd ˈdeɪndʒərz ɑːr ˈdʒenjuɪn. pəˈtenʃəl pɑːrˈtɪsɪpənts mʌst biː dʒuːˈdɪʃəs ænd əbˈdʒektɪv./', 'Việc tham gia đoàn thám hiểm đòi hỏi sự biện minh. Những nguy hiểm được đánh giá là có thật. Những người tham gia tiềm năng phải sáng suốt và khách quan.', 'PARAGRAPH', 26, 'HARD', topic_id);
END $$;

-- === ID 27: /k/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('cat', NULL, '/kæt/', 'con mèo', 'WORD', 27, 'EASY', topic_id),
('cow', NULL, '/kaʊ/', 'con bò', 'WORD', 27, 'EASY', topic_id),
('like', NULL, '/laɪk/', 'thích', 'WORD', 27, 'MEDIUM', topic_id),
('dark', NULL, '/dɑːrk/', 'tối màu', 'WORD', 27, 'MEDIUM', topic_id),
('because', NULL, '/bɪˈkɒz/', 'bởi vì', 'WORD', 27, 'HARD', topic_id),
('attack', NULL, '/əˈtæk/', 'tấn công', 'WORD', 27, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Hobbies' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('I like cats.', NULL, '/aɪ laɪk kæts./', 'Tôi thích mèo.', 'SENTENCE', 27, 'EASY', topic_id),
('Cook a cake.', NULL, '/kʊk ə keɪk./', 'Nấu một cái bánh.', 'SENTENCE', 27, 'EASY', topic_id),
('I like music.', NULL, '/aɪ laɪk ˈmjuːzɪk./', 'Tôi thích âm nhạc.', 'SENTENCE', 27, 'MEDIUM', topic_id),
('Keep the book.', NULL, '/kiːp ðə bʊk./', 'Giữ cuốn sách.', 'SENTENCE', 27, 'MEDIUM', topic_id),
('Collecting unique keys is a quirky hobby.', NULL, '/kəˈlektɪŋ juːˈniːk kiːz ɪz ə ˈkwɜːrki ˈhɒbi./', 'Sưu tập chìa khóa độc đáo là một sở thích kỳ quặc.', 'SENTENCE', 27, 'HARD', topic_id),
('Rock climbing requires technique and quick thinking.', NULL, '/rɒk ˈklaɪmɪŋ rɪˈkwaɪərz tekˈniːk ænd kwɪk ˈθɪŋkɪŋ./', 'Leo núi đá đòi hỏi kỹ thuật và suy nghĩ nhanh chóng.', 'SENTENCE', 27, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Daily Routines' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('I cook. I make cake. I like cake.', NULL, '/aɪ kʊk. aɪ meɪk keɪk. aɪ laɪk keɪk./', 'Tôi nấu ăn. Tôi làm bánh. Tôi thích bánh.', 'PARAGRAPH', 27, 'EASY', topic_id),
('My cat is black. He is quick. He likes milk.', NULL, '/maɪ kæt ɪz blæk. hiː ɪz kwɪk. hiː laɪks mɪlk./', 'Con mèo của tôi màu đen. Nó nhanh nhẹn. Nó thích sữa.', 'PARAGRAPH', 27, 'EASY', topic_id),
('Kate likes cooking cakes. She keeps her kitchen clean. Her black cat likes to watch.', NULL, '/keɪt laɪks ˈkʊkɪŋ keɪks. ʃiː kiːps hɜːr ˈkɪtʃɪn kliːn. hɜːr blæk kæt laɪks tuː wɒtʃ./', 'Kate thích làm bánh. Cô ấy giữ bếp sạch sẽ. Con mèo đen của cô ấy thích xem.', 'PARAGRAPH', 27, 'MEDIUM', topic_id),
('I keep my keys in my pocket. I lock the back door. I check it quickly before I leave.', NULL, '/aɪ kiːp maɪ kiːz ɪn maɪ ˈpɒkɪt. aɪ lɒk ðə bæk dɔːr. aɪ tʃek ɪt ˈkwɪkli bɪˈfɔːr aɪ liːv./', 'Tôi giữ chìa khóa trong túi. Tôi khóa cửa sau. Tôi kiểm tra nhanh trước khi đi.', 'PARAGRAPH', 27, 'MEDIUM', topic_id),
('Because my work is chaotic, I seek calm activities. I like classical music. It helps me kick back and relax.', NULL, '/bɪˈkɒz maɪ wɜːrk ɪz keɪˈɒtɪk, aɪ siːk kɑːm ækˈtɪvɪtiz. aɪ laɪk ˈklæsɪkəl ˈmjuːzɪk. ɪt helps miː kɪk bæk ænd rɪˈlæks./', 'Bởi vì công việc của tôi hỗn loạn, tôi tìm kiếm các hoạt động bình tĩnh. Tôi thích nhạc cổ điển. Nó giúp tôi thư giãn.', 'PARAGRAPH', 27, 'HARD', topic_id),
('Keeping track of countless tasks requires quick thinking. Lack of organization can attack your productivity. Checklists are key.', NULL, '/ˈkiːpɪŋ træk ɒv ˈkaʊntləs tɑːsks rɪˈkwaɪərz kwɪk ˈθɪŋkɪŋ. læk ɒv ˌɔːɡənaɪˈzeɪʃən kæn əˈtæk jɔːr ˌprɒdʌkˈtɪvɪti. ˈtʃeklɪsts ɑːr kiː./', 'Theo dõi vô số nhiệm vụ đòi hỏi suy nghĩ nhanh chóng. Thiếu tổ chức có thể tấn công năng suất của bạn. Danh sách kiểm tra là chìa khóa.', 'PARAGRAPH', 27, 'HARD', topic_id);
END $$;

-- === ID 28: /g/ ===

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Animals' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- WORD (6)
('go', NULL, '/ɡəʊ/', 'đi', 'WORD', 28, 'EASY', topic_id),
('big', NULL, '/bɪɡ/', 'to', 'WORD', 28, 'EASY', topic_id),
('dog', NULL, '/dɒɡ/', 'con chó', 'WORD', 28, 'MEDIUM', topic_id),
('green', NULL, '/ɡriːn/', 'màu xanh lá', 'WORD', 28, 'MEDIUM', topic_id),
('again', NULL, '/əˈɡen/', 'lại', 'WORD', 28, 'HARD', topic_id),
('aggressive', NULL, '/əˈɡresɪv/', 'hung hăng', 'WORD', 28, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Sports' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- SENTENCE (6)
('Go, team, go!', NULL, '/ɡəʊ, tiːm, ɡəʊ!/', 'Cố lên, đội, cố lên!', 'SENTENCE', 28, 'EASY', topic_id),
('The game is good.', NULL, '/ðə ɡeɪm ɪz ɡʊd./', 'Trò chơi hay.', 'SENTENCE', 28, 'EASY', topic_id),
('Our group is playing again.', NULL, '/aʊər ɡruːp ɪz ˈpleɪɪŋ əˈɡen./', 'Nhóm của chúng tôi đang chơi lại.', 'SENTENCE', 28, 'MEDIUM', topic_id),
('Get the golf clubs.', NULL, '/ɡet ðə ɡɒlf klʌbz./', 'Lấy gậy đánh gôn.', 'SENTENCE', 28, 'MEDIUM', topic_id),
('Good goalkeepers are integral to winning games.', NULL, '/ɡʊd ˈɡəʊlˌkiːpərz ɑːr ˈɪntɪɡrəl tuː ˈwɪnɪŋ ɡeɪmz./', 'Thủ môn giỏi là không thể thiếu để chiến thắng các trận đấu.', 'SENTENCE', 28, 'HARD', topic_id),
('Aggressive playing might get you penalized again.', NULL, '/əˈɡresɪv ˈpleɪɪŋ maɪt ɡet juː ˈpiːnəlaɪzd əˈɡen./', 'Lối chơi hung hăng có thể khiến bạn bị phạt lần nữa.', 'SENTENCE', 28, 'HARD', topic_id);
END $$;

DO $$
DECLARE topic_id INTEGER;
BEGIN
SELECT id INTO topic_id FROM topics WHERE name = 'Environment' AND type = 'EXERCISE' LIMIT 1;
INSERT INTO pronunciation_exercises (question, audio_url, ipa, meaning, type, pronunciation_id, level, topic_id)
VALUES
-- PARAGRAPH (6)
('The grass is green. The dog is big. Go get the dog.', NULL, '/ðə ɡrɑːs ɪz ɡriːn. ðə dɒɡ ɪz bɪɡ. ɡəʊ ɡet ðə dɒɡ./', 'Cỏ xanh. Con chó to. Đi bắt con chó.', 'PARAGRAPH', 28, 'EASY', topic_id),
('Goats eat green grass. Pigs dig in the ground. Go see them.', NULL, '/ɡəʊts iːt ɡriːn ɡrɑːs. pɪɡz dɪɡ ɪn ðə ɡraʊnd. ɡəʊ siː ðem./', 'Dê ăn cỏ xanh. Lợn đào đất. Đi xem chúng.', 'PARAGRAPH', 28, 'EASY', topic_id),
('The garden is growing again. Green grass and big garlic plants give a good feeling. I began digging yesterday.', NULL, '/ðə ˈɡɑːrdən ɪz ˈɡrəʊɪŋ əˈɡen. ɡriːn ɡrɑːs ænd bɪɡ ˈɡɑːrlɪk plɑːnts ɡɪv ə ɡʊd ˈfiːlɪŋ. aɪ bɪˈɡæn ˈdɪɡɪŋ ˈjestərdeɪ./', 'Khu vườn lại đang phát triển. Cỏ xanh và những cây tỏi lớn mang lại cảm giác dễ chịu. Tôi bắt đầu đào ngày hôm qua.', 'PARAGRAPH', 28, 'MEDIUM', topic_id),
('Going green is a great goal. We must regulate garbage. Giving our planet a good future is the biggest gift.', NULL, '/ˈɡəʊɪŋ ɡriːn ɪz ə ɡreɪt ɡəʊl. wiː mʌst ˈreɡjəleɪt ˈɡɑːrbɪdʒ. ˈɡɪvɪŋ aʊər ˈplænɪt ə ɡʊd ˈfjuːtʃər ɪz ðə ˈbɪɡɪst ɡɪft./', 'Sống xanh là một mục tiêu tuyệt vời. Chúng ta phải quản lý rác thải. Mang lại cho hành tinh của chúng ta một tương lai tốt đẹp là món quà lớn nhất.', 'PARAGRAPH', 28, 'MEDIUM', topic_id),
('Growing global agreement suggests regulating greenhouse gases is urgent. Ignoring the danger guarantees grave consequences.', NULL, '/ˈɡrəʊɪŋ ˈɡləʊbəl əˈɡriːmənt səgˈdʒests ˈreɡjəleɪtɪŋ ˈɡriːnhaʊs ˈɡæsɪz ɪz ˈɜːrdʒənt. ɪɡˈnɔːrɪŋ ðə ˈdeɪndʒər ˌɡærənˈtiːz ɡreɪv ˈkɒnsɪkwənsɪz./', 'Sự đồng thuận toàn cầu ngày càng tăng cho thấy việc điều chỉnh khí nhà kính là cấp bách. Phớt lờ nguy hiểm đảm bảo hậu quả nghiêm trọng.', 'PARAGRAPH', 28, 'HARD', topic_id),
('Aggressive logging degrades fragile ecosystems. Government agencies are again grappling with regulating this ongoing ecological struggle.', NULL, '/əˈɡresɪv ˈlɒɡɪŋ dɪˈɡreɪdz ˈfrædʒaɪl ˈiːkəʊˌsɪstəmz. ˈɡʌvərnmənt ˈeɪdʒənsiz ɑːr əˈɡen ˈɡræpəlɪŋ wɪð ˈreɡjəleɪtɪŋ ðɪs ˈɒnɡəʊɪŋ ˌiːkəˈlɒdʒɪkəl ˈstrʌɡəl./', 'Việc khai thác gỗ hung hăng làm suy thoái các hệ sinh thái mong manh. Các cơ quan chính phủ lại đang vật lộn với việc điều chỉnh cuộc đấu tranh sinh thái đang diễn ra này.', 'PARAGRAPH', 28, 'HARD', topic_id);
END $$;
