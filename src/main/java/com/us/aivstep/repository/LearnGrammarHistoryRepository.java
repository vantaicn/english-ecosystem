package com.us.aivstep.repository;

import com.us.aivstep.entity.LearnGrammarHistory;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface LearnGrammarHistoryRepository extends JpaRepository<LearnGrammarHistory, Long> {

    Optional<LearnGrammarHistory> findByLearnerIdAndGrammarId(Long learnerId, Long grammarId);
}


