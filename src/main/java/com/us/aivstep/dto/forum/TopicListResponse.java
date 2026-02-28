package com.us.aivstep.dto.forum;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.Data;

/**
 * DTO for topic list response.
 */
@Data
public class TopicListResponse {

    @JsonProperty("topics")
    private List<TopicResponse> topics;

    @JsonProperty("total_topics")
    private Integer totalTopics;

    @JsonProperty("total_pages")
    private Integer totalPages;

    @JsonProperty("current_page")
    private Integer currentPage;

    @JsonProperty("page_size")
    private Integer pageSize;

    /** Tổng bài đăng (posts) across all POST topics in the system. */
    @JsonProperty("total_posts")
    private long totalPosts;

    /** Tổng tương tác (like + dislike) across all POST topics. */
    @JsonProperty("total_interactions")
    private long totalInteractions;

    /** Tổng comment across all POST topics. */
    @JsonProperty("total_comments")
    private long totalComments;
    
    /**
     * Creates TopicListResponse from list of topics (non-paginated).
     *
     * @param topics list of topics
     * @return TopicListResponse instance
     */
    public static TopicListResponse fromTopics(List<TopicResponse> topics) {
        TopicListResponse response = new TopicListResponse();
        response.setTopics(topics);
        response.setTotalTopics(topics.size());
        return response;
    }
    
    /**
     * Creates TopicListResponse from list of topics with pagination info.
     *
     * @param topics list of topics
     * @param totalTopics total number of topics
     * @param totalPages total number of pages
     * @param currentPage current page number (1-based)
     * @param pageSize page size
     * @return TopicListResponse instance
     */
    public static TopicListResponse fromTopicsWithPagination(List<TopicResponse> topics,
                                                             int totalTopics,
                                                             int totalPages,
                                                             int currentPage,
                                                             int pageSize) {
        TopicListResponse response = new TopicListResponse();
        response.setTopics(topics);
        response.setTotalTopics(totalTopics);
        response.setTotalPages(totalPages);
        response.setCurrentPage(currentPage);
        response.setPageSize(pageSize);
        response.setTotalPosts(0);
        response.setTotalInteractions(0);
        response.setTotalComments(0);
        return response;
    }

    /**
     * Same as fromTopicsWithPagination plus overall totals (posts, interactions, comments).
     */
    public static TopicListResponse fromTopicsWithPaginationAndTotals(
            List<TopicResponse> topics,
            int totalTopics,
            int totalPages,
            int currentPage,
            int pageSize,
            long totalPosts,
            long totalInteractions,
            long totalComments) {
        TopicListResponse response = new TopicListResponse();
        response.setTopics(topics);
        response.setTotalTopics(totalTopics);
        response.setTotalPages(totalPages);
        response.setCurrentPage(currentPage);
        response.setPageSize(pageSize);
        response.setTotalPosts(totalPosts);
        response.setTotalInteractions(totalInteractions);
        response.setTotalComments(totalComments);
        return response;
    }
}
