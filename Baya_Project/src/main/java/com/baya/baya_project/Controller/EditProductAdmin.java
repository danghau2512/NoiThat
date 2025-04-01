package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.NewsDao;
import com.baya.baya_project.Dao.ProductAdminDao;
import com.baya.baya_project.Dao.ProductDao;
import com.baya.baya_project.Model.*;
import com.baya.baya_project.service.ProductAdminService;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.List;
import java.util.Locale;
@MultipartConfig
@WebServlet(name = "EditProduct", value = "/EditProduct")
public class EditProductAdmin extends HttpServlet {
    private static final long serialVersionUID = 1L;


    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String productId = request.getParameter("id");
        Product product = ProductAdminDao.findProductById(productId);
        Specification specification = ProductAdminDao.findSpecificationBy(productId);
        List<SubImage> subImageList = ProductAdminDao.findListImgProductID(productId);
//        SubImage subImage = ProductAdminDao.findImgProductID(productId);

        // Nếu không tìm thấy sản phẩm, chuyển hướng đến trang lỗi
        if (product == null || specification == null || subImageList == null) {
            String error = "Lỗi không có dữ liệu";
            request.setAttribute("Error", error);
            request.getRequestDispatcher("editProductPage.jsp").forward(request, response);
        }

        // Đưa sản phẩm vào request để hiển thị thông tin lên form
        request.setAttribute("product", product);
        request.setAttribute("specification", specification);
        request.setAttribute("subImageList", subImageList);
//        request.setAttribute("subImage", subImage);
        request.getRequestDispatcher("editProductPage.jsp").forward(request, response);
    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        String name = request.getParameter("pname");
        String id = request.getParameter("pcode");
        String description = request.getParameter("pdescription");
        String material = request.getParameter("pmaterial");
        String size = request.getParameter("psize");
        String tieuchuan = request.getParameter("ptieuchuan");
        String category = request.getParameter("catefather");
        String subCategory = request.getParameter("catebaby");
        String origin = request.getParameter("porigin");
        String quanlity = request.getParameter("pquanlity");
        String price = request.getParameter("pprice");
        String createDate = request.getParameter("pcreatedate");
        System.out.println("Tên sản phẩm: " + name);

        if (name == null || name.trim().isEmpty()) {
            request.setAttribute("Error", "Tên sản phẩm không được để trống.");
            request.getRequestDispatcher("editProductPage.jsp").forward(request, response);
            return; // Dừng thực thi nếu có lỗi
        }

        if(category==null){
            request.setAttribute("Error", "Sản phẩm này chưa có danh mục");
            request.getRequestDispatcher("editProductPage.jsp").forward(request,response);
        }
        if (name.equals("") || name.isEmpty() || id == null || id.isEmpty() || price == null || price.isEmpty()) {
            request.setAttribute("Error", "Vui lòng nhập đầy đủ thông tin.");
            request.getRequestDispatcher("editProductPage.jsp").forward(request, response);
            return; // Dừng thực thi nếu có trường bị thiếu
        }else{
            String dateTimeStr = createDate + "T00:00:00";
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm:ss");
//            LocalDateTime createAt = LocalDateTime.parse(dateTimeStr, formatter);
            LocalDateTime createAt = LocalDateTime.now();
            int douPrice  = Integer.parseInt(price);
            int quanlityInt  = Integer.parseInt(quanlity);


            //đường dẫn lưu trư thư mục hình ảnh
            String realPa = request.getServletContext().getRealPath("assets/images/product/" + id);
            System.out.println("Đường dẫn lưu ảnh1: " + realPa);
            List<SubImage> subImageList = new ArrayList<>();
            String img = null;
            int i=1;

            //
            for (Part part:request.getParts()) {
                if(part.getName().equalsIgnoreCase("upload")){
                    String filename = Path.of(part.getSubmittedFileName()).getFileName().toString();
                    if(!Files.exists(Path.of(realPa))){
                        Files.createDirectories(Path.of(realPa));
                    }
                    String newImg = realPa + "/" + filename;
                    part.write(newImg);
                    String idImg = id;
                    img = "assets/images/product/" + id+"/" + filename;
                    subImageList.add(new SubImage(null,img,createAt,id));
                    i++;

                    //check
                    // Đường dẫn đầy đủ của ảnh
                    // Kiểm tra xem ảnh đã được lưu chưa
                    File imgFile = new File(newImg);
                    if (imgFile.exists()) {
                        System.out.println("Ảnh đã được lưu thành công: " + newImg);
                    } else {
                        System.out.println("Lỗi: Ảnh không tồn tại tại: " + newImg);
                    }

                }
            }

//            String imageStatus = (img == null || img.isEmpty()) ? "Khong có ảnh" : img;
            // lấy ảnh ở vị trí đầu list làm thumbnail
            String thumbnailImage = (subImageList.isEmpty()) ? "Khong có ảnh" : subImageList.get(0).getImage();
            ProductListImg productListImg = new ProductListImg(
                    id,name,douPrice,description,
                    subCategory,
                    quanlityInt,
                    0,thumbnailImage,
                    createAt,subImageList,
                    new Specification(id,size,material,origin,tieuchuan));
            ProductAdminService.updateProduct(productListImg);
            HttpSession session = request.getSession(true);
            User user = (User) session.getAttribute("auth");
            System.out.println("Đường dẫn lưu ảnh2: " + realPa);
            response.sendRedirect("ListProductAdmin?success=1");
        }



    }

}


