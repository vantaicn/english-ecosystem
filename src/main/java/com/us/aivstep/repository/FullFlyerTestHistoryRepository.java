package com.us.aivstep.repository;

import com.us.aivstep.entity.FullFlyerTestHistory;
import com.us.aivstep.enums.vstep.ETestStatus;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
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
    List<FullFlyerTestHistory> findByUserIdAndTestIdAndStatus(
            Long userId, Long testId, ETestStatus status);

    /**
     * Check if user has completed a specific Flyer test at least once.
     */
    boolean existsByUserIdAndTestIdAndStatus(Long userId, Long testId, ETestStatus status);

    /**
     * Find the highest score for a user and Flyer test (only COMPLETED attempts).
     */
    @Query("SELECT MAX(h.score) FROM FullFlyerTestHistory h "
        + "WHERE h.user.id = :userId AND h.test.id = :testId "
        + "AND h.status = 'COMPLETED'")
    BigDecimal findTopScoreByUserIdAndTestId(
        @Param("userId") Long userId, @Param("testId") Long testId);

    /**
     * Get last completion time for a user on a specific Flyer test.
     */
    @Query("SELECT MAX(h.endTime) FROM FullFlyerTestHistory h "
        + "WHERE h.user.id = :userId AND h.test.id = :testId "
        + "AND h.status = 'COMPLETED'")
    LocalDateTime findLastCompletedTimeByUserIdAndTestId(
        @Param("userId") Long userId, @Param("testId") Long testId);

    /**
     * Find distinct test IDs where user has completed at least once.
     */
    @Query("SELECT DISTINCT h.test.id FROM FullFlyerTestHistory h "
        + "WHERE h.user.id = :userId AND h.status = 'COMPLETED'")
    List<Long> findCompletedTestIdsByUserId(@Param("userId") Long userId);

    /**
     * Find distinct test IDs where user has any attempt (any status).
     */
    @Query("SELECT DISTINCT h.test.id FROM FullFlyerTestHistory h WHERE h.user.id = :userId")
    List<Long> findAttemptedTestIdsByUserId(@Param("userId") Long userId);
}
