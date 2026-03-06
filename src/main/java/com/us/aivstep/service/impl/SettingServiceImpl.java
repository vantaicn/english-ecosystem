package com.us.aivstep.service.impl;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.us.aivstep.dto.setting.AiFeatureConfigRequest;
import com.us.aivstep.dto.setting.AiFeatureConfigResponse;
import com.us.aivstep.dto.setting.ApplicationParametersResponse;
import com.us.aivstep.dto.setting.FeatureModelConfig;
import com.us.aivstep.dto.setting.GatewayPaymentRequest;
import com.us.aivstep.dto.setting.GatewayPaymentResponse;
import com.us.aivstep.dto.setting.UpdateInitTokenRequest;
import com.us.aivstep.entity.Setting;
import com.us.aivstep.repository.SettingRepository;
import com.us.aivstep.service.SettingService;
import java.time.Instant;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

/**
 * Implementation of SettingService for system settings management.
 */
@Service
public class SettingServiceImpl implements SettingService {

    private static final String GATEWAY_PAYMENT = "gateway_payment";
    private static final String AVAILABLE_MODELS = "available_models";
    private static final String AI_FEATURES_CONFIG = "ai_features_config";
    private static final String APPLICATION_PARAMETERS = "application_parameters";
    private static final String SETTING_NOT_FOUND = "setting.not.found";

    private final SettingRepository settingRepository;
    private final ObjectMapper objectMapper;

    public SettingServiceImpl(SettingRepository settingRepository, ObjectMapper objectMapper) {
        this.settingRepository = settingRepository;
        this.objectMapper = objectMapper;
    }

    // ======================== Gateway Payment ========================

