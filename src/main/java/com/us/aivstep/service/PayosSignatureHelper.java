package com.us.aivstep.service;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.nio.charset.StandardCharsets;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.util.Map;
import java.util.TreeMap;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

/**
 * PayOS signature: HMAC-SHA256 with checksum key.
 * Create payment: data string keys alphabetical (amount, cancelUrl, description, orderCode, returnUrl).
 * Webhook: sort data object keys alphabetically, key=value&..., then HMAC-SHA256 hex.
 */
@Component
@RequiredArgsConstructor
@Slf4j
public class PayosSignatureHelper {

    private static final String HMAC_SHA256 = "HmacSHA256";
    private final ObjectMapper objectMapper = new ObjectMapper();

    /**
     * Signature for create payment link request.
     * data = amount=$amount&cancelUrl=$cancelUrl&description=$description&orderCode=$orderCode&returnUrl=$returnUrl
     */
    public String signCreatePayment(long amount, String cancelUrl, String description, long orderCode, String returnUrl, String checksumKey) {
        String data = "amount=" + amount + "&cancelUrl=" + cancelUrl + "&description=" + description
            + "&orderCode=" + orderCode + "&returnUrl=" + returnUrl;
        return hmacHex(checksumKey, data);
    }

    /**
     * Verify webhook: sort data by key, build key=value&..., HMAC-SHA256 hex, compare with signature.
     * Null/undefined values as empty string; nested objects as JSON string.
     */
    public boolean verifyWebhook(Map<String, Object> data, String signature, String checksumKey) {
        String dataStr = buildSortedKeyValueString(data);
        String computed = hmacHex(checksumKey, dataStr);
        return computed != null && computed.equalsIgnoreCase(signature);
    }

    private String buildSortedKeyValueString(Map<String, Object> map) {
        TreeMap<String, Object> sorted = new TreeMap<>(map);
        StringBuilder sb = new StringBuilder();
        sorted.forEach((key, value) -> {
            if (sb.length() > 0) sb.append('&');
            String valueStr = formatValue(value);
            sb.append(key).append('=').append(valueStr);
        });
        return sb.toString();
    }

    @SuppressWarnings("unchecked")
    private String formatValue(Object value) {
        if (value == null || "null".equals(value) || "undefined".equals(value)) return "";
        if (value instanceof Map) return buildSortedKeyValueString((Map<String, Object>) value);
        if (value instanceof Iterable) {
            try {
                return objectMapper.writeValueAsString(value);
            } catch (JsonProcessingException e) {
                return String.valueOf(value);
            }
        }
        return String.valueOf(value);
    }

    private static String hmacHex(String secretKey, String data) {
        try {
            Mac mac = Mac.getInstance(HMAC_SHA256);
            SecretKeySpec spec = new SecretKeySpec(secretKey.getBytes(StandardCharsets.UTF_8), HMAC_SHA256);
            mac.init(spec);
            byte[] hmac = mac.doFinal(data.getBytes(StandardCharsets.UTF_8));
            StringBuilder hex = new StringBuilder(hmac.length * 2);
            for (byte b : hmac) hex.append(String.format("%02x", b));
            return hex.toString();
        } catch (NoSuchAlgorithmException | InvalidKeyException e) {
            log.error("PayOS HMAC failed", e);
            return null;
        }
    }
}
