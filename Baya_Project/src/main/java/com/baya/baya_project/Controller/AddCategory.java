package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.CategoryDao;
import com.baya.baya_project.Model.Category;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;

@WebServlet(name = "AddCategory", value = "/addCategory")
@MultipartConfig
public class AddCategory extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/plain;charset=UTF-8");

        CategoryDao categoryDao = new CategoryDao();

        String categoryID = request.getParameter("categoryID");
        String categoryName = request.getParameter("categoryName");

        if (categoryID == null || categoryID.trim().isEmpty() || categoryName == null || categoryName.trim().isEmpty()) {
            response.getWriter().write("error");
            return;
        }

        Part filePart = request.getPart("categoryThumbnail");
        String thumbnailUrl = "";

        if (filePart != null && filePart.getSize() > 0) {
            String fileName = Path.of(filePart.getSubmittedFileName()).getFileName().toString();

            String uploadDir = request.getServletContext().getRealPath("assets/images/category");
            File uploadDirFile = new File(uploadDir);
            if (!uploadDirFile.exists()) uploadDirFile.mkdirs();

            String filePath = uploadDir + File.separator + fileName;

            try (InputStream input = filePart.getInputStream()) {
                Files.copy(input, Path.of(filePath), StandardCopyOption.REPLACE_EXISTING);
            } catch (Exception e) {
                e.printStackTrace();
                response.getWriter().write("error");
                return;
            }

            thumbnailUrl = "assets/images/category/" + fileName;
        }

        Category category = new Category(categoryID, categoryName, thumbnailUrl);

        int result = categoryDao.insert(category);

        if (result > 0) {
            response.getWriter().write("success");
        } else {
            response.getWriter().write("error");
        }
    }
}
