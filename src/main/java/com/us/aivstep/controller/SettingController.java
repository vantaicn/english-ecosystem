package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.SETTING_GATEWAY_PAYMENT_SUCCESS;

import com.us.aivstep.dto.setting.GatewayPaymentResponse;
import com.us.aivstep.service.SettingService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.HashMap;
import java.util.Map;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Public controller for retrieving system settings.
 */
@RestController
@RequestMapping("/api/v1/settings")
@Tag(name = "31. Settings", description = "Public APIs for retrieving system settings")
public class SettingController {

    private final SettingService settingService;

    public SettingController(SettingService settingService) {
        this.settingService = settingService;
    }

    /**
     * Gets the current gateway_payment config (public).
     */
    @Operation(summary = "Get gateway payment config",
        description = "Retrieves the current gateway payment configuration (sepay, payos). "
            + "Available to all authenticated users.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Gateway payment config retrieved",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = GatewayPaymentResponse.class))),
        @ApiResponse(responseCode = "404", description = "Setting not found",
            content = @Content)
    })
    @GetMapping("/gateway-payment")
    public ResponseEntity<?> getGatewayPayment() {
        GatewayPaymentResponse data = settingService.getGatewayPayment();
        Map<String, Object> response = new HashMap<>();
        response.put("message", SETTING_GATEWAY_PAYMENT_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }
}
