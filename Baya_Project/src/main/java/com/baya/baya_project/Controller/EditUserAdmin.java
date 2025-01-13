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
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String userID = request.getParameter("userID");
        int id = Integer.parseInt(userID);
        User user = UserAdminService.selectByID(id);
        request.setAttribute("user",user);

        List<Role> role = (List<Role>) UserAdminService.selectByRoleName();
        request.setAttribute("role",role);

        RequestDispatcher rd = request.getRequestDispatcher("editUserPage.jsp");
        rd.forward(request, response);



    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        String id = request.getParameter("uid");
        int userID = Integer.parseInt(id);
        String name = request.getParameter("uname");
        String email = request.getParameter("uemail");
        String pass = request.getParameter("upassword");
        String phone = request.getParameter("uphone");
        int phoneNumber = Integer.parseInt(phone);
        String urole = request.getParameter("urole");
        int roleID = Integer.parseInt(urole);



        if (name.equals("") ||name.trim().isEmpty()|| name==null ) {
            request.setAttribute("Error", "Vui lòng nhập đầy đủ thông tin.");
            request.getRequestDispatcher("editUserPage.jsp").forward(request, response);
            return; // Dừng thực thi nếu có trường bị thiếu
        }else{
            User user = new User(userID,name,email,pass,phoneNumber,roleID, LocalDateTime.now());
            UserAdminService.updateUser(user);
            System.out.println("Tên sản phẩm: " + user);
            response.sendRedirect("userPage");



        }
}}