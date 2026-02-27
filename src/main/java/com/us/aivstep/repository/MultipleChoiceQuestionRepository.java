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
     * Find all questions for a specific part (listening or reading).
     *
     * @param partId the part ID
     * @return List of questions
     */
    @Query("SELECT q FROM MultipleChoiceQuestion q "
            + "WHERE q.partId = :partId "
            + "ORDER BY q.questionNumber")
    List<MultipleChoiceQuestion> findByPartIdOrderByQuestionNumber(@Param("partId") Long partId);
    
    /**
     * Find all questions for a specific listening part.
     */
    @Query("SELECT q FROM MultipleChoiceQuestion q "
            + "WHERE q.partId = :partId AND q.type = 'L' "
            + "ORDER BY q.questionNumber")
    List<MultipleChoiceQuestion> findByListeningPartId(@Param("partId") Long listeningPartId);
    
    /**
     * Find all questions for a specific reading part.
     */
    @Query("SELECT q FROM MultipleChoiceQuestion q "
            + "WHERE q.partId = :partId AND q.type = 'R' "
            + "ORDER BY q.questionNumber")
    List<MultipleChoiceQuestion> findByReadingPartId(@Param("partId") Long readingPartId);
    
    /**
     * Find all questions by type.
     */
    List<MultipleChoiceQuestion> findByType(EMcqType type);
    
    /**
     * Find all questions by type with pagination.
     */
    Page<MultipleChoiceQuestion> findByType(EMcqType type, Pageable pageable);
    
    /**
     * Find all questions by part ID with pagination.
     */
    @Query("SELECT q FROM MultipleChoiceQuestion q "
            + "WHERE q.partId = :partId "
            + "ORDER BY q.questionNumber")
    Page<MultipleChoiceQuestion> findByPartId(@Param("partId") Long partId, Pageable pageable);
    
    /**
     * Find all questions by part ID and type with pagination.
     */
    @Query("SELECT q FROM MultipleChoiceQuestion q "
            + "WHERE q.partId = :partId AND q.type = :type "
            + "ORDER BY q.questionNumber")
    Page<MultipleChoiceQuestion> findByPartIdAndType(
            @Param("partId") Long partId, @Param("type") EMcqType type, Pageable pageable);
    
    /**
     * Count questions for a specific part.
     */
    Long countByPartId(Long partId);
    
    /**
     * Count questions for a listening part.
     */
    @Query("SELECT COUNT(q) FROM MultipleChoiceQuestion q WHERE q.partId = :partId AND q.type = 'L'")
    Long countByListeningPartId(@Param("partId") Long listeningPartId);
    
    /**
     * Count questions for a reading part.
     */
    @Query("SELECT COUNT(q) FROM MultipleChoiceQuestion q WHERE q.partId = :partId AND q.type = 'R'")
    Long countByReadingPartId(@Param("partId") Long readingPartId);
}
