package com.us.aivstep.dto.setting;

import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * DTO for updating gateway_payment setting.
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class GatewayPaymentRequest {

    @NotNull(message = "sepay must not be null")
    private Boolean sepay;

    @NotNull(message = "payos must not be null")
    private Boolean payos;
}
