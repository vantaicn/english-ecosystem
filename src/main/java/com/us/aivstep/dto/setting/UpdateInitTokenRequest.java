package com.us.aivstep.dto.setting;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class UpdateInitTokenRequest {
    @NotNull(message = "Init token must not be null")
    @Min(value = 0, message = "Init token must be greater than or equal to 0")
    @JsonProperty("init_token")
    private Integer initToken;
}
