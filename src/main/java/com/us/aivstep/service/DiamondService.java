package com.us.aivstep.service;

import com.us.aivstep.dto.payment.DiamondBalanceResponse;
import com.us.aivstep.dto.payment.DiamondTransactionResponse;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface DiamondService {

    /**
     * Get diamond balance and statistics for user.
     *
     * @param userId user ID
     * @return diamond balance response
     */
    DiamondBalanceResponse getDiamondBalance(Long userId);

    /**
     * Add diamonds to user account (from payment).
     *
     * @param userId user ID
     * @param amount diamond amount to add
     * @param ruleCode definition rule code
     * @param paymentTransactionId related payment transaction ID
     * @return updated balance
     */
    Integer addDiamonds(Long userId, Integer amount, String ruleCode, Long paymentTransactionId);

    /**
     * Deduct diamonds from user account (for using features).
     *
     * @param userId user ID
     * @param amount diamond amount to deduct
     * @param ruleCode definition rule code
     * @return updated balance
     * @throws RuntimeException if insufficient diamonds
     */
    Integer deductDiamonds(Long userId, Integer amount, String ruleCode);

    /**
     * Get diamond transaction history for user.
     *
     * @param userId user ID
     * @param pageable pagination
     * @return page of diamond transactions
     */
    Page<DiamondTransactionResponse> getDiamondHistory(Long userId, Pageable pageable);

    /**
     * Check if user has sufficient diamonds.
     *
     * @param userId user ID
     * @param requiredAmount required diamond amount
     * @return true if user has enough diamonds
     */
    boolean hasSufficientDiamonds(Long userId, Integer requiredAmount);
}
