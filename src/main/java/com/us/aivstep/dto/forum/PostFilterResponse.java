package com.us.aivstep.dto.forum;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.Post;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;
import lombok.Data;

/**
 * DTO for filtered post list response.
 */
@Data
public class PostFilterResponse {

    @JsonProperty("posts")
    private List<PostResponse> posts;

    @JsonProperty("total_posts")
    private Integer totalPosts;

    @JsonProperty("total_pages")
    private Integer totalPages;

    @JsonProperty("current_page")
    private Integer currentPage;

    @JsonProperty("page_size")
    private Integer pageSize;

    /**
     * Creates PostFilterResponse from list of posts and pagination info.
     *
     * @param posts       list of posts
     * @param totalPosts  total number of posts
     * @param totalPages  total number of pages
     * @param currentPage current page number
     * @param pageSize    page size
     * @return PostFilterResponse instance
     */
    public static PostFilterResponse fromPosts(List<Post> posts,
                                               int totalPosts,
                                               int totalPages,
                                               int currentPage,
                                               int pageSize) {
        PostFilterResponse response = new PostFilterResponse();
        response.setPosts(posts.stream()
            .map(PostResponse::fromEntity)
            .collect(Collectors.toList()));
        response.setTotalPosts(totalPosts);
        response.setTotalPages(totalPages);
        response.setCurrentPage(currentPage);
        response.setPageSize(pageSize);
        return response;
    }
}
