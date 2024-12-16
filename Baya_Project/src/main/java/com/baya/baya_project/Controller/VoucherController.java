package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.ProductDao;
import com.baya.baya_project.Dao.SpecificationDao;
import com.baya.baya_project.Dao.SubImageDao;
import com.baya.baya_project.Model.*;
import com.baya.baya_project.service.VoucherService;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import org.json.JSONObject;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "Voucher", value = "/voucher")
public class VoucherController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
       String code = request.getParameter("code");


        VoucherService voucherService = new VoucherService();

        HttpSession session = request.getSession(true);
        Cart cart = (Cart) session.getAttribute("cart");

        if(cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        JSONObject jsonResponse = new JSONObject();


        boolean isValid = voucherService.isValid(code, cart.totalPriceCart());

        String status= !isValid ? "Mã không tồn tại hoặc không thể áp dụng" :"Áp dụng voucher  "+code+" thành công";
        jsonResponse.put("status", status);

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(jsonResponse.toString());

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}