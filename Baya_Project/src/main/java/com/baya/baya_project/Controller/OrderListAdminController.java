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


            String iconStatus="";
            String disabled="";
            String linkDisabled="";

            if(order.getOrderStatusID()==1){
                iconStatus="<i class=\"fa-solid fa-spinner\" style=\"color: #ffffff;\"></i>";
            }else if(order.getOrderStatusID()==2){
                iconStatus = "<i class=\"fa-solid fa-truck\" style=\"color: #ffffff;\"></i>";
            }else if(order.getOrderStatusID()==3){
                disabled="disabled";
                linkDisabled = "style='pointer-events: none; opacity: 0.7;'"; // Liên kết bị vô hiệu hóa

                iconStatus = "<i class=\"fa-solid fa-check\" style=\"color: #ffffff;\"></i>";
            }else{
                linkDisabled = "style='pointer-events: none; opacity: 0.7;'"; // Liên kết bị vô hiệu hóa

                disabled="disabled style='opacity:0.7'";
                iconStatus = "<i class=\"fa-solid fa-ban\" style=\"color: #ffffff;\"></i>";
            }
            String buttonStatus= "<button class='btn btn-success btn-sm btn-confirm-status'  data-id='" + order.getOrderId() +  "' data-id-status ='" + order.getOrderStatusID()+ "' data-bs-toggle='modal' data-bs-target='#confirmOrderModal'" +disabled + " > "
                    + iconStatus +"</button> ";
            String actions =
                    buttonStatus
                    + "<a href='order-detail-admin?id=" + order.getOrderId() + "'>"
                    + "<button class='btn btn-info btn-sm'><i class='fa-solid fa-circle-info'></i></button></a> "
                    + "<a href='edit-order-admin?id="+ order.getOrderId()+ "' " + linkDisabled + ">"
                    + "<button class='btn btn-warning btn-sm'><i class='fa-solid fa-pen-to-square'></i></button></a> "
;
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