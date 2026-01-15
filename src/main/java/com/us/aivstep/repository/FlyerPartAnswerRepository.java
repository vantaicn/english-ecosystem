package com.us.aivstep.repository;

import com.us.aivstep.entity.FlyerPartAnswer;
import com.us.aivstep.enums.flyer.EFlyerQuestionType;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Repository for FlyerPartAnswer entity.
 */
@Repository
public interface FlyerPartAnswerRepository extends JpaRepository<FlyerPartAnswer, Long> {
    
    /**
     * Find all answers for a specific question.
     */
    List<FlyerPartAnswer> findByQuestionId(Long questionId);
    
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
