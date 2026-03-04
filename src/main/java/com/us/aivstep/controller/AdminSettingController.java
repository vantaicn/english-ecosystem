package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.SETTING_GATEWAY_PAYMENT_SUCCESS;
import static com.us.aivstep.constant.Message.SETTING_GATEWAY_PAYMENT_UPDATE_SUCCESS;

import com.us.aivstep.dto.setting.GatewayPaymentRequest;
import com.us.aivstep.dto.setting.GatewayPaymentResponse;
import com.us.aivstep.service.SettingService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.Map;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Admin controller for system settings management.
 */
@RestController
@RequestMapping("/api/v1/admin/settings")
@PreAuthorize("hasRole('ADMIN')")
@Tag(name = "30. Admin Settings", description = "Admin APIs for system settings management")
public class AdminSettingController {

    private final SettingService settingService;

    public AdminSettingController(SettingService settingService) {
        this.settingService = settingService;
    }

    /**
     * Gets the current gateway_payment config (Admin only).
     */
    @Operation(summary = "Get gateway payment config",
        description = "Retrieves the current gateway payment configuration (sepay, payos).")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Gateway payment config retrieved",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = GatewayPaymentResponse.class))),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content),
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

    /**
     * Updates the gateway_payment config (Admin only).
     */
    @Operation(summary = "Update gateway payment config",
        description = "Updates the gateway payment configuration. "
            + "Set sepay and payos to true/false to enable/disable each gateway.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Gateway payment config updated",
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = GatewayPaymentResponse.class))),
        @ApiResponse(responseCode = "400", description = "Invalid request body",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Setting not found",
            content = @Content)
    })
    @PutMapping("/gateway-payment")
    public ResponseEntity<?> updateGatewayPayment(
        @io.swagger.v3.oas.annotations.parameters.RequestBody(
            description = "Gateway payment configuration",
            required = true,
            content = @Content(mediaType = "application/json",
                schema = @Schema(implementation = GatewayPaymentRequest.class))
        )
        @Valid @RequestBody GatewayPaymentRequest request) {

        GatewayPaymentResponse data = settingService.updateGatewayPayment(request);
        Map<String, Object> response = new HashMap<>();
        response.put("message", SETTING_GATEWAY_PAYMENT_UPDATE_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }
}
