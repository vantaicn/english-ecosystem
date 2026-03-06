package com.us.aivstep.dto.feature;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * Request DTO for updating the price (token_demand) of a plus feature.
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class UpdateFeaturePriceRequest {

    @NotBlank(message = "Feature code is required")
    private String code;

    @NotNull(message = "Token demand is required")
    @Min(value = 0, message = "Token demand must be >= 0")
    private Integer tokenDemand;
}
