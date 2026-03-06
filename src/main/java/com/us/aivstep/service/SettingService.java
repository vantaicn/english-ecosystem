package com.us.aivstep.service;

import com.us.aivstep.dto.setting.AiFeatureConfigRequest;
import com.us.aivstep.dto.setting.AiFeatureConfigResponse;
import com.us.aivstep.dto.setting.ApplicationParametersResponse;
import com.us.aivstep.dto.setting.FeatureModelConfig;
import com.us.aivstep.dto.setting.GatewayPaymentRequest;
import com.us.aivstep.dto.setting.GatewayPaymentResponse;
import com.us.aivstep.dto.setting.UpdateInitTokenRequest;
import java.util.List;
import java.util.Map;

/**
 * Service interface for system settings management.
 */
public interface SettingService {

    /**
     * Retrieves the current gateway_payment setting.
     */
    GatewayPaymentResponse getGatewayPayment();

    /**
     * Updates the gateway_payment setting (Admin only).
     */
    GatewayPaymentResponse updateGatewayPayment(GatewayPaymentRequest request);

    /**
     * Retrieves all available AI models grouped by provider.
     */
    Map<String, Map<String, String>> getAvailableModels();

    /**
     * Updates available AI models (enable/disable). Auto-reassigns features if a disabled model is in use.
     */
    Map<String, Map<String, String>> updateAvailableModels(Map<String, Map<String, String>> providerGrouped);

    /**
     * Retrieves all AI feature configurations with their available models.
     */
    List<AiFeatureConfigResponse> getAiFeaturesConfig();

    /**
     * Updates an AI feature's default and fallback model.
     */
    AiFeatureConfigResponse updateAiFeatureConfig(AiFeatureConfigRequest request);

    /**
     * Retrieves available (enabled) models for the chatbot feature.
     */
    List<com.us.aivstep.dto.chatbot.ChatbotModelResponse> getChatbotAvailableModels();

    /**
     * Retrieves the default and fallback model for a specific AI feature.
     */
    FeatureModelConfig getFeatureModelConfig(String featureName);

    /**
     * Retrieves application parameters.
     */
    ApplicationParametersResponse getApplicationParameters();

    /**
     * Updates the init token in application parameters.
     */
    ApplicationParametersResponse updateInitToken(UpdateInitTokenRequest request);
}
