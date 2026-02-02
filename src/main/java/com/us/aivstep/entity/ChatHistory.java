package com.us.aivstep.entity;

import com.us.aivstep.enums.chatbot.ERole;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import jakarta.persistence.Temporal;
import jakarta.persistence.TemporalType;
import java.time.LocalDateTime;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "chat_histories")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ChatHistory {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;

    ERole role;

    @Column(name = "user_id", nullable = false)
    Long userId;

    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "created_at", nullable = false)
    LocalDateTime createdAt;

    String message;

    @Column(name = "image_path")
    String imagePath;

    @Column(name = "prompt_tokens")
    Integer promptTokens;

    @Column(name = "completion_tokens")
    Integer completionTokens;

    @Column(name = "total_tokens")
    Integer totalTokens;
}
