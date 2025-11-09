package com.us.aivstep.repository;

import com.us.aivstep.entity.GrammarExerciseHistory;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface GrammarExerciseHistoryRepository extends JpaRepository<GrammarExerciseHistory, Long> {
    
    /**
     * Find existing history by learner and exercise.
     *
     * @param learnerId the learner ID
     * @param grammarExerciseId the grammar exercise ID
     * @return optional history if exists
     */
    java.util.Optional<GrammarExerciseHistory> findByLearnerIdAndGrammarExerciseId(
        Long learnerId,
        Long grammarExerciseId
    );
    
    /**
     * Find all exercise histories for a specific grammar by learner.
     *
     * @param learnerId the learner ID
     * @param grammarId the grammar ID
     * @return list of exercise histories
     */
    @Query("SELECT h FROM GrammarExerciseHistory h " +
           "JOIN GrammarExercise e ON h.grammarExerciseId = e.id " +
           "WHERE h.learnerId = :learnerId AND e.grammarId = :grammarId")
    List<GrammarExerciseHistory> findByLearnerIdAndGrammarId(
        @Param("learnerId") Long learnerId,
        @Param("grammarId") Long grammarId
    );
    
    /**
     * Count correct answers for a specific grammar by learner.
     *
     * @param learnerId the learner ID
     * @param grammarId the grammar ID
     * @return count of correct answers
     */
    @Query("SELECT COUNT(h) FROM GrammarExerciseHistory h " +
           "JOIN GrammarExercise e ON h.grammarExerciseId = e.id " +
           "WHERE h.learnerId = :learnerId AND e.grammarId = :grammarId " +
           "AND h.userAnswer = e.answer")
    Long countCorrectAnswersByLearnerIdAndGrammarId(
        @Param("learnerId") Long learnerId,
        @Param("grammarId") Long grammarId
    );
}

