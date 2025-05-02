package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.ProductDao;
import com.baya.baya_project.Model.*;
import com.baya.baya_project.service.StockReceiptService;
import com.google.gson.JsonObject;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import org.json.JSONArray;
import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet(name = "StockReceiptAdmin", value = "/stock-receipt-admin")
public class StockReceiptAdminController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession(true).getAttribute("user");

//        if(user == null || user.getRoleID() != 0) {
//            response.sendRedirect("login");
//            return;
//        }
        ProductDao productDao = new ProductDao();
        List<Product> products = productDao.selectAllProducts();
        request.setAttribute("products", products);
        System.out.println(products.size());
        request.getRequestDispatcher("stockReceiptAdmin.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/plain; charset=UTF-8");

        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        // Đọc JSON
       try{
           StringBuilder sb = new StringBuilder();
           String line;
           BufferedReader reader = request.getReader();
           while ((line = reader.readLine()) != null) {
               sb.append(line);
           }




           // Parse JSON
           JSONObject json = new JSONObject(sb.toString());
           String receiptType = json.getString("receiptType");
           String note = json.getString("note");
           JSONArray items = json.getJSONArray("items");

//        User user = (User) request.getSession(true).getAttribute("user");

//        if(user == null || user.getRoleID() != 0) {
//            response.sendRedirect("login");
//            return;
//
//        }

           StockReceipt receipt = new StockReceipt(11, note, receiptType);
           List<StockReceiptDetail> details = new ArrayList<>();

           for (int i = 0; i < items.length(); i++) {
               JSONObject item = items.getJSONObject(i);
               System.out.println(item);
               String productId = item.getString("productId");
               int quantity = item.getInt("quantity");
               double price = item.getDouble("price");
               StockReceiptDetail detail = new StockReceiptDetail(
                       productId, quantity, price*quantity);
               details.add(detail);
           }

           receipt.setItems(details);
           StockReceiptService service = new StockReceiptService();
           boolean check = service.addStockReceipt(receipt);
           System.out.println(receiptType);
           System.out.println(note);
           System.out.println(items.toString());
if(check){
    out.write("{\"success\": true, \"message\": \"Nhập kho thành công!\"}");

}else{
    out.write("{\"success\": false, \"message\": \"Lỗi khi nhập kho!\"}");

}

       } catch (Exception e) {
           out.write("{\"success\": false, \"message\": \"Lỗi khi nhập kho!\"}");

       }
    }
}