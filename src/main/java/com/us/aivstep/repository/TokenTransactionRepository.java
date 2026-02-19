package com.us.aivstep.repository;

import com.us.aivstep.entity.TokenTransaction;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface TokenTransactionRepository extends JpaRepository<TokenTransaction, Integer> {

    Optional<TokenTransaction> findFirstByReceiverIdOrderByCreatedAtDescIdDesc(Long receiverId);
}
