package com.us.aivstep.repository;

import com.us.aivstep.entity.FlyerListeningPart;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Repository for FlyerListeningPart entity.
 */
@Repository
public interface FlyerListeningPartRepository extends JpaRepository<FlyerListeningPart, Long> {
    
    /**
     * Find all listening parts belonging to a specific section.
     */
    List<FlyerListeningPart> findBySectionId(Long sectionId);
    
    /**
     * Count listening parts by section ID.
     */
    Long countBySectionId(Long sectionId);
}
