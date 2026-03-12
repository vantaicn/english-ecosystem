package com.us.aivstep.repository;

import com.us.aivstep.entity.FlyerSectionHistory;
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
    
    /**
     * Check if user has attempted a section with specific status.
     */
    @Query("SELECT CASE WHEN COUNT(h) > 0 THEN true ELSE false END FROM FlyerSectionHistory h "
        + "WHERE h.user.id = :userId AND h.section.id = :sectionId AND h.status = :status")
    boolean existsByUserIdAndSectionIdAndStatus(
            @Param("userId") Long userId, 
            @Param("sectionId") Long sectionId, 
            @Param("status") ETestStatus status);
    
    /**
     * Find highest score for user's attempts on a section.
     */
    @Query("SELECT MAX(h.score) FROM FlyerSectionHistory h "
        + "WHERE h.user.id = :userId AND h.section.id = :sectionId")
    BigDecimal findTopScoreByUserIdAndSectionId(
            @Param("userId") Long userId, 
            @Param("sectionId") Long sectionId);
    
    /**
     * Find last completed time for user's attempts on a section.
     */
    @Query("SELECT MAX(h.endTime) FROM FlyerSectionHistory h "
        + "WHERE h.user.id = :userId AND h.section.id = :sectionId AND h.status = 'COMPLETED'")
    LocalDateTime findLastCompletedTimeByUserIdAndSectionId(
            @Param("userId") Long userId, 
            @Param("sectionId") Long sectionId);
    
    /**
     * Count completed attempts for a section by all users.
     */
    @Query("SELECT COUNT(h) FROM FlyerSectionHistory h "
        + "WHERE h.section.id = :sectionId AND h.status = :status")
    Integer countBySectionIdAndStatus(
            @Param("sectionId") Long sectionId,
            @Param("status") ETestStatus status);
    
    /**
     * Find all section histories by section ID and user ID.
     */
    @Query("SELECT h FROM FlyerSectionHistory h "
        + "WHERE h.section.id = :sectionId AND h.user.id = :userId "
        + "ORDER BY h.startTime DESC")
    List<FlyerSectionHistory> findBySectionIdAndUserId(
            @Param("sectionId") Long sectionId,
            @Param("userId") Long userId);
    
    /**
     * Find COMPLETED section histories by section ID and user ID.
     */
    @Query("SELECT h FROM FlyerSectionHistory h "
        + "WHERE h.section.id = :sectionId AND h.user.id = :userId AND h.status = :status "
        + "ORDER BY h.endTime DESC")
    List<FlyerSectionHistory> findBySectionIdAndUserIdAndStatus(
            @Param("sectionId") Long sectionId,
            @Param("userId") Long userId,
            @Param("status") ETestStatus status);

    /**
     * Find distinct section IDs where user has completed at least once.
     */
    @Query("SELECT DISTINCT h.section.id FROM FlyerSectionHistory h "
        + "WHERE h.user.id = :userId AND h.status = 'COMPLETED'")
    List<Long> findCompletedSectionIdsByUserId(@Param("userId") Long userId);

    /**
     * Find distinct section IDs where user has any attempt (any status).
     */
    @Query("SELECT DISTINCT h.section.id FROM FlyerSectionHistory h WHERE h.user.id = :userId")
    List<Long> findAttemptedSectionIdsByUserId(@Param("userId") Long userId);
}
