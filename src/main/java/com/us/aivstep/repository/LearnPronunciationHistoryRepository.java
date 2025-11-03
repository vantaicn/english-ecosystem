package com.us.aivstep.repository;

import com.us.aivstep.entity.LearnPronunciationHistory;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface LearnPronunciationHistoryRepository extends JpaRepository<LearnPronunciationHistory, Long> {

    Optional<LearnPronunciationHistory> findByLearnerIdAndPronunciationId(Long learnerId, Long pronunciationId);
}


