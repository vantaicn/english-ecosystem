package com.us.aivstep.service;

import com.us.aivstep.dto.payment.DiamondPackageResponse;
import com.us.aivstep.dto.payment.InitiatePaymentRequest;
import com.us.aivstep.dto.payment.PaymentTransactionResponse;
import com.us.aivstep.dto.payment.PaymentUrlResponse;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface PaymentService {

    /**
     * Get all available diamond packages for purchase.
     *
     * @return list of diamond packages
     */
    List<DiamondPackageResponse> getAvailablePackages();

    /**
     * Initiate a payment transaction.
     *
     * @param request payment initiation request
     * @param userId authenticated user ID
     * @return payment URL to redirect user
     */
    PaymentUrlResponse initiatePayment(InitiatePaymentRequest request, Long userId);

    /**
     * Handle payment callback from gateway (webhook).
     *
     * @param paymentMethod payment method (SEPAY, PAYOS)
     * @param params callback parameters
     * @param signature signature from gateway
     */
    void handlePaymentCallback(String paymentMethod, java.util.Map<String, String> params, String signature);

    /**
     * Get payment transaction history for user.
     *
     * @param userId user ID
     * @param pageable pagination
     * @return page of payment transactions
     */
    Page<PaymentTransactionResponse> getPaymentHistory(Long userId, Pageable pageable);

    /**
     * Get payment transaction by ID.
     *
     * @param transactionId transaction ID
     * @param userId user ID (for authorization)
     * @return payment transaction
     */
    PaymentTransactionResponse getPaymentTransaction(Long transactionId, Long userId);

    /**
     * Reconcile pending transactions (scheduled job).
     * Check pending transactions older than threshold and query gateway status.
     */
    void reconcilePendingTransactions();
}
