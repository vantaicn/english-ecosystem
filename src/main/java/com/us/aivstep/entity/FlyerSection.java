package com.us.aivstep.entity;

import com.us.aivstep.enums.flyer.EFlyerSkill;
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
 * Entity representing a Flyer test section (Listening, Reading & Writing, Speaking).
 */
@Entity
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Table(name = "flyer_sections")
public class FlyerSection {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "duration_minutes", nullable = false)
    private Integer durationMinutes;

    @Column(name = "name", nullable = false)
    private String name;

    @Column(name = "attempt_count")
    @Builder.Default
    private Integer attemptCount = 0;

    @Enumerated(EnumType.STRING)
    @Column(name = "skill", columnDefinition = "flyer_test_part_skill_t")
    @JdbcTypeCode(SqlTypes.NAMED_ENUM)
    private EFlyerSkill skill;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "test_id")
    private Test test;
    
    // Relationships with different part types based on skill
    @OneToMany(mappedBy = "section", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<FlyerListeningPart> listeningParts = new ArrayList<>();
    
    @OneToMany(mappedBy = "section", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<FlyerReadingWritingPart> readingWritingParts = new ArrayList<>();
    
    @OneToMany(mappedBy = "section", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<FlyerSpeakingPart> speakingParts = new ArrayList<>();
    
    /**
     * Get parts based on skill type.
     */
    public List<?> getParts() {
        return switch (skill) {
            case L -> listeningParts;
            case RW -> readingWritingParts;
            case S -> speakingParts;
        };
    }
    
    /**
     * Count total parts in this section.
     */
    public int getPartCount() {
        return switch (skill) {
            case L -> listeningParts.size();
            case RW -> readingWritingParts.size();
            case S -> speakingParts.size();
        };
    }
}
