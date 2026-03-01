package com.us.aivstep.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Temporal;
import jakarta.persistence.TemporalType;
import java.time.LocalDateTime;
import java.util.UUID;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity(name = "conversation")
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Data
public class Conversation {
    @Id
    UUID id;

    @Column(name = "user_id", nullable = false)
    Long userId;

    String title;

    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "created_at", nullable = false)
    LocalDateTime createdAt;
}
