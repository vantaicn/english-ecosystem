package com.us.aivstep.repository;

import com.us.aivstep.entity.FlyerQuestion;
import com.us.aivstep.enums.flyer.EFlyerQuestionType;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Repository for FlyerQuestion entity.
 */
@Repository
public interface FlyerQuestionRepository extends JpaRepository<FlyerQuestion, Long> {
    
    /**
     * Find all questions by part ID.
     */
    List<FlyerQuestion> findByPartId(Long partId);
    
    /**
     * Find all questions by part ID and type.
     */
    List<FlyerQuestion> findByPartIdAndType(Long partId, EFlyerQuestionType type);
    
    /**
     * Find all questions by type.
     */
    List<FlyerQuestion> findByType(EFlyerQuestionType type);
    
    /**
     * Count questions by part ID.
     */
    Long countByPartId(Long partId);
    
    /**
     * Count questions by section ID (across all parts in the section).
     */
    @Query("SELECT COUNT(q) FROM FlyerQuestion q "
        +
        "WHERE q.partId IN ("
           +
        "  SELECT lp.id FROM FlyerListeningPart lp WHERE lp.section.id = :sectionId"
           +
        "  UNION "
           +
        "  SELECT rp.id FROM FlyerReadingWritingPart rp WHERE rp.section.id = :sectionId"
           +
        "  UNION "
           +
        "  SELECT sp.id FROM FlyerSpeakingPart sp WHERE sp.section.id = :sectionId"
           +
           ")")
    Long countBySectionId(@Param("sectionId") Long sectionId);
}
