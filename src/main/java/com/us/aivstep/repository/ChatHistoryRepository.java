package com.us.aivstep.repository;

import com.us.aivstep.entity.ChatHistory;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Repository for ChatHistory entity.
 */
@Repository
public interface ChatHistoryRepository extends JpaRepository<ChatHistory, Long> {
    @Query(value = """
        SELECT * FROM (
            SELECT * FROM chat_histories 
            WHERE user_id = :userId 
            ORDER BY created_at DESC 
            LIMIT :limit
        ) AS subquery 
        ORDER BY created_at ASC
        """, nativeQuery = true)
    List<ChatHistory> getChatHistories(@Param("userId") Long userId, @Param("limit") int limit);
}