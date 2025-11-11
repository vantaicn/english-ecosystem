package com.us.aivstep.repository;

import com.us.aivstep.entity.GrammarExercise;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface GrammarExerciseRepository extends JpaRepository<GrammarExercise, Long> {
    
    /**
     * Find all grammar exercises by grammar ID with pagination.
     *
     * @param grammarId the grammar ID
     * @param pageable  pagination information
     * @return page of grammar exercises
     */
    Page<GrammarExercise> findByGrammarId(Long grammarId, Pageable pageable);
}

