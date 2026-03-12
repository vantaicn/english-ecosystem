package com.us.aivstep.repository;

import com.us.aivstep.entity.VstepSectionHistory;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Repository for VstepSectionHistory entity.
 */
@Repository
public interface VstepSectionHistoryRepository extends JpaRepository<VstepSectionHistory, Long> {
    
    /**
     * Find all section histories by full test history ID.
     */
    List<VstepSectionHistory> findByFullTestHistoryId(Long fullTestHistoryId);
    
    /**
     * Find section histories by user ID and section ID.
     */
    List<VstepSectionHistory> findByUserIdAndSectionIdOrderByStartTimeDesc(Long userId, Long sectionId);
    
    /**
     * Find section histories by user ID and section ID with pagination.
     */
    Page<VstepSectionHistory> findByUserIdAndSectionIdOrderByStartTimeDesc(
        Long userId, Long sectionId, Pageable pageable);

    /**
     * Find section histories by user ID (for all sections).
     */
    Page<VstepSectionHistory> findByUserIdOrderByStartTimeDesc(Long userId, Pageable pageable);
    
    /**
     * Get average score for a user and skill.
     */
    @Query("SELECT AVG(h.score) FROM VstepSectionHistory h "
        + "WHERE h.user.id = :userId AND h.section.skill = :skill AND h.status = 'COMPLETED'")
    Double getAverageScoreByUserAndSkill(@Param("userId") Long userId, @Param("skill") String skill);
    
    /**
     * Check if user has completed a section at least once.
     */
    boolean existsByUserIdAndSectionIdAndStatus(
        Long userId, Long sectionId, com.us.aivstep.enums.vstep.ETestStatus status);
    
    /**
     * Get highest score for a user on a specific section.
     */
    @Query("SELECT MAX(h.score) FROM VstepSectionHistory h "
        + "WHERE h.user.id = :userId AND h.section.id = :sectionId "
        + "AND h.status = 'COMPLETED'")
    java.math.BigDecimal findTopScoreByUserIdAndSectionId(
        @Param("userId") Long userId, @Param("sectionId") Long sectionId);
    
    /**
     * Get last completion time for a user on a specific section.
     */
    @Query("SELECT MAX(h.endTime) FROM VstepSectionHistory h "
        + "WHERE h.user.id = :userId AND h.section.id = :sectionId "
        + "AND h.status = 'COMPLETED'")
    java.time.LocalDateTime findLastCompletedTimeByUserIdAndSectionId(
        @Param("userId") Long userId, @Param("sectionId") Long sectionId);
    
    /**
     * Find COMPLETED section histories by user ID and section ID.
     */
    List<VstepSectionHistory> findByUserIdAndSectionIdAndStatusOrderByEndTimeDesc(
        Long userId, Long sectionId, com.us.aivstep.enums.vstep.ETestStatus status);
    
    /**
     * Find distinct section IDs where user has completed at least once.
     */
    @Query("SELECT DISTINCT h.section.id FROM VstepSectionHistory h "
        + "WHERE h.user.id = :userId AND h.status = 'COMPLETED'")
    List<Long> findCompletedSectionIdsByUserId(@Param("userId") Long userId);

    /**
     * Find distinct section IDs where user has any attempt (any status).
     */
    @Query("SELECT DISTINCT h.section.id FROM VstepSectionHistory h WHERE h.user.id = :userId")
    List<Long> findAttemptedSectionIdsByUserId(@Param("userId") Long userId);

    /**
     * Check if a section has already been completed in a specific full test.
     * Used to prevent duplicate section attempts in the same full test.
     */
    boolean existsByFullTestHistoryIdAndSectionIdAndStatus(
        Long fullTestHistoryId, Long sectionId, com.us.aivstep.enums.vstep.ETestStatus status);
    
    /**
     * Find section histories by full test history ID, ordered by start time.
     * Used for aggregating results and checking progress.
     */
    List<VstepSectionHistory> findByFullTestHistoryIdOrderByStartTimeAsc(Long fullTestHistoryId);
    
    /**
     * Check if section exists in full test (ANY status - prevents duplicates).
     */
    boolean existsByFullTestHistoryIdAndSectionId(Long fullTestHistoryId, Long sectionId);
    
    /**
     * Count section histories by full test history ID and status.
     * Used for progress tracking (e.g., how many sections completed).
     */
    @Query("SELECT COUNT(sh) FROM VstepSectionHistory sh "
        + "WHERE sh.fullTestHistory.id = :fullTestHistoryId AND sh.status = :status")
    long countByFullTestHistoryIdAndStatus(
        @Param("fullTestHistoryId") Long fullTestHistoryId, 
        @Param("status") com.us.aivstep.enums.vstep.ETestStatus status);
}
