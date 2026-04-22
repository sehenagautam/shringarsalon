package com.shringar.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.shringar.model.UserModel;
import com.shringar.utils.DBconfig;

public class UserDAO {

    public boolean insertUser(UserModel user) throws Exception {
        String sql = "INSERT INTO `User` (UserName, UserEmail, UserPhone, UserPassword, UserRole) VALUES (?, ?, ?, ?, ?)";
        try (Connection connection = DBconfig.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, user.getUserName());
            statement.setString(2, user.getUserEmail());
            statement.setString(3, user.getUserPhone());
            statement.setString(4, user.getUserPassword());
            statement.setString(5, user.getUserRole());
            return statement.executeUpdate() > 0;
        }
    }

    public UserModel getUserByEmail(String email) throws Exception {
        String sql = "SELECT * FROM `User` WHERE UserEmail = ?";
        try (Connection connection = DBconfig.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, email);
            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                    return mapRow(resultSet);
                }
            }
        }
        return null;
    }

    public UserModel getUserByIdentity(String identity) throws Exception {
        String sql = "SELECT * FROM `User` WHERE UserEmail = ? OR UserPhone = ?";
        try (Connection connection = DBconfig.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, identity);
            statement.setString(2, identity);
            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                    return mapRow(resultSet);
                }
            }
        }
        return null;
    }

    public UserModel getUserById(int userId) throws Exception {
        String sql = "SELECT u.*, COUNT(b.BookingID) AS TotalBookings "
                + "FROM `User` u LEFT JOIN Booking b ON b.UserID = u.UserID "
                + "WHERE u.UserID = ? "
                + "GROUP BY u.UserID, u.UserName, u.UserEmail, u.UserPhone, u.UserPassword, u.UserRole";
        try (Connection connection = DBconfig.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, userId);
            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                    UserModel user = mapRow(resultSet);
                    user.setTotalBookings(resultSet.getInt("TotalBookings"));
                    return user;
                }
            }
        }
        return null;
    }

    public int countCustomers() throws Exception {
        String sql = "SELECT COUNT(*) FROM `User` WHERE UserRole = 'CUSTOMER'";
        try (Connection connection = DBconfig.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql);
                ResultSet resultSet = statement.executeQuery()) {
            return resultSet.next() ? resultSet.getInt(1) : 0;
        }
    }

    public boolean existsByEmailOrPhone(String email, String phone) throws Exception {
        String sql = "SELECT COUNT(*) FROM `User` WHERE UserEmail = ? OR UserPhone = ?";
        try (Connection connection = DBconfig.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, email);
            statement.setString(2, phone);
            try (ResultSet resultSet = statement.executeQuery()) {
                return resultSet.next() && resultSet.getInt(1) > 0;
            }
        }
    }

    private UserModel mapRow(ResultSet resultSet) throws Exception {
        UserModel user = new UserModel();
        user.setUserId(resultSet.getInt("UserID"));
        user.setUserName(resultSet.getString("UserName"));
        user.setUserEmail(resultSet.getString("UserEmail"));
        user.setUserPhone(resultSet.getString("UserPhone"));
        user.setUserPassword(resultSet.getString("UserPassword"));
        user.setUserRole(resultSet.getString("UserRole"));
        return user;
    }
}
