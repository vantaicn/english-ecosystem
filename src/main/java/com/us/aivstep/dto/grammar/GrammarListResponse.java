package com.us.aivstep.dto.grammar;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import lombok.Data;

@Data
public class GrammarListResponse {
    
    @JsonProperty("grammars")
    private List<GrammarListItemResponse> grammars;
    
    @JsonProperty("total_grammars")
    private Integer totalGrammars;
    
    @JsonProperty("total_pages")
    private Integer totalPages;
    
    @JsonProperty("current_page")
    private Integer currentPage;
    
    @JsonProperty("page_size")
    private Integer pageSize;
}

