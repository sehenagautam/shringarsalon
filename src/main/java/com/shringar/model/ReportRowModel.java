package com.shringar.model;

import java.io.Serializable;

public class ReportRowModel implements Serializable {

    private static final long serialVersionUID = 1L;

    private String periodLabel;
    private int totalBookings;
    private double totalRevenue;
    private double growthPercentage;

    public String getPeriodLabel() {
        return periodLabel;
    }

    public void setPeriodLabel(String periodLabel) {
        this.periodLabel = periodLabel;
    }

    public int getTotalBookings() {
        return totalBookings;
    }

    public void setTotalBookings(int totalBookings) {
        this.totalBookings = totalBookings;
    }

    public double getTotalRevenue() {
        return totalRevenue;
    }

    public void setTotalRevenue(double totalRevenue) {
        this.totalRevenue = totalRevenue;
    }

    public double getGrowthPercentage() {
        return growthPercentage;
    }

    public void setGrowthPercentage(double growthPercentage) {
        this.growthPercentage = growthPercentage;
    }

    public String getGrowthLabel() {
        if (growthPercentage > 0) {
            return String.format("+%.1f%%", growthPercentage);
        }
        if (growthPercentage < 0) {
            return String.format("%.1f%%", growthPercentage);
        }
        return "0.0%";
    }

    public String getTrendClass() {
        if (growthPercentage > 0) {
            return "trend-up";
        }
        if (growthPercentage < 0) {
            return "trend-down";
        }
        return "trend-neutral";
    }
}
