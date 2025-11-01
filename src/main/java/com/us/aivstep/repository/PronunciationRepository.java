package com.us.aivstep.repository;

import com.us.aivstep.entity.Pronunciation;
import java.util.Date;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface PronunciationRepository extends JpaRepository<Pronunciation, Long> {
    Optional<Pronunciation> findById(Long id);

    interface PronunciationWithLearningInfo {
        Long getId();
        String getAudioUrl();
        String getVideoUrl();
        String getIpa();
        String getExplanation();
        Long getConfusingIpaId();
        String getDifferentiation();
        String getExample();
        Date getLearnedAt();
        Date getReviewAt();
    }

    @Query(value = "SELECT p.id, p.audio_url AS audioUrl, p.video_url AS videoUrl, p.ipa, p.explanation, " +
            "p.confusing_ipa_id AS confusingIpaId, p.differentiation, p.example, " +
            "l.learned_at AS learnedAt, l.review_at AS reviewAt " +
            "FROM pronunciations p " +
            "LEFT JOIN learn_pronunciation_histories l ON p.id = l.pronunciation_id AND l.learner_id = :learnerId " +
            "WHERE (:filter = 'all' OR " +
            "(:filter = 'learned' AND l.id IS NOT NULL) OR " +
            "(:filter = 'not_learned' AND l.id IS NULL)) " +
            "ORDER BY p.id ASC",
            nativeQuery = true)
    Page<PronunciationWithLearningInfo> findPronunciationsWithLearningInfo(
            @Param("learnerId") Long learnerId,
            @Param("filter") String filter,
            Pageable pageable);
}
