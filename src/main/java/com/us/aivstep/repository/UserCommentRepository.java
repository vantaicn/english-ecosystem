package com.us.aivstep.repository;

import com.us.aivstep.entity.UserComment;
import com.us.aivstep.enums.forum.CommentStatus;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

/**
 * Repository interface for user comment operations.
 */
@Repository
public interface UserCommentRepository extends JpaRepository<UserComment, Long> {

    /**
     * Finds parent comments (comments without parent) for a post.
     *
     * @param postId the post ID
     * @param status the comment status
     * @return list of parent comments
     */
    @Query("SELECT c FROM UserComment c "
        + "LEFT JOIN FETCH c.author "
        + "LEFT JOIN FETCH c.replies r "
        + "LEFT JOIN FETCH r.author "
        + "WHERE c.postId = :postId AND c.parentCommentId IS NULL AND c.status = :status "
        + "ORDER BY c.createdAt ASC")
    List<UserComment> findParentCommentsByPostIdAndStatus(@Param("postId") Long postId,
                                                          @Param("status") CommentStatus status);

    /**
     * Finds comment by ID with author and replies.
     *
     * @param commentId the comment ID
     * @return optional comment with author and replies
     */
    @Query("SELECT c FROM UserComment c "
        + "LEFT JOIN FETCH c.author "
        + "LEFT JOIN FETCH c.replies r "
        + "LEFT JOIN FETCH r.author "
        + "WHERE c.id = :commentId")
    Optional<UserComment> findByIdWithDetails(@Param("commentId") Long commentId);

    /**
     * Finds comment by ID and author ID.
     *
     * @param commentId the comment ID
     * @param authorId  the author ID
     * @return optional comment
     */
    Optional<UserComment> findByIdAndAuthorId(Long commentId, Long authorId);

    /**
     * Updates comment like/dislike counts.
     *
     * @param commentId    the comment ID
     * @param likeCount    the new like count
     * @param dislikeCount the new dislike count
     */
    @Modifying(clearAutomatically = true, flushAutomatically = true)
    @Transactional
    @Query("UPDATE UserComment c SET c.likeCount = :likeCount, c.dislikeCount = :dislikeCount WHERE c.id = :commentId")
    void updateCommentCounts(@Param("commentId") Long commentId, @Param("likeCount") Integer likeCount,
                             @Param("dislikeCount") Integer dislikeCount);

    /**
     * Counts comments for posts in the given list.
     */
    long countByPostIdIn(List<Long> postIds);
}