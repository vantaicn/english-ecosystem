package com.us.aivstep.dto.admin;

import com.us.aivstep.enums.grammar.ContentLabel;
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
public class UpdateGrammarRequest {

    private String name;

    private String content;

    private String example;

    private ContentLabel label;
}
