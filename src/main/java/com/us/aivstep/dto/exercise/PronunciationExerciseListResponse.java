package com.us.aivstep.dto.exercise;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.Data;

@Data
public class PronunciationExerciseListResponse {
    
    @JsonProperty("exercises")
    private List<PronunciationExerciseListItemResponse> exercises;
    
    @JsonProperty("total_exercises")
    private Integer totalExercises;
    
    @JsonProperty("total_pages")
    private Integer totalPages;
    
    @JsonProperty("current_page")
    private Integer currentPage;
    
    @JsonProperty("page_size")
    private Integer pageSize;
}

