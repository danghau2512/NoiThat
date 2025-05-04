package com.baya.baya_project.Dao;

import com.baya.baya_project.Model.Resource;
import org.jdbi.v3.core.Jdbi;

public class RoleDao {
    public Jdbi jdbi;

    public RoleDao() {
        jdbi = JDBIConnector.getJdbi();
    }
    public int getRoleIdByName(String roleName) {
        return jdbi.withHandle(ha -> {

            return ha.createQuery("SELECT roleID\n" +
                    "FROM role\n" +
                    "WHERE roleName = ?"
            ).bind(0, roleName).mapTo(Integer.class).findOne().orElse(null);
        });
    }

}
