package com.us.aivstep.entity;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.us.aivstep.enums.vstep.EVstepSkill;
import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import java.util.ArrayList;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

/**
 * Entity representing a VSTEP test section (Listening, Reading, Writing, Speaking).
 */
@Entity
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Table(name = "vstep_sections")
@org.hibernate.annotations.SQLDelete(sql = "UPDATE vstep_sections SET deleted_at = CURRENT_TIMESTAMP WHERE id = ?")
@org.hibernate.annotations.SQLRestriction("deleted_at IS NULL")
public class VstepSection {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "duration_minutes", nullable = false)
    private Integer durationMinutes;

    @Column(name = "name")
    private String name;

    @Column(name = "attempt_count")
    @Builder.Default
    private Integer attemptCount = 0;

    @Enumerated(EnumType.STRING)
    @Column(name = "skill", columnDefinition = "vstep_test_part_skill_t")
    @JdbcTypeCode(SqlTypes.NAMED_ENUM)
    private EVstepSkill skill;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "test_id")
    private Test test;

    @Column(name = "deleted_at")
    private java.time.LocalDateTime deletedAt;
    
    // Relationships with different part types based on skill
    @OneToMany(mappedBy = "section", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    @JsonIgnore
    private List<VstepListeningPart> listeningParts = new ArrayList<>();
    
    @OneToMany(mappedBy = "section", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    @JsonIgnore
    private List<VstepReadingPart> readingParts = new ArrayList<>();
    
    @OneToMany(mappedBy = "section", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    @JsonIgnore
    private List<VstepWritingPart> writingParts = new ArrayList<>();
    
    @OneToMany(mappedBy = "section", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    @JsonIgnore
    private List<VstepSpeakingPart> speakingParts = new ArrayList<>();
    
    /**
     * Get parts based on skill type.
     */
    public List<?> getParts() {
        return switch (skill) {
            case L -> listeningParts;
            case R -> readingParts;
            case W -> writingParts;
            case S -> speakingParts;
        };
    }
    
    /**
     * Count total parts in this section.
     */
    public int getPartCount() {
        return switch (skill) {
            case L -> listeningParts.size();
            case R -> readingParts.size();
            case W -> writingParts.size();
            case S -> speakingParts.size();
        };
    }
    
    /**
     * Count total questions in this section.
     */
    public int getQuestionCount() {
        return switch (skill) {
            case L -> listeningParts.stream().mapToInt(p -> p.getQuestions() != null ? p.getQuestions().size() : 0).sum();
            case R -> readingParts.stream().mapToInt(p -> p.getQuestions() != null ? p.getQuestions().size() : 0).sum();
            case W, S -> 0; // Writing and Speaking sections don't have multiple choice questions
        };
    }
}
