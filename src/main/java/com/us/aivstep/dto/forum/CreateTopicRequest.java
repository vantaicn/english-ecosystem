package com.us.aivstep.dto.forum;

import com.us.aivstep.enums.forum.TopicType;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for creating a new topic.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class CreateTopicRequest {
    
    @NotBlank(message = "Name cannot be empty")
    @Size(min = 1, max = 255, message = "Name must be between 1 and 255 characters")
    private String name;
    
    @NotNull(message = "Type cannot be null")
    private TopicType type;
}

