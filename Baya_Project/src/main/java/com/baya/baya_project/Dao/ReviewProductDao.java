package com.baya.baya_project.Dao;

import com.baya.baya_project.Dao.mapper.ReviewProductRowMapper;
import com.baya.baya_project.Model.Product;
import com.baya.baya_project.Model.ReviewProduct;
import org.jdbi.v3.core.Jdbi;

import java.util.List;

public class ReviewProductDao implements DaoInterface <ReviewProduct>{

    public Jdbi jdbi;

    public ReviewProductDao() {
        jdbi = JDBIConnector.getJdbi();
    }

    @Override
    public List<ReviewProduct> selectAll() {
        return jdbi.withHandle(ha -> {
            return ha.createQuery("se").map(new ReviewProductRowMapper()).list();
        });
    }

    @Override
    public ReviewProduct selectById(String id) {
        return null;
    }

    @Override
    public ReviewProduct selectById(int id) {
        return null;
    }

    @Override
    public int insert(ReviewProduct reviewProduct) {
        return 0;
    }

    @Override
    public int update(ReviewProduct reviewProduct) {
        return 0;
    }

    @Override
    public int delete(String id) {
        return 0;
    }
}
