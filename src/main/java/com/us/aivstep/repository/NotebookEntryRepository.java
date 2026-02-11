package com.us.aivstep.repository;

import com.us.aivstep.entity.NotebookEntry;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface NotebookEntryRepository extends JpaRepository<NotebookEntry, Long> {

    List<NotebookEntry> findByNotebookIdAndVocabularyIdIsNotNullOrderByCreatedAtDesc(Long notebookId);

    List<NotebookEntry> findByNotebookIdAndGrammarIdIsNotNullOrderByCreatedAtDesc(Long notebookId);

    Optional<NotebookEntry> findByNotebookIdAndVocabularyId(Long notebookId, Long vocabularyId);

    Optional<NotebookEntry> findByNotebookIdAndGrammarId(Long notebookId, Long grammarId);

    boolean existsByNotebookIdAndVocabularyId(Long notebookId, Long vocabularyId);

    /**
     * Check if notebook already has a vocabulary with the same word and part_of_speech (case-insensitive).
     */
    @Query("SELECT COUNT(ne) > 0 FROM NotebookEntry ne JOIN Vocabulary v ON v.id = ne.vocabularyId "
        + "WHERE ne.notebookId = :notebookId AND ne.vocabularyId IS NOT NULL "
        + "AND LOWER(v.word) = LOWER(:word) AND LOWER(v.partOfSpeech) = LOWER(:partOfSpeech)")
    boolean existsByNotebookIdAndVocabularyWordAndPartOfSpeech(
        @Param("notebookId") Long notebookId,
        @Param("word") String word,
        @Param("partOfSpeech") String partOfSpeech);

    boolean existsByNotebookIdAndGrammarId(Long notebookId, Long grammarId);

    /**
     * Check if notebook already has a grammar with the same name (case-insensitive).
     */
    @Query("SELECT COUNT(ne) > 0 FROM NotebookEntry ne JOIN Grammar g ON g.id = ne.grammarId "
        + "WHERE ne.notebookId = :notebookId AND ne.grammarId IS NOT NULL "
        + "AND LOWER(g.name) = LOWER(:name)")
    boolean existsByNotebookIdAndGrammarName(
        @Param("notebookId") Long notebookId,
        @Param("name") String name);

    @Query("SELECT ne FROM NotebookEntry ne WHERE ne.notebookId = :notebookId AND ne.vocabularyId = :vocabularyId")
    Optional<NotebookEntry> findVocabularyEntry(
        @Param("notebookId") Long notebookId,
        @Param("vocabularyId") Long vocabularyId);

    @Query("SELECT ne FROM NotebookEntry ne WHERE ne.notebookId = :notebookId AND ne.grammarId = :grammarId")
    Optional<NotebookEntry> findGrammarEntry(
        @Param("notebookId") Long notebookId,
        @Param("grammarId") Long grammarId);
}
