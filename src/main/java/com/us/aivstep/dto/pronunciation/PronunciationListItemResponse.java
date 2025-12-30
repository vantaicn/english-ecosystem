package com.us.aivstep.dto.pronunciation;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.Date;
import lombok.Data;

@Data
public class PronunciationListItemResponse {
    private Long id;

    @JsonProperty("audio_url")
    private String audioUrl;

    @JsonProperty("video_url")
    private String videoUrl;

    private String ipa;
    private String explanation;

    @JsonProperty("confusing_ipa_id")
    private Long confusingIpaId;

    private String differentiation;
    private String example;

    @JsonProperty("learned_at")
    private Date learnedAt;

    @JsonProperty("next_review_at")
    private Date nextReviewAt;
}

