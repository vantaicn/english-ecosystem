package com.us.aivstep.repository;

import com.us.aivstep.entity.ChatHistory;
import java.util.List;
import java.util.UUID;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Repository for ChatHistory entity.
 */
@Repository
public interface ChatHistoryRepository extends JpaRepository<ChatHistory, Long> {
    @Query(value = "SELECT * FROM chat_histories WHERE conversation_id = :conversationId ORDER BY created_at DESC",
        nativeQuery = true)
    Page<ChatHistory> getChatHistories(@Param("conversationId") UUID conversationId, Pageable pageable);
}