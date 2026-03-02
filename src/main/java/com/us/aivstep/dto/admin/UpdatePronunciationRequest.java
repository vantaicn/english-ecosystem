package com.us.aivstep.dto.admin;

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
public class UpdatePronunciationRequest {

    private String audioUrl;

    private String videoUrl;

    private String ipa;

    private String explanation;

    private Long confusingIpaId;

    private String differentiation;

    private String example;
}
