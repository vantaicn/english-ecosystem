package com.us.aivstep.entity;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.us.aivstep.enums.vstep.ETestStatus;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * Entity representing a VSTEP section attempt history.
 * Maps to vstep_section_histories table.
 */
@Entity
@Table(name = "vstep_section_histories")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class VstepSectionHistory {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "start_time")
    private LocalDateTime startTime;
    
    @Column(name = "end_time")
    private LocalDateTime endTime;
    
    @Column(precision = 5, scale = 2)
    private BigDecimal score;
    
    @Column(columnDefinition = "TEXT")
    private String review;
    
    @Enumerated(EnumType.STRING)
    @Column(columnDefinition = "test_status_t")
    @org.hibernate.annotations.JdbcTypeCode(org.hibernate.type.SqlTypes.NAMED_ENUM)
    private ETestStatus status;
    
    @ManyToOne
    @JoinColumn(name = "user_id", nullable = false)
    @JsonIgnoreProperties({"password", "salt", "passwordHash", "fullVstepTestHistories", "vstepSectionHistories"})
    private User user;
    
    @ManyToOne
    @JoinColumn(name = "section_id", nullable = false)
    @JsonIgnoreProperties({"test", "parts"})
    private VstepSection section;
    
    @ManyToOne
    @JoinColumn(name = "full_test_history_id")
    @JsonIgnoreProperties({"user", "test", "sectionHistories"})
    private FullVstepTestHistory fullTestHistory;
}
