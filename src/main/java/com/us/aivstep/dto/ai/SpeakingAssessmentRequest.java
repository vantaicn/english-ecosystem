package com.us.aivstep.dto.ai;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for speaking assessment request to AI service.
 * Supports full test assessment with multiple parts.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SpeakingAssessmentRequest {
    
    @JsonProperty("parts_data")
    private List<PartData> partsData;
    
    @JsonProperty("provider")
    private String provider;
    
    @JsonProperty("temperature")
    private Double temperature;
    
    /**
     * Nested class for individual part data.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class PartData {
        
        @JsonProperty("audio_base64")
        private String audioBase64;
        
        @JsonProperty("audio_mime_type")
        private String audioMimeType;
        
        @JsonProperty("part")
        private String part;
        
        @JsonProperty("question")
        private String question;
    }
}
