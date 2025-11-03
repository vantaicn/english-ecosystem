package com.us.aivstep.dto.vocabulary;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.Data;

@Data
public class VocabularyListResponse {
    
    @JsonProperty("vocabularies")
    private List<VocabularyListItemResponse> vocabularies;
    
    @JsonProperty("total_vocabularies")
    private Integer totalVocabularies;
    
    @JsonProperty("total_pages")
    private Integer totalPages;
    
    @JsonProperty("current_page")
    private Integer currentPage;
    
    @JsonProperty("page_size")
    private Integer pageSize;
}

