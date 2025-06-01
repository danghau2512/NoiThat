package com.baya.baya_project.Model;

import java.util.HashSet;
import java.util.Set;

public class UserPrincipal {
    private User user;
    private Set<String> permissions;
    public UserPrincipal() {
        this.user = user;
        this.permissions = new HashSet<>();;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public Set<String> getPermissions() {
        return permissions;
    }

    public void setPermissions(Set<String> permissions) {
        this.permissions = permissions;
    }

    public boolean hasPermission(String feature, String action) {
        return permissions.contains(feature + ":" + action);
    }

    @Override
    public String toString() {
        return "UserPrincipal{" +
                "user=" + user +
                ", permissions=" + permissions +
                '}';
    }




}
