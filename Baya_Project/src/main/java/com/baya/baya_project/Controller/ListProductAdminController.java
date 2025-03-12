package com.baya.baya_project.Controller;

import com.baya.baya_project.Model.ProductAdminCateDTO;
import com.baya.baya_project.service.ProductAdminService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

@WebServlet(name = "ListProductAdmin", value = "/ListProductAdmin")
public class ListProductAdminController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        ProductAdminService service = new ProductAdminService();
        ProductAdminCateDTO dto = new ProductAdminCateDTO();
        System.out.println("Du lieu nehehehehe");
        List<ProductAdminCateDTO> ListProducts = service.selectTableListProducts();
        int totalProducts = service.getTotalProduct();

        request.setAttribute("ListProducts",ListProducts);
        request.setAttribute("totalProducts",totalProducts);
        System.out.println("Products list size: " + ListProducts.size()); // Kiểm tra dữ liệu trong
        //tong so luong san pham


        //sort
        String sort = request.getParameter("sortValue");
        if (sort != null) {
            if (sort.equals("Theo Tên")) {
                Collections.sort(ListProducts, new Comparator<ProductAdminCateDTO>() {
                    @Override
                    public int compare(ProductAdminCateDTO o1, ProductAdminCateDTO o2) {
                        return o1.getProduct().getName().compareTo(o2.getProduct().getName());
                    }
                });
            }
            if (sort.equals("Theo Danh Mục")) {
                Collections.sort(ListProducts, new Comparator<ProductAdminCateDTO>() {
                    @Override
                    public int compare(ProductAdminCateDTO o1, ProductAdminCateDTO o2) {
                        return o1.getCategory().getName().compareTo(o2.getCategory().getName());
                    }
                });
            }
            if (sort.equals("Giá Từ Cao Đến Thấp")) {
                ListProducts.sort((ProductAdminCateDTO o1, ProductAdminCateDTO o2) -> o2.getProduct().getPrice() - o1.getProduct().getPrice());
            }
            if (sort.equals("Giá Từ Thấp Đến Cao")) {
                ListProducts.sort((ProductAdminCateDTO o1, ProductAdminCateDTO o2) -> o1.getProduct().getPrice() - o2.getProduct().getPrice());
            }
        }
        // phân trang
        String numberPage = request.getParameter("page");
        if(numberPage==null||numberPage=="0")numberPage= "1";
        int numberPageInt = Integer.parseInt(numberPage);
        List<ProductAdminCateDTO> listProductsPage = ProductAdminService.getPaginationPageOwn(numberPageInt,ListProducts);

        request.setAttribute("numberPage",numberPageInt);
        request.setAttribute("listProductsPage",listProductsPage);

        request.getRequestDispatcher("productsPage.jsp").forward(request,response);


    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ProductAdminService productAdminService = new ProductAdminService();
        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            try {
                String id = request.getParameter("id");
                productAdminService.deleteProduct(id);
                request.setAttribute("message", "Xóa sản phẩm thành công thành công.");
            } catch (Exception e) {
                request.setAttribute("message", "Đã xảy ra lỗi khi xóa sản phẩm: " + e.getMessage());
            }
        }
        response.sendRedirect(request.getContextPath() + "/ListProductAdmin");
    }

}