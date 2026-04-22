package com.shringar.utils;

import com.shringar.model.UserModel;

import jakarta.servlet.http.HttpServletRequest;

public class AuthUtil {

    public static final String CURRENT_USER = "currentUser";
    public static final int SESSION_TIMEOUT_SECONDS = 60 * 30;

    private AuthUtil() {
    }

    public static UserModel getCurrentUser(HttpServletRequest request) {
        Object user = SessionUtil.getAttribute(request, CURRENT_USER);
        return user instanceof UserModel ? (UserModel) user : null;
    }

    public static boolean isLoggedIn(HttpServletRequest request) {
        return getCurrentUser(request) != null;
    }

    public static boolean isAdmin(HttpServletRequest request) {
        UserModel user = getCurrentUser(request);
        return user != null && "ADMIN".equalsIgnoreCase(user.getUserRole());
    }
}
