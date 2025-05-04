package com.baya.baya_project.Dao;

import org.jdbi.v3.core.Jdbi;

public class PermissionDao {
    public Jdbi jdbi;

    public PermissionDao() {
        jdbi = JDBIConnector.getJdbi();
    }
    public Integer getPermissionID(int featureID, int actionID) {
        return jdbi.withHandle(ha -> {
            return ha.createQuery("SELECT permissionID\n" +
                    "FROM permissions\n" +
                    "WHERE featureID = ? and actionID = ?"
            ).bind(0, featureID).bind(1, actionID).mapTo(Integer.class).findOne().orElse(null);
        });


    }
    public static void main(String[] args) {
        PermissionDao dao = new PermissionDao();
        System.out.println(dao.getPermissionID(22, 2));
    }

}
