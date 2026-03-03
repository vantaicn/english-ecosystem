package com.us.aivstep.dto.analytics;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Top-level response wrapping all analytics domains for a user.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UserAnalyticsResponse {
    private OverallProfile overallProfile;
    private GrammarExerciseStats grammarStats;
    private PronunciationExerciseStats pronunciationStats;
    private ListeningExerciseStats listeningExerciseStats;
    private VstepOverallStats vstepStats;
    private FlyersOverallStats flyersStats;
}
