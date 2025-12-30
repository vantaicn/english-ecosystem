package com.us.aivstep.dto.common;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.Date;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class LearnStatusResponse {

    @JsonProperty("learned_at")
    private Date learnedAt;

    @JsonProperty("next_review_at")
    private Date nextReviewAt;
}


