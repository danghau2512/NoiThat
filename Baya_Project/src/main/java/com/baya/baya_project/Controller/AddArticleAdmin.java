package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.NewsDao;
import com.baya.baya_project.Model.News;
import com.baya.baya_project.Model.User;
import com.baya.baya_project.service.LogService;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name = "AddArticle", value = "/addArticle")
public class AddArticleAdmin extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        LogService log = new LogService();
        String title = request.getParameter("title");
        String content = request.getParameter("content");
        System.out.println(content);
        String thumbnail = request.getParameter("thumbnail");
        int typeID = Integer.parseInt(request.getParameter("newsTypeID"));
        News news = new News();
        news.setTitle(title);
        news.setContent(content);
        news.setThumbnail(thumbnail);
        news.setNewsTypeID(typeID);
        NewsDao newsDao = new NewsDao();
        int insert =  newsDao.insert(news);
        String message;
        String url;
        if(insert>=1){
            log.infor(user.getUserID(), "Thêm bài viết", "Bài viết chưa được thêm", "Thêm bài viết thành công");
            message = "Đã thêm bài viết thành công";
            url = "/newsPage";
        }else{
            log.warning(user.getUserID(), "Thêm bài viết", "Bài viết chưa được thêm", "Đã xảy ra lỗi trong quá trình thêm");
            message = "Đã xảy ra lỗi trong quá trình thêm, vui lòng thử lại";
            url = "/newsArticle";
        }
        request.setAttribute("message", message);
        RequestDispatcher dispatcher = request.getRequestDispatcher(url);
        dispatcher.forward(request, response);

return  ;
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
       doGet(request, response);
    }
}