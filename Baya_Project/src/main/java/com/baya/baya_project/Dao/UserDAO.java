package com.baya.baya_project.Dao;

import com.baya.baya_project.Model.User;
import org.jdbi.v3.core.Jdbi;

import java.time.LocalDateTime;
import java.util.List;

public class UserDAO implements DaoInterface<User> {
    Jdbi idbi;

    public UserDAO() {
        idbi = JDBIConnector.getJdbi();
    }

    @Override
    public List<User> selectAll() {
        return idbi.withHandle(handle ->
                handle.createQuery("SELECT u.userID, u.fullName, u.email, u.password, u.phoneNumber, u.roleID, u.createAt, u.statusID, s.description " +
                                "FROM users u " +
                                "JOIN status_user s ON u.statusID = s.statusID")
                        .mapToBean(User.class)
                        .list()
        );
    }
    @Override
    public User selectById(String id) {
        return null;
    }

    @Override
    public User selectById(int id) {
        return null;
    }


    public User selectByID(int id) {
        User user = JDBIConnector.jdbi.withHandle(ha -> {
            return ha.createQuery("SELECT userID, fullName, email, password, phoneNumber, roleID, createAt " +
                    "FROM users where fullName=?").mapToBean(User.class).one();
        });
        return user;
    }

    @Override
    public int insert(User user) {
        return idbi.withHandle(handle ->
                        handle.createUpdate("INSERT INTO users (fullName, email, password, phoneNumber, createAt) VALUE(\n" +
                                        " ?, ?,?, ?, ?)")
                                .bind(0,  user.getFullName())
                                .bind(1, user.getEmail() )
                                .bind(2, user.getPassword())
                                .bind(3, user.getPhoneNumber())
                                .bind(4, user.getCreateDate())
                                .execute()
                // Thực thi câu lệnh update
        );
    }
    public int updateProfile(User user) {

        return 1;

    }
    public int  updateNameUser (User user){
        String name = user.getFullName();
        return idbi.withHandle(handle ->
                        handle.createUpdate("UPDATE USERs\n" +
                                        "SET fullName = ? \n" +
                                        "WHERE userID = ?")
                                .bind(0,  name)
                                .bind(1, user.getUserID())

                                .execute()
                // Thực thi câu lệnh update
        );
       
    }
    public int updatePhoneNumber(User user){
        return idbi.withHandle(handle ->
                        handle.createUpdate("UPDATE USERs\n" +
                                        "SET phoneNumber = ? \n" +
                                        "WHERE userID = ?")
                                .bind(0,  user.getPhoneNumber())
                                .bind(1, user.getUserID())

                                .execute()
                // Thực thi câu lệnh update
        );
    }
    public boolean checkEmail(String email) {

        User user =   JDBIConnector.jdbi.withHandle(ha -> {
            return ha.createQuery("SELECT userID, fullName, email, password, phoneNumber, roleID, createAt " +
                    "FROM users where email=?").bind(0,email).mapToBean(User.class).findFirst()   // Trả về Optional
                    .orElse(null) ;
        });
        return user != null;
    }

    public User findUser(String email, String password) {
        List<User> list = selectAll();
        for (User user : list) {
            if (user.getEmail().equals(email) && user.getPassword().equals(password)) {
                return user;
            }
        }
        return null;
    }




    @Override
    public int update(User user) {

        if(updatePhoneNumber(user)>=1 && updateNameUser(user)>=1){
            return 1;
        }
        return 0;
    }
    public User findUserByEmail(String email) {
        return JDBIConnector.jdbi.withHandle(ha -> {
            return ha.createQuery("SELECT userID, fullName, email, password, phoneNumber, roleID, createAt " +
                            "FROM users where email=?").bind(0,email).mapToBean(User.class).findFirst()   // Trả về Optional
                    .orElse(null);
        });


    }
    public int updatePassword(String email, String password) {
        return idbi.withHandle(handle ->
                        handle.createUpdate("UPDATE users\n" +
                                        "SET PASSWORD = ? \n" +
                                        "WHERE email = ?")
                                .bind(0,  password)
                                .bind(1, email)

                                .execute()
                // Thực thi câu lệnh update
        );

    }

    @Override
    public int delete(String id) {
        return 0;
    }


    public static void main(String[] args) {
        User user = new User();
        UserDAO dao = new UserDAO();

        System.out.println(dao.findUserByEmail("tranthib@gmail.com"));
//        user.setUserID(1);
//
//
//        UserDAO dao = new UserDAO();
//        System.out.println( dao.update(user));
//UserDAO dao = new UserDAO();
//List<User> list = dao.selectAll();
//for (User user1 : list) {
//    System.out.println(user1);
//}
//
//
//
//
//
    }

    public int getTotalUsers() {

        return idbi.withHandle(hanlder ->{
            return hanlder.createQuery("SELECT COUNT(*) as total from users").mapTo(Integer.class).findOne().orElse(0);
        });
    }
}
