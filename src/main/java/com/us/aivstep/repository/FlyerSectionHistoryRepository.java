package com.us.aivstep.repository;

import com.us.aivstep.entity.FlyerSectionHistory;
import com.us.aivstep.enums.vstep.ETestStatus;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Repository for FlyerSectionHistory entity.
 */
@Repository
public interface FlyerSectionHistoryRepository extends JpaRepository<FlyerSectionHistory, Long> {
    
    /**
     * Find section histories by user ID.
     */
    List<FlyerSectionHistory> findByUserId(Long userId);
    
    /**
     * Find section histories by user ID with pagination.
     */
    Page<FlyerSectionHistory> findByUserIdOrderByStartTimeDesc(Long userId, Pageable pageable);
    
    /**
     * Find section histories by user ID and section ID.
     */
    Page<FlyerSectionHistory> findByUserIdAndSectionIdOrderByStartTimeDesc(
            Long userId, Long sectionId, Pageable pageable);
    
    /**
     * Find section histories by full test history ID.
     */
    List<FlyerSectionHistory> findByFullTestHistoryId(Long fullTestHistoryId);
    
    /**
     * Find section histories by full test history ID and status.
     */
    List<FlyerSectionHistory> findByFullTestHistoryIdAndStatus(
            Long fullTestHistoryId, ETestStatus status);
    
    /**
     * Count completed sections for a full test.
     */
    @Query("SELECT COUNT(h) FROM FlyerSectionHistory h "
        + "WHERE h.fullTestHistory.id = :fullTestHistoryId AND h.status = :status")
    long countByFullTestHistoryIdAndStatus(
            @Param("fullTestHistoryId") Long fullTestHistoryId, 
            @Param("status") ETestStatus status);
}
