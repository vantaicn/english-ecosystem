package com.us.aivstep.repository;

import com.us.aivstep.entity.VstepReadingPart;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Repository interface for VstepReadingPart entity operations.
 */
@Repository
public interface VstepReadingPartRepository extends JpaRepository<VstepReadingPart, Long> {
    
    /**
     * Find all reading parts belonging to a section.
     *
     * @param sectionId the section ID
     * @return List of reading parts
     */
    List<VstepReadingPart> findBySectionId(Long sectionId);
    
    /**
     * Find all reading parts belonging to a section with pagination.
     *
     * @param sectionId the section ID
     * @param pageable pagination information
     * @return Page of reading parts
     */
    Page<VstepReadingPart> findBySectionId(Long sectionId, Pageable pageable);
    
    /**
     * Count reading parts for a section.
     *
     * @param sectionId the section ID
     * @return count of reading parts
     */
    @Query("SELECT COUNT(rp) FROM VstepReadingPart rp WHERE rp.section.id = :sectionId")
    Long countBySectionId(@Param("sectionId") Long sectionId);
}
