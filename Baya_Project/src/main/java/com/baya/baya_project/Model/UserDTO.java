package com.baya.baya_project.Model;

import org.jdbi.v3.core.mapper.reflect.ColumnName;

import java.io.Serializable;
import java.time.LocalDateTime;
import java.util.List;


public class UserDTO implements Serializable {
    @ColumnName("userID")
    private int userID;
    @ColumnName("fullName")
    private String fullName;
    @ColumnName("email")
    private String email;
    @ColumnName("password")
    private String password;
    @ColumnName("phoneNumber")
    private int phoneNumber;
    @ColumnName("roleID")
    private int roleID;
    @ColumnName("createAt")
    private LocalDateTime createAt;
    private Role roles;

    public UserDTO(int userID, String fullName, String email, String password, int phoneNumber, int roleID, LocalDateTime createAt,Role roles) {
        this.userID = userID;
        this.fullName = fullName;
        this.email = email;
        this.password = password;
        this.phoneNumber = phoneNumber;
        this.roleID = roleID;
        this.createAt = createAt;
        this.roles = roles;
    }

    public UserDTO() {

    }

    public Role getRoles() {
        return roles;
    }

    public void setRoles(Role roles) {
        this.roles = roles;
    }

    public String getFullName() {
        return fullName;
    }

    public String getPassword() {
        return password;
    }

    public String getEmail() {
        return email;
    }

    public int getPhoneNumber() {
        return phoneNumber;
    }

    public int getUserID() {
        return userID;
    }

    public void setUserID(int userID) {
        this.userID = userID;
    }

    public int getRoleID() {
        return roleID;
    }

    public LocalDateTime getCreateDate() {
        return createAt;
    }


    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public void setPhoneNumber(int phoneNumber) {
        this.phoneNumber = phoneNumber;
    }

    public void setRoleID(int roleID) {
        this.roleID = roleID;
    }

    public void setCreateAt(LocalDateTime createAt) {
        this.createAt = createAt;
    }

    @Override
    public String toString() {
        return "User{" +
                "userID=" + userID +
                ", fullName='" + fullName + '\'' +
                ", email='" + email + '\'' +
                ", password='" + password + '\'' +
                ", phoneNumber='" + phoneNumber + '\'' +
                ", roleID=" + roleID +
                ", createAt=" + createAt +
                '}';
    }

    public static void main(String[] args) {
        LocalDateTime before = LocalDateTime.of(2020, 1, 1, 0, 0);
        LocalDateTime time = LocalDateTime.now();


        System.out.println(time.compareTo(before));

    }


}
