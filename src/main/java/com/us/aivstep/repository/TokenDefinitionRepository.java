package com.us.aivstep.repository;

import com.us.aivstep.entity.TokenDefinition;
import com.us.aivstep.enums.payment.TokenDefinitionType;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface TokenDefinitionRepository extends JpaRepository<TokenDefinition, Integer> {

    Optional<TokenDefinition> findByCode(String code);

    List<TokenDefinition> findByType(TokenDefinitionType type);

    List<TokenDefinition> findByTypeAndIsActiveTrue(TokenDefinitionType type);
}
