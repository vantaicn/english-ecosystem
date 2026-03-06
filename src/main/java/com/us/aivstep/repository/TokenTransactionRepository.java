package com.us.aivstep.repository;

import com.us.aivstep.entity.TokenTransaction;
import com.us.aivstep.enums.payment.TokenTransactionType;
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
public interface TokenTransactionRepository extends JpaRepository<TokenTransaction, Integer> {

    Optional<TokenTransaction> findFirstByReceiverIdOrderByCreatedAtDescIdDesc(Long receiverId);

    @Query("SELECT COALESCE(SUM(ABS(t.amount)), 0) FROM TokenTransaction t WHERE t.receiverId = :receiverId AND t.transactionType = :type")
    Long sumAbsAmountByReceiverIdAndTransactionType(@Param("receiverId") Long receiverId, @Param("type") TokenTransactionType type);

    /**
     * Per-feature token usage: returns [featureCode, totalTokensUsed] pairs for USE transactions.
     */
    @Query("SELECT t.featureCode, COALESCE(SUM(ABS(t.amount)), 0) " +
           "FROM TokenTransaction t " +
           "WHERE t.receiverId = :receiverId AND t.transactionType = 'GIVE' AND t.featureCode IS NOT NULL " +
           "GROUP BY t.featureCode " +
           "ORDER BY SUM(ABS(t.amount)) DESC")
    List<Object[]> sumTokenUsageByFeature(@Param("receiverId") Long receiverId);

    /**
     * Paginated USE transaction history for a user.
     */
    Page<TokenTransaction> findByReceiverIdAndTransactionTypeOrderByCreatedAtDesc(
        Long receiverId, TokenTransactionType transactionType, Pageable pageable);

    /**
     * Per-feature token usage within a time range.
     */
    @Query("SELECT t.featureCode, COALESCE(SUM(ABS(t.amount)), 0) " +
           "FROM TokenTransaction t " +
           "WHERE t.receiverId = :receiverId AND t.transactionType = 'GIVE' AND t.featureCode IS NOT NULL " +
           "AND t.createdAt >= :from AND t.createdAt <= :to " +
           "GROUP BY t.featureCode " +
           "ORDER BY SUM(ABS(t.amount)) DESC")
    List<Object[]> sumTokenUsageByFeatureBetween(@Param("receiverId") Long receiverId,
                                                 @Param("from") Instant from,
                                                 @Param("to") Instant to);

    /**
     * Total abs amount by type within a time range.
     */
    @Query("SELECT COALESCE(SUM(ABS(t.amount)), 0) FROM TokenTransaction t " +
           "WHERE t.receiverId = :receiverId AND t.transactionType = :type " +
           "AND t.createdAt >= :from AND t.createdAt <= :to")
    Long sumAbsAmountByReceiverIdAndTypeBetween(@Param("receiverId") Long receiverId,
                                                @Param("type") TokenTransactionType type,
                                                @Param("from") Instant from,
                                                @Param("to") Instant to);
}
