package com.us.aivstep.service.payment;

import com.us.aivstep.dto.payment.PaymentUrlResponse;
import com.us.aivstep.entity.PaymentTransaction;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Map;
import java.util.TreeMap;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

/**
 * SePay payment gateway integration.
 * Documentation: https://sepay.vn/docs (placeholder - replace with actual docs)
 */
@Service
@Slf4j
public class SepayPaymentGateway implements PaymentGatewayService {

    @Value("${payment.sepay.api-key:}")
    private String apiKey;

    @Value("${payment.sepay.secret-key:}")
    private String secretKey;

    @Value("${payment.sepay.api-url:https://my.sepay.vn/userapi}")
    private String apiUrl;

    public SepayPaymentGateway() {
    }

    @Override
    public String getPaymentMethod() {
        return "SEPAY";
    }

    @Override
    public PaymentUrlResponse createPaymentUrl(PaymentTransaction transaction, String returnUrl) {
        log.info("Creating SePay payment URL for transaction: {}", transaction.getTransactionReference());
        
        try {
            // Build payment request
            Map<String, Object> paymentData = new HashMap<>();
            paymentData.put("order_code", transaction.getTransactionReference());
            paymentData.put("amount", transaction.getAmount().longValue());
            paymentData.put("currency", transaction.getCurrency().toString());
            paymentData.put("description", "Nạp " + transaction.getDiamondAmount() + " kim cương");
            
            if (returnUrl != null && !returnUrl.isEmpty()) {
                paymentData.put("return_url", returnUrl);
            }
            
            // Generate signature
            String signature = generateSignature(paymentData);
            paymentData.put("signature", signature);
            
            // TODO: Call SePay API to create payment
            // For now, return a mock URL - replace with actual API call
            String paymentUrl = apiUrl + "/create_payment?order=" + transaction.getTransactionReference();
            
            log.info("SePay payment URL created successfully");
            
            return PaymentUrlResponse.builder()
                .paymentUrl(paymentUrl)
                .transactionReference(transaction.getTransactionReference())
                .paymentMethod(getPaymentMethod())
                .amount(transaction.getAmount().toString())
                .currency(transaction.getCurrency().toString())
                .build();
                
        } catch (Exception e) {
            log.error("Error creating SePay payment URL", e);
            throw new RuntimeException("Failed to create SePay payment URL: " + e.getMessage());
        }
    }

    @Override
    public boolean verifySignature(Map<String, String> params, String signature) {
        try {
            String calculatedSignature = generateSignature(new HashMap<>(params));
            return calculatedSignature.equals(signature);
        } catch (Exception e) {
            log.error("Error verifying SePay signature", e);
            return false;
        }
    }

    @Override
    public String queryPaymentStatus(String transactionReference) {
        log.info("Querying SePay payment status for: {}", transactionReference);
        
        try {
            // TODO: Call SePay API to query payment status
            // For now, return PENDING - replace with actual API call
            return "PENDING";
            
        } catch (Exception e) {
            log.error("Error querying SePay payment status", e);
            return "UNKNOWN";
        }
    }

    private String generateSignature(Map<String, ?> data) throws Exception {
        // Sort parameters
        TreeMap<String, Object> sortedData = new TreeMap<>(data);
        
        // Build signature string
        StringBuilder signatureString = new StringBuilder();
        for (Map.Entry<String, ?> entry : sortedData.entrySet()) {
            if (!"signature".equals(entry.getKey())) {
                signatureString.append(entry.getKey()).append("=").append(entry.getValue()).append("&");
            }
        }
        
        // Remove trailing &
        if (signatureString.length() > 0) {
            signatureString.setLength(signatureString.length() - 1);
        }
        
        // HMAC SHA256
        Mac mac = Mac.getInstance("HmacSHA256");
        SecretKeySpec secretKeySpec = new SecretKeySpec(secretKey.getBytes(StandardCharsets.UTF_8), "HmacSHA256");
        mac.init(secretKeySpec);
        byte[] hash = mac.doFinal(signatureString.toString().getBytes(StandardCharsets.UTF_8));
        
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
