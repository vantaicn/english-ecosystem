package com.us.aivstep.dto.payment;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.TokenDefinition;
import java.math.BigDecimal;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TokenPackageResponse {

    private Integer id;
    private String code;
    private String description;

    @JsonProperty("token_amount")
    private Integer tokenAmount;

    @JsonProperty("current_price")
    private BigDecimal currentPrice;

    private String currency;
    private String type;

    public static TokenPackageResponse fromEntity(TokenDefinition td) {
        return TokenPackageResponse.builder()
            .id(td.getId())
            .code(td.getCode())
            .description(td.getDescription())
            .tokenAmount(td.getTokenAmount())
            .currentPrice(td.getCurrentPrice())
            .currency(td.getCurrency() != null ? td.getCurrency().name() : null)
            .type(td.getType() != null ? td.getType().name() : null)
            .build();
    }
}
