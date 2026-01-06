package com.us.aivstep.dto.payment;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class InitiatePaymentRequest {
    
    @NotBlank(message = "Rule code is required")
    @JsonProperty("rule_code")
    private String ruleCode;
    
    @NotNull(message = "Payment method is required")
    @JsonProperty("payment_method")
    private String paymentMethod; // "SEPAY" or "PAYOS"
    
    @JsonProperty("return_url")
    private String returnUrl; // Optional callback URL for web
}
