package com.us.aivstep.dto.ai.flyer_speaking;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.List;

/**
 * Request DTO for Flyers Speaking Part 3: Picture Story.
 * Sent as JSON body to AI service.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Part3Request {

    private String provider;
    private Double temperature;

    @JsonProperty("story_title")
    private String storyTitle;

    @JsonProperty("pictures_description")
    private List<String> picturesDescription;

    @JsonProperty("audio_base64")
    private String audioBase64;

    @JsonProperty("audio_mime_type")
    private String audioMimeType;
}
