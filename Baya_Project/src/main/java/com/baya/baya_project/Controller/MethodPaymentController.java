package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.ProductDao;
import com.baya.baya_project.Dao.SpecificationDao;
import com.baya.baya_project.Dao.SubImageDao;
import com.baya.baya_project.Model.*;
import com.baya.baya_project.service.OrderService;
import com.baya.baya_project.service.VoucherService;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.Date;
import java.util.List;

@WebServlet(name = "methodPayment", value = "/method-payment")
public class MethodPaymentController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(true);

        String method = request.getParameter("method");
        session.setAttribute("method", method);

        Date date = Date.from(LocalDate.now().atStartOfDay(ZoneId.systemDefault()).toInstant());
        session.setAttribute("date", date);


        String name = session.getAttribute("name").toString();
        String email = session.getAttribute("email").toString();
        String phone = session.getAttribute("phone").toString();
        String address = session.getAttribute("address").toString();

        String note = session.getAttribute("note").toString();

        System.out.println(name + " " + email + " " + phone + " " + address + " " + note);


        OrderService service = new OrderService();
         int status =service.insertOrder((User) session.getAttribute("user"), (Cart)session.getAttribute("cart"),name,email,phone,address,note,method);
         if(status>0){

             response.sendRedirect("inforOrder.jsp");
         }


    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String note = request.getParameter("note-content");
        System.out.println(name + " " + email + " " + phone + " " + address + " " + note);

        HttpSession session = request.getSession(true);

        session.setAttribute("name", name);
        session.setAttribute("email", email);
        session.setAttribute("phone", phone);
        session.setAttribute("address", address);
        session.setAttribute("note", note);


        response.sendRedirect("methodPayment.jsp");

    }
}