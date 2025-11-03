package com.us.aivstep.repository;

import com.us.aivstep.entity.LearnVocabularyHistory;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface LearnVocabularyHistoryRepository extends JpaRepository<LearnVocabularyHistory, Long> {

    @Query(value = "SELECT topic_id AS topicId, COUNT(*) AS learnedCount "
        + "FROM learn_vocabulary_histories l "
        + "JOIN vocabularies v on v.id = l.vocabulary_id "
        + "WHERE learner_id = :learnerId "
        + "GROUP BY topic_id", nativeQuery = true)
    List<VocabularyRepository.TopicLearnedCount> countLearnedByTopic(Long learnerId);

    Optional<LearnVocabularyHistory> findByLearnerIdAndVocabularyId(Long learnerId, Long vocabularyId);
}
