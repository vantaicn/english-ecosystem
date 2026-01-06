package com.us.aivstep.dto.payment;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.DiamondDefinition;
import java.math.BigDecimal;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DiamondPackageResponse {
    
    @JsonProperty("rule_code")
    private String ruleCode;
    
    private String description;
    
    @JsonProperty("diamond_amount")
    private Integer diamondAmount;
    
    private BigDecimal price;
    
    private String currency;

    public static DiamondPackageResponse fromEntity(DiamondDefinition definition) {
        return DiamondPackageResponse.builder()
            .ruleCode(definition.getRuleCode())
            .description(definition.getDescription())
            .diamondAmount(definition.getDiamondAmount())
            .price(definition.getPrice())
            .currency(definition.getCurrency() != null ? definition.getCurrency().toString() : null)
            .build();
    }
}
