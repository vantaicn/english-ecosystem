package com.us.aivstep.dto.payment;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/** Request body for PayOS POST /v2/payment-requests */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PayosCreatePaymentRequest {

    @JsonProperty("orderCode")
    private Long orderCode;

    private Long amount;
    private String description;

    @JsonProperty("cancelUrl")
    private String cancelUrl;

    @JsonProperty("returnUrl")
    private String returnUrl;

    private String signature;
}
