package com.us.aivstep.repository;

import com.us.aivstep.entity.MultipleChoiceQuestion;
import com.us.aivstep.enums.vstep.EMcqType;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Repository interface for MultipleChoiceQuestion entity operations.
 */
@Repository
public interface MultipleChoiceQuestionRepository extends JpaRepository<MultipleChoiceQuestion, Long> {
    
    /**
     * Find all questions for a specific listening part.
     *
     * @param listeningPartId the listening part ID
     * @return List of questions
     */
    @Query("SELECT q FROM MultipleChoiceQuestion q "
            + "WHERE q.listeningPart.id = :partId AND q.type = 'L' "
            + "ORDER BY q.questionNumber")
    List<MultipleChoiceQuestion> findByListeningPartId(@Param("partId") Long listeningPartId);
    
    /**
     * Find all questions for a specific reading part.
     *
     * @param readingPartId the reading part ID
     * @return List of questions
     */
    @Query("SELECT q FROM MultipleChoiceQuestion q "
            + "WHERE q.readingPart.id = :partId AND q.type = 'R' "
            + "ORDER BY q.questionNumber")
    List<MultipleChoiceQuestion> findByReadingPartId(@Param("partId") Long readingPartId);
    
    /**
     * Find all questions by type.
     *
     * @param type the question type (L or R)
     * @return List of questions
     */
    List<MultipleChoiceQuestion> findByType(EMcqType type);
    
    /**
     * Find all questions by type with pagination.
     *
     * @param type the question type (L or R)
     * @param pageable pagination information
     * @return Page of questions
     */
    Page<MultipleChoiceQuestion> findByType(EMcqType type, Pageable pageable);
    
    /**
     * Find all questions by part ID with pagination.
     * Works for both listening and reading parts.
     *
     * @param partId the part ID
     * @param pageable pagination information
     * @return Page of questions
     */
    @Query("SELECT q FROM MultipleChoiceQuestion q "
            + "WHERE (q.listeningPart.id = :partId OR q.readingPart.id = :partId) "
            + "ORDER BY q.questionNumber")
    Page<MultipleChoiceQuestion> findByPartId(@Param("partId") Long partId, Pageable pageable);
    
    /**
     * Find all questions by part ID and type with pagination.
     *
     * @param partId the part ID
     * @param type the question type
     * @param pageable pagination information
     * @return Page of questions
     */
    @Query("SELECT q FROM MultipleChoiceQuestion q "
            + "WHERE (q.listeningPart.id = :partId OR q.readingPart.id = :partId) "
            + "AND q.type = :type "
            + "ORDER BY q.questionNumber")
    Page<MultipleChoiceQuestion> findByPartIdAndType(
            @Param("partId") Long partId, @Param("type") EMcqType type, Pageable pageable);
    
    /**
     * Count questions for a listening part.
     *
     * @param listeningPartId the listening part ID
     * @return count of questions
     */
    @Query("SELECT COUNT(q) FROM MultipleChoiceQuestion q WHERE q.listeningPart.id = :partId AND q.type = 'L'")
    Long countByListeningPartId(@Param("partId") Long listeningPartId);
    
    /**
     * Count questions for a reading part.
     *
     * @param readingPartId the reading part ID
     * @return count of questions
     */
    @Query("SELECT COUNT(q) FROM MultipleChoiceQuestion q WHERE q.readingPart.id = :partId AND q.type = 'R'")
    Long countByReadingPartId(@Param("partId") Long readingPartId);
    
    /**
     * Count all questions for a section (both listening and reading parts).
     *
     * @param sectionId the section ID
     * @return total count of questions
     */
    @Query("SELECT COUNT(q) FROM MultipleChoiceQuestion q "
            + "WHERE (q.listeningPart.section.id = :sectionId OR q.readingPart.section.id = :sectionId)")
    Long countBySectionId(@Param("sectionId") Long sectionId);
}
