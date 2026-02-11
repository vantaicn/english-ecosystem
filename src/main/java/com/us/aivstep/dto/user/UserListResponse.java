package com.us.aivstep.dto.user;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.User;
import java.time.Instant;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;
import lombok.Data;

/**
 * DTO for user list response.
 */
@Data
public class UserListResponse {
    private List<UserProfileResponse> users;
    
    @JsonProperty("total_elements")
    private int totalElements;
    
    @JsonProperty("total_pages")
    private int totalPages;
    
    @JsonProperty("current_page")
    private int currentPage;
    
    @JsonProperty("page_size")
    private int pageSize;

    /**
     * Creates UserListResponse from list of User entities.
     *
     * @param users list of User entities
     * @param totalElements total number of elements
     * @param totalPages total number of pages
     * @param currentPage current page number
     * @param pageSize page size
     * @return UserListResponse instance
     */
    public static UserListResponse fromEntities(
            List<User> users, int totalElements,
            int totalPages,
            int currentPage,
            int pageSize
    ) {
        UserListResponse response = new UserListResponse();
        response.setUsers(users.stream()
                .map(UserProfileResponse::fromEntity)
                .collect(Collectors.toList()));
        response.setTotalElements(totalElements);
        response.setTotalPages(totalPages);
        response.setCurrentPage(currentPage);
        response.setPageSize(pageSize);
        return response;
    }
}
