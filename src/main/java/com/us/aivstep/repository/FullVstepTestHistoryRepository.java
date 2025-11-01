package com.us.aivstep.repository;

import com.us.aivstep.entity.FullVstepTestHistory;
import com.us.aivstep.enums.vstep.ETestStatus;
import java.time.LocalDateTime;
import java.util.Optional;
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
     * Find test history by session ID.
     */
    Optional<FullVstepTestHistory> findBySessionId(String sessionId);
    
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
     * Count completed attempts for a user.
     */
    long countByUserIdAndStatus(Long userId, ETestStatus status);
}
