package com.us.aivstep.repository;

import com.us.aivstep.entity.PaymentTransaction;
import com.us.aivstep.enums.payment.PaymentStatus;
import java.time.Instant;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface PaymentTransactionRepository extends JpaRepository<PaymentTransaction, Long> {

    /**
     * Find payment transaction by unique transaction reference.
     *
     * @param transactionReference the unique transaction reference
     * @return optional payment transaction
     */
    Optional<PaymentTransaction> findByTransactionReference(String transactionReference);

    /**
     * Find payment transaction by gateway transaction ID and payment method.
     *
     * @param gatewayTransactionId the gateway transaction ID
     * @param paymentMethod the payment method
     * @return optional payment transaction
     */
    Optional<PaymentTransaction> findByGatewayTransactionIdAndPaymentMethod(
        String gatewayTransactionId, 
        String paymentMethod
    );

    /**
     * Find all payment transactions for a user with pagination.
     *
     * @param userId the user ID
     * @param pageable pagination information
     * @return page of payment transactions
     */
    Page<PaymentTransaction> findByUserId(Long userId, Pageable pageable);

    /**
     * Find all payment transactions for a user by status.
     *
     * @param userId the user ID
     * @param status the payment status
     * @param pageable pagination information
     * @return page of payment transactions
     */
    Page<PaymentTransaction> findByUserIdAndStatus(Long userId, PaymentStatus status, Pageable pageable);

    /**
     * Find pending transactions older than specified time for reconciliation.
     *
     * @param status the payment status (PENDING)
     * @param createdBefore timestamp to compare
     * @return list of pending transactions
     */
    @Query("SELECT pt FROM PaymentTransaction pt WHERE pt.status = :status AND pt.createdAt < :createdBefore")
    List<PaymentTransaction> findPendingTransactionsOlderThan(
        @Param("status") PaymentStatus status,
        @Param("createdBefore") Instant createdBefore
    );
}
