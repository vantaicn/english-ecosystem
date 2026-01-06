package com.us.aivstep.service.payment;

import com.us.aivstep.dto.payment.PaymentUrlResponse;
import com.us.aivstep.entity.PaymentTransaction;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.TreeMap;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

/**
 * PayOS payment gateway integration.
 * Documentation: https://payos.vn/docs/api (placeholder - replace with actual docs)
 */
@Service
@Slf4j
public class PayOsPaymentGateway implements PaymentGatewayService {

    @Value("${payment.payos.client-id:}")
    private String clientId;

    @Value("${payment.payos.api-key:}")
    private String apiKey;

    @Value("${payment.payos.checksum-key:}")
    private String checksumKey;

    @Value("${payment.payos.api-url:https://api.payos.vn/v1}")
    private String apiUrl;

    public PayOsPaymentGateway() {
    }

    @Override
    public String getPaymentMethod() {
        return "PAYOS";
    }

    @Override
    public PaymentUrlResponse createPaymentUrl(PaymentTransaction transaction, String returnUrl) {
        log.info("Creating PayOS payment URL for transaction: {}", transaction.getTransactionReference());
        
        try {
            // Build payment request
            Map<String, Object> paymentData = new LinkedHashMap<>();
            paymentData.put("orderCode", transaction.getTransactionReference());
            paymentData.put("amount", transaction.getAmount().longValue());
            paymentData.put("description", "Nạp " + transaction.getDiamondAmount() + " kim cương");
            paymentData.put("currency", transaction.getCurrency().toString());
            
            if (returnUrl != null && !returnUrl.isEmpty()) {
                paymentData.put("returnUrl", returnUrl);
                paymentData.put("cancelUrl", returnUrl);
            }
            
            // Generate checksum
            String checksum = generateChecksum(paymentData);
            paymentData.put("signature", checksum);
            
            // TODO: Call PayOS API to create payment
            // For now, return a mock URL - replace with actual API call
            String paymentUrl = apiUrl + "/payment-links?orderCode=" + transaction.getTransactionReference();
            
            log.info("PayOS payment URL created successfully");
            
            return PaymentUrlResponse.builder()
                .paymentUrl(paymentUrl)
                .transactionReference(transaction.getTransactionReference())
                .paymentMethod(getPaymentMethod())
                .amount(transaction.getAmount().toString())
                .currency(transaction.getCurrency().toString())
                .build();
                
        } catch (Exception e) {
            log.error("Error creating PayOS payment URL", e);
            throw new RuntimeException("Failed to create PayOS payment URL: " + e.getMessage());
        }
    }

    @Override
    public boolean verifySignature(Map<String, String> params, String signature) {
        try {
            String calculatedSignature = generateChecksum(new HashMap<>(params));
            return calculatedSignature.equals(signature);
        } catch (Exception e) {
            log.error("Error verifying PayOS signature", e);
            return false;
        }
    }

    @Override
    public String queryPaymentStatus(String transactionReference) {
        log.info("Querying PayOS payment status for: {}", transactionReference);
        
        try {
            // TODO: Call PayOS API to query payment status
            // For now, return PENDING - replace with actual API call
            return "PENDING";
            
        } catch (Exception e) {
            log.error("Error querying PayOS payment status", e);
            return "UNKNOWN";
        }
    }

    private String generateChecksum(Map<String, ?> data) throws Exception {
        // Build checksum string according to PayOS format
        StringBuilder checksumString = new StringBuilder();
        
        // Sort by key
        TreeMap<String, Object> sortedData = new TreeMap<>(data);
        for (Map.Entry<String, ?> entry : sortedData.entrySet()) {
            if (!"signature".equals(entry.getKey())) {
                checksumString.append(entry.getKey()).append("=").append(entry.getValue()).append("&");
            }
        }
        
        // Remove trailing &
        if (checksumString.length() > 0) {
            checksumString.setLength(checksumString.length() - 1);
        }
        
        // HMAC SHA256
        Mac mac = Mac.getInstance("HmacSHA256");
        SecretKeySpec secretKeySpec = new SecretKeySpec(checksumKey.getBytes(StandardCharsets.UTF_8), "HmacSHA256");
        mac.init(secretKeySpec);
        byte[] hash = mac.doFinal(checksumString.toString().getBytes(StandardCharsets.UTF_8));
        
        // Convert to hex
        StringBuilder hexString = new StringBuilder();
        for (byte b : hash) {
            String hex = Integer.toHexString(0xff & b);
            if (hex.length() == 1) {
                hexString.append('0');
            }
            hexString.append(hex);
        }
        
        return hexString.toString();
    }
}
