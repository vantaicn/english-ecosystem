package com.us.aivstep.entity;

import com.us.aivstep.enums.exercise.ExerciseLevel;
import com.us.aivstep.enums.exercise.PronunciationExerciseType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

@Entity
@Table(name = "pronunciation_exercises")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PronunciationExercise {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, columnDefinition = "TEXT")
    private String question;

    @Column(name = "audio_url", length = 255)
    private String audioUrl;

    @Column(nullable = false, columnDefinition = "TEXT")
    private String ipa;

    @Column(nullable = false, columnDefinition = "TEXT")
    private String meaning;

    @Column(name = "topic_id")
    private Long topicId;

    @Enumerated(EnumType.STRING)
    @Column(name = "level")
    @JdbcTypeCode(SqlTypes.NAMED_ENUM)
    private ExerciseLevel level;

    @Enumerated(EnumType.STRING)
    @Column(name = "type")
    @JdbcTypeCode(SqlTypes.NAMED_ENUM)
    private PronunciationExerciseType type;

    @Column(name = "pronunciation_id")
    private Long pronunciationId;
}

