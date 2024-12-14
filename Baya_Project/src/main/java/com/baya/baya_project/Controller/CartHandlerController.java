package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.ProductDao;
import com.baya.baya_project.Model.Cart;
import com.baya.baya_project.Model.Product;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import org.json.JSONObject;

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
            String mess="";
            switch (action){
                case "add":
                    cart.addCartItem(p,quatity);
                    mess="Thêm sản phẩm vào giỏ hàng thành công "+"totalcartitem ";
                    break;
                case "remove":
                    cart.removeCartItem(id);
                    mess="Xóa sản phẩm  giỏ hàng thành công ";

                    break;
                case "change":
                    cart.updateQuantity(id, quatity);
                    mess="Cập nhật số lượng sản phẩm trong giỏ hàng thành công ";

                    break;
            }

            JSONObject jsonResponse = new JSONObject();
            jsonResponse.put("message", mess);
            jsonResponse.put("totalPriceCartItem", cart.getCarts().get(id).totalPriceCartItem());
            System.out.println(cart.getCarts().get(id).totalPriceCartItem());

            jsonResponse.put("totalPriceCart", cart.totalPriceCart());
            session.setAttribute("cart", cart);

            System.out.println("cart: " + cart.cartSize());

            System.out.println(jsonResponse.toString());



            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write(jsonResponse.toString());

        }else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "IdProduct không hợp lệ");
        }
    }


}