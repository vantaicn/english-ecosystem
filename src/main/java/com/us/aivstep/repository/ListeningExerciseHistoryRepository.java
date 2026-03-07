package com.us.aivstep.repository;

import com.us.aivstep.entity.ListeningExerciseHistory;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface ListeningExerciseHistoryRepository extends JpaRepository<ListeningExerciseHistory, Long> {

    /**
     * Find existing history by learner and exercise.
     *
     * @param learnerId           the learner ID
     * @param listeningExerciseId the listening exercise ID
     * @return optional history if exists
     */
    java.util.Optional<ListeningExerciseHistory> findByLearnerIdAndListeningExerciseId(
        Long learnerId,
        Long listeningExerciseId
    );

    /**
     * Find all exercise histories for a specific topic by learner.
     *
     * @param learnerId the learner ID
     * @param topicId   the topic ID
     * @return list of exercise histories
     */
    @Query("SELECT h FROM ListeningExerciseHistory h "
        + "JOIN ListeningExercise e ON h.listeningExerciseId = e.id "
        + "WHERE h.learnerId = :learnerId AND e.topicId = :topicId")
    List<ListeningExerciseHistory> findByLearnerIdAndTopicId(
        @Param("learnerId") Long learnerId,
        @Param("topicId") Long topicId
    );

    /**
     * Count correct answers for a specific topic by learner.
     * Correct = user answer matches transcript (trim + case-insensitive), consistent with submit grading.
     *
     * @param learnerId the learner ID
     * @param topicId   the topic ID
     * @return count of correct answers
     */
    @Query(value = "SELECT COUNT(*) FROM listening_exercise_histories h "
        + "JOIN listening_exercises e ON h.listening_exercise_id = e.id "
        + "WHERE h.learner_id = :learnerId AND e.topic_id = :topicId "
        + "AND LOWER(TRIM(COALESCE(h.user_answer, ''))) = LOWER(TRIM(COALESCE(e.transcript, '')))",
        nativeQuery = true)
    Long countCorrectAnswersByLearnerIdAndTopicId(
        @Param("learnerId") Long learnerId,
        @Param("topicId") Long topicId
    );
}

