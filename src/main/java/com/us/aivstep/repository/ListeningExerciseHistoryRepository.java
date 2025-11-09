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
     * @param learnerId the learner ID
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
     * @param topicId the topic ID
     * @return list of exercise histories
     */
    @Query("SELECT h FROM ListeningExerciseHistory h " +
           "JOIN ListeningExercise e ON h.listeningExerciseId = e.id " +
           "WHERE h.learnerId = :learnerId AND e.topicId = :topicId")
    List<ListeningExerciseHistory> findByLearnerIdAndTopicId(
        @Param("learnerId") Long learnerId,
        @Param("topicId") Long topicId
    );
    
    /**
     * Count correct answers for a specific topic by learner.
     *
     * @param learnerId the learner ID
     * @param topicId the topic ID
     * @return count of correct answers
     */
    @Query("SELECT COUNT(h) FROM ListeningExerciseHistory h " +
           "JOIN ListeningExercise e ON h.listeningExerciseId = e.id " +
           "WHERE h.learnerId = :learnerId AND e.topicId = :topicId " +
           "AND h.userAnswer = e.answer")
    Long countCorrectAnswersByLearnerIdAndTopicId(
        @Param("learnerId") Long learnerId,
        @Param("topicId") Long topicId
    );
}

