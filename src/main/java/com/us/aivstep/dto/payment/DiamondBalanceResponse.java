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
public class DiamondBalanceResponse {
    
    @JsonProperty("current_balance")
    private Integer currentBalance;
    
    @JsonProperty("total_earned")
    private Integer totalEarned;
    
    @JsonProperty("total_spent")
    private Integer totalSpent;
}
