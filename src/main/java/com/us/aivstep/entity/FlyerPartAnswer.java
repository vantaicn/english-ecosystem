package com.us.aivstep.entity;

import com.us.aivstep.enums.flyer.EFlyerQuestionType;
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
 * Entity representing an answer/choice for a Flyer question.
 */
@Entity
@Table(name = "flyer_part_answers")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerPartAnswer {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "image_url")
    private String imageUrl;
    
    @Column(name = "part_id", nullable = false)
    private Long partId;
    
    @Column(columnDefinition = "TEXT")
    private String content;
    
    @Column(name = "is_correct")
    private Boolean isCorrect;
    
    @Enumerated(EnumType.STRING)
    @Column(name = "type", columnDefinition = "flyer_question_type_t")
    @JdbcTypeCode(SqlTypes.NAMED_ENUM)
    private EFlyerQuestionType type;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "question_id")
    private FlyerQuestion question;
}
