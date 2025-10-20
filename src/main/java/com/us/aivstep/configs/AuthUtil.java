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

    public static String getCurrentUsername() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null || !(auth.getPrincipal() instanceof CustomUserDetails)) {
            throw new IllegalStateException(USER_NOT_AUTHENTICATED);
        }
        return ((CustomUserDetails) auth.getPrincipal()).getUsername();
    }
}
