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

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        UserModel currentUser = AuthUtil.getCurrentUser(request);
        if (currentUser != null) {
            response.sendRedirect(request.getContextPath()
                    + ("ADMIN".equalsIgnoreCase(currentUser.getUserRole()) ? "/admin/dashboard" : "/user/dashboard"));
            return;
        }
        request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String identity = request.getParameter("identity");
        String password = request.getParameter("password");

        if (identity == null || identity.isBlank() || password == null || password.isBlank()) {
            request.setAttribute("error", "Enter your email or phone and password.");
            request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
            return;
        }

        try {
            UserModel user = userDAO.getUserByIdentity(identity.trim());
            if (user == null || !PasswordUtil.checkPassword(password, user.getUserPassword())) {
                request.setAttribute("error", "Incorrect login details.");
                request.setAttribute("identity", identity);
                request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
                return;
            }

            user.setUserPassword(null);
            SessionUtil.setAttribute(request, AuthUtil.CURRENT_USER, user, AuthUtil.SESSION_TIMEOUT_SECONDS);
            CookieUtil.addCookie(response, "shringarRole", user.getUserRole(), AuthUtil.SESSION_TIMEOUT_SECONDS);

            response.sendRedirect(request.getContextPath()
                    + ("ADMIN".equalsIgnoreCase(user.getUserRole()) ? "/admin/dashboard" : "/user/dashboard"));
        } catch (Exception exception) {
            throw new ServletException("Unable to log in", exception);
        }
    }
}
