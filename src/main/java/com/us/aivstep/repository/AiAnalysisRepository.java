package com.us.aivstep.repository;

import com.us.aivstep.entity.AiAnalysis;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Repository for AI analysis history.
 */
@Repository
public interface AiAnalysisRepository extends JpaRepository<AiAnalysis, Integer> {

    /**
     * Find analysis history for a user, ordered by most recent first.
     */
    List<AiAnalysis> findByUserIdOrderByCreatedAtDesc(Long userId, Pageable pageable);

    /**
     * Find the latest analysis for a user.
     */
    Optional<AiAnalysis> findTopByUserIdOrderByCreatedAtDesc(Long userId);
}
