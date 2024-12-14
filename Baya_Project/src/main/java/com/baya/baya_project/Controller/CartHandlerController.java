package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.ProductDao;
import com.baya.baya_project.Model.Cart;
import com.baya.baya_project.Model.Product;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name = "/cart-handler", value = "/cart-handler")
public class CartHandlerController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {



    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String  id= request.getParameter("productId");
        int quatity = Integer.parseInt(request.getParameter("quatity"));
        System.out.println("action: " + action);
        System.out.println("id: " + id);



        ProductDao productDao = new ProductDao();
        Product p = productDao.selectById(id);

        HttpSession session = request.getSession();


        Cart cart = (Cart) session.getAttribute("cart");

        if(cart == null) {
            cart = new Cart();
        }


        if(p!=null) {
            switch (action){
                case "add":
                    cart.addCartItem(p,quatity);
                    break;
                case "remove":
                    cart.removeCartItem(id);
                    break;
                case "update":
                    cart.updateQuantity(id, quatity);
                    break;
            }
            session.setAttribute("cart", cart);

            System.out.println("cart: " + cart.cartSize());


            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write("{\"message\": \"Giỏ hàng đã được cập nhật\" }");

        }else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "IdProduct không hợp lệ");
        }
    }


}