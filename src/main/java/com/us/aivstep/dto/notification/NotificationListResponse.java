package com.us.aivstep.dto.notification;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.Data;

@Data
public class NotificationListResponse {
    
    @JsonProperty("notifications")
    private List<NotificationResponse> notifications;
    
    @JsonProperty("total_notifications")
    private Integer totalNotifications;
    
    @JsonProperty("total_pages")
    private Integer totalPages;
    
    @JsonProperty("current_page")
    private Integer currentPage;
    
    @JsonProperty("page_size")
    private Integer pageSize;
}

