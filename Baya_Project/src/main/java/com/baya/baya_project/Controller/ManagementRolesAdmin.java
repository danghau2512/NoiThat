package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.RoleDao;
import com.baya.baya_project.Model.Roles;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name = "ManagementRolesAdmin", value = "/managementRoles")
public class ManagementRolesAdmin extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        RoleDao roleDao = new RoleDao();
        Roles role = new Roles();


    }
}