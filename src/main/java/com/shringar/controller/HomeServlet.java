package com.shringar.controller;

import java.io.IOException;

import com.shringar.dao.ServiceDAO;
import com.shringar.dao.StaffDAO;
import com.shringar.utils.AuthUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final ServiceDAO serviceDAO = new ServiceDAO();
    private final StaffDAO staffDAO = new StaffDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("currentUser", AuthUtil.getCurrentUser(request));
            request.setAttribute("featuredServices", serviceDAO.getFeaturedServices(6));
            request.setAttribute("staffMembers", staffDAO.getAllStaff());
            request.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(request, response);
        } catch (Exception exception) {
            throw new ServletException("Unable to load home page", exception);
        }
    }
}
