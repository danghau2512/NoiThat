package com.baya.baya_project.Dao;

import org.jdbi.v3.core.Jdbi;

public class RolePermissionDao {
    public Jdbi jdbi;

    public RolePermissionDao() {
        jdbi = JDBIConnector.getJdbi();
    }

    public int insert(int roleID, int permissionID) {
        return jdbi.withHandle(handle ->
                handle.createUpdate("INSERT INTO role_permisstion (roleID,actionID ) VALUES (?, ?)")
                        .bind(0,roleID) .bind(1,permissionID)
                        .execute()
        );
    }



}
