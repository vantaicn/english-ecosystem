package com.us.aivstep.dto.payment;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.DiamondTransaction;
import java.time.Instant;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DiamondTransactionResponse {
    
    private Long id;
    
    private Integer amount;
    
    @JsonProperty("transaction_type")
    private String transactionType;
    
    @JsonProperty("rule_code")
    private String ruleCode;
    
    @JsonProperty("balance_after")
    private Integer balanceAfter;
    
    @JsonProperty("created_at")
    private Instant createdAt;
    
    @JsonProperty("payment_transaction_id")
    private Long paymentTransactionId;

    public static DiamondTransactionResponse fromEntity(DiamondTransaction transaction) {
        return DiamondTransactionResponse.builder()
            .id(transaction.getId())
            .amount(transaction.getAmount())
            .transactionType(transaction.getTransactionType() != null
                ? transaction.getTransactionType().toString() : null)
            .ruleCode(transaction.getDefinitionRuleCode())
            .balanceAfter(transaction.getBalanceAfter())
            .createdAt(transaction.getCreatedAt())
            .paymentTransactionId(transaction.getPaymentTransactionId())
            .build();
    }
}