    @Override
    public GatewayPaymentResponse getGatewayPayment() {
        Setting setting = settingRepository.findByName(GATEWAY_PAYMENT)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, SETTING_NOT_FOUND));

        return parseGatewayPayment(setting.getValue());
    }

    @Override
    @Transactional
    public GatewayPaymentResponse updateGatewayPayment(GatewayPaymentRequest request) {
        Setting setting = settingRepository.findByName(GATEWAY_PAYMENT)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, SETTING_NOT_FOUND));

        try {
            Map<String, Boolean> valueMap = Map.of(
                "sepay", request.getSepay(),
                "payos", request.getPayos()
            );
            String jsonValue = objectMapper.writeValueAsString(valueMap);
            setting.setValue(jsonValue);
            setting.setUpdatedAt(Instant.now());
            settingRepository.save(setting);

            return GatewayPaymentResponse.builder()
                .sepay(request.getSepay())
                .payos(request.getPayos())
                .build();
        } catch (JsonProcessingException e) {
            throw new ResponseStatusException(
                HttpStatus.INTERNAL_SERVER_ERROR, "Failed to serialize gateway payment config");
        }
    }

    private GatewayPaymentResponse parseGatewayPayment(String json) {
        try {
            @SuppressWarnings("unchecked")
            Map<String, Boolean> map = objectMapper.readValue(json, Map.class);
            return GatewayPaymentResponse.builder()
                .sepay(Boolean.TRUE.equals(map.get("sepay")))
                .payos(Boolean.TRUE.equals(map.get("payos")))
                .build();
        } catch (JsonProcessingException e) {
            throw new ResponseStatusException(
                HttpStatus.INTERNAL_SERVER_ERROR, "Failed to parse gateway payment config");
        }
    }

    // ======================== Available Models ========================

    @Override
    public Map<String, Map<String, String>> getAvailableModels() {
        Map<String, Map<String, String>> tagGrouped = readAvailableModels();
        return toProviderGrouped(tagGrouped);
    }

    @Override
    @Transactional
    public Map<String, Map<String, String>> updateAvailableModels(
            Map<String, Map<String, String>> providerGrouped) {

        Setting modelsSetting = settingRepository.findByName(AVAILABLE_MODELS)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, SETTING_NOT_FOUND));
        Setting featuresSetting = settingRepository.findByName(AI_FEATURES_CONFIG)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, SETTING_NOT_FOUND));

        Map<String, Map<String, String>> oldTagGrouped = parseJsonMap(modelsSetting.getValue());
        Map<String, Map<String, Object>> featuresConfig = parseRawJson(featuresSetting.getValue());

        // Rebuild tag-grouped from provider-grouped input
        Map<String, Map<String, String>> newTagGrouped = toTagGrouped(providerGrouped, oldTagGrouped);

        // Find newly disabled models
        List<String> newlyDisabled = findNewlyDisabledModels(oldTagGrouped, newTagGrouped);

        // Auto-reassign features that use newly disabled models
        if (!newlyDisabled.isEmpty()) {
            autoReassignFeatures(featuresConfig, newTagGrouped, newlyDisabled);
            saveSettingJson(featuresSetting, featuresConfig);
        }

        saveSettingJson(modelsSetting, newTagGrouped);

        return toProviderGrouped(newTagGrouped);
    }

    // ======================== AI Features Config ========================

    @Override
    public List<AiFeatureConfigResponse> getAiFeaturesConfig() {
        Map<String, Map<String, String>> tagGrouped = readAvailableModels();
        Map<String, Map<String, Object>> featuresConfig = readFeaturesConfig();

        List<AiFeatureConfigResponse> result = new ArrayList<>();
        for (Map.Entry<String, Map<String, Object>> entry : featuresConfig.entrySet()) {
            String featureName = entry.getKey();
            Map<String, Object> config = entry.getValue();
            result.add(buildFeatureResponse(featureName, config, tagGrouped));
        }
        return result;
    }

    @Override
    @Transactional
    public AiFeatureConfigResponse updateAiFeatureConfig(AiFeatureConfigRequest request) {
        Setting featuresSetting = settingRepository.findByName(AI_FEATURES_CONFIG)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, SETTING_NOT_FOUND));

        Map<String, Map<String, Object>> featuresConfig = parseRawJson(featuresSetting.getValue());
        Map<String, Object> featureConfig = featuresConfig.get(request.getFeatureName());
        if (featureConfig == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Feature not found: " + request.getFeatureName());
        }

        Map<String, Map<String, String>> tagGrouped = readAvailableModels();

        @SuppressWarnings("unchecked")
        List<String> tags = (List<String>) featureConfig.get("model_tag");

        List<String> enabledModels = getEnabledModelsByTags(tags, tagGrouped);

        // Validate that selected models are in the available list
        if (!enabledModels.contains(request.getDefaultModel())) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                "Default model '" + request.getDefaultModel() + "' is not available for this feature");
        }
        if (!enabledModels.contains(request.getFallbackModel())) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                "Fallback model '" + request.getFallbackModel() + "' is not available for this feature");
        }

        // Update config - preserve model_tag, update default_model and fallback_model
        featureConfig.put("default_model", request.getDefaultModel());
        featureConfig.put("fallback_model", request.getFallbackModel());

        saveSettingJson(featuresSetting, featuresConfig);

        return AiFeatureConfigResponse.builder()
            .featureName(request.getFeatureName())
            .modelTag(tags)
            .defaultModel(request.getDefaultModel())
            .fallbackModel(request.getFallbackModel())
            .availableModels(enabledModels)
            .build();
    }

    // ======================== Feature Model Config ========================

    @Override
    public FeatureModelConfig getFeatureModelConfig(String featureName) {
        Map<String, Map<String, Object>> featuresConfig = readFeaturesConfig();
        Map<String, Object> config = featuresConfig.get(featureName);
        if (config == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND,
                "Feature config not found: " + featureName);
        }
        return FeatureModelConfig.builder()
            .defaultModel((String) config.get("default_model"))
            .fallbackModel((String) config.get("fallback_model"))
            .build();
    }

    // ======================== Chatbot Available Models ========================

    @Override
    public List<com.us.aivstep.dto.chatbot.ChatbotModelResponse> getChatbotAvailableModels() {
        Map<String, Map<String, String>> tagGrouped = readAvailableModels();
        Map<String, Map<String, Object>> featuresConfig = readFeaturesConfig();

        Map<String, Object> chatbotConfig = featuresConfig.get("chatbot");
        if (chatbotConfig == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Chatbot feature config not found");
        }

        @SuppressWarnings("unchecked")
        List<String> tags = (List<String>) chatbotConfig.get("model_tag");

        return getEnabledModelsWithTags(tags, tagGrouped);
    }

    // ======================== Application Parameters ========================

    @Override
    public ApplicationParametersResponse getApplicationParameters() {
        Setting setting = settingRepository.findByName(APPLICATION_PARAMETERS)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, SETTING_NOT_FOUND));
        return parseApplicationParameters(setting.getValue());
    }

    @Override
    @Transactional
    public ApplicationParametersResponse updateInitToken(UpdateInitTokenRequest request) {
        Setting setting = settingRepository.findByName(APPLICATION_PARAMETERS)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, SETTING_NOT_FOUND));

        ApplicationParametersResponse params = parseApplicationParameters(setting.getValue());
        params.setInitToken(request.getInitToken());

        saveSettingJson(setting, params);
        return params;
    }

    private ApplicationParametersResponse parseApplicationParameters(String json) {
        try {
            return objectMapper.readValue(json, ApplicationParametersResponse.class);
        } catch (JsonProcessingException e) {
            throw new ResponseStatusException(HttpStatus.INTERNAL_SERVER_ERROR, "Failed to parse application parameters");
        }
    }

    // ======================== Helper Methods ========================

    private Map<String, Map<String, String>> readAvailableModels() {
        Setting setting = settingRepository.findByName(AVAILABLE_MODELS)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, SETTING_NOT_FOUND));
        return parseJsonMap(setting.getValue());
    }

    /**
     * Reads features config as Map<String, Map<String, Object>> because model_tag is a JSON array.
     */
    private Map<String, Map<String, Object>> readFeaturesConfig() {
        Setting setting = settingRepository.findByName(AI_FEATURES_CONFIG)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, SETTING_NOT_FOUND));
        return parseRawJson(setting.getValue());
    }

    private Map<String, Map<String, Object>> parseRawJson(String json) {
        try {
            return objectMapper.readValue(json, new TypeReference<Map<String, Map<String, Object>>>() {});
        } catch (JsonProcessingException e) {
            throw new ResponseStatusException(HttpStatus.INTERNAL_SERVER_ERROR, "Failed to parse JSON");
        }
    }

    /**
     * Parses JSON into Map<String, Map<String, String>>. Only suitable for available_models (no arrays).
     */
    private Map<String, Map<String, String>> parseJsonMap(String json) {
        try {
            return objectMapper.readValue(json, new TypeReference<Map<String, Map<String, String>>>() {});
        } catch (JsonProcessingException e) {
            throw new ResponseStatusException(HttpStatus.INTERNAL_SERVER_ERROR, "Failed to parse JSON");
        }
    }

    private void saveSettingJson(Setting setting, Object value) {
        try {
            setting.setValue(objectMapper.writeValueAsString(value));
            setting.setUpdatedAt(Instant.now());
            settingRepository.save(setting);
        } catch (JsonProcessingException e) {
            throw new ResponseStatusException(HttpStatus.INTERNAL_SERVER_ERROR, "Failed to serialize JSON");
        }
    }

    /**
     * Converts tag-grouped models to provider-grouped.
     * Input:  { "multimodal": { "gemini@gemini-2.5-flash": "true" }, "text": { "gemini@gemma-3-27b-it": "true" } }
     * Output: { "gemini": { "gemini-2.5-flash": "true", "gemma-3-27b-it": "true" } }
     */
    private Map<String, Map<String, String>> toProviderGrouped(Map<String, Map<String, String>> tagGrouped) {
        Map<String, Map<String, String>> providerGrouped = new LinkedHashMap<>();
        for (Map<String, String> models : tagGrouped.values()) {
            for (Map.Entry<String, String> model : models.entrySet()) {
                String fullName = model.getKey(); // e.g. "gemini@gemini-2.5-flash"
                String[] parts = fullName.split("@", 2);
                if (parts.length != 2) continue;
                String provider = parts[0];
                String modelName = parts[1];
                providerGrouped
                    .computeIfAbsent(provider, k -> new LinkedHashMap<>())
                    .put(modelName, model.getValue());
            }
        }
        return providerGrouped;
    }

    /**
     * Converts provider-grouped input back to tag-grouped structure for storage.
     * Uses oldTagGrouped to determine which tags each model belongs to.
     */
    private Map<String, Map<String, String>> toTagGrouped(
            Map<String, Map<String, String>> providerGrouped,
            Map<String, Map<String, String>> oldTagGrouped) {

        // Build a reverse index: fullModelName -> list of tags
        Map<String, List<String>> modelToTags = new LinkedHashMap<>();
        for (Map.Entry<String, Map<String, String>> tagEntry : oldTagGrouped.entrySet()) {
            String tag = tagEntry.getKey();
            for (String fullName : tagEntry.getValue().keySet()) {
                modelToTags.computeIfAbsent(fullName, k -> new ArrayList<>()).add(tag);
            }
        }

        // Build new tag-grouped map preserving old structure, updating status from provider-grouped input
        Map<String, Map<String, String>> newTagGrouped = new LinkedHashMap<>();
        for (String tag : oldTagGrouped.keySet()) {
            newTagGrouped.put(tag, new LinkedHashMap<>());
        }

        for (Map.Entry<String, Map<String, String>> provEntry : providerGrouped.entrySet()) {
            String provider = provEntry.getKey();
            for (Map.Entry<String, String> modelEntry : provEntry.getValue().entrySet()) {
                String modelName = modelEntry.getKey();
                String status = modelEntry.getValue();
                String fullName = provider + "@" + modelName;

                List<String> tags = modelToTags.get(fullName);
                if (tags != null) {
                    for (String tag : tags) {
                        newTagGrouped.get(tag).put(fullName, status);
                    }
                }
            }
        }

        return newTagGrouped;
    }

    /**
     * Finds models that were "true" in old config but "false" in new config.
     */
    private List<String> findNewlyDisabledModels(
            Map<String, Map<String, String>> oldTagGrouped,
            Map<String, Map<String, String>> newTagGrouped) {

        List<String> disabled = new ArrayList<>();
        for (Map.Entry<String, Map<String, String>> tagEntry : oldTagGrouped.entrySet()) {
            String tag = tagEntry.getKey();
            Map<String, String> newModels = newTagGrouped.getOrDefault(tag, Map.of());
            for (Map.Entry<String, String> model : tagEntry.getValue().entrySet()) {
                if ("true".equals(model.getValue()) && !"true".equals(newModels.get(model.getKey()))) {
                    if (!disabled.contains(model.getKey())) {
                        disabled.add(model.getKey());
                    }
                }
            }
        }
        return disabled;
    }

    /**
     * For each newly disabled model, check all features. If a feature uses it as default or fallback,
     * auto-swap to another enabled model with a matching tag. Throws 400 if no replacement available.
     */
    @SuppressWarnings("unchecked")
    private void autoReassignFeatures(
            Map<String, Map<String, Object>> featuresConfig,
            Map<String, Map<String, String>> tagGrouped,
            List<String> newlyDisabled) {

        for (Map.Entry<String, Map<String, Object>> featureEntry : featuresConfig.entrySet()) {
            String featureName = featureEntry.getKey();
            Map<String, Object> config = featureEntry.getValue();
            String defaultModel = (String) config.get("default_model");
            String fallbackModel = (String) config.get("fallback_model");

            boolean needsReassign = newlyDisabled.contains(defaultModel) || newlyDisabled.contains(fallbackModel);
            if (!needsReassign) continue;

            List<String> tags = (List<String>) config.get("model_tag");
            List<String> enabledModels = getEnabledModelsByTags(tags, tagGrouped);

            if (newlyDisabled.contains(defaultModel)) {
                String replacement = findReplacement(enabledModels, fallbackModel);
                if (replacement == null) {
                    throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                        "Cannot disable model '" + defaultModel
                            + "': no available replacement for feature '" + featureName + "'");
                }
                config.put("default_model", replacement);
            }

            if (newlyDisabled.contains(fallbackModel)) {
                String currentDefault = (String) config.get("default_model");
                String replacement = findReplacement(enabledModels, currentDefault);
                if (replacement == null) {
                    throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                        "Cannot disable model '" + fallbackModel
                            + "': no available replacement for feature '" + featureName + "'");
                }
                config.put("fallback_model", replacement);
            }
        }
    }

    /**
     * Find a replacement model from enabledModels, preferring one other than excludeModel.
     */
    private String findReplacement(List<String> enabledModels, String excludeModel) {
        for (String model : enabledModels) {
            if (!model.equals(excludeModel)) {
                return model;
            }
        }
        // If only excludeModel is available, use it
        if (enabledModels.contains(excludeModel)) {
            return excludeModel;
        }
        return null;
    }

    /**
     * Returns all enabled (value="true") models for the given tags.
     */
    private List<String> getEnabledModelsByTags(List<String> tags, Map<String, Map<String, String>> tagGrouped) {
        return tags.stream()
            .flatMap(tag -> tagGrouped.getOrDefault(tag, Map.of()).entrySet().stream())
            .filter(e -> "true".equals(e.getValue()))
            .map(Map.Entry::getKey)
            .distinct()
            .collect(Collectors.toList());
    }

    /**
     * Returns enabled (value="true") models along with all their associated tags.
     * Only considers models that match the provided feature tags.
     */
    private List<com.us.aivstep.dto.chatbot.ChatbotModelResponse> getEnabledModelsWithTags(
            List<String> featureTags, Map<String, Map<String, String>> tagGrouped) {

        Map<String, List<String>> modelToTags = new LinkedHashMap<>();

        // 1. Identify which models are enabled for the given feature tags
        for (String fTag : featureTags) {
            tagGrouped.getOrDefault(fTag, Map.of()).forEach((model, status) -> {
                if ("true".equals(status)) {
                    modelToTags.putIfAbsent(model, new ArrayList<>());
                }
            });
        }

        // 2. For those models, collect ALL tags they are enabled under
        for (Map.Entry<String, Map<String, String>> tagEntry : tagGrouped.entrySet()) {
            String tag = tagEntry.getKey();
            for (Map.Entry<String, String> modelEntry : tagEntry.getValue().entrySet()) {
                String model = modelEntry.getKey();
                if ("true".equals(modelEntry.getValue()) && modelToTags.containsKey(model)) {
                    modelToTags.get(model).add(tag);
                }
            }
        }

        return modelToTags.entrySet().stream()
            .map(entry -> com.us.aivstep.dto.chatbot.ChatbotModelResponse.builder()
                .modelName(entry.getKey())
                .tags(entry.getValue())
                .build())
            .collect(Collectors.toList());
    }

    /**
     * Builds an AiFeatureConfigResponse from raw config data.
     */
    @SuppressWarnings("unchecked")
    private AiFeatureConfigResponse buildFeatureResponse(
            String featureName,
            Map<String, Object> config,
            Map<String, Map<String, String>> tagGrouped) {

        List<String> tags = (List<String>) config.get("model_tag");
        List<String> enabledModels = getEnabledModelsByTags(tags, tagGrouped);

        return AiFeatureConfigResponse.builder()
            .featureName(featureName)
            .modelTag(tags)
            .defaultModel((String) config.get("default_model"))
            .fallbackModel((String) config.get("fallback_model"))
            .availableModels(enabledModels)
            .build();
    }
}
