package com.us.aivstep.repository;

import com.us.aivstep.entity.ListeningExercise;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ListeningExerciseRepository extends JpaRepository<ListeningExercise, Long> {
    
    /**
     * Find all listening exercises by topic ID with pagination.
     *
     * @param topicId the topic ID
     * @param pageable pagination information
     * @return page of listening exercises
     */
    Page<ListeningExercise> findByTopicId(Long topicId, Pageable pageable);
}

