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

        Date getNextReviewAt();
    }

    @Query(value = "SELECT CAST(level AS TEXT) AS level, topic_id AS topicId, COUNT(*) AS wordCount "
        + "FROM vocabularies GROUP BY level, topic_id", nativeQuery = true)
    List<LevelTopicCount> countWordsByLevelAndTopic();

    @Query(value = "SELECT v.id, v.part_of_speech AS partOfSpeech, v.ipa, v.word, v.meaning, v.definition, v.example, "
        + "CAST(v.level AS TEXT) AS level, CAST(v.label AS TEXT) AS label, v.topic_id AS topicId, "
        + "l.learned_at AS learnedAt, l.next_review_at AS nextReviewAt "
        + "FROM vocabularies v "
        + "LEFT JOIN learn_vocabulary_histories l ON v.id = l.vocabulary_id AND l.learner_id = :learnerId "
        + "WHERE v.topic_id = :topicId AND "
        + "(:level IS NULL OR CAST(v.level AS TEXT) = :level) AND "
        + "(:filter = 'all' OR "
        + "(:filter = 'learned' AND l.id IS NOT NULL) OR "
        + "(:filter = 'not_learned' AND l.id IS NULL)) "
        + "ORDER BY v.id ASC",
        nativeQuery = true)
    Page<VocabularyWithLearningInfo> findVocabulariesWithLearningInfo(
        @Param("learnerId") Long learnerId,
        @Param("topicId") Long topicId,
        @Param("level") String level,
        @Param("filter") String filter,
        Pageable pageable);

    /**
     * Find vocabularies by topic with priority: not learned first, then learned longest ago, then by id.
     */
    @Query("SELECT v FROM Vocabulary v "
        + "LEFT JOIN LearnVocabularyHistory h ON v.id = h.vocabularyId AND h.learnerId = :learnerId "
        + "WHERE v.topicId = :topicId "
        + "ORDER BY CASE WHEN h.learnedAt IS NULL THEN 0 ELSE 1 END ASC, "
        + "h.learnedAt ASC, v.id ASC")
    Page<Vocabulary> findByTopicIdWithPriority(
        @Param("topicId") Long topicId,
        @Param("learnerId") Long learnerId,
        Pageable pageable);

    /**
     * Find vocabularies by topic IDs with priority: not learned first, then learned longest ago, then by id.
     */
    @Query("SELECT v FROM Vocabulary v "
        + "LEFT JOIN LearnVocabularyHistory h ON v.id = h.vocabularyId AND h.learnerId = :learnerId "
        + "WHERE v.topicId IN :topicIds "
        + "ORDER BY CASE WHEN h.learnedAt IS NULL THEN 0 ELSE 1 END ASC, "
        + "h.learnedAt ASC, v.id ASC")
    Page<Vocabulary> findByTopicIdInWithPriority(
        @Param("topicIds") List<Long> topicIds,
        @Param("learnerId") Long learnerId,
        Pageable pageable);

    /**
     * Find random vocabularies by topic, excluding given ID (for MULTIPLE_CHOICE wrong options).
     * Use Pageable to limit (e.g. PageRequest.of(0, 3) for 3 random words).
     */
    @Query(value = "SELECT * FROM vocabularies WHERE topic_id = :topicId AND id != :excludeId "
        + "ORDER BY RANDOM()", nativeQuery = true)
    Page<Vocabulary> findRandomByTopicIdExcludingId(
        @Param("topicId") Long topicId,
        @Param("excludeId") Long excludeId,
        Pageable pageable);

    /**
     * Find vocabularies by topic IDs with random order, optionally excluding given vocabulary IDs
     * (e.g. words in user's notebook). Exclude list can be empty; use excludeEmpty=true to skip filter.
     */
    @Query(value = "SELECT * FROM vocabularies v WHERE v.topic_id IN (:topicIds) "
        + "AND (:excludeEmpty = true OR v.id NOT IN (:excludeIds)) ORDER BY RANDOM()",
        countQuery = "SELECT COUNT(*) FROM vocabularies v WHERE v.topic_id IN (:topicIds) "
            + "AND (:excludeEmpty = true OR v.id NOT IN (:excludeIds))",
        nativeQuery = true)
    Page<Vocabulary> findRandomByTopicIdInExcludingIds(
        @Param("topicIds") List<Long> topicIds,
        @Param("excludeIds") List<Long> excludeIds,
        @Param("excludeEmpty") boolean excludeEmpty,
        Pageable pageable);

    long countByTopicId(Long topicId);

    long countByTopicIdIn(List<Long> topicIds);
}
