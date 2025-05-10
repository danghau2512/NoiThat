package com.baya.baya_project.DTO;

import org.jdbi.v3.core.mapper.reflect.ColumnName;

import java.time.LocalDateTime;

public class UserDTO {
    @ColumnName("userID")
    private int userID;
    @ColumnName("fullName")
    private String fullName;
    @ColumnName("email")
    private String email;
    @ColumnName("password")
    private String password;
    @ColumnName("phoneNumber")
    private String phoneNumber;
    @ColumnName("roleID")
    private int roleID;
    @ColumnName("createAt")
    private LocalDateTime createAt;

    @ColumnName("statusID")
    private int statusID;
    @ColumnName("accountType")
    private int accountType;

    public UserDTO(int userID, String fullName, String email, String password, String phoneNumber, int roleID, LocalDateTime createAt, int statusID, int accountType) {
        this.userID = userID;
        this.fullName = fullName;
        this.email = email;
        this.password = password;
        this.phoneNumber = phoneNumber;
        this.roleID = roleID;
        this.createAt = createAt;
        this.statusID = statusID;
        this.accountType = accountType;
    }
    public UserDTO() {

    }

    public int getUserID() {
        return userID;
    }

    public void setUserID(int userID) {
        this.userID = userID;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getPhoneNumber() {
        return phoneNumber;
    }

    public void setPhoneNumber(String phoneNumber) {
        this.phoneNumber = phoneNumber;
    }

    public int getRoleID() {
        return roleID;
    }

    public void setRoleID(int roleID) {
        this.roleID = roleID;
    }

    public LocalDateTime getCreateAt() {
        return createAt;
    }

    public void setCreateAt(LocalDateTime createAt) {
        this.createAt = createAt;
    }

    public int getStatusID() {
        return statusID;
    }

    public void setStatusID(int statusID) {
        this.statusID = statusID;
    }

    public int getAccountType() {
        return accountType;
    }

    public void setAccountType(int accountType) {
        this.accountType = accountType;
    }

    @Override
    public String toString() {
        return "UserDTO{" +
                "userID=" + userID +
                ", fullName='" + fullName + '\'' +
                ", email='" + email + '\'' +
                ", password='" + password + '\'' +
                ", phoneNumber='" + phoneNumber + '\'' +
                ", roleID=" + roleID +
                ", createAt=" + createAt +
                ", statusID=" + statusID +
                ", accountType=" + accountType +
                '}';
    }
}
