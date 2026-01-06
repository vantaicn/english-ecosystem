package com.us.aivstep.repository;

import com.us.aivstep.entity.DiamondDefinition;
import com.us.aivstep.enums.payment.DiamondTransactionType;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface DiamondDefinitionRepository extends JpaRepository<DiamondDefinition, Long> {

    /**
     * Find diamond definition by rule code.
     *
     * @param ruleCode the unique rule code
     * @return optional diamond definition
     */
    Optional<DiamondDefinition> findByRuleCode(String ruleCode);

    /**
     * Find all recharge packages (packages that users can buy).
     *
     * @param transactionType the transaction type (RECHARGE)
     * @return list of recharge packages
     */
    List<DiamondDefinition> findByTransactionType(DiamondTransactionType transactionType);
}
