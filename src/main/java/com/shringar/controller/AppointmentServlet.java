package com.shringar.controller;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalTime;

import com.shringar.dao.BookingDAO;
import com.shringar.dao.ServiceDAO;
import com.shringar.dao.StaffDAO;
import com.shringar.model.BookingModel;
import com.shringar.model.UserModel;
import com.shringar.utils.AuthUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/appointment")
public class AppointmentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final ServiceDAO serviceDAO = new ServiceDAO();
    private final StaffDAO staffDAO = new StaffDAO();
    private final BookingDAO bookingDAO = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("currentUser", AuthUtil.getCurrentUser(request));
            request.setAttribute("services", serviceDAO.getAllServices());
            request.setAttribute("staffMembers", staffDAO.getAllStaff());
            request.setAttribute("todayDate", LocalDate.now().toString());
            request.getRequestDispatcher("/WEB-INF/views/appointment.jsp").forward(request, response);
        } catch (Exception exception) {
            throw new ServletException("Unable to load appointment page", exception);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        UserModel currentUser = AuthUtil.getCurrentUser(request);
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/login?message=Please+login+to+book");
            return;
        }

        String serviceId = request.getParameter("serviceId");
        String staffId = request.getParameter("staffId");
        String bookingDate = request.getParameter("bookingDate");
        String bookingTime = request.getParameter("bookingTime");
        String paymentMethod = request.getParameter("paymentMethod");

        request.setAttribute("selectedServiceId", serviceId);
        request.setAttribute("selectedStaffId", staffId);
        request.setAttribute("bookingDate", bookingDate);
        request.setAttribute("bookingTime", bookingTime);
        request.setAttribute("paymentMethod", paymentMethod);

        if (isBlank(serviceId) || isBlank(bookingDate) || isBlank(bookingTime) || isBlank(paymentMethod)) {
            request.setAttribute("error", "Choose a service, date, time, and payment method.");
            doGet(request, response);
            return;
        }

        try {
            LocalDate selectedDate = LocalDate.parse(bookingDate);
            if (selectedDate.isBefore(LocalDate.now())) {
                request.setAttribute("error", "Please select today or a future date.");
                doGet(request, response);
                return;
            }

            BookingModel booking = new BookingModel();
            booking.setUserId(currentUser.getUserId());
            booking.setServiceId(Integer.parseInt(serviceId));
            booking.setStaffId(isBlank(staffId) ? null : Integer.parseInt(staffId));
            booking.setBookingDate(selectedDate);
            booking.setBookingTime(LocalTime.parse(bookingTime));
            booking.setPaymentMethod(paymentMethod);

            boolean created = bookingDAO.createBooking(booking);
            if (!created) {
                request.setAttribute("error", "You already have a booking at that date and time.");
                doGet(request, response);
                return;
            }

            response.sendRedirect(request.getContextPath() + "/user/dashboard?message=Appointment+booked+successfully");
        } catch (Exception exception) {
            throw new ServletException("Unable to save appointment", exception);
        }
    }

    private boolean isBlank(String value) {
        return value == null || value.isBlank();
    }
}
