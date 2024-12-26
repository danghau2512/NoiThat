package com.baya.baya_project.service;

import com.baya.baya_project.Dao.ReviewProductDao;
import com.baya.baya_project.Model.ReviewProduct;

import java.text.DecimalFormat;
import java.util.List;

public class ReviewProductService {

    ReviewProductDao dao;
    public ReviewProductService() {
        dao = new ReviewProductDao();
    }

    public List<ReviewProduct> getReviewProductByProductId(String productId) {
        return dao.selectByProductId(productId);
    }

    public double averageRating(List<ReviewProduct> list) {
        double total = list.stream().mapToDouble(ReviewProduct::getRating).sum();

        double average = total / (double) list.size();

        DecimalFormat df = new DecimalFormat("#.0");
        return Double.parseDouble(df.format(average));
    }


}
