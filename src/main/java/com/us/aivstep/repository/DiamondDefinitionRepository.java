package com.us.aivstep.repository;

import com.us.aivstep.entity.DiamondDefinition;
import com.us.aivstep.enums.payment.DiamondTransactionType;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface DiamondDefinitionRepository extends JpaRepository<DiamondDefinition, Integer> {

    Optional<DiamondDefinition> findByRuleCode(String ruleCode);

    List<DiamondDefinition> findByTransactionType(DiamondTransactionType transactionType);
}
