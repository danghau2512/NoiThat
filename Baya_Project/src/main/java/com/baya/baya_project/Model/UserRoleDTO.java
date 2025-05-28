package com.baya.baya_project.Model;

import javax.management.relation.Role;
import java.util.List;

public class UserRoleDTO {
    private int userID;
    String fullName;
    List<Roles> roles;
    public UserRoleDTO() {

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

    public List<Roles> getRoles() {
        return roles;
    }

    public void setRoles(List<Roles> roles) {
        this.roles = roles;
    }

    @Override
    public String toString() {
        return "UserRoleDTO{" +
                "userID=" + userID +
                ", fullName='" + fullName + '\'' +
                ", roles=" + roles +
                '}';
    }
}
