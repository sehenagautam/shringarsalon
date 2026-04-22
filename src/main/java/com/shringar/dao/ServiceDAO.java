package com.shringar.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.shringar.model.ServiceModel;
import com.shringar.utils.DBconfig;

public class ServiceDAO {

    public List<ServiceModel> getAllServices() throws Exception {
        String sql = "SELECT s.*, c.CategoryName "
                + "FROM Service s JOIN Category c ON c.CategoryID = s.CategoryID "
                + "ORDER BY c.CategoryName, s.ServiceName";
        List<ServiceModel> services = new ArrayList<>();

        try (Connection connection = DBconfig.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql);
                ResultSet resultSet = statement.executeQuery()) {
            while (resultSet.next()) {
                services.add(mapRow(resultSet));
            }
        }

        return services;
    }

    public List<ServiceModel> getFeaturedServices(int limit) throws Exception {
        String sql = "SELECT s.*, c.CategoryName "
                + "FROM Service s JOIN Category c ON c.CategoryID = s.CategoryID "
                + "ORDER BY s.ServiceID LIMIT ?";
        List<ServiceModel> services = new ArrayList<>();

        try (Connection connection = DBconfig.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, limit);
            try (ResultSet resultSet = statement.executeQuery()) {
                while (resultSet.next()) {
                    services.add(mapRow(resultSet));
                }
            }
        }

        return services;
    }

    public ServiceModel getServiceById(int serviceId) throws Exception {
        String sql = "SELECT s.*, c.CategoryName "
                + "FROM Service s JOIN Category c ON c.CategoryID = s.CategoryID "
                + "WHERE s.ServiceID = ?";
        try (Connection connection = DBconfig.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, serviceId);
            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                    return mapRow(resultSet);
                }
            }
        }
        return null;
    }

    private ServiceModel mapRow(ResultSet resultSet) throws Exception {
        ServiceModel service = new ServiceModel();
        service.setServiceId(resultSet.getInt("ServiceID"));
        service.setServiceName(resultSet.getString("ServiceName"));
        service.setServicePrice(resultSet.getDouble("ServicePrice"));
        service.setServiceDuration(resultSet.getInt("ServiceDuration"));
        service.setCategoryId(resultSet.getInt("CategoryID"));
        service.setCategoryName(resultSet.getString("CategoryName"));
        return service;
    }
}
