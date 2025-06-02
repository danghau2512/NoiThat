package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.ProductDao;
import com.baya.baya_project.Dao.ReturnRequestOrderDao;
import com.baya.baya_project.Model.Cart;
import com.baya.baya_project.Model.Product;
import com.baya.baya_project.Model.ReturnRequestOrder;
import com.baya.baya_project.Model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.time.LocalDateTime;
import java.util.List;

@MultipartConfig
@WebServlet(name = "ReturnRequestOrder2", value = "/return_request_order")
public class ReturnRequestOrderController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String orderID = request.getParameter("orderID");
        User user = (User) request.getSession().getAttribute("user");
        if(user ==null){
            response.sendRedirect("login");
            return;
        }
        request.setAttribute("orderID", orderID);
        request.getRequestDispatcher("return_request_order.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String reason = request.getParameter("reason");
        String orderID = request.getParameter("orderID");
        Part imagePart = request.getPart("image");

        String fileName = Paths.get(imagePart.getSubmittedFileName()).getFileName().toString();
        String uploadPath = getServletContext().getRealPath("/assets/images/return_order");
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdirs();

        String savedImagePath = "assets/images/return_order/" + fileName;

        ReturnRequestOrder requestOrder = new ReturnRequestOrder(
                Integer.parseInt(orderID),
                reason,
                savedImagePath,
                "Đang duyệt",
                null
        );
        requestOrder.setRequestDate(LocalDateTime.now());
        ReturnRequestOrderDao dao = new ReturnRequestOrderDao();
        int result = dao.insert(requestOrder);

        System.out.println(result);
        if (result > 0) {
            imagePart.write(uploadPath + File.separator + fileName);
            response.setContentType("application/json");
            response.getWriter().write("{\"message\":\"Yêu cầu hoàn trả đã được gửi!\"}");
        } else {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"error\":\"Yêu cầu hoàn trả thất bại\"}");
        }
    }



}