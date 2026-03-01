package com.us.aivstep.dto.exercise;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request DTO for explaining a grammar exercise via AI.
 * Input: question, answer (correct answer), explanation (short explanation from exercise).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class GrammarExerciseExplainRequest {

    /** Nội dung câu hỏi bài tập ngữ pháp. */
    @NotBlank(message = "question is required")
    @Size(max = 5000)
    private String question;

    /** Đáp án đúng (hoặc đáp án đã chọn). */
    @Size(max = 2000)
    private String answer;

    /** Giải thích ngắn có sẵn từ bài tập. */
    @Size(max = 2000)
    private String explanation;
}
