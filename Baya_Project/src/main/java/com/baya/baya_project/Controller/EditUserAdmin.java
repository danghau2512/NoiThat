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

    }
}