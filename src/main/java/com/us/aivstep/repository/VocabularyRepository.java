package com.us.aivstep.repository;

import com.us.aivstep.entity.Vocabulary;
import java.util.Date;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface VocabularyRepository extends JpaRepository<Vocabulary, Long> {
    Optional<Vocabulary> findById(Long id);

    interface LevelTopicCount {
        String getLevel();

        Long getTopicId();

        Long getWordCount();
    }

    interface TopicLearnedCount {
        Long getTopicId();

        Long getLearnedCount();
    }

    interface VocabularyWithLearningInfo {
        Long getId();
        String getPartOfSpeech();
        String getIpa();
        String getWord();
        String getMeaning();
        String getDefinition();
        String getExample();
        String getLevel();
        String getLabel();
        Long getTopicId();
        Date getLearnedAt();
        Date getReviewAt();
    }

    @Query(value = "SELECT CAST(level AS TEXT) AS level, topic_id AS topicId, COUNT(*) AS wordCount FROM vocabularies GROUP BY level, topic_id", nativeQuery = true)
    List<LevelTopicCount> countWordsByLevelAndTopic();

    @Query(value = "SELECT v.id, v.part_of_speech AS partOfSpeech, v.ipa, v.word, v.meaning, v.definition, v.example, " +
            "CAST(v.level AS TEXT) AS level, CAST(v.label AS TEXT) AS label, v.topic_id AS topicId, " +
            "l.learned_at AS learnedAt, l.review_at AS reviewAt " +
            "FROM vocabularies v " +
            "LEFT JOIN learn_vocabulary_histories l ON v.id = l.vocabulary_id AND l.learner_id = :learnerId " +
            "WHERE v.topic_id = :topicId AND " +
            "(:level IS NULL OR CAST(v.level AS TEXT) = :level) AND " +
            "(:filter = 'all' OR " +
            "(:filter = 'learned' AND l.id IS NOT NULL) OR " +
            "(:filter = 'not_learned' AND l.id IS NULL)) " +
            "ORDER BY v.id ASC",
            nativeQuery = true)
    Page<VocabularyWithLearningInfo> findVocabulariesWithLearningInfo(
            @Param("learnerId") Long learnerId,
            @Param("topicId") Long topicId,
            @Param("level") String level,
            @Param("filter") String filter,
            Pageable pageable);
}
