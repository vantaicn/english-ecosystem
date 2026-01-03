package com.us.aivstep.dto.pronunciation;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.us.aivstep.entity.LearnPronunciationHistory;
import com.us.aivstep.entity.Pronunciation;
import java.util.Date;
import lombok.Data;

@Data
public class PronunciationDetailResponse {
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

    /**
     * Creates a PronunciationDetailResponse from a Pronunciation entity.
     *
     * @param pronunciation the pronunciation entity
     * @return the detail response
     */
    public static PronunciationDetailResponse fromEntity(Pronunciation pronunciation) {
        PronunciationDetailResponse response = new PronunciationDetailResponse();
        response.setId(pronunciation.getId());
        response.setAudioUrl(pronunciation.getAudioUrl());
        response.setVideoUrl(pronunciation.getVideoUrl());
        response.setIpa(pronunciation.getIpa());
        response.setExplanation(pronunciation.getExplanation());
        response.setConfusingIpaId(pronunciation.getConfusingIpaId());
        response.setDifferentiation(pronunciation.getDifferentiation());
        response.setExample(pronunciation.getExample());
        return response;
    }

    /**
     * Creates a PronunciationDetailResponse from a Pronunciation entity and learning history.
     *
     * @param pronunciation the pronunciation entity
     * @param history       the learning history (can be null)
     * @return the detail response
     */
    public static PronunciationDetailResponse fromEntity(Pronunciation pronunciation,
                                                         LearnPronunciationHistory history) {
        PronunciationDetailResponse response = fromEntity(pronunciation);
        if (history != null) {
            response.setLearnedAt(history.getLearnedAt());
            response.setNextReviewAt(history.getNextReviewAt());
        }
        return response;
    }
}
