package com.us.aivstep.dto.forum;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.Post;
import com.us.aivstep.entity.UserComment;
import com.us.aivstep.entity.UserPostInteraction;
import com.us.aivstep.entity.UserCommentInteraction;
import com.us.aivstep.enums.forum.InteractionType;
import lombok.Data;

/**
 * DTO for interaction response.
 */
@Data
public class InteractionResponse {
    
    @JsonProperty("post_id")
    private Long postId;
    
    @JsonProperty("comment_id")
    private Long commentId;
    
    @JsonProperty("user_id")
    private Long userId;
    
    private InteractionType type;
    
    @JsonProperty("like_count")
    private Integer likeCount;
    
    @JsonProperty("dislike_count")
    private Integer dislikeCount;
    
    /**
     * Creates InteractionResponse from UserPostInteraction entity.
     *
     * @param interaction the UserPostInteraction entity
     * @return InteractionResponse instance
     */
    public static InteractionResponse fromPostInteraction(UserPostInteraction interaction) {
        InteractionResponse response = new InteractionResponse();
        response.setPostId(interaction.getId().getPostId());
        response.setUserId(interaction.getId().getUserId());
        response.setType(interaction.getType());
        response.setLikeCount(interaction.getPost().getLikeCount());
        response.setDislikeCount(interaction.getPost().getDislikeCount());
        return response;
    }
    
    /**
     * Creates InteractionResponse from UserCommentInteraction entity.
     *
     * @param interaction the UserCommentInteraction entity
     * @return InteractionResponse instance
     */
    public static InteractionResponse fromCommentInteraction(UserCommentInteraction interaction) {
        InteractionResponse response = new InteractionResponse();
        response.setCommentId(interaction.getId().getCommentId());
        response.setUserId(interaction.getId().getUserId());
        response.setType(interaction.getType());
        response.setLikeCount(interaction.getComment().getLikeCount());
        response.setDislikeCount(interaction.getComment().getDislikeCount());
        return response;
    }
    
    /**
     * Creates InteractionResponse from Post entity with updated counts.
     *
     * @param post the Post entity
     * @param userId the user ID
     * @param type the interaction type
     * @return InteractionResponse instance
     */
    public static InteractionResponse fromPost(Post post, Long userId, InteractionType type) {
        InteractionResponse response = new InteractionResponse();
        response.setPostId(post.getId());
        response.setUserId(userId);
        response.setType(type);
        response.setLikeCount(post.getLikeCount());
        response.setDislikeCount(post.getDislikeCount());
        return response;
    }
    
    /**
     * Creates InteractionResponse from UserComment entity with updated counts.
     *
     * @param comment the UserComment entity
     * @param userId the user ID
     * @param type the interaction type
     * @return InteractionResponse instance
     */
    public static InteractionResponse fromComment(UserComment comment, Long userId, InteractionType type) {
        InteractionResponse response = new InteractionResponse();
        response.setCommentId(comment.getId());
        response.setUserId(userId);
        response.setType(type);
        response.setLikeCount(comment.getLikeCount());
        response.setDislikeCount(comment.getDislikeCount());
        return response;
    }
}
