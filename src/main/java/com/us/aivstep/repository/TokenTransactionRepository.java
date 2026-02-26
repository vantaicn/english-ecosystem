package com.us.aivstep.repository;

import com.us.aivstep.entity.TokenTransaction;
import com.us.aivstep.enums.payment.TokenTransactionType;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface TokenTransactionRepository extends JpaRepository<TokenTransaction, Integer> {

    Optional<TokenTransaction> findFirstByReceiverIdOrderByCreatedAtDescIdDesc(Long receiverId);

    @Query("SELECT COALESCE(SUM(ABS(t.amount)), 0) FROM TokenTransaction t WHERE t.receiverId = :receiverId AND t.transactionType = :type")
    Long sumAbsAmountByReceiverIdAndTransactionType(@Param("receiverId") Long receiverId, @Param("type") TokenTransactionType type);
}
