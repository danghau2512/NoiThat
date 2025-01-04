package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.ProductDao;
import com.baya.baya_project.Model.Product;
import com.google.gson.Gson;
import com.google.gson.JsonObject;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import org.json.JSONObject;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet(name = "SearchController", value = "/search")
public class SearchController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ProductDao productDao = new ProductDao();

        String keyword = request.getParameter("keySearch");
        int idFilter = Integer.parseInt(request.getParameter("f"));
       System.out.println(keyword);
        System.out.println(idFilter);


        int page = Integer.parseInt(request.getParameter("pi"));
        System.out.println(page);
        if(page ==0){
            List<Product> list = productDao.searchP("tu", 10, 0);

            request.setAttribute("keySearch", keyword);
            request.setAttribute("list", list);

            RequestDispatcher dispatcher = request.getRequestDispatcher("productSearch.jsp");
            dispatcher.forward(request, response);
            return;
        }
        else{



            List<Product> list = productDao.searchP("tu", 10, page);
            Gson gson = new Gson();
            String json = gson.toJson(list);

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            PrintWriter out = response.getWriter();
            out.print(json);  // Gửi JSON ra ngoài
            out.flush();

        }


    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}