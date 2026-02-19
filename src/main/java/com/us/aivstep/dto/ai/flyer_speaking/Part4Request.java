package com.us.aivstep.dto.ai.flyer_speaking;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.List;

/**
 * Request DTO for Flyers Speaking Part 4: Personal Questions.
 * Sent as JSON body to AI service.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Part4Request {

    private String provider;
    private Double temperature;

    private List<String> questions;

    @JsonProperty("audio_base64")
    private String audioBase64;

    @JsonProperty("audio_mime_type")
    private String audioMimeType;
}
