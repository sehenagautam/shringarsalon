package com.shringar.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.Time;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.Month;
import java.util.ArrayList;
import java.util.List;

import com.shringar.model.BookingModel;
import com.shringar.model.ReportRowModel;
import com.shringar.utils.DBconfig;

public class BookingDAO {

    public boolean createBooking(BookingModel booking) throws Exception {
        String duplicateSql = "SELECT COUNT(*) FROM Booking WHERE UserID = ? AND BookingDate = ? AND BookingTime = ? "
                + "AND BookingStatus <> 'CANCELLED'";
        String bookingSql = "INSERT INTO Booking (UserID, ServiceID, StaffID, BookingDate, BookingTime, BookingStatus) "
                + "VALUES (?, ?, ?, ?, ?, 'PENDING')";
        String paymentSql = "INSERT INTO Payment (BookingID, PaymentAmount, PaymentMethod, PaymentStatus) "
                + "VALUES (?, ?, ?, 'PENDING')";

        try (Connection connection = DBconfig.getConnection()) {
            connection.setAutoCommit(false);
            try {
                try (PreparedStatement duplicateStatement = connection.prepareStatement(duplicateSql)) {
                    duplicateStatement.setInt(1, booking.getUserId());
                    duplicateStatement.setDate(2, Date.valueOf(booking.getBookingDate()));
                    duplicateStatement.setTime(3, Time.valueOf(booking.getBookingTime()));
                    try (ResultSet resultSet = duplicateStatement.executeQuery()) {
                        if (resultSet.next() && resultSet.getInt(1) > 0) {
                            connection.rollback();
                            return false;
                        }
                    }
                }

                int bookingId;
                try (PreparedStatement bookingStatement = connection.prepareStatement(bookingSql,
                        Statement.RETURN_GENERATED_KEYS)) {
                    bookingStatement.setInt(1, booking.getUserId());
                    bookingStatement.setInt(2, booking.getServiceId());
                    if (booking.getStaffId() == null || booking.getStaffId() == 0) {
                        bookingStatement.setNull(3, java.sql.Types.INTEGER);
                    } else {
                        bookingStatement.setInt(3, booking.getStaffId());
                    }
                    bookingStatement.setDate(4, Date.valueOf(booking.getBookingDate()));
                    bookingStatement.setTime(5, Time.valueOf(booking.getBookingTime()));
                    bookingStatement.executeUpdate();

                    try (ResultSet keys = bookingStatement.getGeneratedKeys()) {
                        if (!keys.next()) {
                            throw new IllegalStateException("Booking id was not generated");
                        }
                        bookingId = keys.getInt(1);
                    }
                }

                double paymentAmount = getBookingPrice(connection, booking.getServiceId(), booking.getBookingDate());
                booking.setBlackFridayDiscount(isBlackFriday(booking.getBookingDate()));
                booking.setPaymentAmount(paymentAmount);

                try (PreparedStatement paymentStatement = connection.prepareStatement(paymentSql)) {
                    paymentStatement.setInt(1, bookingId);
                    paymentStatement.setDouble(2, paymentAmount);
                    paymentStatement.setString(3, booking.getPaymentMethod());
                    paymentStatement.executeUpdate();
                }

                connection.commit();
                return true;
            } catch (Exception exception) {
                connection.rollback();
                throw exception;
            } finally {
                connection.setAutoCommit(true);
            }
        }
    }

    public List<BookingModel> getUpcomingBookingsForUser(int userId) throws Exception {
        String sql = baseBookingSql() + "WHERE b.UserID = ? AND b.BookingDate >= CURDATE() "
                + "ORDER BY b.BookingDate, b.BookingTime";
        return getBookings(sql, userId);
    }

    public List<BookingModel> getPreviousBookingsForUser(int userId) throws Exception {
        String sql = baseBookingSql() + "WHERE b.UserID = ? AND b.BookingDate < CURDATE() "
                + "ORDER BY b.BookingDate DESC, b.BookingTime DESC";
        return getBookings(sql, userId);
    }

