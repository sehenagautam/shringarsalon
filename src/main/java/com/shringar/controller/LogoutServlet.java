package com.shringar.controller;

import java.io.IOException;

import com.shringar.utils.CookieUtil;
import com.shringar.utils.SessionUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        SessionUtil.invalidateSession(request);
        CookieUtil.deleteCookie(response, "shringarRole");
        response.sendRedirect(request.getContextPath() + "/login?message=Logged+out+successfully");
    }
}
