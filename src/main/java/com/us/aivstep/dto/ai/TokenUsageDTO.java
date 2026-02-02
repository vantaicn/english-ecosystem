package com.us.aivstep.dto.ai;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class TokenUsageDTO {
    private int promptTokens;
    private int completionTokens;
    private int totalTokens;
}