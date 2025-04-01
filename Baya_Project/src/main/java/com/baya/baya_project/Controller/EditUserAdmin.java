package com.baya.baya_project.Controller;

import com.baya.baya_project.Model.User;
import com.baya.baya_project.service.UserAdminService;
import com.google.gson.Gson;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.BufferedReader;
import java.io.IOException;

@WebServlet(name = "EditUser", value = "/editUser")
public class EditUserAdmin extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        try {
            BufferedReader reader = request.getReader();
            StringBuilder sb = new StringBuilder();
            String line;
            while ((line = reader.readLine()) != null) {
                sb.append(line);
            }Gson gson = new Gson();
            User updatedUser = gson.fromJson(sb.toString(), User.class);
            // Kiểm tra dữ liệu hợp lệ
            if (updatedUser.getFullName().isEmpty() || updatedUser.getEmail().isEmpty() || updatedUser.getPhoneNumber()<=0) {
                response.getWriter().write("{\"error\": \"Vui lòng nhập đầy đủ thông tin\"}");
                return;
            }
            UserAdminService.updateUser(updatedUser);
            response.getWriter().write("{\"success\": true, \"userID\": " + updatedUser.getUserID() + "}");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("{\"error\": \"Lỗi hệ thống: " + e.getMessage() + "\"}");
        }
    }
}

