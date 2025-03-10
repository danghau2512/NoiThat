package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.CategoryDao;
import com.baya.baya_project.Model.Category;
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

if(id == null ||  !categoryDao.checkID(id)){
    response.sendRedirect("error-404.jsp");
    return;
}
Category category = categoryDao.selectById(id);
request.setAttribute("category", category);


RequestDispatcher rd = request.getRequestDispatcher("editDetailCategory.jsp");
rd.forward(request, response);







    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}