package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.CategoryDao;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name = "EditCategory", value = "/editCategory")
public class EditCategory extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
String id = request.getParameter("id");

CategoryDao categoryDao = new CategoryDao();

if(id == null || id.isEmpty() || categoryDao.checkID(id)){
    response.sendRedirect("error-404.jsp");
    return;
}

RequestDispatcher rd = request.getRequestDispatcher("editCategory.jsp");







    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}