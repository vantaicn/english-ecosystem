package com.us.aivstep.repository;

import com.us.aivstep.entity.Grammar;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface GrammarRepository extends JpaRepository<Grammar, Long> {
    Optional<Grammar> findById(Long id);
}
