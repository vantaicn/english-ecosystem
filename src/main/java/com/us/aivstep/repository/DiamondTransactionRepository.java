package com.us.aivstep.repository;

import com.us.aivstep.entity.DiamondTransaction;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface DiamondTransactionRepository extends JpaRepository<DiamondTransaction, Integer> {

    Optional<DiamondTransaction> findFirstByUserIdOrderByCreatedAtDescIdDesc(Long userId);
}
