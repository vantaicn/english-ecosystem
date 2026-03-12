package com.us.aivstep.repository;

import com.us.aivstep.entity.FullVstepTestHistory;
import com.us.aivstep.enums.vstep.ETestStatus;
import java.time.LocalDateTime;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Repository for FullVstepTestHistory entity.
 */
@Repository
public interface FullVstepTestHistoryRepository extends JpaRepository<FullVstepTestHistory, Long> {
    
    /**
     * Find all test histories for a user.
     */
    Page<FullVstepTestHistory> findByUserId(Long userId, Pageable pageable);
    
    /**
     * Find all test histories for a user with filters.
     */
    @Query("SELECT h FROM FullVstepTestHistory h WHERE h.user.id = :userId "
        + "AND (:status IS NULL OR h.status = :status) "
        + "AND (:fromDate IS NULL OR h.startTime >= :fromDate) "
        + "AND (:toDate IS NULL OR h.startTime <= :toDate)")
    Page<FullVstepTestHistory> findByUserIdWithFilters(
        @Param("userId") Long userId,
        @Param("status") ETestStatus status,
        @Param("fromDate") LocalDateTime fromDate,
        @Param("toDate") LocalDateTime toDate,
        Pageable pageable
    );
    
    /**
     * Count total attempts for a user.
     */
    long countByUserId(Long userId);
    
    /**
     * Find all test histories for a specific user and test.
     */
    List<FullVstepTestHistory> findByUserIdAndTestId(Long userId, Long testId);
    
    /**
     * Find all COMPLETED test histories for a specific user and test.
     */
    List<FullVstepTestHistory> findByUserIdAndTestIdAndStatus(Long userId, Long testId, ETestStatus status);
    
    /**
     * Check if user has attempted a specific test.
     */
    boolean existsByUserIdAndTestId(Long userId, Long testId);
    
    /**
     * Check if user has COMPLETED a specific test.
     */
    boolean existsByUserIdAndTestIdAndStatus(Long userId, Long testId, ETestStatus status);
    
    /**
     * Find the highest score for a user and test (only COMPLETED tests).
     */
    @Query("SELECT MAX(h.score) FROM FullVstepTestHistory h "
        + "WHERE h.user.id = :userId AND h.test.id = :testId "
        + "AND h.status = 'COMPLETED'")
    java.math.BigDecimal findTopScoreByUserIdAndTestId(
        @Param("userId") Long userId, @Param("testId") Long testId);
    
    /**
     * Get last completion time for a user on a specific test.
     */
    @Query("SELECT MAX(h.endTime) FROM FullVstepTestHistory h "
        + "WHERE h.user.id = :userId AND h.test.id = :testId "
        + "AND h.status = 'COMPLETED'")
    java.time.LocalDateTime findLastCompletedTimeByUserIdAndTestId(
        @Param("userId") Long userId, @Param("testId") Long testId);
    
    /**
     * Find a specific full test history by ID and validate ownership.
     * Returns empty Optional if not found or doesn't belong to user.
     */
    java.util.Optional<FullVstepTestHistory> findByIdAndUserId(Long id, Long userId);
    
    /**
     * Find all test histories for a user, ordered by start time descending.
     * Used for pagination in history list.
     */
    Page<FullVstepTestHistory> findByUserIdOrderByStartTimeDesc(Long userId, Pageable pageable);

    /**
     * Find distinct test IDs where user has completed at least once.
     */
    @Query("SELECT DISTINCT h.test.id FROM FullVstepTestHistory h "
        + "WHERE h.user.id = :userId AND h.status = 'COMPLETED'")
    List<Long> findCompletedTestIdsByUserId(@Param("userId") Long userId);

    /**
     * Find distinct test IDs where user has any attempt (any status).
     */
    @Query("SELECT DISTINCT h.test.id FROM FullVstepTestHistory h WHERE h.user.id = :userId")
    List<Long> findAttemptedTestIdsByUserId(@Param("userId") Long userId);
}
