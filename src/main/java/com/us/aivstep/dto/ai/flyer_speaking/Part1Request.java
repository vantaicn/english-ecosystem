package com.us.aivstep.dto.ai.flyer_speaking;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.List;

/**
 * Request DTO for Flyers Speaking Part 1: Find the Differences.
 * Sent as JSON body to AI service.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Part1Request {

    private String provider;
    private Double temperature;

    @JsonProperty("picture_a_base64")
    private String pictureABase64;

    @JsonProperty("picture_a_mime_type")
    private String pictureAMimeType;

    @JsonProperty("picture_b_base64")
    private String pictureBBase64;

    @JsonProperty("picture_b_mime_type")
    private String pictureBMimeType;

    @JsonProperty("audio_base64")
    private String audioBase64;

    @JsonProperty("audio_mime_type")
    private String audioMimeType;

    @JsonProperty("expected_differences")
    private List<String> expectedDifferences;
}
