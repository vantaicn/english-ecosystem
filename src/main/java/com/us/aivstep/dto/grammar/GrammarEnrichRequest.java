package com.us.aivstep.dto.grammar;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request DTO for enriching a grammar lesson with AI-generated examples and explanations.
 * Input: name, content, example from the grammar lesson.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class GrammarEnrichRequest {

    /** Tên điểm ngữ pháp (e.g. Thì Hiện Tại Đơn - Simple Present). */
    @NotBlank(message = "name is required")
    @Size(max = 500)
    private String name;

    /** Nội dung bài học: công thức, cách dùng, dấu hiệu (Markdown). */
    @NotBlank(message = "content is required")
    @Size(max = 20000)
    private String content;

    /** Ví dụ có sẵn trong bài (có thể rỗng). */
    @Size(max = 10000)
    private String example;
}
