package com.us.aivstep.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "pronunciations")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Pronunciation {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "audio_url", nullable = false, length = 255)
    private String audioUrl;

    @Column(name = "video_url", length = 255)
    private String videoUrl;

    @Column(length = 50)
    private String ipa;

    @Column(columnDefinition = "TEXT")
    private String explanation;

    @Column(name = "confusing_ipa_id")
    private Long confusingIpaId;

    @Column(columnDefinition = "TEXT")
    private String differentiation;

    @Column(columnDefinition = "TEXT")
    private String example;
}