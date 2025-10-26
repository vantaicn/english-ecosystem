package com.us.aivstep.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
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

/**
 * Entity representing a Speaking part in a VSTEP section.
 * Contains speaking task description with optional audio samples.
 */
@Entity
@Table(name = "vstep_speaking_parts")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class VstepSpeakingPart {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "part_number", length = 10)
    private String partNumber;
    
    @Column(length = 255)
    private String name;
    
    @Column(columnDefinition = "TEXT")
    private String description;
    
    @Column(name = "audio_sample_url")
    private String audioSampleUrl;
    
    @Column(name = "transcript_sample", columnDefinition = "TEXT")
    private String transcriptSample;
    
    @Column(name = "topic_id", nullable = false)
    private Long topicId;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "section_id", nullable = false)
    private VstepSection section;
}
