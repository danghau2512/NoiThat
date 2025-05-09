package com.baya.baya_project.Controller;


import com.baya.baya_project.Dao.ReturnRequestOrderDao;
import com.baya.baya_project.Model.ReturnRequestOrder;
import com.google.gson.JsonObject;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "ReturnRequestOrderAdminName", value = "/return_request_order_admin")
public class ReturnRequestOrderAdmin extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("returnOrderID"));

        ReturnRequestOrderDao dao = new ReturnRequestOrderDao();
        ReturnRequestOrder r = dao.selectById(id);

        JsonObject json = new JsonObject();
        json.addProperty("orderID", r.getOrderID());
        json.addProperty("reason", r.getReason());
        json.addProperty("imagePath", r.getImagePath());

        response.setContentType("application/json");
        response.getWriter().write(json.toString());
    }
}

