package com.us.aivstep.controller;

import static com.us.aivstep.constant.Message.FEATURE_LIST_PLUS_SUCCESS;
import static com.us.aivstep.constant.Message.FEATURE_LIST_PLUS_UPDATE_SUCCESS;
import static com.us.aivstep.constant.Message.SETTING_AI_FEATURES_SUCCESS;
import static com.us.aivstep.constant.Message.SETTING_AI_FEATURES_UPDATE_SUCCESS;
import static com.us.aivstep.constant.Message.SETTING_AI_MODELS_SUCCESS;
import static com.us.aivstep.constant.Message.SETTING_AI_MODELS_UPDATE_SUCCESS;
import static com.us.aivstep.constant.Message.SETTING_GATEWAY_PAYMENT_SUCCESS;
import static com.us.aivstep.constant.Message.SETTING_APPLICATION_PARAMETERS_SUCCESS;
import static com.us.aivstep.constant.Message.SETTING_GATEWAY_PAYMENT_UPDATE_SUCCESS;
import static com.us.aivstep.constant.Message.SETTING_INIT_TOKEN_UPDATE_SUCCESS;

import com.us.aivstep.dto.feature.PlusFeatureResponse;
import com.us.aivstep.dto.feature.UpdateFeaturePriceRequest;
import com.us.aivstep.dto.setting.AiFeatureConfigRequest;
import com.us.aivstep.dto.setting.AiFeatureConfigResponse;
import com.us.aivstep.dto.setting.AiModelsRequest;
import com.us.aivstep.dto.setting.GatewayPaymentRequest;
import com.us.aivstep.dto.setting.GatewayPaymentResponse;
import com.us.aivstep.service.FeatureListService;
import com.us.aivstep.service.SettingService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.util.HashMap;
import java.util.List;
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
    private final FeatureListService featureListService;

    public AdminSettingController(SettingService settingService,
                                  FeatureListService featureListService) {
        this.settingService = settingService;
        this.featureListService = featureListService;
    }

    // ======================== Gateway Payment ========================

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

    // ======================== AI Models ========================

    /**
     * Gets all available AI models grouped by provider (Admin only).
     */
    @Operation(summary = "Get AI models",
        description = "Retrieves all available AI models grouped by provider.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "AI models retrieved"),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @GetMapping("/ai-models")
    public ResponseEntity<?> getAiModels() {
        Map<String, Map<String, String>> data = settingService.getAvailableModels();
        Map<String, Object> response = new HashMap<>();
        response.put("message", SETTING_AI_MODELS_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    /**
     * Updates AI models (enable/disable) (Admin only).
     * Auto-reassigns features if a disabled model is currently in use.
     */
    @Operation(summary = "Update AI models",
        description = "Updates AI model availability. If a disabled model is in use by a feature, "
            + "the system will auto-reassign to another available model.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "AI models updated"),
        @ApiResponse(responseCode = "400", description = "Cannot disable model - no replacement available",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PutMapping("/ai-models")
    public ResponseEntity<?> updateAiModels(
            @Valid @RequestBody AiModelsRequest request) {
        Map<String, Map<String, String>> data = settingService.updateAvailableModels(request.getModels());
        Map<String, Object> response = new HashMap<>();
        response.put("message", SETTING_AI_MODELS_UPDATE_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    // ======================== AI Features Config ========================

    /**
     * Gets all AI feature configurations (Admin only).
     */
    @Operation(summary = "Get AI feature configs",
        description = "Retrieves all AI feature configurations with available models.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "AI features config retrieved"),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @GetMapping("/ai-features")
    public ResponseEntity<?> getAiFeatures() {
        List<AiFeatureConfigResponse> data = settingService.getAiFeaturesConfig();
        Map<String, Object> response = new HashMap<>();
        response.put("message", SETTING_AI_FEATURES_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    /**
     * Updates an AI feature's model configuration (Admin only).
     */
    @Operation(summary = "Update AI feature config",
        description = "Updates the default and fallback model for an AI feature.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "AI feature config updated"),
        @ApiResponse(responseCode = "400", description = "Invalid model selection",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Feature not found",
            content = @Content)
    })
    @PutMapping("/ai-features")
    public ResponseEntity<?> updateAiFeature(
            @Valid @RequestBody AiFeatureConfigRequest request) {
        AiFeatureConfigResponse data = settingService.updateAiFeatureConfig(request);
        Map<String, Object> response = new HashMap<>();
        response.put("message", SETTING_AI_FEATURES_UPDATE_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    // ======================== Plus Features ========================

    /**
     * Gets all PLUS features with pricing (Admin only).
     */
    @Operation(summary = "Get all plus features",
        description = "Retrieves all PLUS (paid) features including inactive ones for admin management.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Plus features list retrieved"),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @GetMapping("/plus-features")
    public ResponseEntity<?> getAllPlusFeatures() {
        List<PlusFeatureResponse> data = featureListService.getAllPlusFeatures();
        Map<String, Object> response = new HashMap<>();
        response.put("message", FEATURE_LIST_PLUS_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    /**
     * Updates the price (token_demand) of a PLUS feature (Admin only).
     */
    @Operation(summary = "Update plus feature price",
        description = "Updates the token cost (token_demand) for a specific PLUS feature.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Plus feature price updated"),
        @ApiResponse(responseCode = "400", description = "Invalid request or not a PLUS feature",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content),
        @ApiResponse(responseCode = "404", description = "Feature not found",
            content = @Content)
    })
    @PutMapping("/plus-features")
    public ResponseEntity<?> updateFeaturePrice(
            @Valid @RequestBody UpdateFeaturePriceRequest request) {
        PlusFeatureResponse data = featureListService.updateFeaturePrice(request);
        Map<String, Object> response = new HashMap<>();
        response.put("message", FEATURE_LIST_PLUS_UPDATE_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    // ======================== Application Parameters ========================

    /**
     * Gets application parameters (Admin only).
     */
    @Operation(summary = "Get application parameters",
        description = "Retrieves the application parameters such as initial tokens and passing threshold.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Application parameters retrieved"),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @GetMapping("/application-parameters")
    public ResponseEntity<?> getApplicationParameters() {
        com.us.aivstep.dto.setting.ApplicationParametersResponse data = settingService.getApplicationParameters();
        Map<String, Object> response = new HashMap<>();
        response.put("message", SETTING_APPLICATION_PARAMETERS_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }

    /**
     * Updates the initial token amount for new users (Admin only).
     */
    @Operation(summary = "Update initial tokens",
        description = "Updates the initial token amount granted to new users.")
    @ApiResponses(value = {
        @ApiResponse(responseCode = "200", description = "Initial tokens updated"),
        @ApiResponse(responseCode = "400", description = "Invalid request",
            content = @Content),
        @ApiResponse(responseCode = "403", description = "Forbidden - Admin access required",
            content = @Content)
    })
    @PutMapping("/init-token")
    public ResponseEntity<?> updateInitToken(
            @Valid @RequestBody com.us.aivstep.dto.setting.UpdateInitTokenRequest request) {
        com.us.aivstep.dto.setting.ApplicationParametersResponse data = settingService.updateInitToken(request);
        Map<String, Object> response = new HashMap<>();
        response.put("message", SETTING_INIT_TOKEN_UPDATE_SUCCESS);
        response.put("data", data);
        return ResponseEntity.ok(response);
    }
}
