package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.ProductDao;
import com.baya.baya_project.Dao.SpecificationDao;
import com.baya.baya_project.Dao.SubImageDao;
import com.baya.baya_project.Model.*;
import com.baya.baya_project.service.VoucherService;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "InforPayment", value = "/infor-payment")
public class InforPaymentController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect("login");
            return;
        }
        ;

        VoucherService voucherService = new VoucherService();

        HttpSession session = request.getSession(true);
        Cart cart = (Cart) session.getAttribute("cart");


        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }


        request.setAttribute("vouchers", voucherService.getTop10Vouchers());
        request.getRequestDispatcher("inforPayment.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}