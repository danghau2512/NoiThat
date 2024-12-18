package com.baya.baya_project.Dao;

import com.baya.baya_project.Model.User;
import org.jdbi.v3.core.Jdbi;

import java.util.List;

public class UserDAO implements DaoInterface<User> {
    Jdbi idbi;

    public UserDAO() {
        idbi = JDBIConnector.getJdbi();
    }

    @Override
    public List<User> selectAll() {

        return idbi.withHandle(ha -> {
            return ha.createQuery("SELECT userID, fullName, email, password, phoneNumber, roleID, createAt " +
                    "FROM users").mapToBean(User.class).list();
        });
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
        return JDBIConnector.getJdbi().withHandle(h -> {
            return h.createUpdate("insert into User values(?,?,?,?,?,?)").bind(0, user.getFullName())
                    .execute();
        });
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

    ;

    @Override
    public int update(User user) {
        return 0;
    }

    @Override
    public int delete(String id) {
        return 0;
    }


    public static void main(String[] args) {
        UserDAO dao = new UserDAO();
        List<User> list = dao.selectAll();
        for (User user : list) {
            System.out.println(user);
        }
    }

}
