package com.shringar.controller;

import java.io.IOException;

import com.shringar.dao.UserDAO;
import com.shringar.model.UserModel;
import com.shringar.utils.AuthUtil;
import com.shringar.utils.CookieUtil;
import com.shringar.utils.PasswordUtil;
import com.shringar.utils.SessionUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (AuthUtil.isLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/user/dashboard");
            return;
        }
        request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String userName = request.getParameter("userName");
        String userEmail = request.getParameter("userEmail");
        String userPhone = request.getParameter("userPhone");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        request.setAttribute("userName", userName);
        request.setAttribute("userEmail", userEmail);
        request.setAttribute("userPhone", userPhone);

        if (isBlank(userName) || isBlank(userEmail) || isBlank(userPhone) || isBlank(password)) {
            request.setAttribute("error", "Complete all registration fields.");
            request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
            return;
        }

        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match.");
            request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
            return;
        }

        try {
            if (userDAO.existsByEmailOrPhone(userEmail.trim(), userPhone.trim())) {
                request.setAttribute("error", "Email or phone already exists.");
                request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
                return;
            }

            UserModel user = new UserModel();
            user.setUserName(userName.trim());
            user.setUserEmail(userEmail.trim());
            user.setUserPhone(userPhone.trim());
            user.setUserPassword(PasswordUtil.getHashPassword(password));
            user.setUserRole("CUSTOMER");

            userDAO.insertUser(user);

            UserModel savedUser = userDAO.getUserByIdentity(userEmail.trim());
            savedUser.setUserPassword(null);
            SessionUtil.setAttribute(request, AuthUtil.CURRENT_USER, savedUser, AuthUtil.SESSION_TIMEOUT_SECONDS);
            CookieUtil.addCookie(response, "shringarRole", savedUser.getUserRole(), AuthUtil.SESSION_TIMEOUT_SECONDS);

            response.sendRedirect(request.getContextPath() + "/appointment?message=Account+created.+Book+your+visit");
        } catch (Exception exception) {
            throw new ServletException("Unable to register user", exception);
        }
    }

    private boolean isBlank(String value) {
        return value == null || value.isBlank();
    }
}
