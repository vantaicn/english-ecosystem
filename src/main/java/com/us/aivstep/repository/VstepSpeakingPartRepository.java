package com.us.aivstep.repository;

import com.us.aivstep.entity.VstepSpeakingPart;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Repository interface for VstepSpeakingPart entity operations.
 */
@Repository
public interface VstepSpeakingPartRepository extends JpaRepository<VstepSpeakingPart, Long> {
    
    /**
     * Find all speaking parts belonging to a section.
     *
     * @param sectionId the section ID
     * @return List of speaking parts
     */
    List<VstepSpeakingPart> findBySectionId(Long sectionId);
    
    /**
     * Find all speaking parts belonging to a section with pagination.
     *
     * @param sectionId the section ID
     * @param pageable pagination information
     * @return Page of speaking parts
     */
    Page<VstepSpeakingPart> findBySectionId(Long sectionId, Pageable pageable);
    
    /**
     * Count speaking parts for a section.
     *
     * @param sectionId the section ID
     * @return count of speaking parts
     */
    @Query("SELECT COUNT(sp) FROM VstepSpeakingPart sp WHERE sp.section.id = :sectionId")
    Long countBySectionId(@Param("sectionId") Long sectionId);
}
