package com.baya.baya_project.Controller;

import com.baya.baya_project.Model.ProductAdminCateDTO;
import com.baya.baya_project.service.ProductAdminService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "ListProductAdmin", value = "/ListProductAdmin")
public class ListProductAdminController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

            ProductAdminService service = new ProductAdminService();
            ProductAdminCateDTO dto = new ProductAdminCateDTO();
                 System.out.println("Du lieu nehehehehe");
//            String name = dto.getProduct().getProductID();
            List<ProductAdminCateDTO> ListProducts = service.selectTableListProducts();
            request.setAttribute("ListProducts",ListProducts);
            System.out.println("Products list size: " + ListProducts.size()); // Kiểm tra dữ liệu trong controller
            request.getRequestDispatcher("productsPage.jsp").forward(request,response);


    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        super.doPost(req, resp);
    }

}