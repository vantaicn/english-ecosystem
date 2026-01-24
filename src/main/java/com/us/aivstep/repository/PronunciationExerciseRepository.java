package com.us.aivstep.repository;

import com.us.aivstep.entity.PronunciationExercise;
import com.us.aivstep.enums.exercise.PronunciationExerciseType;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface PronunciationExerciseRepository extends JpaRepository<PronunciationExercise, Long> {

    /**
     * Find all pronunciation exercises by pronunciation ID with pagination.
     *
     * @param pronunciationId the pronunciation ID
     * @param pageable        pagination information
     * @return page of pronunciation exercises
     */
    Page<PronunciationExercise> findByPronunciationId(Long pronunciationId, Pageable pageable);

    /**
     * Find all pronunciation exercises by pronunciation ID and type with pagination.
     *
     * @param pronunciationId the pronunciation ID
     * @param type            the exercise type
     * @param pageable        pagination information
     * @return page of pronunciation exercises
     */
    Page<PronunciationExercise> findByPronunciationIdAndType(
        Long pronunciationId,
        PronunciationExerciseType type,
        Pageable pageable);

    /**
     * Find all pronunciation exercises by pronunciation ID with priority sorting:
     * 1. Exercises not done yet (no history)
     * 2. Exercises done longest ago (oldest learnedAt)
     * 3. Sort by id for exercises not done
     *
     * @param pronunciationId the pronunciation ID
     * @param learnerId       the learner ID
     * @param pageable        pagination information
     * @return page of pronunciation exercises sorted by priority
     */
    @Query("SELECT e FROM PronunciationExercise e "
        + "LEFT JOIN PronunciationExerciseHistory h ON e.id = h.pronunciationExerciseId AND h.learnerId = :learnerId "
        + "WHERE e.pronunciationId = :pronunciationId "
        + "ORDER BY CASE WHEN h.learnedAt IS NULL THEN 0 ELSE 1 END ASC, "
        + "h.learnedAt ASC, e.id ASC")
    Page<PronunciationExercise> findByPronunciationIdWithPriority(@Param("pronunciationId") Long pronunciationId,
        @Param("learnerId") Long learnerId, Pageable pageable);

    /**
     * Find all pronunciation exercises by pronunciation ID and type with priority sorting:
     * 1. Exercises not done yet (no history)
     * 2. Exercises done longest ago (oldest learnedAt)
     * 3. Sort by id for exercises not done
     *
     * @param pronunciationId the pronunciation ID
     * @param type            the exercise type
     * @param learnerId       the learner ID
     * @param pageable        pagination information
     * @return page of pronunciation exercises sorted by priority
     */
    @Query("SELECT e FROM PronunciationExercise e "
        + "LEFT JOIN PronunciationExerciseHistory h ON e.id = h.pronunciationExerciseId AND h.learnerId = :learnerId "
        + "WHERE e.pronunciationId = :pronunciationId AND e.type = :type "
        + "ORDER BY CASE WHEN h.learnedAt IS NULL THEN 0 ELSE 1 END ASC, "
        + "h.learnedAt ASC, e.id ASC")
    Page<PronunciationExercise> findByPronunciationIdAndTypeWithPriority(@Param("pronunciationId") Long pronunciationId,
        @Param("type") PronunciationExerciseType type, @Param("learnerId") Long learnerId, Pageable pageable);
}

