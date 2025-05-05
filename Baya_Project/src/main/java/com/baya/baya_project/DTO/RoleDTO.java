package com.baya.baya_project.DTO;

import java.util.HashMap;
import java.util.Map;

public class RoleDTO {
    private String roleID;
    private String roleName;
    private Map<Integer, Integer> listCheckboxes = new HashMap<Integer, Integer>();

    public RoleDTO(String roleID, String roleName, Map<Integer, Integer> listCheckboxes) {
        this.roleID = roleID;
        this.roleName = roleName;
        this.listCheckboxes = listCheckboxes;
    }

    public String getRoleID() {
        return roleID;
    }

    public void setRoleID(String roleID) {
        this.roleID = roleID;
    }

    public String getRoleName() {
        return roleName;
    }

    public void setRoleName(String roleName) {
        this.roleName = roleName;
    }

    public Map<Integer, Integer> getListCheckboxes() {
        return listCheckboxes;
    }

    public void setListCheckboxes(Map<Integer, Integer> listCheckboxes) {
        this.listCheckboxes = listCheckboxes;
    }

    @Override
    public String toString() {
        return "RoleDTO{" +
                "roleID='" + roleID + '\'' +
                ", roleName='" + roleName + '\'' +
                ", listCheckboxes=" + listCheckboxes +
                '}';
    }
}
