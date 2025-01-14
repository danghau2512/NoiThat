package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.CategoryDao;
import com.baya.baya_project.Model.Category;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name = "AddCategory", value = "/addCategory")
public class AddCategory extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
            String id = request.getParameter("id");
            String name = request.getParameter("name");

            CategoryDao dao = new CategoryDao();
            String message ;
            String url;
            if(dao.checkID(id) || dao.checkName(name)) {
                message = "Tên danh mục hoặc ID Đã tồn tại";
                url ="addCategory.jsp";
            }
            else{
                Category category = new Category(id, name);

                if( dao.insert(category)>0){
                    url = "/categoryAdmin";
                    message ="Đã thêm thành công";
                }
                else{
                    message = "Đã xảy ra lỗi vui lòng thử lại";
                    url ="addCategory.jsp";
                }


            }
            request.setAttribute("message", message);
            RequestDispatcher rd = request.getRequestDispatcher(url);
            rd.forward(request, response);



    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}