package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.NewsDao;
import com.baya.baya_project.Model.*;
import com.baya.baya_project.service.ProductAdminService;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

public class AddProductAdmin extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        String name = request.getParameter("pname");
        String id = request.getParameter("pcode");
        String description = request.getParameter("pdescription");
        String material = request.getParameter("pmaterial");
        String size = request.getParameter("psize");
        String category = request.getParameter("catefather");
        String subCategory = request.getParameter("catebaby");
        String origin = request.getParameter("porigin");
        String quanlity = request.getParameter("pquanlity");
        String price = request.getParameter("price");
        String createDate = request.getParameter("pcreatedate");
        if(name.isEmpty() || price.isEmpty()|| id.isEmpty()|| description.isEmpty()|| material.isEmpty()
                || size.isEmpty()|| origin.isEmpty()|| quanlity.isEmpty()){
            request.setAttribute("Error", "Vui lòng nhập đầy đủ thông tin.");
            request.getRequestDispatcher("addProductPage.jsp").forward(request,response);
        }else{
           int douPrice  = Integer.parseInt(price);
           int quanlityInt  = Integer.parseInt(quanlity);

            //đường dẫn lưu trư thư mục hình ảnh
            String realPa = request.getServletContext().getRealPath("img/product/" + id);
            List<SubImage> subImageList = new ArrayList<>();
            int i=1;
            // đổi khóa chính thành varchar
            for (Part part:request.getParts()) {
                if(part.getName().equalsIgnoreCase("upload")){
                    String filename = Path.of(part.getSubmittedFileName()).getFileName().toString();
                    if(!Files.exists(Path.of(realPa))){
                        Files.createDirectories(Path.of(realPa));
                    }
                    String newImg = realPa + "/" + filename;
                    part.write(newImg);
                    String idImg = "ASP"+id.substring(1)+"-"+(i);
                    String img = "img/product/" + id+"/" + filename;
                    subImageList.add(new SubImage(idImg,img,null,id));
                    i++;
                }
                }
            ProductListImg productListImg = new ProductListImg(id,name,douPrice,description,subCategory,quanlityInt,0,subImageList, new Specification(null,size,material,origin,"quốc tế"));
            ProductAdminService.addProduct(productListImg);
            }


        }

    }


