package com.us.aivstep.config;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;

@Data
@Configuration
@ConfigurationProperties(prefix = "sepay")
public class SepayProperties {

    private String baseUrl;
    private String checkoutInitPath;
    /** URL to redirect user to (payment page, e.g. pgapi-sandbox.sepay.vn). */
    private String paymentPageUrl;
    private String merchantId;
    private String secretKey;
    private String successUrl;
    private String errorUrl;
    private String cancelUrl;
    /** Secret key for IPN callback verification (X-Secret-Key). May same as secretKey. */
    private String ipnSecretKey;
}
