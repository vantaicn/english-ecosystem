package com.us.aivstep.repository;

import com.us.aivstep.entity.VstepListeningPart;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Repository interface for VstepListeningPart entity operations.
 */
@Repository
public interface VstepListeningPartRepository extends JpaRepository<VstepListeningPart, Long> {
    
    /**
     * Find all listening parts belonging to a section.
     *
     * @param sectionId the section ID
     * @return List of listening parts
     */
    List<VstepListeningPart> findBySectionId(Long sectionId);
    
    /**
     * Find all listening parts belonging to a section with pagination.
     *
     * @param sectionId the section ID
     * @param pageable pagination information
     * @return Page of listening parts
     */
    Page<VstepListeningPart> findBySectionId(Long sectionId, Pageable pageable);
    
    /**
     * Count listening parts for a section.
     *
     * @param sectionId the section ID
     * @return count of listening parts
     */
    @Query("SELECT COUNT(lp) FROM VstepListeningPart lp WHERE lp.section.id = :sectionId")
    Long countBySectionId(@Param("sectionId") Long sectionId);
}
