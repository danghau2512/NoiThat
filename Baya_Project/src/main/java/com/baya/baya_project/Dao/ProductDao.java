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
        return jdbi.withHandle(ha -> {
            return ha.createQuery("SELECT  productID,  name,  price,  discountDefault,  description, subCategoryID, quanlityStock,  quanlitySell,  thumbnail,  createAt\n" +
                    "FROM products\n" +

                    "LIMIT 20"
            ).mapToBean(Product.class).list();
        });
    }
    public List<Product> selectBySubCategory(String subCategoryID, int sort, int filter, int countProduct) {

        return jdbi.withHandle(ha ->{
            return ha.createQuery(
                    "SELECT productID,  name,  price,  discountDefault,  description, subCategoryID, quanlityStock,  quanlitySell,  thumbnail,  createAt\n" +
                    "FROM products\n" +
                    "WHERE subCategoryID = ? \n" +
                    "ORDER BY ? ?" +
                    "\n" +
                    "LIMIT 20 OFFSET ?"
            ).bind(0, subCategoryID)
                   .bind(1, sort(sort))
                    .bind(2, filter(filter)).bind(4, countProduct)
                    .mapToBean(Product.class).list();
        });

    }
    public String  sort(int id){
        String sortUrl ;
        switch (id){
            case 0:
                sortUrl = "quanlitySell desc";
                return sortUrl;
            case 1:
                sortUrl = "discountDefault desc";
                return sortUrl;
            case 2:
                sortUrl = "createAt desc";
                return sortUrl;

            default:
                return "";
        }

    }
    public String filter(int id){
        String filterUrl ;

        switch (id){
            case 5:
                filterUrl ="";
                return filterUrl;
            case 3:
                filterUrl =", price desc";
                return filterUrl;
            case 4:
                filterUrl =", price asc";
                return filterUrl;
            default:
                return "";
        }
    }
    public String filterProduct(int id){
        switch (id){
            case 10:
                return "";
                case 11:
                    return " order by  price desc ";
                    case 12:
                        return " order by  price asc ";
                        case 13:
                            return " order by quanlitySell desc ";
                           case 14:
                               return " order by  discountDefault desc ";
                         default:
                             return ""     ;

        }

    }

    public List<Product> searchP(String keyword, int idFilter, int pageIndex){
        String orderBy = filterProduct(idFilter);
        return jdbi.withHandle(ha ->{
            return ha.createQuery(
                            "SELECT productID,  name,  price,  discountDefault,  description, subCategoryID, quanlityStock,  quanlitySell,  thumbnail,  createAt\n" +
                                    "FROM products\n" +
                                    "WHERE NAME LIKE ? \n" +
                                    " ? " +
                                    "LIMIT 20 OFFSET ?\n"
                    ).bind(0, "%"+ keyword +"%")
                    .bind(1,orderBy )
                    .bind(2, pageIndex)
                    .mapToBean(Product.class).list();
        });
    }
    public List<Product> searchProduct(String keyword, int offset){
        return jdbi.withHandle(ha -> {
            return ha.createQuery(" \n" +
                    "SELECT  productID,  name,  price,  discountDefault,  description, subCategoryID, quanlityStock,  quanlitySell,  thumbnail,  createAt\n" +
                    "FROM products\n" +
                    "WHERE NAME LIKE ? \n" +
                    "LIMIT 20 OFFSET 0"
            ).bind(0,"%"+keyword+"%").mapToBean(Product.class).list();
        });

    }

    @Override
    public Product selectById(String id) {
        return jdbi.withHandle(ha -> {
            return ha.createQuery("SELECT  productID,  name,  price,  discountDefault,  description, subCategoryID, quanlityStock,  quanlitySell,  thumbnail,  createAt\n" +
                    "FROM products WHERE productID = ?"
            ).bind(0,id).mapToBean(Product.class).findOne().orElse(null);
        });
    }

    @Override
    public Product selectById(int id) {
        return null;
    }

    public List<Product> topProductSell() {
        return jdbi.withHandle(ha -> {
            return ha.createQuery("    SELECT  productID,  name,  price,  discountDefault,  description, subCategoryID, quanlityStock,  quanlitySell,  thumbnail,  createAt\n" +
                    "    FROM products\n" +
                    "    ORDER BY quanlitySell DESC\n" +
                    "    LIMIT 10"
            ).mapToBean(Product.class).list();
        });
    }

    public List<Product> selectTopLastDate() {
        return jdbi.withHandle(ha -> {
            return ha.createQuery("SELECT  productID,  name,  price,  discountDefault,  description, subCategoryID, quanlityStock,  quanlitySell,  thumbnail,  createAt\n" +
                    "FROM products\n" +
                    "ORDER BY createAt desc\n" +
                    "LIMIT 10"
            ).mapToBean(Product.class).list();
        });
    }

    public boolean findByID(String id) {
        if (selectByID(id) != null) {
            return true;
        }
        return false;
    }

    public Product selectByID(String productID) {
        return jdbi.withHandle(ha -> {
            return ha.createQuery("SELECT  productID,  name,  price,  discountDefault,  description, subCategoryID, quanlityStock,  quanlitySell,  thumbnail,  createAt\n" +
                    "FROM products\n" +
                    "WHERE productID = ?"
            ).bind(0, productID).mapToBean(Product.class).findFirst().orElse(null);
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
        return jdbi.withHandle(ha -> {
            return ha.createQuery("SELECT  productID,  name,  price,  discountDefault,  description, subCategoryID, quanlityStock,  quanlitySell,  thumbnail,  createAt\n" +
                    "FROM products\n" +
                    "ORDER BY createAt desc\n" +
                    "LIMIT 10"
            ).mapToBean(Product.class).list();
        });
    }

    public static void main(String[] args) {
        ProductDao dao = new ProductDao();
        List<Product> products = dao.searchP("tu", 10, 0);
        for (Product product : products) {
            System.out.println(product);
        }
    }

}
