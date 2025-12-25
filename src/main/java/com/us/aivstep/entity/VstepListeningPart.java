package com.us.aivstep.entity;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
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

/**
 * Entity representing a Listening part in a VSTEP section.
 * Contains audio content and multiple choice questions.
 */
@Entity
@Table(name = "vstep_listening_parts")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class VstepListeningPart {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "audio_url")
    private String audioUrl;
    
    @Column(columnDefinition = "TEXT")
    private String transcript;
    
    @Column(name = "part_number", length = 10)
    private String partNumber;
    
    @Column(name = "topic1")
    private String topic1;
    
    @Column(name = "topic2")
    private String topic2;
    
    @Column(name = "topic3")
    private String topic3;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "section_id", nullable = false)
    private VstepSection section;
    
    @OneToMany(mappedBy = "listeningPart", cascade = CascadeType.ALL, orphanRemoval = true)
    @org.hibernate.annotations.SQLRestriction("type = 'L'")
    @Builder.Default
    private List<MultipleChoiceQuestion> questions = new ArrayList<>();
    
    /**
     * Helper method to add a question to this part.
     */
    public void addQuestion(MultipleChoiceQuestion question) {
        questions.add(question);
        question.setListeningPart(this);
    }
    
    /**
     * Helper method to remove a question from this part.
     */
    public void removeQuestion(MultipleChoiceQuestion question) {
        questions.remove(question);
        question.setListeningPart(null);
    }
}
