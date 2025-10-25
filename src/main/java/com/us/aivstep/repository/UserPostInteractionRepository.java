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
     * Finds interactions by post ID.
     *
     * @param postId the post ID
     * @return list of interactions for the post
     */
    List<UserPostInteraction> findByPostId(Long postId);

    /**
     * Finds interactions by user ID.
     *
     * @param userId the user ID
     * @return list of interactions by the user
     */
    List<UserPostInteraction> findByUserId(Long userId);

    /**
     * Finds interactions by post ID and type.
     *
     * @param postId the post ID
     * @param type   the interaction type
     * @return list of interactions for the post with the type
     */
    List<UserPostInteraction> findByPostIdAndType(Long postId, InteractionType type);

    /**
     * Counts interactions by post ID.
     *
     * @param postId the post ID
     * @return number of interactions for the post
     */
    long countByPostId(Long postId);

    /**
     * Counts interactions by post ID and type.
     *
     * @param postId the post ID
     * @param type   the interaction type
     * @return number of interactions for the post with the type
     */
    long countByPostIdAndType(Long postId, InteractionType type);

    /**
     * Checks if interaction exists by post ID and user ID.
     *
     * @param postId the post ID
     * @param userId the user ID
     * @return true if interaction exists, false otherwise
     */
    boolean existsByPostIdAndUserId(Long postId, Long userId);

    /**
     * Deletes interaction by post ID and user ID.
     *
     * @param postId the post ID
     * @param userId the user ID
     */
    void deleteByPostIdAndUserId(Long postId, Long userId);
}
