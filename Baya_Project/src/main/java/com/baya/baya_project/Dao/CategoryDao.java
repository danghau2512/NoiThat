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
        return null;
    }

    @Override
    public Category selectById(int id) {
        return null;
    }

    @Override
    public int insert(Category category) {
        return 0;
    }

    @Override
    public int update(Category category) {
        return 0;
    }

    @Override
    public int delete(String id) {
        return 0;
    }

    public static void main(String[] args) {
        CategoryDao dao = new CategoryDao();
        List<Category> categories = dao.selectAll();
        System.out.println(categories);
    }
}
