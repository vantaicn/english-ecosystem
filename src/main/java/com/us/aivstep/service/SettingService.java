package com.us.aivstep.service;

import com.us.aivstep.dto.setting.GatewayPaymentRequest;
import com.us.aivstep.dto.setting.GatewayPaymentResponse;

/**
 * Service interface for system settings management.
 */
public interface SettingService {

    /**
     * Retrieves the current gateway_payment setting.
     *
     * @return GatewayPaymentResponse with sepay and payos flags
     */
    GatewayPaymentResponse getGatewayPayment();

    /**
     * Updates the gateway_payment setting (Admin only).
     *
     * @param request the new gateway_payment config
     * @return updated GatewayPaymentResponse
     */
    GatewayPaymentResponse updateGatewayPayment(GatewayPaymentRequest request);
}
