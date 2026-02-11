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
import java.util.Date;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "notebook_entries")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class NotebookEntry {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "notebook_id", nullable = false)
    private Long notebookId;

    @Column(name = "vocabulary_id")
    private Long vocabularyId;

    @Column(name = "grammar_id")
    private Long grammarId;

    @Column(name = "created_at")
    private Date createdAt;

    @Column(name = "learned_at")
    private Date learnedAt;

    @Column(name = "updated_at")
    private Date updatedAt;

    @Column(name = "last_review_time")
    private Date lastReviewTime;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "notebook_id", insertable = false, updatable = false)
    private Notebook notebook;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "vocabulary_id", insertable = false, updatable = false)
    private Vocabulary vocabulary;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "grammar_id", insertable = false, updatable = false)
    private Grammar grammar;
}
