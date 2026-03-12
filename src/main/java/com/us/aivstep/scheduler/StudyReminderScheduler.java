package com.us.aivstep.scheduler;

import com.us.aivstep.repository.UserRepository;
import com.us.aivstep.service.FcmService;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.Date;
import java.util.List;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Component
@Slf4j
public class StudyReminderScheduler {

    private final UserRepository userRepository;
    private final FcmService fcmService;

    @Autowired
    public StudyReminderScheduler(UserRepository userRepository, FcmService fcmService) {
        this.userRepository = userRepository;
        this.fcmService = fcmService;
    }

    /**
     * Runs every day at 20:00 (server timezone).
     * Finds ACTIVE users who have had no learning activity today across all history tables
     * (vocabulary/grammar/pronunciation learning, all exercises, VSTEP and Flyer tests)
     * and sends a push notification reminder.
     */
    @Scheduled(cron = "0 0 20 * * *")
    public void sendStudyReminder() {
        log.info("Running daily study reminder scheduler...");

        Date startOfDay = Date.from(
            LocalDate.now().atStartOfDay(ZoneId.systemDefault()).toInstant()
        );

        List<Long> inactiveUserIds = userRepository.findInactiveUsersToday(startOfDay);

        for (Long userId : inactiveUserIds) {
            fcmService.sendNotificationToUser(
                userId,
                "Nhắc nhở học tập",
                "Bạn chưa học bài hôm nay. Hãy dành ít phút để ôn tập nhé!"
            );
        }

        log.info("Study reminder sent to {} users.", inactiveUserIds.size());
    }
}
