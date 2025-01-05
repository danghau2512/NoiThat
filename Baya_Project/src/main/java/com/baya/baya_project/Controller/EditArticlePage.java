package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.NewsDao;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name = "EditArticlePage", value = "/editArticle")
public class EditArticlePage extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt((String) request.getAttribute("id"));
        NewsDao newsDao = new NewsDao();




    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}