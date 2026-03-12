package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.FCM_TOKEN_SAVE_SUCCESS;

import com.us.aivstep.dto.notification.FcmTokenRequest;
import com.us.aivstep.service.FcmService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.Map;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/notification")
@Tag(name = "21. FCM Token", description = "APIs for managing FCM push notification tokens")
public class FcmTokenController {

    private final FcmService fcmService;

    @Autowired
    public FcmTokenController(FcmService fcmService) {
        this.fcmService = fcmService;
    }

    @Operation(summary = "Save or update FCM token")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "FCM token saved successfully")
    })
    @PostMapping("/tokens")
    public ResponseEntity<?> saveToken(@Valid @RequestBody FcmTokenRequest request) {
        fcmService.saveOrUpdateToken(
            request.getUserId(),
            request.getToken(),
            request.getDeviceType()
        );

        Map<String, Object> response = new HashMap<>();
        response.put("message", FCM_TOKEN_SAVE_SUCCESS);
        response.put("data", null);
        return ResponseEntity.ok(response);
    }
}
