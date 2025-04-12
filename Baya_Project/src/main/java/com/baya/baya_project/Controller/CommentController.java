package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.ReviewProductDao;
import com.baya.baya_project.Model.ReviewProduct;
import com.baya.baya_project.service.ReviewProductService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "CommentController", urlPatterns = {"/comments"})
public class CommentController extends HttpServlet {
    private ReviewProductDao reviewProductDao;

    @Override
    public void init() throws ServletException {
        reviewProductDao = new ReviewProductDao();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<ReviewProduct> comlist = reviewProductDao.selectAll();
        request.setAttribute("comlist", comlist);
        request.getRequestDispatcher("commentAdmin.jsp").forward(request, response);
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ReviewProductService reviewProductService = new ReviewProductService();
        String action = request.getParameter("action");

        try {
            int id = Integer.parseInt(request.getParameter("id"));

            if ("delete".equals(action)) {
                reviewProductService.delete(id);
                request.setAttribute("message", "Xóa review thành công.");
            } else if ("hide".equals(action)) {
                reviewProductService.hide(id);
                request.setAttribute("message", "Đã ẩn review thành công.");
            } else if ("unhide".equals(action)) {
                reviewProductService.unhide(id);
                request.setAttribute("message", "Đã phục hồi review thành công.");
            } else {
                request.setAttribute("message", "Hành động không hợp lệ.");
            }
        } catch (Exception e) {
            request.setAttribute("message", "Đã xảy ra lỗi: " + e.getMessage());
        }

        doGet(request, response);
    }

}
