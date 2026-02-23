package com.us.aivstep.repository;

import com.us.aivstep.entity.FullFlyerTestHistory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Repository for FullFlyerTestHistory entity.
 */
@Repository
public interface FullFlyerTestHistoryRepository extends JpaRepository<FullFlyerTestHistory, Long> {
    
    /**
     * Find full test histories by user ID with pagination, ordered by start time descending.
     */
    Page<FullFlyerTestHistory> findByUserIdOrderByStartTimeDesc(Long userId, Pageable pageable);
    
    /**
     * Find full test histories by user ID and test ID.
     */
    Page<FullFlyerTestHistory> findByUserIdAndTestIdOrderByStartTimeDesc(
            Long userId, Long testId, Pageable pageable);

    /**
     * Find full test histories by user ID, test ID, and status.
     */
    java.util.List<FullFlyerTestHistory> findByUserIdAndTestIdAndStatus(
            Long userId, Long testId, com.us.aivstep.enums.vstep.ETestStatus status);
}
