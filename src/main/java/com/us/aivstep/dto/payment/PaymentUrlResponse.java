package com.us.aivstep.dto.payment;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PaymentUrlResponse {
    
    @JsonProperty("payment_url")
    private String paymentUrl;
    
    @JsonProperty("transaction_reference")
    private String transactionReference;
    
    @JsonProperty("payment_method")
    private String paymentMethod;
    
    @JsonProperty("amount")
    private String amount;
    
    @JsonProperty("currency")
    private String currency;
}
