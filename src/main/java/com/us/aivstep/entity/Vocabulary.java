package com.us.aivstep.entity;

import com.us.aivstep.enums.grammar.ContentLabel;
import com.us.aivstep.enums.vocabulary.VocabularyLevel;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

@Entity
@Table(name = "vocabularies")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Vocabulary {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "part_of_speech", nullable = false, length = 50)
    private String partOfSpeech;

    @Column(nullable = false, length = 50)
    private String ipa;

    @Column(nullable = false, length = 255)
    private String word;

    @Column(nullable = false, length = 255)
    private String meaning;

    @Column(nullable = false, columnDefinition = "TEXT")
    private String definition;

    @Column(columnDefinition = "TEXT")
    private String example;

    @Enumerated(EnumType.STRING)
    @Column(name = "level")
    @JdbcTypeCode(SqlTypes.NAMED_ENUM)
    private VocabularyLevel level;

    @Enumerated(EnumType.STRING)
    @Column(name = "label")
    @JdbcTypeCode(SqlTypes.NAMED_ENUM)
    private ContentLabel label;

    @Column(name = "topic_id", nullable = false)
    private Long topicId;
}