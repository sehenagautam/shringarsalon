package com.shringar.model;

import java.io.Serializable;

public class StaffModel implements Serializable {

    private static final long serialVersionUID = 1L;

    private int staffId;
    private String staffName;
    private String staffSpecialization;
    private String staffPhone;

    public int getStaffId() {
        return staffId;
    }

    public void setStaffId(int staffId) {
        this.staffId = staffId;
    }

    public String getStaffName() {
        return staffName;
    }

    public void setStaffName(String staffName) {
        this.staffName = staffName;
    }

    public String getStaffSpecialization() {
        return staffSpecialization;
    }

    public void setStaffSpecialization(String staffSpecialization) {
        this.staffSpecialization = staffSpecialization;
    }

    public String getStaffPhone() {
        return staffPhone;
    }

    public void setStaffPhone(String staffPhone) {
        this.staffPhone = staffPhone;
    }
}
