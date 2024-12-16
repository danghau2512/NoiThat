package com.baya.baya_project.Model;


public class Voucher{
    private int voucherID;
    private String code;
    private String name;
    private String description;
    private int typeID;
    private double voucherPercent;
    private int voucherCash;
    private int maximumValue;

    private double minOrderValue;

    private String startDate;
    private String endDate;

    public Voucher(){}

    public Voucher(int voucherID, String code, String name, String description, int typeID, double voucherPercent, int voucherCash, int maximumValue, double minOrderValue, String startDate, String endDate) {
        this.voucherID = voucherID;
        this.code = code;
        this.name = name;
        this.description = description;
        this.typeID = typeID;
        this.voucherPercent = voucherPercent;
        this.voucherCash = voucherCash;
        this.maximumValue = maximumValue;
        this.minOrderValue = minOrderValue;
        this.startDate = startDate;
        this.endDate = endDate;
    }

    public int getVoucherID() {
        return voucherID;
    }

    public void setVoucherID(int voucherID) {
        this.voucherID = voucherID;
    }

    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public int getTypeID() {
        return typeID;
    }

    public void setTypeID(int typeID) {
        this.typeID = typeID;
    }

    public double getVoucherPercent() {
        return voucherPercent;
    }

    public void setVoucherPercent(double voucherPercent) {
        this.voucherPercent = voucherPercent;
    }

    public int getVoucherCash() {
        return voucherCash;
    }

    public void setVoucherCash(int voucherCash) {
        this.voucherCash = voucherCash;
    }

    public int getMaximumValue() {
        return maximumValue;
    }

    public void setMaximumValue(int maximumValue) {
        this.maximumValue = maximumValue;
    }

    public double getMinOrderValue() {
        return minOrderValue;
    }

    public void setMinOrderValue(double minOrderValue) {
        this.minOrderValue = minOrderValue;
    }

    public String getStartDate() {
        return startDate;
    }

    public void setStartDate(String startDate) {
        this.startDate = startDate;
    }

    public String getEndDate() {
        return endDate;
    }

    public void setEndDate(String endDate) {
        this.endDate = endDate;
    }

    @Override
    public String toString() {
        return "Voucher{" +
                "voucherID=" + voucherID +
                ", code='" + code + '\'' +
                ", name='" + name + '\'' +
                ", description='" + description + '\'' +
                ", typeID=" + typeID +
                ", voucherPercent=" + voucherPercent +
                ", voucherCash=" + voucherCash +
                ", maximumValue=" + maximumValue +
                ", minOrderValue=" + minOrderValue +
                ", startDate='" + startDate + '\'' +
                ", endDate='" + endDate + '\'' +
                '}';
    }
}