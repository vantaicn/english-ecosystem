package com.us.aivstep.repository;

import com.us.aivstep.entity.LearnVocabularyHistory;
import java.util.Date;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface LearnVocabularyHistoryRepository extends JpaRepository<LearnVocabularyHistory, Long> {

    /**
     * Projection: vocabulary id and latest learned_at for list learned vocab.
     */
    interface VocabIdWithLearnedAt {
        Long getVocabularyId();
        Date getLearnedAt();
    }

    @Query(value = "SELECT topic_id AS topicId, COUNT(*) AS learnedCount "
        + "FROM learn_vocabulary_histories l "
        + "JOIN vocabularies v on v.id = l.vocabulary_id "
        + "WHERE learner_id = :learnerId "
        + "GROUP BY topic_id", nativeQuery = true)
    List<VocabularyRepository.TopicLearnedCount> countLearnedByTopic(Long learnerId);

    Optional<LearnVocabularyHistory> findByLearnerIdAndVocabularyId(Long learnerId, Long vocabularyId);

    /**
     * Count distinct vocabularies the learner has history for in the given topic.
     *
     * @param learnerId the learner ID
     * @param topicId   the topic ID
     * @return count of distinct vocabulary IDs
     */
    @Query("SELECT COUNT(DISTINCT h.vocabularyId) FROM LearnVocabularyHistory h "
        + "JOIN Vocabulary v ON v.id = h.vocabularyId "
        + "WHERE h.learnerId = :learnerId AND v.topicId = :topicId")
    long countDistinctByLearnerIdAndTopicId(
        @Param("learnerId") Long learnerId,
        @Param("topicId") Long topicId);

    /**
     * All distinct vocabularies learned by the user, with latest learned_at.
     */
    @Query(value = "SELECT l.vocabulary_id AS vocabularyId, MAX(l.learned_at) AS learnedAt "
        + "FROM learn_vocabulary_histories l WHERE l.learner_id = :learnerId "
        + "GROUP BY l.vocabulary_id ORDER BY learnedAt DESC", nativeQuery = true)
    List<VocabIdWithLearnedAt> findLearnedVocabularyIdsWithLatestLearnedAt(
        @Param("learnerId") Long learnerId);

    /**
     * Distinct vocabularies learned today by the user, with latest learned_at in that day.
     */
    @Query(value = "SELECT l.vocabulary_id AS vocabularyId, MAX(l.learned_at) AS learnedAt "
        + "FROM learn_vocabulary_histories l WHERE l.learner_id = :learnerId "
        + "AND l.learned_at >= :startOfDay AND l.learned_at < :endOfDay "
        + "GROUP BY l.vocabulary_id ORDER BY learnedAt DESC", nativeQuery = true)
    List<VocabIdWithLearnedAt> findLearnedTodayVocabularyIdsWithLatestLearnedAt(
        @Param("learnerId") Long learnerId,
        @Param("startOfDay") Date startOfDay,
        @Param("endOfDay") Date endOfDay);
}
