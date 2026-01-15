package com.us.aivstep.repository;

import com.us.aivstep.entity.UserFlyerPartAnswer;
import com.us.aivstep.enums.flyer.EFlyerSkill;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Repository for UserFlyerPartAnswer entity.
 */
@Repository
public interface UserFlyerPartAnswerRepository extends JpaRepository<UserFlyerPartAnswer, Long> {
    
    /**
     * Find all answers for a section history.
     */
    List<UserFlyerPartAnswer> findBySectionHistoryId(Long sectionHistoryId);
    
    /**
     * Find answers for a section history by type (skill).
     */
    List<UserFlyerPartAnswer> findBySectionHistoryIdAndType(
            Long sectionHistoryId, EFlyerSkill type);
    
    /**
     * Delete all answers for a section history.
     */
    void deleteBySectionHistoryId(Long sectionHistoryId);
}
