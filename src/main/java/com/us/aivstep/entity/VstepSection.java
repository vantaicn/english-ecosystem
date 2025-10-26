package com.us.aivstep.entity;

import com.us.aivstep.enums.vstep.EVstepSkill;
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
import jakarta.persistence.Table;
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
}
