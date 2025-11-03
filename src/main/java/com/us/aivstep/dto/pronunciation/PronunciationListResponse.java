package com.us.aivstep.dto.pronunciation;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.Data;

@Data
public class PronunciationListResponse {
    
    @JsonProperty("pronunciations")
    private List<PronunciationListItemResponse> pronunciations;
    
    @JsonProperty("total_pronunciations")
    private Integer totalPronunciations;
    
    @JsonProperty("total_pages")
    private Integer totalPages;
    
    @JsonProperty("current_page")
    private Integer currentPage;
    
    @JsonProperty("page_size")
    private Integer pageSize;
}

