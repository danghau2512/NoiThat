package com.baya.baya_project.Controller;

import com.baya.baya_project.Model.StockReceipt;
import com.baya.baya_project.Model.User;
import com.baya.baya_project.service.OrderService;
import com.baya.baya_project.service.StockReceiptService;
import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.List;

@WebServlet(name = "LoadReceipt", value = "/load-receipt-stock")
public class LoadReceiptController extends HttpServlet {
    private static final Gson gson = new GsonBuilder()
            .registerTypeAdapter(LocalDateTime.class, new EditLogAdmin.LocalDateTimeAdapter()) // Custom Adapter for LocalDateTime
            .setPrettyPrinting()
            .create();
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        StockReceiptService stockReceiptService = new StockReceiptService();
        List<StockReceipt> receipts = stockReceiptService.getAll();

        // Tạo JSON object có field "data" chứa list receipt
        JsonObject result = new JsonObject();


        JsonElement jsonElement = gson.toJsonTree(receipts);
        result.add("data", jsonElement); // DataTables yêu cầu trường "data"

        System.out.println(gson.toJson(result));
        response.getWriter().write(gson.toJson(result));
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }


}