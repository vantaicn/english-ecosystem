package com.us.aivstep.dto.ai.flyer_speaking;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Part2Response {
    private String part;
    
    @JsonProperty("question_phase")
    private QuestionPhaseResult questionPhase;
    
    @JsonProperty("answer_phase")
    private AnswerPhaseResult answerPhase;
    
    @JsonProperty("grammar_feedback")
    private String grammarFeedback;
    
    private Double score;
    
    private String provider;
    private String model;
    
    @JsonProperty("tokens_used")
    private Integer tokensUsed;

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class QuestionPhaseResult {
        private String accuracy;
        
        @JsonProperty("questions_asked")
        private List<String> questionsAsked;
        
        private String feedback;
    }

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class AnswerPhaseResult {
        private String accuracy;
        
        @JsonProperty("answers_given")
        private List<String> answersGiven;
        
        private String feedback;
    }
}
