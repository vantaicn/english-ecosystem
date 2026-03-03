package com.us.aivstep.dto.analytics.common;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * An item with its frequency count, used for common strengths/improvements.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FrequencyItem {
    private String content;
    private int count;
}
