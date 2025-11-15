package com.us.aivstep.repository;

import com.us.aivstep.entity.FlyerSpeakingPart;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Repository for FlyerSpeakingPart entity.
 */
@Repository
public interface FlyerSpeakingPartRepository extends JpaRepository<FlyerSpeakingPart, Long> {
    
    /**
     * Find all speaking parts belonging to a specific section.
     */
    List<FlyerSpeakingPart> findBySectionId(Long sectionId);
    
    /**
     * Count speaking parts by section ID.
     */
    Long countBySectionId(Long sectionId);
}
