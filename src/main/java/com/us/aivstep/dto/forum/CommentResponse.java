package com.us.aivstep.dto.forum;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.User;
import com.us.aivstep.entity.UserComment;
import com.us.aivstep.enums.forum.CommentStatus;
import com.us.aivstep.enums.forum.InteractionType;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;
import lombok.Data;

/**
 * DTO for comment response.
 */
@Data
public class CommentResponse {
    private Long id;
    private String content;
    
    @JsonProperty("author_id")
    private Long authorId;
    
    @JsonProperty("post_id")
    private Long postId;
    
    @JsonProperty("parent_comment_id")
    private Long parentCommentId;
    
    @JsonProperty("like_count")
    private Integer likeCount;
    
    @JsonProperty("dislike_count")
    private Integer dislikeCount;

    @JsonProperty("user_liked")
    private boolean userLiked;

    @JsonProperty("user_disliked")
    private boolean userDisliked;
    
    private String status;
    
    @JsonProperty("created_at")
    private Date createdAt;
    
    @JsonProperty("updated_at")
    private Date updatedAt;
    
    // Author information
    @JsonProperty("author")
    private AuthorInfo authorInfo;
    
    // Replies (for parent comments)
    private List<CommentResponse> replies;
    
    @Data
    public static class AuthorInfo {
        private Long id;
        private String fullname;
        private String email;
        private String avatarUrl;
        
        public static AuthorInfo fromUser(User user) {
            AuthorInfo authorInfo = new AuthorInfo();
            authorInfo.setId(user.getId());
            authorInfo.setFullname(user.getFullname());
            authorInfo.setEmail(user.getEmail());
            authorInfo.setAvatarUrl(user.getAvatarUrl());
            return authorInfo;
        }
    }
    
    /**
     * Creates CommentResponse from UserComment entity.
     *
     * @param comment the UserComment entity
     * @return CommentResponse instance
     */
    public static CommentResponse fromEntity(UserComment comment) {
        CommentResponse response = new CommentResponse();
        response.setId(comment.getId());
        response.setContent(comment.getContent());
        response.setAuthorId(comment.getAuthorId());
        response.setPostId(comment.getPostId());
        response.setParentCommentId(comment.getParentCommentId());
        response.setLikeCount(comment.getLikeCount());
        response.setDislikeCount(comment.getDislikeCount());
        response.setStatus(comment.getStatus().toString());
        response.setCreatedAt(comment.getCreatedAt());
        response.setUpdatedAt(comment.getUpdatedAt());
        response.setUserLiked(false);
        response.setUserDisliked(false);
        
        // Set author information if available
        if (comment.getAuthor() != null) {
            response.setAuthorInfo(AuthorInfo.fromUser(comment.getAuthor()));
        }
        
        // Set replies if available (for parent comments); only include PUBLISHED replies
        if (comment.getReplies() != null && !comment.getReplies().isEmpty()) {
            response.setReplies(comment.getReplies().stream()
                    .filter(r -> r.getStatus() == CommentStatus.PUBLISHED)
                    .map(CommentResponse::fromEntity)
                    .collect(Collectors.toList()));
        }
        
        return response;
    }

    /**
     * Sets the current user's like/dislike state on this comment (and optionally on replies).
     */
    public void setUserInteraction(InteractionType type) {
        if (type == null) {
            userLiked = false;
            userDisliked = false;
        } else {
            userLiked = (type == InteractionType.LIKE);
            userDisliked = (type == InteractionType.DISLIKE);
        }
    }
}
