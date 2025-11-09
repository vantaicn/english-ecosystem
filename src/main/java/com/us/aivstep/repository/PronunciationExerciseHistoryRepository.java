package com.us.aivstep.repository;

import com.us.aivstep.entity.PronunciationExerciseHistory;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface PronunciationExerciseHistoryRepository extends JpaRepository<PronunciationExerciseHistory, Long> {

    /**
     * Find existing history by learner and exercise.
     *
     * @param learnerId               the learner ID
     * @param pronunciationExerciseId the pronunciation exercise ID
     * @return optional history if exists
     */
    java.util.Optional<PronunciationExerciseHistory> findByLearnerIdAndPronunciationExerciseId(
        Long learnerId,
        Long pronunciationExerciseId
    );

    /**
     * Find all exercise histories for a specific pronunciation by learner.
     *
     * @param learnerId       the learner ID
     * @param pronunciationId the pronunciation ID
     * @return list of exercise histories
     */
    @Query("SELECT h FROM PronunciationExerciseHistory h "
        + "JOIN PronunciationExercise e ON h.pronunciationExerciseId = e.id "
        + "WHERE h.learnerId = :learnerId AND e.pronunciationId = :pronunciationId")
    List<PronunciationExerciseHistory> findByLearnerIdAndPronunciationId(
        @Param("learnerId") Long learnerId,
        @Param("pronunciationId") Long pronunciationId
    );

    /**
     * Count completed exercises for a specific pronunciation by learner.
     *
     * @param learnerId       the learner ID
     * @param pronunciationId the pronunciation ID
     * @return count of completed exercises
     */
    @Query("SELECT COUNT(h) FROM PronunciationExerciseHistory h "
        + "JOIN PronunciationExercise e ON h.pronunciationExerciseId = e.id "
        + "WHERE h.learnerId = :learnerId AND e.pronunciationId = :pronunciationId")
    Long countCompletedByLearnerIdAndPronunciationId(
        @Param("learnerId") Long learnerId,
        @Param("pronunciationId") Long pronunciationId
    );
}

