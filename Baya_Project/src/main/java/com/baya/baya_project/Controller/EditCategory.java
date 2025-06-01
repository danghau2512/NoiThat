package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.CategoryDao;
import com.baya.baya_project.Model.Category;
import com.baya.baya_project.Model.User;
import com.baya.baya_project.service.LogService;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;

@WebServlet(name = "EditCategory", value = "/editCategory")
@MultipartConfig
public class EditCategory extends HttpServlet {

    private final LogService logService = new LogService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");

        CategoryDao categoryDao = new CategoryDao();

        if (id == null || !categoryDao.checkID(id)) {
            response.sendRedirect("error-404.jsp");
            return;
        }

        Category category = categoryDao.selectById(id);
        request.setAttribute("category", category);

        RequestDispatcher rd = request.getRequestDispatcher("editDetailCategory.jsp");
        rd.forward(request, response);
    }

        @Override
        protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
            request.setCharacterEncoding("UTF-8");
            response.setCharacterEncoding("UTF-8");

            String categoryID = request.getParameter("categoryID");
            String categoryName = request.getParameter("categoryName");

            if (categoryID == null || categoryName == null || categoryName.trim().isEmpty()) {
                response.getWriter().write("error");
                return;
            }

            CategoryDao categoryDao = new CategoryDao();
            Category oldCategory = categoryDao.selectById(categoryID);
            if (oldCategory == null) {
                response.getWriter().write("error");
                return;
            }

            Part filePart = request.getPart("thumail");
            String thumbnailPath;

            if (filePart != null && filePart.getSize() > 0) {
                String uploadPath = getServletContext().getRealPath("assets/images/category");
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdirs();

                String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                String savedFilePath = uploadPath + File.separator + fileName;
                filePart.write(savedFilePath);

                thumbnailPath = request.getContextPath() + "/assets/images/category/" + fileName;
            } else {
                thumbnailPath = oldCategory.getThumbnail();
            }

            HttpSession session = request.getSession();
            User admin = (User) session.getAttribute("user");

            Category newCategory = new Category(categoryID, categoryName, thumbnailPath);
            int result = categoryDao.update(newCategory);

            if (result > 0) {
                String changes = getChanges(oldCategory, newCategory);
                logService.infor(
                        admin.getUserID(),
                        "Trang quản lí danh mục",
                        "Cập nhật danh mục ID: " + categoryID,
                        changes
                );
                response.getWriter().write("success");
            } else {
                response.getWriter().write("error");
            }
        }




    private String getChanges(Category oldCategory, Category newCategory) {
        StringBuilder changes = new StringBuilder();

        if (!equals(oldCategory.getName(), newCategory.getName())) {
            changes.append("Tên danh mục: ")
                    .append(oldCategory.getName())
                    .append(" -> ")
                    .append(newCategory.getName())
                    .append("; ");
        }

        return changes.length() > 0 ? changes.toString() : "Không có gì thay đổi.";
    }

    private boolean equals(String a, String b) {
        return (a == null && b == null) || (a != null && a.equals(b));
    }
}
