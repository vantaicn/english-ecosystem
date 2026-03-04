package com.us.aivstep.service.impl;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.us.aivstep.dto.setting.GatewayPaymentRequest;
import com.us.aivstep.dto.setting.GatewayPaymentResponse;
import com.us.aivstep.entity.Setting;
import com.us.aivstep.repository.SettingRepository;
import com.us.aivstep.service.SettingService;
import java.time.Instant;
import java.util.Map;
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
    private static final String SETTING_NOT_FOUND = "setting.not.found";

    private final SettingRepository settingRepository;
    private final ObjectMapper objectMapper;

    public SettingServiceImpl(SettingRepository settingRepository, ObjectMapper objectMapper) {
        this.settingRepository = settingRepository;
        this.objectMapper = objectMapper;
    }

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
}
