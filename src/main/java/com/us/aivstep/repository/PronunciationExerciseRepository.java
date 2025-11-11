package com.us.aivstep.repository;

import com.us.aivstep.entity.PronunciationExercise;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PronunciationExerciseRepository extends JpaRepository<PronunciationExercise, Long> {
    
    /**
     * Find all pronunciation exercises by pronunciation ID with pagination.
     *
     * @param pronunciationId the pronunciation ID
     * @param pageable pagination information
     * @return page of pronunciation exercises
     */
    Page<PronunciationExercise> findByPronunciationId(Long pronunciationId, Pageable pageable);
}

