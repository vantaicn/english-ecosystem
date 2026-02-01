package com.us.aivstep.repository;

import com.us.aivstep.entity.FlyerPartAnswer;
import com.us.aivstep.enums.flyer.EFlyerQuestionType;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Repository for FlyerPartAnswer entity.
 */
@Repository
public interface FlyerPartAnswerRepository extends JpaRepository<FlyerPartAnswer, Long> {
    
    /**
     * Find all answers for a specific question by question_id column.
     */
    @Query(value = "SELECT * FROM flyer_part_answers WHERE question_id = :questionId", nativeQuery = true)
    List<FlyerPartAnswer> findByQuestionId(@Param("questionId") Long questionId);
    
    /**
     * Find all answers for a specific part.
     */
    List<FlyerPartAnswer> findByPartId(Long partId);
    
    /**
     * Find correct answer for a question.
     */
    FlyerPartAnswer findByQuestionIdAndIsCorrectTrue(Long questionId);
    
    /**
     * Find all answers for a specific part and skill type.
     */
    List<FlyerPartAnswer> findByPartIdAndType(Long partId, EFlyerQuestionType type);
}
