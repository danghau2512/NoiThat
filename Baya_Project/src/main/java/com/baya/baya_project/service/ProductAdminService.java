package com.baya.baya_project.service;

import com.baya.baya_project.Dao.ProductAdminDao;
import com.baya.baya_project.Model.Category;
import com.baya.baya_project.Model.Product;
import com.baya.baya_project.Model.ProductAdminCateDTO;
import com.baya.baya_project.Model.SubCategory;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import static com.baya.baya_project.Dao.JDBIConnector.jdbi;

public class ProductAdminService {
ProductAdminDao productAdminDao;
public ProductAdminService(){
    productAdminDao = new ProductAdminDao();
}
    public List<ProductAdminCateDTO> selectTableListProducts() {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT " +
                        "p.productID, " +
                        "p.name AS productName, " +
                        "p.price, " +
                        "p.discountDefault, " +
                        "p.description, " +
                        "p.quanlityStock, " +
                        "p.quanlitySell, " +
                        "p.thumbnail, " +
                        "p.createAt, " +
                        "sc.name AS subCategoryName, " +
                        "c.name AS categoryName " +
                        "FROM products p " +
                        "JOIN subcategory sc ON p.subCategoryID = sc.subcategoryID " +
                        "JOIN category c ON sc.categoryID = c.categoryID "+
                        "LIMIT 20;"
                ).map((rs, ctx) -> {
                    // Tạo đối tượng Category
                    Category category = new Category();
                    category.setName(rs.getString("categoryName"));

                    // Tạo đối tượng SubCategory
                    SubCategory subCategory = new SubCategory();
                    subCategory.setName(rs.getString("subCategoryName"));

                    // Tạo đối tượng Product
                    Product product = new Product();
                    product.setProductID(rs.getString("productID"));
                    product.setName(rs.getString("productName"));
                    product.setPrice((int) rs.getDouble("price"));
                    product.setDiscountDefault((int) rs.getDouble("discountDefault"));
                    product.setDescription(rs.getString("description"));
                    product.setQuanlityStock(rs.getInt("quanlityStock"));
                    product.setQuanlitySell(rs.getInt("quanlitySell"));
                    product.setThumbnail(rs.getString("thumbnail"));
                    product.setCreateAt(LocalDate.parse(rs.getString("createAt")).atStartOfDay());
                    //tạo lớp để chứa data join 3 thằng
                    ProductAdminCateDTO dto = new ProductAdminCateDTO();
                    dto.setProduct(product);
                    dto.setCategory(category);
                    dto.setSubCategory(subCategory);
                    return dto;
                }).list()
        );
    }
    public int getTotalProduct(){
    return selectTableListProducts().size();
    }
    public static List<ProductAdminCateDTO> getPaginationPageOwn(int page, List<ProductAdminCateDTO> data) {

        List<ProductAdminCateDTO> result = new ArrayList<>();
        // biến lưu vị trí phần tử đầu cho mỗi 15 sản phẩm, vd:trang1 begin=0, trang 2 thì begin=15
        int begin = (page - 1) * 15;
        // vị trí cuối
        int endList = begin + 15;

        if (begin > data.size() - 15) {
            endList = data.size();
        }
        for (int i = begin; i < endList; i++) {
            result.add(data.get(i));
        }
        return result;
    }

    public static void main(String[] args) {
        ProductAdminService productAdminService = new ProductAdminService();
        List<ProductAdminCateDTO> products = productAdminService.selectTableListProducts();
        products.forEach(product -> System.out.println(product));
    }
}
