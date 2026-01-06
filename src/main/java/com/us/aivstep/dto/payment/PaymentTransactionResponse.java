package com.us.aivstep.dto.payment;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.PaymentTransaction;
import java.math.BigDecimal;
import java.time.Instant;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PaymentTransactionResponse {
    
    private Long id;
    
    @JsonProperty("transaction_reference")
    private String transactionReference;
    
    @JsonProperty("rule_code")
    private String ruleCode;
    
    private BigDecimal amount;
    
    private String currency;
    
    @JsonProperty("diamond_amount")
    private Integer diamondAmount;
    
    private String status;
    
    @JsonProperty("payment_method")
    private String paymentMethod;
    
    @JsonProperty("gateway_transaction_id")
    private String gatewayTransactionId;
    
    @JsonProperty("created_at")
    private Instant createdAt;
    
    @JsonProperty("completed_at")
    private Instant completedAt;

    public static PaymentTransactionResponse fromEntity(PaymentTransaction transaction) {
        return PaymentTransactionResponse.builder()
            .id(transaction.getId())
            .transactionReference(transaction.getTransactionReference())
            .ruleCode(transaction.getDefinitionRuleCode())
            .amount(transaction.getAmount())
            .currency(transaction.getCurrency() != null ? transaction.getCurrency().toString() : null)
            .diamondAmount(transaction.getDiamondAmount())
            .status(transaction.getStatus() != null ? transaction.getStatus().toString() : null)
            .paymentMethod(transaction.getPaymentMethod())
            .gatewayTransactionId(transaction.getGatewayTransactionId())
            .createdAt(transaction.getCreatedAt())
            .completedAt(transaction.getCompletedAt())
            .build();
    }
}
