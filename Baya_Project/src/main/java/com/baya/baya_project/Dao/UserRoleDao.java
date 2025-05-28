package com.baya.baya_project.Dao;

import org.jdbi.v3.core.Jdbi;

import java.util.List;

public class UserRoleDao {
    Jdbi idbi;

    public UserRoleDao() {
        idbi = JDBIConnector.getJdbi();
    }
    public int insert(int userID, int roleID){
        return idbi.withHandle(handle ->
                        handle.createUpdate("INSERT INTO user_role (userID, roleID) VALUE(\n" +
                                        " ?, ?)")
                                .bind(0, userID)
                                .bind(1,roleID)

                                .execute()

        );
    }




    public static void main(String[] args) {
        UserRoleDao dao = new UserRoleDao();
        System.out.println(dao.insert(1, 24));
    }
}
