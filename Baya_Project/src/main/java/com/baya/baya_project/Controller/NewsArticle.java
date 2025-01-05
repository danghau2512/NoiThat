package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.NewsDao;
import com.baya.baya_project.Dao.NewsTypeDao;
import com.baya.baya_project.Model.News;
import com.baya.baya_project.Model.NewsType;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "NewsArticle", value = "/newsArticle")
public class NewsArticle extends HttpServlet {
    private static final Logger log = LoggerFactory.getLogger(NewsArticle.class);

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        NewsTypeDao dao = new NewsTypeDao();

        List<NewsType> list = dao.selectAll();
        request.setAttribute("listType", list);
        RequestDispatcher rd = request.getRequestDispatcher("addNewPage.jsp");
        rd.forward(request, response);



    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}