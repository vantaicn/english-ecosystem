package com.us.aivstep.dto.admin;

import jakarta.validation.constraints.NotBlank;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CreatePronunciationRequest {

    @NotBlank(message = "Audio URL is required")
    private String audioUrl;

    private String videoUrl;

    private String ipa;

    private String explanation;

    private Long confusingIpaId;

    private String differentiation;

    private String example;
}
