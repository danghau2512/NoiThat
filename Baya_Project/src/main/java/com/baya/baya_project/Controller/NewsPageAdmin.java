package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.NewsDao;
import com.baya.baya_project.Model.News;
import com.baya.baya_project.Model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "NewsPageAdmin", value = "/newsPage")
public class NewsPageAdmin extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
//        User admin = (session != null) ? (User) session.getAttribute("user") : null;
//        if (admin == null) {
//            response.sendRedirect("login.jsp");
//            return;
//        }
        NewsDao dao = new NewsDao();
        List<News> listNews = dao.selectAll();
        request.setAttribute("listNews", listNews);
        RequestDispatcher rd = request.getRequestDispatcher("newsPage.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}