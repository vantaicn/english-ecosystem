package com.us.aivstep.dto.forum;

import com.us.aivstep.enums.forum.InteractionType;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for user interactions (like/dislike).
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class InteractionRequest {
    
    @NotNull(message = "Interaction type cannot be null")
    private InteractionType type;
}
