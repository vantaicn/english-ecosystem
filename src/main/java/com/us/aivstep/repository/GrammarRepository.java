package com.us.aivstep.repository;

import com.us.aivstep.entity.Grammar;
import java.util.Date;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface GrammarRepository extends JpaRepository<Grammar, Long> {
    Optional<Grammar> findById(Long id);

    interface GrammarWithLearningInfo {
        Long getId();
        String getName();
        String getContent();
        String getExample();
        String getGrammarLabel();
        Date getLearnedAt();
        Date getReviewAt();
    }

    @Query(value = "SELECT g.id, g.name, g.content, g.example, " +
            "CAST(g.grammar_label AS TEXT) AS grammarLabel, " +
            "l.learned_at AS learnedAt, l.review_at AS reviewAt " +
            "FROM grammars g " +
            "LEFT JOIN learn_grammar_histories l ON g.id = l.grammar_id AND l.learner_id = :learnerId " +
            "WHERE (:filter = 'all' OR " +
            "(:filter = 'learned' AND l.id IS NOT NULL) OR " +
            "(:filter = 'not_learned' AND l.id IS NULL)) " +
            "ORDER BY g.id ASC",
            nativeQuery = true)
    Page<GrammarWithLearningInfo> findGrammarsWithLearningInfo(
            @Param("learnerId") Long learnerId,
            @Param("filter") String filter,
            Pageable pageable);
}
