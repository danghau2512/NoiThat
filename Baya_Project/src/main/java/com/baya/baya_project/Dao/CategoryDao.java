package com.baya.baya_project.Dao;

import com.baya.baya_project.Model.Category;
import com.baya.baya_project.Model.Product;
import org.jdbi.v3.core.Jdbi;

import java.util.List;

public class CategoryDao implements DaoInterface<Category> {

    private Jdbi jdbi;
    public CategoryDao() {
        jdbi = JDBIConnector.getJdbi();
    }


    @Override
    public List<Category> selectAll() {
        return jdbi.withHandle(ha ->{
            return ha.createQuery("\n" +
                    "select categoryID,  NAME\n" +
                    "FROM category"
            ).mapToBean(Category.class).list();
        });
    }

    @Override
    public Category selectById(String id) {
        return jdbi.withHandle(ha ->{
            return ha.createQuery("\n" +
                    "select categoryID,  NAME\n" +
                    "FROM category " +
                            "where categoryID = ? "
            )
                    .bind(0, id).mapToBean(Category.class).findFirst().orElse(null);
        });
    }

    @Override
    public Category selectById(int id) {
        return null;
    }

    @Override
    public int insert(Category category) {
        return jdbi.withHandle(handle ->
                handle.createUpdate("\n" +
                                "INSERT INTO category VALUE (?, ?)")  // Câu truy vấn với dấu ?
                        .bind(0, category.getCategoryID())   // Gắn tham số name vào vị trí 0
                        .bind(1, category.getName())  // Gắn tham số email vào vị trí 1

                        .execute()      // Thực thi câu lệnh update
        );
    }

    @Override
    public int update(Category category) {
        return jdbi.withHandle(handle ->
                handle.createUpdate("\n" +
                                "Update Category " +
                                "Set categoryID =? , name =?  " +
                                "where categoryID =?")  // Câu truy vấn với dấu ?
                        .bind(0, category.getCategoryID())   // Gắn tham số name vào vị trí 0
                        .bind(1, category.getName())
                        .bind(2,  category.getCategoryID())// Gắn tham số email vào vị trí 1

                        .execute()       // Thực thi câu lệnh update
        );
    }

    @Override
    public int delete(String id) {
        return jdbi.withHandle(handle ->
                handle.createUpdate("DELETE FROM Category WHERE categoryID = ?")
                        .bind(0, id)
                        .execute() // Thực thi câu lệnh DELETE
        );


    }
    public boolean checkID(String id) {
        return jdbi.withHandle(ha ->{
            return ha.createQuery("\n" +
                    "select categoryID,  NAME\n FROM category " +
                    "where categoryID = ?"
            )
                    .bind(0, id).mapToBean(Category.class).findFirst().orElse(null);
        })!= null;
    }
    public boolean checkName(String name) {
        return jdbi.withHandle(ha ->{
            return ha.createQuery("\n" +
                            "select categoryID,  NAME\n FROM category " +
                            "where name = ?"
                    )
                    .bind(0, name).mapToBean(Category.class).findFirst().orElse(null);
        })!= null;
    }

    public static void main(String[] args) {
        CategoryDao dao = new CategoryDao();
        Category category = new Category("B", "okê");
       int check=   dao.update(category);
        System.out.println(check);
    }
}
