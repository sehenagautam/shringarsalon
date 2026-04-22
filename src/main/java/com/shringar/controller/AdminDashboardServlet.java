package com.shringar.controller;

import java.io.IOException;
import java.util.List;

import com.shringar.dao.BookingDAO;
import com.shringar.dao.ServiceDAO;
import com.shringar.dao.UserDAO;
import com.shringar.model.BookingModel;
import com.shringar.model.ReportRowModel;
import com.shringar.utils.AuthUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final BookingDAO bookingDAO = new BookingDAO();
    private final UserDAO userDAO = new UserDAO();
    private final ServiceDAO serviceDAO = new ServiceDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        String status = request.getParameter("status");

        try {
            List<BookingModel> bookings = bookingDAO.getBookingsForAdmin(keyword, status);
            List<ReportRowModel> monthlyReport = bookingDAO.getMonthlyReport();
            List<ReportRowModel> yearlyReport = bookingDAO.getYearlyReport();

            request.setAttribute("currentUser", AuthUtil.getCurrentUser(request));
            request.setAttribute("bookings", bookings);
            request.setAttribute("monthlyReport", monthlyReport);
            request.setAttribute("yearlyReport", yearlyReport);
            request.setAttribute("featuredServices", serviceDAO.getFeaturedServices(3));
            request.setAttribute("totalBookings", bookingDAO.countAllBookings());
            request.setAttribute("todayBookings", bookingDAO.countTodayBookings());
            request.setAttribute("completedBookings", bookingDAO.countCompletedBookings());
            request.setAttribute("customerCount", userDAO.countCustomers());
            request.setAttribute("totalRevenue", bookingDAO.totalRevenue());
            request.setAttribute("keyword", keyword);
            request.setAttribute("status", status);
            request.getRequestDispatcher("/WEB-INF/views/admin-dashboard.jsp").forward(request, response);
        } catch (Exception exception) {
            throw new ServletException("Unable to load admin dashboard", exception);
        }
    }
}
