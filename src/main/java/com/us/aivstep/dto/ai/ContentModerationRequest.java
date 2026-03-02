package com.us.aivstep.dto.ai;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request DTO for AI content moderation.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ContentModerationRequest {

    @JsonProperty("post_id")
    private Long postId;

    private String title;

    private String content;

    private String provider;

    private Double temperature;
}
