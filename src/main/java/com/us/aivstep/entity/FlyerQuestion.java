package com.us.aivstep.entity;

import com.us.aivstep.enums.flyer.EFlyerQuestionType;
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
 * Entity representing a question in a Flyer test.
 */
@Entity
@Table(name = "flyer_questions")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerQuestion {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "question_text", columnDefinition = "TEXT", nullable = false)
    private String questionText;
    
    @Column(columnDefinition = "TEXT")
    private String explanation;
    
    @Column(name = "image_url")
    private String imageUrl;
    
    @Column(name = "question_number", nullable = false)
    private Integer questionNumber;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "topic_id")
    private Topic topic;
    
    @Enumerated(EnumType.STRING)
    @Column(name = "type", columnDefinition = "flyer_question_type_t", nullable = false)
    @JdbcTypeCode(SqlTypes.NAMED_ENUM)
    private EFlyerQuestionType type;
    
    @Column(name = "part_id", nullable = false)
    private Long partId;
    
    // Relationships to different part types (based on type)
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "part_id", insertable = false, updatable = false)
    private FlyerListeningPart listeningPart;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "part_id", insertable = false, updatable = false)
    private FlyerReadingWritingPart readingWritingPart;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "part_id", insertable = false, updatable = false)
    private FlyerSpeakingPart speakingPart;
    
    @OneToMany(mappedBy = "question", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<FlyerPartAnswer> answers = new ArrayList<>();
    
    /**
     * Helper method to add an answer to this question.
     */
    public void addAnswer(FlyerPartAnswer answer) {
        answers.add(answer);
        answer.setQuestion(this);
    }
    
    /**
     * Helper method to remove an answer from this question.
     */
    public void removeAnswer(FlyerPartAnswer answer) {
        answers.remove(answer);
        answer.setQuestion(null);
    }
}
