package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.ProductDao;
import com.baya.baya_project.Model.Product;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "SearchController", value = "/search")
public class SearchController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ProductDao productDao = new ProductDao();

        String keyword = request.getParameter("keySearch");
        List<Product> list = productDao.searchProduct(keyword, 0);
        if(list ==null){
            request.setAttribute("error", "Không tìm thấy sản phẩm bạn cần tìm");
        }
        else{
            request.setAttribute("list", list);
        }

        RequestDispatcher dispatcher = request.getRequestDispatcher("productSearch.jsp");
        dispatcher.forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}