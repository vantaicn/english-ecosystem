package com.us.aivstep.repository;

import com.us.aivstep.entity.VocabularyExerciseHistory;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface VocabularyExerciseHistoryRepository extends JpaRepository<VocabularyExerciseHistory, Long> {

    /**
     * Find existing history by learner and exercise.
     *
     * @param learnerId               the learner ID
     * @param vocabularyExerciseId the vocabulary exercise ID
     * @return optional history if exists
     */
    java.util.Optional<VocabularyExerciseHistory> findByLearnerIdAndVocabularyExerciseId(
        Long learnerId,
        Long vocabularyExerciseId
    );

    /**
     * Find all exercise histories for a specific topic by learner.
     *
     * @param learnerId the learner ID
     * @param topicId   the topic ID
     * @return list of exercise histories
     */
    @Query("SELECT h FROM VocabularyExerciseHistory h "
        + "JOIN VocabularyExercise e ON h.vocabularyExerciseId = e.id "
        + "WHERE h.learnerId = :learnerId AND e.topicId = :topicId")
    List<VocabularyExerciseHistory> findByLearnerIdAndTopicId(
        @Param("learnerId") Long learnerId,
        @Param("topicId") Long topicId
    );

    /**
     * Count correct answers for a specific topic by learner.
     *
     * @param learnerId the learner ID
     * @param topicId   the topic ID
     * @return count of correct answers
     */
    @Query("SELECT COUNT(h) FROM VocabularyExerciseHistory h "
        + "JOIN VocabularyExercise e ON h.vocabularyExerciseId = e.id "
        + "WHERE h.learnerId = :learnerId AND e.topicId = :topicId "
        + "AND h.userAnswer = e.answer")
    Long countCorrectAnswersByLearnerIdAndTopicId(
        @Param("learnerId") Long learnerId,
        @Param("topicId") Long topicId
    );
}
