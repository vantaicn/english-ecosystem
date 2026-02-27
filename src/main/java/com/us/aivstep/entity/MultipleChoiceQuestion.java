package com.us.aivstep.entity;

import com.us.aivstep.enums.vstep.EMcqAnswer;
import com.us.aivstep.enums.vstep.EMcqType;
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
import jakarta.persistence.PrePersist;
import jakarta.persistence.PreUpdate;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

/**
 * Entity representing a Multiple Choice Question for VSTEP Listening or Reading parts.
 * Questions can belong to either a listening part or a reading part.
 */
@Entity
@Table(name = "multiple_choice_questions")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class MultipleChoiceQuestion {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false, columnDefinition = "TEXT")
    private String question;
    
    @Column(name = "option_a", nullable = false, length = 1000)
    private String optionA;
    
    @Column(name = "option_b", nullable = false, length = 1000)
    private String optionB;
    
    @Column(name = "option_c", nullable = false, length = 1000)
    private String optionC;
    
    @Column(name = "option_d", nullable = false, length = 1000)
    private String optionD;
    
    @Enumerated(EnumType.STRING)
    @Column(name = "correct_answer", columnDefinition = "mcq_answer_t")
    @JdbcTypeCode(SqlTypes.NAMED_ENUM)
    private EMcqAnswer correctAnswer;
    
    @Column(columnDefinition = "TEXT")
    private String explanation;
    
    @Column(name = "question_number", nullable = false)
    private Integer questionNumber;
    
    @Enumerated(EnumType.STRING)
    @Column(nullable = false, columnDefinition = "mcq_type_t")
    @JdbcTypeCode(SqlTypes.NAMED_ENUM)
    private EMcqType type;
    
    @Column(name = "topic_id")
    private Long topicId;
    
    /**
     * Polymorphic part ID.
     * The actual table is determined by the 'type' field:
     * - If type = L, part_id references vstep_listening_parts
     * - If type = R, part_id references vstep_reading_parts
     */
    @Column(name = "part_id", nullable = false)
    private Long partId;
}
