package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.NewsDao;
import com.baya.baya_project.Model.News;
import com.baya.baya_project.Model.User;
import com.baya.baya_project.service.LogService;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name = "ArticleAdmin", value = "/article")
public class ArticleAdmin extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        LogService logService = new LogService();
        int id = Integer.parseInt(request.getParameter("id"));
        NewsDao newsDao = new NewsDao();


        News news = newsDao.selectById(id);
        String url;
        if(news!=null){
            logService.infor(user.getUserID(), "Trang quản lí tin tức", "Chưa vào trang xem chi tiết bài viết", "Vào thành công bài viết với tiêu đề: "+ news.getTitle() );
            request.setAttribute("news", news);
            url = "/newsArticle";
        }
        else{
            logService.warning(user.getUserID(), "Trang quản lí tin tức", "Chưa vào trang xem chi tiết bài viết", "Đã xảy ra lỗi với bài viết" );
            String message = "Đã xảy ra lỗi. Vui lòng thử lại";
            request.setAttribute("message", message);
            url = "/newsPage";
        }
        RequestDispatcher dispatcher = request.getRequestDispatcher(url);
        dispatcher.forward(request, response);
    return;
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}