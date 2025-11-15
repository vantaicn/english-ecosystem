package com.us.aivstep.repository;

import com.us.aivstep.entity.FlyerReadingWritingPart;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Repository for FlyerReadingWritingPart entity.
 */
@Repository
public interface FlyerReadingWritingPartRepository extends JpaRepository<FlyerReadingWritingPart, Long> {
    
    /**
     * Find all reading & writing parts belonging to a specific section.
     */
    List<FlyerReadingWritingPart> findBySectionId(Long sectionId);
    
    /**
     * Count reading & writing parts by section ID.
     */
    Long countBySectionId(Long sectionId);
}
