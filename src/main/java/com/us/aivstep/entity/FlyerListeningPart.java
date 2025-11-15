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
 * Entity representing a Listening part in a Flyer section.
 * Contains audio content and questions.
 */
@Entity
@Table(name = "flyer_listening_parts")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlyerListeningPart {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "part_number", length = 10)
    private String partNumber;
    
    @Column(name = "audio_url")
    private String audioUrl;
    
    @Column(columnDefinition = "TEXT")
    private String content;
    
    @Column(columnDefinition = "TEXT")
    private String transcript;
    
    @Column(name = "image_url")
    private String imageUrl;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "section_id", nullable = false)
    private FlyerSection section;
    
    @OneToMany(mappedBy = "listeningPart", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<FlyerQuestion> questions = new ArrayList<>();
    
    /**
     * Helper method to add a question to this part.
     */
    public void addQuestion(FlyerQuestion question) {
        questions.add(question);
        question.setListeningPart(this);
    }
    
    /**
     * Helper method to remove a question from this part.
     */
    public void removeQuestion(FlyerQuestion question) {
        questions.remove(question);
        question.setListeningPart(null);
    }
}
