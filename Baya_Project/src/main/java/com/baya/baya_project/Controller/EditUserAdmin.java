package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.NewsDao;
import com.baya.baya_project.Model.News;
import com.baya.baya_project.Model.Role;
import com.baya.baya_project.Model.User;
import com.baya.baya_project.service.UserAdminService;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

@WebServlet(name = "EditUser", value = "/editUser")
public class EditUserAdmin extends HttpServlet {
//    @Override
//    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//        String userID = request.getParameter("userID");
//        int id = Integer.parseInt(userID);
//        User user = UserAdminService.selectByID(id);
//        if (user == null) {
//            request.setAttribute("Eror", "Không tìm thấy người dùng.");
//            request.getRequestDispatcher("errorPage.jsp").forward(request, response);
//            return;
//        }
//        request.setAttribute("user",user);
//
//        List<Role> role = (List<Role>) UserAdminService.selectByRoleName();
//        request.setAttribute("role",role);
//
//        RequestDispatcher rd = request.getRequestDispatcher("editUserPage.jsp");
//        rd.forward(request, response);
//
//
//
//    }
//
//    @Override
//    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//        request.setCharacterEncoding("UTF-8");
//        response.setContentType("text/html;charset=UTF-8");
//
//        String id = request.getParameter("uid");
//        int userID = Integer.parseInt(id);
//
//        String name = request.getParameter("uname");
//        String email = request.getParameter("uemail");
//        String pass = request.getParameter("upassword");
//        String phone = request.getParameter("uphone");
//        String urole = request.getParameter("urole");
//
//        // Kiểm tra các trường nhập liệu
//        if (name == null || name.trim().isEmpty()) {
//            request.setAttribute("Error", "Vui lòng nhập tên người dùng.");
//            request.getRequestDispatcher("editUserPage.jsp").forward(request, response);
//            return; // Dừng thực thi nếu có trường bị thiếu
//        }
//        if (email == null || email.trim().isEmpty()) {
//            request.setAttribute("Error", "Vui lòng nhập email.");
//            request.getRequestDispatcher("editUserPage.jsp").forward(request, response);
//            return;
//        }
//        if (pass == null || pass.trim().isEmpty()) {
//            request.setAttribute("Error", "Vui lòng nhập mật khẩu.");
//            request.getRequestDispatcher("editUserPage.jsp").forward(request, response);
//            return;
//        }
//        if (phone == null || phone.trim().isEmpty()) {
//            request.setAttribute("Error", "Vui lòng nhập số điện thoại.");
//            request.getRequestDispatcher("editUserPage.jsp").forward(request, response);
//            return;
//        }
//        if (urole == null || urole.trim().isEmpty()) {
//            request.setAttribute("Error", "Vui lòng chọn vai trò.");
//            request.getRequestDispatcher("editUserPage.jsp").forward(request, response);
//            return;
//        }
//
//        try {
//            int phoneNumber = Integer.parseInt(phone);
//            int roleID = Integer.parseInt(urole);
//
//            // Tạo đối tượng User và cập nhật
////            User user = new User(userID, name, email, pass, phoneNumber, roleID, LocalDateTime.now());
////            UserAdminService.updateUser(user);
////
////            // Chuyển hướng về trang danh sách người dùng sau khi cập nhật
////            response.sendRedirect("userPage");
//
//        } catch (NumberFormatException e) {
//            // Nếu có lỗi khi chuyển đổi số điện thoại hoặc vai trò, hiển thị thông báo lỗi
//            request.setAttribute("Error", "Số điện thoại hoặc vai trò không hợp lệ.");
//            request.getRequestDispatcher("editUserPage.jsp").forward(request, response);
//        }
//    }
}