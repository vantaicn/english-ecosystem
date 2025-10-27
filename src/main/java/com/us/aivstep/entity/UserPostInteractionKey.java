package com.us.aivstep.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;
import java.io.Serializable;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Composite key for user post interactions.
 */
@Embeddable
@Data
@NoArgsConstructor
@AllArgsConstructor
public class UserPostInteractionKey implements Serializable {
    @Column(name = "post_id")
    private Long postId;

    @Column(name = "user_id")
    private Long userId;
}
