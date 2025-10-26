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
    private EMcqAnswer correctAnswer;
    
    @Column(columnDefinition = "TEXT")
    private String explanation;
    
    @Column(name = "question_number", nullable = false)
    private Integer questionNumber;
    
    @Enumerated(EnumType.STRING)
    @Column(nullable = false, columnDefinition = "mcq_type_t")
    private EMcqType type;
    
    @Column(name = "topic_id")
    private Long topicId;
    
    /**
     * Polymorphic relationship to parts.
     * The actual relationship is determined by the 'type' field:
     *
     * <p>- If type = L, this question belongs to a VstepListeningPart
     *
     * <p>- If type = R, this question belongs to a VstepReadingPart
     *
     * <p>We use two separate @ManyToOne relationships to handle this polymorphic association.
     * Only one should be populated at a time based on the type.
     */
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "part_id", nullable = false)
    private VstepListeningPart listeningPart;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "part_id", nullable = false, insertable = false, updatable = false)
    private VstepReadingPart readingPart;
    
    /**
     * Helper method to get the part ID regardless of type.
     */
    public Long getPartId() {
        if (type == EMcqType.L && listeningPart != null) {
            return listeningPart.getId();
        } else if (type == EMcqType.R && readingPart != null) {
            return readingPart.getId();
        }
        return null;
    }
    
    /**
     * Validate that the question has the correct part assigned based on type.
     */
    @PrePersist
    @PreUpdate
    private void validatePartAssignment() {
        if (type == EMcqType.L && listeningPart == null) {
            throw new IllegalStateException("Listening question must have a listening part assigned");
        }
        if (type == EMcqType.R && readingPart == null) {
            throw new IllegalStateException("Reading question must have a reading part assigned");
        }
    }
}
