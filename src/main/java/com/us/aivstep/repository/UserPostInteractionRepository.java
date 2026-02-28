package com.us.aivstep.repository;

import com.us.aivstep.entity.UserPostInteraction;
import com.us.aivstep.entity.UserPostInteractionKey;
import com.us.aivstep.enums.forum.InteractionType;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Repository interface for user post interaction operations.
 */
@Repository
public interface UserPostInteractionRepository extends JpaRepository<UserPostInteraction, UserPostInteractionKey> {

    /**
     * Finds interaction by post ID and user ID.
     *
     * @param postId the post ID
     * @param userId the user ID
     * @return optional interaction
     */
    Optional<UserPostInteraction> findByPostIdAndUserId(Long postId, Long userId);

    /**
     * Counts interactions by post ID and type.
     *
     * @param postId the post ID
     * @param type   the interaction type
     * @return number of interactions for the post with the type
     */
    long countByPostIdAndType(Long postId, InteractionType type);

    /**
     * Deletes interaction by post ID and user ID.
     *
     * @param postId the post ID
     * @param userId the user ID
     */
    void deleteByPostIdAndUserId(Long postId, Long userId);

    /**
     * Finds all interactions by user ID and post IDs (for batch resolving user like/dislike state).
     *
     * @param userId  the user ID
     * @param postIds the post IDs
     * @return list of interactions
     */
    List<UserPostInteraction> findById_UserIdAndId_PostIdIn(Long userId, List<Long> postIds);

    /**
     * Counts interactions (like + dislike) for posts in the given list.
     */
    long countById_PostIdIn(List<Long> postIds);
}
