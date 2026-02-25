package com.us.aivstep.dto.payment;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.PaymentTransaction;
import com.us.aivstep.enums.payment.PaymentStatus;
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
public class PaymentHistoryItemResponse {

    private Integer id;
    private Long userId;

    @JsonProperty("transaction_reference")
    private String transactionReference;

    private BigDecimal amount;
    private String currency;
    private Integer tokenAmount;
    private PaymentStatus status;

    @JsonProperty("payment_method")
    private String paymentMethod;

    @JsonProperty("gateway_transaction_id")
    private String gatewayTransactionId;

    @JsonProperty("created_at")
    private Instant createdAt;

    @JsonProperty("completed_at")
    private Instant completedAt;

    public static PaymentHistoryItemResponse fromEntity(PaymentTransaction pt) {
        return PaymentHistoryItemResponse.builder()
            .id(pt.getId())
            .userId(pt.getUserId())
            .transactionReference(pt.getTransactionReference())
            .amount(pt.getAmount())
            .currency(pt.getCurrency() != null ? pt.getCurrency().name() : null)
            .tokenAmount(pt.getTokenAmount())
            .status(pt.getStatus())
            .paymentMethod(pt.getPaymentMethod())
            .gatewayTransactionId(pt.getGatewayTransactionId())
            .createdAt(pt.getCreatedAt())
            .completedAt(pt.getCompletedAt())
            .build();
    }
}
