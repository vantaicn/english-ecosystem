package com.us.aivstep.entity;

import com.us.aivstep.enums.vstep.EVstepSkill;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import java.math.BigDecimal;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * Entity representing user's answers for a VSTEP part.
 * Maps to user_vstep_part_answers table.
 * 
 * <p>The partId field references the specific part (vstep_listening_parts, 
 * vstep_reading_parts, vstep_writing_parts, or vstep_speaking_parts)
 * based on the type field.
 */
@Entity
@Table(name = "user_vstep_part_answers")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class UserVstepPartAnswer {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(columnDefinition = "TEXT")
    private String answer;
    
    @Column(precision = 5, scale = 2)
    private BigDecimal score;
    
    @Column(columnDefinition = "TEXT")
    private String review;
    
    @Enumerated(EnumType.STRING)
    @Column(columnDefinition = "vstep_test_part_skill_t")
    @org.hibernate.annotations.JdbcTypeCode(org.hibernate.type.SqlTypes.NAMED_ENUM)
    private EVstepSkill type;
    
    @Column(name = "part_id")
    private Long partId;
    
    @ManyToOne
    @JoinColumn(name = "section_history_id", nullable = false)
    private VstepSectionHistory sectionHistory;
}
