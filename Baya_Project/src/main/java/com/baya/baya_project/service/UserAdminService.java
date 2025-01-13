package com.baya.baya_project.service;

import com.baya.baya_project.Dao.JDBIConnector;
import com.baya.baya_project.Dao.UserDAO;
import com.baya.baya_project.Model.Role;
import com.baya.baya_project.Model.User;
import com.baya.baya_project.Model.UserDTO;

import java.util.List;

import static com.baya.baya_project.Dao.JDBIConnector.jdbi;

public class UserAdminService {
    UserDAO userDAO;
    public UserAdminService() {
        userDAO = new UserDAO();
    }
    // lấy danh sách người dùng
    public static User selectByID(int id) {
        User user = jdbi.withHandle(ha -> {
            return ha.createQuery("SELECT userID, fullName, email, password, phoneNumber, roleID, createAt " +
                            "FROM users WHERE userID = ?")  // Câu truy vấn với tham số
                    .bind(0, id)  // Liên kết tham số đầu tiên (userID) với giá trị id
                    .mapToBean(User.class)
                    .findOnly();  // Chỉ lấy một bản ghi duy nhất
        });
        return user;
    }
    public static List<Role> selectByRoleName(){
        return jdbi.withHandle(handle -> {
            return handle.createQuery("SELECT roleID, name, description " +
                            "FROM role").
                            mapToBean(Role.class).list();
        });
    }
    public static List<User> selectAll() {

        return jdbi.withHandle(ha -> {
            return ha.createQuery("SELECT userID, fullName, email, password, phoneNumber, roleID, createAt " +
                    "FROM users").mapToBean(User.class).list();
        });
    }
    public static List<UserDTO> selectAllUserDTO() {
        return jdbi.withHandle(ha -> {
            return ha.createQuery("SELECT u.userID, u.fullName, u.email, u.password, u.phoneNumber, u.roleID, u.createAt, r.name AS roleName, r.description AS roleDescription " +
                            "FROM users u " +
                            "JOIN role r ON u.roleID = r.roleID")
                    .mapToBean(UserDTO.class) // Ánh xạ kết quả vào UserRole
                    .list(); // Trả về danh sách UserRole
        });
    }

}
