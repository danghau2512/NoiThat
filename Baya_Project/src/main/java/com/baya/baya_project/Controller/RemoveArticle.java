package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.NewsDao;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name = "RemoveArticle", value = "/removeArticle")
public class RemoveArticle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        NewsDao dao = new NewsDao();

        int remove = dao.delete(id);
        String message ;
        String url =null;
        if(remove >0 ){
            message = "Thành công";
            url = "/newsPage";

        }
        RequestDispatcher rd = request.getRequestDispatcher(url);
        rd.forward(request, response);



    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}