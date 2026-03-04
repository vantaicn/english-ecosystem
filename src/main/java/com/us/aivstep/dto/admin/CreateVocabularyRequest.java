package com.us.aivstep.dto.admin;

import com.us.aivstep.enums.grammar.ContentLabel;
import com.us.aivstep.enums.vocabulary.VocabularyLevel;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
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
public class CreateVocabularyRequest {

    @NotNull(message = "Topic ID is required")
    private Long topicId;

    @NotBlank(message = "Part of speech is required")
    private String partOfSpeech;

    @NotBlank(message = "IPA is required")
    private String ipa;

    @NotBlank(message = "Word is required")
    private String word;

    @NotBlank(message = "Meaning is required")
    private String meaning;

    @NotBlank(message = "Definition is required")
    private String definition;

    private String example;

    private VocabularyLevel level;

    private ContentLabel label;
}
