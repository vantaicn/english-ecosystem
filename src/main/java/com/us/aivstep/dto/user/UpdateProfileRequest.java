package com.us.aivstep.dto.user;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO for updating user profile information.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class UpdateProfileRequest {
    
    @Size(max = 100, message = "Fullname must not exceed 100 characters")
    private String fullname;

    @Email(message = "Invalid email format")
    @Size(max = 100, message = "Email must not exceed 100 characters")
    private String email;

    @Pattern(
        regexp = "^(\\+84|0)\\d{9,10}$",
        message = "Invalid phone number format"
    )
    @Size(max = 15, message = "Phone number must not exceed 15 characters")
    private String phone;
}
