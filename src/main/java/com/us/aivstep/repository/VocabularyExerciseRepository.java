package com.us.aivstep.repository;

import com.us.aivstep.entity.VocabularyExercise;
import com.us.aivstep.enums.exercise.VocabularyExerciseType;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface VocabularyExerciseRepository extends JpaRepository<VocabularyExercise, Long> {
    
    /**
     * Find all vocabulary exercises by topic ID with pagination.
     *
     * @param topicId  the topic ID
     * @param pageable pagination information
     * @return page of vocabulary exercises
     */
    Page<VocabularyExercise> findByTopicId(Long topicId, Pageable pageable);

    /**
     * Find all vocabulary exercises by topic ID and question type with pagination.
     *
     * @param topicId      the topic ID
     * @param questionType the question type
     * @param pageable     pagination information
     * @return page of vocabulary exercises
     */
    Page<VocabularyExercise> findByTopicIdAndQuestionType(
        Long topicId,
        VocabularyExerciseType questionType,
        Pageable pageable);

    /**
     * Find all vocabulary exercises by topic ID with priority sorting:
     * 1. Exercises not done yet (no history)
     * 2. Exercises done longest ago (oldest learnedAt)
     * 3. Sort by id for exercises not done
     *
     * @param topicId  the topic ID
     * @param learnerId the learner ID
     * @param pageable pagination information
     * @return page of vocabulary exercises sorted by priority
     */
    @Query("SELECT e FROM VocabularyExercise e "
        + "LEFT JOIN VocabularyExerciseHistory h ON e.id = h.vocabularyExerciseId AND h.learnerId = :learnerId "
        + "WHERE e.topicId = :topicId "
        + "ORDER BY CASE WHEN h.learnedAt IS NULL THEN 0 ELSE 1 END ASC, "
        + "h.learnedAt ASC, e.id ASC")
    Page<VocabularyExercise> findByTopicIdWithPriority(@Param("topicId") Long topicId,
        @Param("learnerId") Long learnerId, Pageable pageable);

    /**
     * Find all vocabulary exercises by topic ID and question type with priority sorting:
     * 1. Exercises not done yet (no history)
     * 2. Exercises done longest ago (oldest learnedAt)
     * 3. Sort by id for exercises not done
     *
     * @param topicId      the topic ID
     * @param questionType the question type
     * @param learnerId    the learner ID
     * @param pageable     pagination information
     * @return page of vocabulary exercises sorted by priority
     */
    @Query("SELECT e FROM VocabularyExercise e "
        + "LEFT JOIN VocabularyExerciseHistory h ON e.id = h.vocabularyExerciseId AND h.learnerId = :learnerId "
        + "WHERE e.topicId = :topicId AND e.questionType = :questionType "
        + "ORDER BY CASE WHEN h.learnedAt IS NULL THEN 0 ELSE 1 END ASC, "
        + "h.learnedAt ASC, e.id ASC")
    Page<VocabularyExercise> findByTopicIdAndQuestionTypeWithPriority(@Param("topicId") Long topicId,
        @Param("questionType") VocabularyExerciseType questionType, @Param("learnerId") Long learnerId,
        Pageable pageable);
}
