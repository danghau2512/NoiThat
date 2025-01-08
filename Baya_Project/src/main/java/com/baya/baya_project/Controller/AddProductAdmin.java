package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.NewsDao;
import com.baya.baya_project.Model.News;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

public class AddProductAdmin extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        String name = request.getParameter("pname");
        String id = request.getParameter("pcode");
        String description = request.getParameter("pdescription");
        String material = request.getParameter("pmaterial");
        String size = request.getParameter("psize");
        String origin = request.getParameter("porigin");
        String quanlity = request.getParameter("pquanlity");
        String price = request.getParameter("price");
        String createDate = request.getParameter("pcreatedate");
        if(name.isEmpty() || price.isEmpty()|| id.isEmpty()){
            request.setAttribute("Error", "Vui lòng nhập đầy đủ thông tin.");
            request.getRequestDispatcher("add-product.jsp").forward(request,response);
        }

    }
}

