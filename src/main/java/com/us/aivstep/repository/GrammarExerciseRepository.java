package com.us.aivstep.repository;

import com.us.aivstep.entity.GrammarExercise;
import com.us.aivstep.enums.exercise.GrammarExerciseType;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface GrammarExerciseRepository extends JpaRepository<GrammarExercise, Long> {

    /**
     * Find all grammar exercises by grammar ID with pagination.
     *
     * @param grammarId the grammar ID
     * @param pageable  pagination information
     * @return page of grammar exercises
     */
    Page<GrammarExercise> findByGrammarId(Long grammarId, Pageable pageable);

    /**
     * Find all grammar exercises by grammar ID and question type with pagination.
     *
     * @param grammarId    the grammar ID
     * @param questionType the question type
     * @param pageable     pagination information
     * @return page of grammar exercises
     */
    Page<GrammarExercise> findByGrammarIdAndQuestionType(
        Long grammarId,
        GrammarExerciseType questionType,
        Pageable pageable);

    /**
     * Find all grammar exercises by grammar ID with priority sorting:
     * 1. Exercises not done yet (no history)
     * 2. Exercises done longest ago (oldest learnedAt)
     * 3. Sort by id for exercises not done
     *
     * @param grammarId the grammar ID
     * @param learnerId the learner ID
     * @param pageable  pagination information
     * @return page of grammar exercises sorted by priority
     */
    @Query("SELECT e FROM GrammarExercise e "
        + "LEFT JOIN GrammarExerciseHistory h ON e.id = h.grammarExerciseId AND h.learnerId = :learnerId "
        + "WHERE e.grammarId = :grammarId "
        + "ORDER BY CASE WHEN h.learnedAt IS NULL THEN 0 ELSE 1 END ASC, "
        + "h.learnedAt ASC, e.id ASC")
    Page<GrammarExercise> findByGrammarIdWithPriority(@Param("grammarId") Long grammarId,
        @Param("learnerId") Long learnerId, Pageable pageable);

    /**
     * Find all grammar exercises by grammar ID and question type with priority sorting:
     * 1. Exercises not done yet (no history)
     * 2. Exercises done longest ago (oldest learnedAt)
     * 3. Sort by id for exercises not done
     *
     * @param grammarId    the grammar ID
     * @param questionType the question type
     * @param learnerId    the learner ID
     * @param pageable     pagination information
     * @return page of grammar exercises sorted by priority
     */
    @Query("SELECT e FROM GrammarExercise e "
        + "LEFT JOIN GrammarExerciseHistory h ON e.id = h.grammarExerciseId AND h.learnerId = :learnerId "
        + "WHERE e.grammarId = :grammarId AND e.questionType = :questionType "
        + "ORDER BY CASE WHEN h.learnedAt IS NULL THEN 0 ELSE 1 END ASC, "
        + "h.learnedAt ASC, e.id ASC")
    Page<GrammarExercise> findByGrammarIdAndQuestionTypeWithPriority(@Param("grammarId") Long grammarId,
        @Param("questionType") GrammarExerciseType questionType, @Param("learnerId") Long learnerId,
        Pageable pageable);
}

