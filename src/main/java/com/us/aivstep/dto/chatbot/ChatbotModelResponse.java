package com.us.aivstep.dto.chatbot;

import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ChatbotModelResponse {
    private String modelName;
    private List<String> tags;
}
