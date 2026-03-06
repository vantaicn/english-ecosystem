package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.FEATURE_LIST_PLUS_SUCCESS;
import static com.us.aivstep.constant.Message.SETTING_APPLICATION_PARAMETERS_SUCCESS;
import static com.us.aivstep.constant.Message.SETTING_GATEWAY_PAYMENT_SUCCESS;

import com.us.aivstep.dto.feature.PlusFeatureResponse;
import com.us.aivstep.dto.setting.GatewayPaymentResponse;
import com.us.aivstep.service.FeatureListService;
import com.us.aivstep.service.SettingService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.HashMap;
import java.util.List;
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
    private final FeatureListService featureListService;

    public SettingController(SettingService settingService, FeatureListService featureListService) {
        this.settingService = settingService;
        this.featureListService = featureListService;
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

    // ======================== Plus Features ========================

    /**
     * Gets the list of active PLUS features with pricing (for users).
     */
    @Operation(summary = "Get plus features",
        description = "Retrieves the list of active PLUS (paid) features with their token cost. "
            + "Available to all authenticated users.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Plus features list retrieved")
    })
    @GetMapping("/plus-features")
    public ResponseEntity<?> getPlusFeatures() {
        List<PlusFeatureResponse> data = featureListService.getPlusFeatures();
        Map<String, Object> response = new HashMap<>();
        response.put("message", FEATURE_LIST_PLUS_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    // ======================== Application Parameters ========================

    /**
     * Gets application parameters (public).
     */
    @Operation(summary = "Get application parameters",
        description = "Retrieves the application parameters such as initial tokens and passing threshold. "
            + "Available to all users without authentication.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Application parameters retrieved")
    })
    @GetMapping("/application-parameters")
    public ResponseEntity<?> getApplicationParameters() {
        com.us.aivstep.dto.setting.ApplicationParametersResponse data = settingService.getApplicationParameters();
        Map<String, Object> response = new HashMap<>();
        response.put("message", SETTING_APPLICATION_PARAMETERS_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }
}
