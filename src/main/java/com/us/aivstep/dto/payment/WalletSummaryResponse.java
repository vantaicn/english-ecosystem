package com.us.aivstep.dto.payment;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.math.BigDecimal;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class WalletSummaryResponse {

    /**
     * Tổng số tiền đã nạp (tổng amount trong payment_transactions where status = SUCCESS).
     */
    @JsonProperty("total_deposited")
    private BigDecimal totalDeposited;

    /**
     * Số token hiện có (balance_after của record cuối cùng trong token_transactions, hoặc 0 nếu chưa có giao dịch).
     */
    @JsonProperty("current_token_balance")
    private Integer currentTokenBalance;

    /**
     * Tổng số token đã sử dụng (tổng |amount| các record có transaction_type = SPENDING).
     */
    @JsonProperty("total_tokens_spent")
    private Integer totalTokensSpent;
}
