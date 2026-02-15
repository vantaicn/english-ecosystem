package com.us.aivstep.service;

import java.nio.charset.StandardCharsets;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.util.Base64;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

/**
 * Builds HMAC-SHA256 signature for SePAY checkout form.
 * Signed fields order: merchant, operation, payment_method, order_amount, currency,
 * order_invoice_number, order_description, customer_id, success_url, error_url, cancel_url.
 */
@Component
@Slf4j
public class SepaySignatureHelper {

    private static final String HMAC_SHA256 = "HmacSHA256";

    public String sign(String signedString, String secretKey) {
        try {
            Mac mac = Mac.getInstance(HMAC_SHA256);
            SecretKeySpec secretKeySpec = new SecretKeySpec(secretKey.getBytes(StandardCharsets.UTF_8), HMAC_SHA256);
            mac.init(secretKeySpec);
            byte[] hmacBytes = mac.doFinal(signedString.getBytes(StandardCharsets.UTF_8));
            return Base64.getEncoder().encodeToString(hmacBytes);
        } catch (NoSuchAlgorithmException | InvalidKeyException e) {
            log.error("SePAY signature failed", e);
            throw new RuntimeException("SePAY signature failed", e);
        }
    }

    /**
     * Build signing string from fields in SePAY required order.
     * Only include non-null, non-blank values.
     */
    public String buildSignedString(String merchant, String operation, String paymentMethod,
                                    String orderAmount, String currency, String orderInvoiceNumber,
                                    String orderDescription, String customerId,
                                    String successUrl, String errorUrl, String cancelUrl) {
        StringBuilder sb = new StringBuilder();
        append(sb, "merchant", merchant);
        append(sb, "operation", operation);
        append(sb, "payment_method", paymentMethod);
        append(sb, "order_amount", orderAmount);
        append(sb, "currency", currency);
        append(sb, "order_invoice_number", orderInvoiceNumber);
        append(sb, "order_description", orderDescription);
        append(sb, "customer_id", customerId);
        append(sb, "success_url", successUrl);
        append(sb, "error_url", errorUrl);
        append(sb, "cancel_url", cancelUrl);
        return sb.toString();
    }

    private void append(StringBuilder sb, String key, String value) {
        if (value != null && !value.isBlank()) {
            if (sb.length() > 0) sb.append(',');
            sb.append(key).append('=').append(value);
        }
    }
}
