package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.CategoryDao;
import com.baya.baya_project.Model.Category;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name = "AddCategory", value = "/addCategory")
public class AddCategory extends HttpServlet {


//    @Override
////    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
////        CategoryDao categoryDao = new CategoryDao();
////        String categoryID = request.getParameter("categoryID");
////        String categoryName = request.getParameter("categoryName");
////        Category category = new Category(categoryID, categoryName, th);
////        int result = categoryDao.insert(category);
////        response.setContentType("text/plain");
////        response.setCharacterEncoding("UTF-8");
////        if (result > 0) {
////            response.getWriter().write("success");
////        } else {
////            response.getWriter().write("error");
////        }
////    }
}