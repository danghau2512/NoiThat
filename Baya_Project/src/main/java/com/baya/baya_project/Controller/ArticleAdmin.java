package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.NewsDao;
import com.baya.baya_project.Model.News;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name = "ArticleAdmin", value = "/article")
public class ArticleAdmin extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        NewsDao newsDao = new NewsDao();
        News news = newsDao.selectById(id);
        String url;
        if(news!=null){

            request.setAttribute("news", news);
            url = "/newsArticle";
        }
        else{
            String message = "Đã xảy ra lỗi. Vui lòng thử lại";
            request.setAttribute("message", message);
            url = "/newsPage";
        }
        RequestDispatcher dispatcher = request.getRequestDispatcher(url);
        dispatcher.forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}