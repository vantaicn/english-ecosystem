package com.us.aivstep.dto.auth;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;

/**
 * Login request. The "email" field accepts either email or phone number; backend will try both.
 */
@AllArgsConstructor
public class LoginRequest {
    @NotBlank(message = "Email or phone cannot be empty")
    @Size(min = 4, max = 100, message = "Email or phone must be 4-100 characters")
    private String email;

    @NotBlank(message = "Password cannot be empty")
    @Size(min = 6, message = "Password must be at least 6 characters")
    private String password;

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }
}
