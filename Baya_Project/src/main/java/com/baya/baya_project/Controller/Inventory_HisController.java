package com.baya.baya_project.Controller;

import com.baya.baya_project.Model.User;
import com.baya.baya_project.service.ProductAdminService;
import com.baya.baya_project.Model.Inventory_History;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/inventoryHistory")
public class Inventory_HisController extends HttpServlet {

    ProductAdminService productAdminService = new ProductAdminService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User admin = (session != null) ? (User) session.getAttribute("user") : null;
        if (admin == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        List<Inventory_History> historyList = productAdminService.selectAll();
        request.setAttribute("historyList", historyList);
        request.getRequestDispatcher("inventory_History.jsp").forward(request, response);

    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String message = null;

        if ("delete".equals(action)) {
            String idStr = request.getParameter("id");

            if (idStr != null && !idStr.trim().isEmpty()) {
                try {
                    int id = Integer.parseInt(idStr.trim());
                    productAdminService.deleteById(id);
                    message = "Xóa lịch sử thành công.";
                } catch (NumberFormatException e) {
                    message = "ID không hợp lệ. Vui lòng thử lại.";
                } catch (Exception e) {
                    message = "Đã xảy ra lỗi khi xóa: " + e.getMessage();
                    e.printStackTrace();
                }
            } else {
                message = "ID không được để trống.";
            }
        }

        request.setAttribute("message", message);
        doGet(request, response);
    }

}
