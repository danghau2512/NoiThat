package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.ProductDao;
import com.baya.baya_project.Dao.SpecificationDao;
import com.baya.baya_project.Dao.SubImageDao;
import com.baya.baya_project.Model.Product;
import com.baya.baya_project.Model.Specification;
import com.baya.baya_project.Model.SubImage;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "Detail", value = "/detailProduct")
public class Detail extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idProduct = request.getParameter("id");
        SubImageDao subImageDao = new SubImageDao();
        List<SubImage> listImg = subImageDao.selectByProductID(idProduct);

        ProductDao productDao = new ProductDao();
        Product product = productDao.selectByID(idProduct);
//        SpecificationDao specificationDao = new SpecificationDao();
//        Specification specification = specificationDao.selectById(idProduct);
        request.setAttribute("listImg", listImg);
        request.setAttribute("product", product);
//        request.setAttribute("specification", specification);
        String url;
        if(product== null){
            url = "error-404.jsp";
        }
        else{
            url = "productDetail.jsp";
            request.setAttribute("product", product);
        }
        RequestDispatcher dispatcher = request.getRequestDispatcher(url);
        dispatcher.forward(request, response);





    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}