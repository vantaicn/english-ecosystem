package com.us.aivstep.service.impl;

import static com.us.aivstep.constant.Message.SEND_MAIL_FAILED;

import com.us.aivstep.service.MailService;
import jakarta.mail.MessagingException;
import jakarta.mail.internet.MimeMessage;
import java.time.LocalDateTime;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;

@Slf4j
@Service
@RequiredArgsConstructor
public class MailServiceImpl implements MailService {
    @Value("${spring.mail.username}")
    private String mailServer;

    private final JavaMailSender javaMailSender;

    @Override
    @Async
    public void sendEmail(String to, String type, String subject, String body) {
        MimeMessage mimeMessage = javaMailSender.createMimeMessage();

        try {
            MimeMessageHelper helper = new MimeMessageHelper(mimeMessage, true);
            helper.setTo(to);
            helper.setSubject(subject);
            helper.setText(body, true);
            helper.setFrom(mailServer);

            javaMailSender.send(mimeMessage);
            log.info("Send {} mail to {} successfully at {}", type, to, LocalDateTime.now());
        } catch (MessagingException e) {
            throw new RuntimeException(SEND_MAIL_FAILED, e);
        }
    }
}