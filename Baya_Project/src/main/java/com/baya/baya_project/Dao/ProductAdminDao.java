package com.baya.baya_project.Dao;

import com.baya.baya_project.Model.Category;
import com.baya.baya_project.Model.Product;
import org.jdbi.v3.core.statement.Query;

import java.util.List;

import static com.baya.baya_project.Dao.JDBIConnector.jdbi;

public class ProductAdminDao implements DaoInterface{
    public ProductAdminDao(){
            jdbi = JDBIConnector.getJdbi();
    }

    @Override
    public List<Product> selectAll() {
        return jdbi.withHandle(ha -> {
            return ha.createQuery("SELECT  productID,  name,  price,  discountDefault,  description, subCategoryID, quanlityStock,  quanlitySell,  thumbnail,  createAt\n" +
                    "FROM products\n" +

                    "LIMIT 20"
            ).mapToBean(Product.class).list();
        });
    }
    public List<Product> selectTableProducts(){

        return null;
    }
    public static List<Category> getListType() {
        return jdbi.withHandle(handle -> {
            Query query = handle.createQuery("SELECT categoryID, name FROM category;");
            return query.mapToBean(Category.class).list();
        });
    }

    @Override
    public Object selectById(String id) {
        return null;
    }

    @Override
    public Object selectById(int id) {
        return null;
    }

    @Override
    public int insert(Object o) {
        return 0;
    }

    @Override
    public int update(Object o) {
        return 0;
    }

    @Override
    public int delete(String id) {
        return 0;
    }

    public static void main(String[] args) {
        ProductAdminDao p = new ProductAdminDao();
       List<Category> cate = p.getListType();
       System.out.println(cate);
    }
}

