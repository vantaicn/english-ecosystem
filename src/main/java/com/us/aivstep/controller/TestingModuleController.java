package com.us.aivstep.controller;

import com.us.aivstep.service.impl.DataSeederService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.autoconfigure.condition.ConditionalOnBooleanProperty;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/testing")
@RequiredArgsConstructor
@Slf4j
@ConditionalOnBooleanProperty(prefix = "testing", name = "enabled")
public class TestingModuleController {
    private final DataSeederService dataSeederService;

    @GetMapping("/")
    public void fakeData() {
        dataSeederService.seedAllData();
    }
}
