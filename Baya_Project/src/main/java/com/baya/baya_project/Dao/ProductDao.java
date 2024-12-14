package com.baya.baya_project.Dao;

import com.baya.baya_project.Model.Product;
import org.jdbi.v3.core.Jdbi;

import java.util.List;

public class ProductDao implements DaoInterface<Product> {
    public Jdbi jdbi;
    public ProductDao() {
        jdbi = JDBIConnector.getJdbi();
    }
    @Override
    public List<Product> selectAll() {
        return jdbi.withHandle(ha ->{
            return ha.createQuery("SELECT  productID,  name,  price,  discountDefault,  description, subCategoryID, quanlityStock,  quanlitySell,  thumbnail,  createAt\n" +
                    "FROM products\n" +

                    "LIMIT 20"
                  ).mapToBean(Product.class).list();
        });
    }

    @Override
    public Product selectById(String id) {
        return null;
    }

    public List<Product> topProductSell() {
    return jdbi.withHandle(ha ->{
        return ha.createQuery("    SELECT  productID,  name,  price,  discountDefault,  description, subCategoryID, quanlityStock,  quanlitySell,  thumbnail,  createAt\n" +
                "    FROM products\n" +
                "    ORDER BY quanlitySell DESC\n" +
                "    LIMIT 10"
        ).mapToBean(Product.class).list();
    });
}
    public List<Product> selectTopLastDate() {
        return jdbi.withHandle(ha ->{
            return ha.createQuery("SELECT  productID,  name,  price,  discountDefault,  description, subCategoryID, quanlityStock,  quanlitySell,  thumbnail,  createAt\n" +
                    "FROM products\n" +
                    "ORDER BY createAt desc\n" +
                    "LIMIT 10"
            ).mapToBean(Product.class).list();
        });
    }
    public boolean findByID(String id) {
        if(selectByID(id) != null) {
            return true;
        }
        return false;
    }
    public Product selectByID(String productID) {
        return jdbi.withHandle(ha ->{
            return ha.createQuery("SELECT  productID,  name,  price,  discountDefault,  description, subCategoryID, quanlityStock,  quanlitySell,  thumbnail,  createAt\n" +
                    "FROM products\n" +
                    "WHERE productID = ?"
            ).bind(0, productID).mapToBean(Product.class).findFirst().orElse(null);
        });

    }



    public Product selectById(String id) {
        return jdbi.withHandle(ha ->{
            return ha.createQuery("SELECT  productID,  name,  price,  discountDefault,  description, subCategoryID, quanlityStock,  quanlitySell,  thumbnail,  createAt\n" +
                    "FROM products\n" +

                    "WHERE productID = :id"
            ).bind("id",id).mapToBean(Product.class).one();
        });
    }

    @Override
    public int insert(Product product) {
        return 0;
    }

    @Override
    public int update(Product product) {
        return 0;
    }

    @Override
    public int delete(String id) {
        return 0;
    }


    public List<Product> pagingProduct(int index) {
    return jdbi.withHandle(ha ->{
        return ha.createQuery("SELECT  productID,  name,  price,  discountDefault,  description, subCategoryID, quanlityStock,  quanlitySell,  thumbnail,  createAt\n" +
                "FROM products\n" +
                "ORDER BY createAt desc\n" +
                "LIMIT 10"
        ).mapToBean(Product.class).list();
    });
}
    public static void main(String[] args) {
        ProductDao dao = new ProductDao();
        List<Product> products = dao.topProductSell();
        System.out.println(dao.findByID("MFSNCC808"));
    }

}
