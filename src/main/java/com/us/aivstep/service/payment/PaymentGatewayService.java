package com.us.aivstep.service.payment;

import com.us.aivstep.dto.payment.PaymentUrlResponse;
import com.us.aivstep.entity.PaymentTransaction;
import java.util.Map;

/**
 * Interface for payment gateway integrations.
 * Each payment provider (SePay, PayOS) should implement this interface.
 */
public interface PaymentGatewayService {

    /**
     * Get the payment method name for this gateway.
     *
     * @return payment method name (e.g., "SEPAY", "PAYOS")
     */
    String getPaymentMethod();

    /**
     * Create a payment URL for the user to complete payment.
     *
     * @param transaction the payment transaction
     * @param returnUrl optional return URL after payment
     * @return payment URL response with payment link
     */
    PaymentUrlResponse createPaymentUrl(PaymentTransaction transaction, String returnUrl);

    /**
     * Verify the callback/webhook signature from payment gateway.
     *
     * @param params callback parameters
     * @param signature signature from gateway
     * @return true if signature is valid
     */
    boolean verifySignature(Map<String, String> params, String signature);

    /**
     * Query payment status from gateway (for reconciliation).
     *
     * @param transactionReference our transaction reference
     * @return payment status from gateway
     */
    String queryPaymentStatus(String transactionReference);
}
