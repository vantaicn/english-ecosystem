package com.us.aivstep.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Entity representing a transcript for a VSTEP listening part.
 * Contains topic and transcript content for a listening paragraph.
 */
@Entity
@Table(name = "vstep_listening_part_transcript")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class VstepListeningPartTranscript {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "topic")
    private String topic;
    
    @Column(columnDefinition = "TEXT")
    private String transcript;
}
