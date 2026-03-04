package com.us.aivstep.dto.admin;

import com.us.aivstep.enums.grammar.ContentLabel;
import com.us.aivstep.enums.vocabulary.VocabularyLevel;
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
public class UpdateVocabularyRequest {

    private Long topicId;

    private String partOfSpeech;

    private String ipa;

    private String word;

    private String meaning;

    private String definition;

    private String example;

    private VocabularyLevel level;

    private ContentLabel label;
}
