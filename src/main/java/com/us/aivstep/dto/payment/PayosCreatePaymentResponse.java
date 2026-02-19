package com.us.aivstep.dto.payment;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

/** Response from PayOS POST /v2/payment-requests */
@Data
@JsonIgnoreProperties(ignoreUnknown = true)
public class PayosCreatePaymentResponse {

    private String code;
    private String desc;
    private DataPayload data;
    private String signature;

    @Data
    @JsonIgnoreProperties(ignoreUnknown = true)
    public static class DataPayload {
        @JsonProperty("checkoutUrl")
        private String checkoutUrl;
        @JsonProperty("orderCode")
        private Long orderCode;
        @JsonProperty("paymentLinkId")
        private String paymentLinkId;
        private Long amount;
        private String status;
    }
}
