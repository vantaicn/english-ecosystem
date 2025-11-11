package com.us.aivstep.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.math.BigDecimal;
import java.util.Date;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "pronunciation_exercise_histories")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PronunciationExerciseHistory {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "learner_id", nullable = false)
    private Long learnerId;

    @Column(name = "learned_at", nullable = false)
    private Date learnedAt;

    @Column(name = "user_answer_transcript", columnDefinition = "TEXT")
    private String userAnswerTranscript;

    @Column(name = "user_answer_audio_url", length = 255)
    private String userAnswerAudioUrl;

    @Column(name = "score", precision = 5, scale = 2)
    private BigDecimal score;

    @Column(name = "review", columnDefinition = "TEXT")
    private String review;

    @Column(name = "pronunciation_exercise_id", nullable = false)
    private Long pronunciationExerciseId;
}

