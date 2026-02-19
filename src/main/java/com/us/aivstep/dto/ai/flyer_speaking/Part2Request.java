package com.us.aivstep.dto.ai.flyer_speaking;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.List;

/**
 * Request DTO for Flyers Speaking Part 2: Information Exchange.
 * Sent as JSON body to AI service.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Part2Request {

    private String provider;
    private Double temperature;

    @JsonProperty("event_name")
    private String eventName;

    @JsonProperty("questions_to_ask")
    private List<String> questionsToAsk;

    @JsonProperty("questions_to_answer")
    private List<QuestionAnswerPair> questionsToAnswer;

    @JsonProperty("audio_base64")
    private String audioBase64;

    @JsonProperty("audio_mime_type")
    private String audioMimeType;
}
