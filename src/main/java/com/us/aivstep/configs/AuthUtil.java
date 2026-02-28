package com.us.aivstep.configs;

import static com.us.aivstep.constant.Message.USER_NOT_AUTHENTICATED;

import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;

public class AuthUtil {

    public static Long getCurrentUserId() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null || !(auth.getPrincipal() instanceof CustomUserDetails)) {
            throw new IllegalStateException(USER_NOT_AUTHENTICATED);
        }
        return ((CustomUserDetails) auth.getPrincipal()).getId();
    }

    /**
     * Returns the current user ID if authenticated, or null if not.
     * Use for endpoints that work for both anonymous and logged-in users (e.g. to fill user_liked/user_disliked).
     */
    public static Long getCurrentUserIdOrNull() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null || !(auth.getPrincipal() instanceof CustomUserDetails)) {
            return null;
        }
        return ((CustomUserDetails) auth.getPrincipal()).getId();
    }

    public static String getCurrentUsername() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null || !(auth.getPrincipal() instanceof CustomUserDetails)) {
            throw new IllegalStateException(USER_NOT_AUTHENTICATED);
        }
        return ((CustomUserDetails) auth.getPrincipal()).getUsername();
    }
}
