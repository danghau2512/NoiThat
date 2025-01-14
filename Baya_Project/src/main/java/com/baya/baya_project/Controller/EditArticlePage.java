package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.NewsDao;
import com.baya.baya_project.Model.News;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name = "EditArticlePage", value = "/editArticle")
public class EditArticlePage extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        int newsID = Integer.parseInt( request.getParameter("newsID"));

        String title = request.getParameter("title");
        String content = request.getParameter("content");
        System.out.println(content);
        String thumbnail = request.getParameter("thumbnail");
        int typeID = Integer.parseInt(request.getParameter("newsTypeID"));
        News news = new News();
        news.setNewsID(newsID);
        news.setTitle(title);
        news.setContent(content);
        news.setThumbnail(thumbnail);
        news.setNewsTypeID(typeID);
        NewsDao newsDao = new NewsDao();
        int insert =  newsDao.update(news);
        String message;
        String url;
        if(insert>=1){
            message = "Thành công";
            url = "/newsPage";
        }else{
            message = "Đã xảy ra lỗi, vui lòng thử lại";
            url = "/newsArticle";
        }
        request.setAttribute("message", message);
        RequestDispatcher dispatcher = request.getRequestDispatcher(url);
        dispatcher.forward(request, response);




    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
     doGet(request, response);
    }
}