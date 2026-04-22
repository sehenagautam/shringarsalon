package com.shringar.controller;

import java.io.IOException;
import java.util.List;

import com.shringar.dao.BookingDAO;
import com.shringar.dao.ServiceDAO;
import com.shringar.dao.UserDAO;
import com.shringar.model.BookingModel;
import com.shringar.model.UserModel;
import com.shringar.utils.AuthUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/user/dashboard")
public class UserDashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final UserDAO userDAO = new UserDAO();
    private final BookingDAO bookingDAO = new BookingDAO();
    private final ServiceDAO serviceDAO = new ServiceDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        UserModel sessionUser = AuthUtil.getCurrentUser(request);
        if (sessionUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        if ("ADMIN".equalsIgnoreCase(sessionUser.getUserRole())) {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard");
            return;
        }

        try {
            UserModel currentUser = userDAO.getUserById(sessionUser.getUserId());
            List<BookingModel> upcomingBookings = bookingDAO.getUpcomingBookingsForUser(sessionUser.getUserId());
            List<BookingModel> previousBookings = bookingDAO.getPreviousBookingsForUser(sessionUser.getUserId());

            double totalSpent = 0;
            for (BookingModel booking : previousBookings) {
                totalSpent += booking.getPaymentAmount();
            }

            request.setAttribute("currentUser", currentUser);
            request.setAttribute("upcomingBookings", upcomingBookings);
            request.setAttribute("previousBookings", previousBookings);
            request.setAttribute("totalSpent", totalSpent);
            request.setAttribute("recommendedServices", serviceDAO.getFeaturedServices(3));
            request.getRequestDispatcher("/WEB-INF/views/user-dashboard.jsp").forward(request, response);
        } catch (Exception exception) {
            throw new ServletException("Unable to load user dashboard", exception);
        }
    }
}