    public List<BookingModel> getBookingsForAdmin(String keyword, String status) throws Exception {
        StringBuilder sql = new StringBuilder(baseBookingSql())
                .append("WHERE 1=1 ");
        List<Object> params = new ArrayList<>();

        if (keyword != null && !keyword.isBlank()) {
            sql.append("AND (u.UserName LIKE ? OR u.UserEmail LIKE ? OR u.UserPhone LIKE ? ")
                    .append("OR s.ServiceName LIKE ? OR IFNULL(st.StaffName, '') LIKE ?) ");
            String likeValue = "%" + keyword.trim() + "%";
            for (int index = 0; index < 5; index++) {
                params.add(likeValue);
            }
        }

        if (status != null && !status.isBlank()) {
            sql.append("AND b.BookingStatus = ? ");
            params.add(status.trim());
        }

        sql.append("ORDER BY b.BookingDate DESC, b.BookingTime DESC");
        return getBookings(sql.toString(), params.toArray());
    }

    public int countAllBookings() throws Exception {
        return getIntValue("SELECT COUNT(*) FROM Booking");
    }

    public int countTodayBookings() throws Exception {
        return getIntValue("SELECT COUNT(*) FROM Booking WHERE BookingDate = CURDATE()");
    }

    public int countCompletedBookings() throws Exception {
        return getIntValue("SELECT COUNT(*) FROM Booking WHERE BookingStatus = 'COMPLETED'");
    }

    public double totalRevenue() throws Exception {
        return getDoubleValue(
                "SELECT COALESCE(SUM(PaymentAmount), 0) FROM Payment WHERE PaymentStatus IN ('PENDING', 'PAID')");
    }

    public List<ReportRowModel> getMonthlyReport() throws Exception {
        String sql = "SELECT DATE_FORMAT(b.BookingDate, '%b %Y') AS PeriodLabel, "
                + "COUNT(*) AS TotalBookings, COALESCE(SUM(p.PaymentAmount), 0) AS TotalRevenue "
                + "FROM Booking b LEFT JOIN Payment p ON p.BookingID = b.BookingID "
                + "WHERE YEAR(b.BookingDate) = YEAR(CURDATE()) "
                + "GROUP BY YEAR(b.BookingDate), MONTH(b.BookingDate) "
                + "ORDER BY YEAR(b.BookingDate), MONTH(b.BookingDate)";
        return getReportRows(sql);
    }

    public List<ReportRowModel> getYearlyReport() throws Exception {
        String sql = "SELECT YEAR(b.BookingDate) AS PeriodLabel, COUNT(*) AS TotalBookings, "
                + "COALESCE(SUM(p.PaymentAmount), 0) AS TotalRevenue "
                + "FROM Booking b LEFT JOIN Payment p ON p.BookingID = b.BookingID "
                + "GROUP BY YEAR(b.BookingDate) ORDER BY YEAR(b.BookingDate)";
        return getReportRows(sql);
    }

