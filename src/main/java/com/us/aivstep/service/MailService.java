package com.us.aivstep.service;

import org.springframework.scheduling.annotation.Async;

public interface MailService {
    @Async
    void sendEmail(String to, String type, String subject, String body);
}