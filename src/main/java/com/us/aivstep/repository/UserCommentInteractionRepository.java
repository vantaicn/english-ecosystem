package com.us.aivstep.repository;

import com.us.aivstep.entity.UserCommentInteraction;
import com.us.aivstep.entity.UserCommentInteractionKey;
import com.us.aivstep.enums.forum.InteractionType;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Repository interface for user comment interaction operations.
 */
@Repository
public interface UserCommentInteractionRepository
    extends JpaRepository<UserCommentInteraction, UserCommentInteractionKey> {

    /**
     * Finds interaction by comment ID and user ID.
     *
     * @param commentId the comment ID
     * @param userId    the user ID
     * @return optional interaction
     */
    Optional<UserCommentInteraction> findByCommentIdAndUserId(Long commentId, Long userId);

    /**
     * Finds interactions by comment ID.
     *
     * @param commentId the comment ID
     * @return list of interactions for the comment
     */
    List<UserCommentInteraction> findByCommentId(Long commentId);

    /**
     * Finds interactions by user ID.
     *
     * @param userId the user ID
     * @return list of interactions by the user
     */
    List<UserCommentInteraction> findByUserId(Long userId);

    /**
     * Finds interactions by comment ID and type.
     *
     * @param commentId the comment ID
     * @param type      the interaction type
     * @return list of interactions for the comment with the type
     */
    List<UserCommentInteraction> findByCommentIdAndType(Long commentId, InteractionType type);

    /**
     * Counts interactions by comment ID.
     *
     * @param commentId the comment ID
     * @return number of interactions for the comment
     */
    long countByCommentId(Long commentId);

    /**
     * Counts interactions by comment ID and type.
     *
     * @param commentId the comment ID
     * @param type      the interaction type
     * @return number of interactions for the comment with the type
     */
    long countByCommentIdAndType(Long commentId, InteractionType type);

    /**
     * Checks if interaction exists by comment ID and user ID.
     *
     * @param commentId the comment ID
     * @param userId    the user ID
     * @return true if interaction exists, false otherwise
     */
    boolean existsByCommentIdAndUserId(Long commentId, Long userId);

    /**
     * Deletes interaction by comment ID and user ID.
     *
     * @param commentId the comment ID
     * @param userId    the user ID
     */
    void deleteByCommentIdAndUserId(Long commentId, Long userId);
}
