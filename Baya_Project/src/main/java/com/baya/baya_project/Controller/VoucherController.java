package com.baya.baya_project.Controller;

import com.baya.baya_project.Model.*;
import com.baya.baya_project.service.VoucherService;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import org.json.JSONObject;

import java.io.IOException;

@WebServlet(name = "Voucher", value = "/voucher")
public class VoucherController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {



    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String code = request.getParameter("code");
        VoucherService voucherService = new VoucherService();
        HttpSession session = request.getSession(true);
        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        JSONObject jsonResponse = new JSONObject();


        Voucher voucher = voucherService.searchVoucher(code, cart.totalPriceCartItemInCart());

        String status = voucher == null ? "Mã không tồn tại hoặc không thể áp dụng" : "Áp dụng voucher  " + code + " thành công";
        if (voucher != null) {
            cart.setDiscount(voucher);
            jsonResponse.put("discount", cart.getDiscount());

        } else {
            cart.setDiscount(0);
            jsonResponse.put("discount", 0);
        }

        jsonResponse.put("status", status);
        jsonResponse.put("totalPrice", cart.totalPriceCart());


        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(jsonResponse.toString());
    }
}