    private List<BookingModel> getBookings(String sql, Object... params) throws Exception {
        List<BookingModel> bookings = new ArrayList<>();
        try (Connection connection = DBconfig.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql)) {
            bindParams(statement, params);
            try (ResultSet resultSet = statement.executeQuery()) {
                while (resultSet.next()) {
                    bookings.add(mapBooking(resultSet));
                }
            }
        }
        return bookings;
    }

    private List<ReportRowModel> getReportRows(String sql) throws Exception {
        List<ReportRowModel> rows = new ArrayList<>();
        double previousRevenue = 0;
        try (Connection connection = DBconfig.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql);
                ResultSet resultSet = statement.executeQuery()) {
            while (resultSet.next()) {
                ReportRowModel row = new ReportRowModel();
                row.setPeriodLabel(resultSet.getString("PeriodLabel"));
                row.setTotalBookings(resultSet.getInt("TotalBookings"));
                row.setTotalRevenue(resultSet.getDouble("TotalRevenue"));
                row.setGrowthPercentage(previousRevenue == 0 ? 0
                        : ((row.getTotalRevenue() - previousRevenue) / previousRevenue) * 100);
                previousRevenue = row.getTotalRevenue();
                rows.add(row);
            }
        }
        return rows;
    }

    private BookingModel mapBooking(ResultSet resultSet) throws Exception {
        BookingModel booking = new BookingModel();
        booking.setBookingId(resultSet.getInt("BookingID"));
        booking.setUserId(resultSet.getInt("UserID"));
        booking.setServiceId(resultSet.getInt("ServiceID"));
        int staffId = resultSet.getInt("StaffID");
        booking.setStaffId(resultSet.wasNull() ? null : staffId);
        booking.setBookingDate(resultSet.getDate("BookingDate").toLocalDate());
        booking.setBookingTime(resultSet.getTime("BookingTime").toLocalTime());
        booking.setBookingStatus(resultSet.getString("BookingStatus"));
        booking.setUserName(resultSet.getString("UserName"));
        booking.setUserEmail(resultSet.getString("UserEmail"));
        booking.setUserPhone(resultSet.getString("UserPhone"));
        booking.setServiceName(resultSet.getString("ServiceName"));
        booking.setCategoryName(resultSet.getString("CategoryName"));
        booking.setStaffName(resultSet.getString("StaffName"));
        booking.setServicePrice(resultSet.getDouble("ServicePrice"));
        booking.setPaymentAmount(resultSet.getDouble("PaymentAmount"));
        booking.setPaymentMethod(resultSet.getString("PaymentMethod"));
        booking.setPaymentStatus(resultSet.getString("PaymentStatus"));
        booking.setBlackFridayDiscount(isBlackFriday(booking.getBookingDate()));
        return booking;
    }

    private String baseBookingSql() {
        return "SELECT b.*, u.UserName, u.UserEmail, u.UserPhone, s.ServiceName, s.ServicePrice, "
                + "c.CategoryName, st.StaffName, p.PaymentAmount, p.PaymentMethod, p.PaymentStatus "
                + "FROM Booking b "
                + "JOIN `User` u ON u.UserID = b.UserID "
                + "JOIN Service s ON s.ServiceID = b.ServiceID "
                + "JOIN Category c ON c.CategoryID = s.CategoryID "
                + "LEFT JOIN Staff st ON st.StaffID = b.StaffID "
                + "LEFT JOIN Payment p ON p.BookingID = b.BookingID ";
    }

    private double getBookingPrice(Connection connection, int serviceId, LocalDate bookingDate) throws Exception {
        try (PreparedStatement statement = connection.prepareStatement(
                "SELECT ServicePrice FROM Service WHERE ServiceID = ?")) {
            statement.setInt(1, serviceId);
            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                    double servicePrice = resultSet.getDouble(1);
                    return isBlackFriday(bookingDate) ? servicePrice * 0.75 : servicePrice;
                }
            }
        }
        throw new IllegalArgumentException("Selected service was not found");
    }

    private boolean isBlackFriday(LocalDate bookingDate) {
        if (bookingDate == null || bookingDate.getMonth() != Month.NOVEMBER) {
            return false;
        }
        LocalDate day = bookingDate.withDayOfMonth(bookingDate.lengthOfMonth());
        while (day.getDayOfWeek() != DayOfWeek.FRIDAY) {
            day = day.minusDays(1);
        }
        return bookingDate.equals(day);
    }

    private int getIntValue(String sql) throws Exception {
        try (Connection connection = DBconfig.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql);
                ResultSet resultSet = statement.executeQuery()) {
            return resultSet.next() ? resultSet.getInt(1) : 0;
        }
    }

    private double getDoubleValue(String sql) throws Exception {
        try (Connection connection = DBconfig.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql);
                ResultSet resultSet = statement.executeQuery()) {
            return resultSet.next() ? resultSet.getDouble(1) : 0;
        }
    }

    private void bindParams(PreparedStatement statement, Object... params) throws Exception {
        for (int index = 0; index < params.length; index++) {
            statement.setObject(index + 1, params[index]);
        }
    }
}
