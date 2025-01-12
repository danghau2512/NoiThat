package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.ProductDao;
import com.baya.baya_project.Model.Cart;
import com.baya.baya_project.Model.Order;
import com.baya.baya_project.Model.Product;
import com.baya.baya_project.service.OrderService;
import com.google.gson.Gson;
import com.google.gson.JsonObject;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "OrderListAdmin", value = "/order-list-admin")
public class OrderListAdminController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        OrderService service = new OrderService();
        List<Order> list = service.getAllOrder();

        Gson gson = new Gson();
        List<JsonObject> jsonList = new ArrayList<>();


        for (Order order : list) {
            JsonObject json = new JsonObject();
            json.addProperty("orderId", order.getOrderId());
            json.addProperty("fullname", order.getFullname());
            json.addProperty("createAt", order.getFormattedDateSimple());
            json.addProperty("address", order.getAddress());
            json.addProperty("totalPrice", order.getTotalPrice());

            json.addProperty("orderStatusName", order.getOrderStatusName());

            json.addProperty("phoneNumber", order.getPhoneNumber());


            String actions = "<button class='btn btn-success btn-sm' data-bs-toggle='modal' data-bs-target='#confirmOrderModal'>"
                    + "<i class='fa-solid fa-check'></i></button> "
                    + "<a href='detailOrderPage.html?id=" + order.getOrderId() + "'>"
                    + "<button class='btn btn-info btn-sm'><i class='fa-solid fa-circle-info'></i></button></a> "
                    + "<a href='editOrderPage.html?id=" + order.getOrderId() + "'>"
                    + "<button class='btn btn-warning btn-sm'><i class='fa-solid fa-pen-to-square'></i></button></a> "
                    + "<button class='btn btn-danger btn-sm btn-delete' data-id='" + order.getOrderId() + "'>"
                    + "<i class='fa-solid fa-trash'></i></button>";

            json.addProperty("actions", actions);
            jsonList.add(json);
        }


        JsonObject jsonResponse = new JsonObject();
        jsonResponse.add("data", new Gson().toJsonTree(jsonList));
        System.out.println(jsonResponse);
        response.getWriter().write(jsonResponse.toString());

    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }


}