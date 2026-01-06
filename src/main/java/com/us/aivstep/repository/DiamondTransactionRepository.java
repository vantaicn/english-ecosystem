package com.us.aivstep.repository;

import com.us.aivstep.entity.DiamondTransaction;
import com.us.aivstep.enums.payment.DiamondTransactionType;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface DiamondTransactionRepository extends JpaRepository<DiamondTransaction, Long> {

    /**
     * Find all diamond transactions for a user with pagination.
     *
     * @param userId the user ID
     * @param pageable pagination information
     * @return page of diamond transactions
     */
    Page<DiamondTransaction> findByUserId(Long userId, Pageable pageable);

    /**
     * Find diamond transactions by user and transaction type.
     *
     * @param userId the user ID
     * @param transactionType the transaction type
     * @param pageable pagination information
     * @return page of diamond transactions
     */
    Page<DiamondTransaction> findByUserIdAndTransactionType(
        Long userId, 
        DiamondTransactionType transactionType, 
        Pageable pageable
    );

    /**
     * Get total diamonds earned by user (RECHARGE + REWARD).
     *
     * @param userId the user ID
     * @return total diamonds earned
     */
    @Query("SELECT COALESCE(SUM(dt.amount), 0) FROM DiamondTransaction dt "
           + "WHERE dt.userId = :userId AND dt.transactionType IN ('RECHARGE', 'REWARD') "
           + "AND dt.amount > 0")
    Integer getTotalDiamondsEarnedByUser(@Param("userId") Long userId);

    /**
     * Get total diamonds spent by user (COST).
     *
     * @param userId the user ID
     * @return total diamonds spent (positive number)
     */
    @Query("SELECT COALESCE(SUM(ABS(dt.amount)), 0) FROM DiamondTransaction dt "
           + "WHERE dt.userId = :userId AND dt.transactionType = 'COST' "
           + "AND dt.amount < 0")
    Integer getTotalDiamondsSpentByUser(@Param("userId") Long userId);
}
