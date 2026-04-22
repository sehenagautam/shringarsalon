package com.shringar.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.shringar.model.StaffModel;
import com.shringar.utils.DBconfig;

public class StaffDAO {

    public List<StaffModel> getAllStaff() throws Exception {
        String sql = "SELECT * FROM Staff ORDER BY StaffName";
        List<StaffModel> staffMembers = new ArrayList<>();

        try (Connection connection = DBconfig.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql);
                ResultSet resultSet = statement.executeQuery()) {
            while (resultSet.next()) {
                staffMembers.add(mapRow(resultSet));
            }
        }

        return staffMembers;
    }

    public List<StaffModel> getStaffForService(int serviceId) throws Exception {
        String sql = "SELECT st.* FROM Staff st "
                + "JOIN Staff_Service ss ON ss.StaffID = st.StaffID "
                + "WHERE ss.ServiceID = ? "
                + "ORDER BY st.StaffName";
        List<StaffModel> staffMembers = new ArrayList<>();

        try (Connection connection = DBconfig.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, serviceId);
            try (ResultSet resultSet = statement.executeQuery()) {
                while (resultSet.next()) {
                    staffMembers.add(mapRow(resultSet));
                }
            }
        }

        return staffMembers;
    }

    private StaffModel mapRow(ResultSet resultSet) throws Exception {
        StaffModel staff = new StaffModel();
        staff.setStaffId(resultSet.getInt("StaffID"));
        staff.setStaffName(resultSet.getString("StaffName"));
        staff.setStaffSpecialization(resultSet.getString("StaffSpecialization"));
        staff.setStaffPhone(resultSet.getString("StaffPhone"));
        return staff;
    }
}
