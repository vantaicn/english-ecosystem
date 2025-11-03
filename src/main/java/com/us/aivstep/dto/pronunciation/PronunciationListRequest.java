package com.us.aivstep.dto.pronunciation;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.Min;
import lombok.Data;

@Data
public class PronunciationListRequest {

    @JsonProperty("filter")
    private String filter = "all"; // all, learned, not_learned

    @JsonProperty("page")
    @Min(value = 1, message = "Page must be at least 1")
    private Integer page = 1; // 1-based pagination

    @JsonProperty("size")
    @Min(value = 1, message = "Size must be at least 1")
    private Integer size = 10;
}

