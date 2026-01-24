package com.us.aivstep.repository;

import com.us.aivstep.entity.GrammarExercise;
import com.us.aivstep.enums.exercise.GrammarExerciseType;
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

    /**
     * Find all grammar exercises by grammar ID and question type with pagination.
     *
     * @param grammarId    the grammar ID
     * @param questionType the question type
     * @param pageable     pagination information
     * @return page of grammar exercises
     */
    Page<GrammarExercise> findByGrammarIdAndQuestionType(
        Long grammarId,
        GrammarExerciseType questionType,
        Pageable pageable);
}

