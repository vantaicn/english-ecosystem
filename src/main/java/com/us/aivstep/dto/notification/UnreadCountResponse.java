package com.us.aivstep.dto.notification;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class UnreadCountResponse {
    
    @JsonProperty("unread_count")
    private Integer unreadCount;
}

