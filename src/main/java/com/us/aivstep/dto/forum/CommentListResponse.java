package com.us.aivstep.dto.forum;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.Data;

/**
 * DTO for comment list response.
 */
@Data
public class CommentListResponse {
    
    @JsonProperty("parent_comments")
    private List<CommentResponse> parentComments;
    
    @JsonProperty("total_comments")
    private Integer totalComments;
    
    @JsonProperty("parent_count")
    private Integer parentCount;
    
    /**
     * Creates CommentListResponse from list of parent comments.
     *
     * @param parentComments list of parent comments
     * @return CommentListResponse instance
     */
    public static CommentListResponse fromParentComments(List<CommentResponse> parentComments) {
        CommentListResponse response = new CommentListResponse();
        response.setParentComments(parentComments);
        response.setParentCount(parentComments.size());
        
        // Calculate total comments including replies
        int totalComments = parentComments.stream()
                .mapToInt(comment -> countTotalComments(comment))
                .sum();
        response.setTotalComments(totalComments);
        
        return response;
    }
    
    /**
     * Recursively counts total comments including replies.
     *
     * @param comment the comment to count
     * @return total count including replies
     */
    private static int countTotalComments(CommentResponse comment) {
        int count = 1; // Count the comment itself
        
        if (comment.getReplies() != null) {
            count += comment.getReplies().stream()
                    .mapToInt(CommentListResponse::countTotalComments)
                    .sum();
        }
        
        return count;
    }
}
