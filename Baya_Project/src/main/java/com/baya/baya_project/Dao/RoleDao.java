package com.baya.baya_project.Dao;

import com.baya.baya_project.Model.Roles;
import org.jdbi.v3.core.Jdbi;

import java.util.List;

public class RoleDao {
    public Jdbi jdbi;

    public RoleDao() {
        jdbi = JDBIConnector.getJdbi();
    }
    public int getRoleIdByName(String roleName) {
        return jdbi.withHandle(ha -> {

            return ha.createQuery("SELECT roleID\n" +
                    "FROM roles\n" +
                    "WHERE roleName like ?"
            ).bind(0, roleName).mapTo(Integer.class).findOne().orElse(-1);
        });
    }

    public int insert(String roleName) {
        return jdbi.withHandle(handle ->
                handle.createUpdate("INSERT INTO roles (roleName) VALUES (?)")
                        .bind(0,roleName)

                        .execute()
        );
    }
    public List<Roles> getAllRoles(){
        return jdbi.withHandle(ha -> {
            return ha.createQuery("SELECT roleID, roleName\n" +
                    "FROM roles"
            ).mapToBean(Roles.class).list();
        });
    }
    public int deleteUserRoles(int roleID) {
        return jdbi.withHandle(handle ->
                handle.createUpdate("DELETE FROM user_role WHERE roleID = ?")
                        .bind(0, roleID)
                        .execute()
        );
    }
    public boolean checkExistRoleFromRoleUser(int roleID) {
        return jdbi.withHandle(ha -> {
            return ha.createQuery("SELECT EXISTS (SELECT 1 FROM user_role WHERE roleID = ?)"
            )  .bind(0, roleID)  .mapTo(boolean.class)
                    .one();
        });

    }
    public boolean checkExist(String roleName) {
        int roleId = getRoleIdByName(roleName);
        System.out.println(roleId);
        return roleId != -1;
    }
    public int deleteRole(int roleID) {
        return jdbi.withHandle(handle ->
                handle.createUpdate("DELETE FROM roles WHERE roleID = ?")
                        .bind(0, roleID)
                        .execute()
        );
    }

    public static void main(String[] args) {
        RoleDao roleDao = new RoleDao();
//        System.out.println(roleDao.getRoleIdByName("admin"));
//        System.out.println(roleDao.checkExist("adminn"));
        System.out.println(roleDao.checkExistRoleFromRoleUser(9));
    }

}
