package com.us.aivstep.repository;

import com.us.aivstep.entity.VstepWritingPart;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Repository interface for VstepWritingPart entity operations.
 */
@Repository
public interface VstepWritingPartRepository extends JpaRepository<VstepWritingPart, Long> {
    
    /**
     * Find all writing parts belonging to a section.
     *
     * @param sectionId the section ID
     * @return List of writing parts
     */
    List<VstepWritingPart> findBySectionId(Long sectionId);
    
    /**
     * Find all writing parts belonging to a section with pagination.
     *
     * @param sectionId the section ID
     * @param pageable pagination information
     * @return Page of writing parts
     */
    Page<VstepWritingPart> findBySectionId(Long sectionId, Pageable pageable);
    
    /**
     * Count writing parts for a section.
     *
     * @param sectionId the section ID
     * @return count of writing parts
     */
    @Query("SELECT COUNT(wp) FROM VstepWritingPart wp WHERE wp.section.id = :sectionId")
    Long countBySectionId(@Param("sectionId") Long sectionId);
}
