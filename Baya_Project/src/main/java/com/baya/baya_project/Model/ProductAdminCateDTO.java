package com.baya.baya_project.Model;

import java.text.DecimalFormat;

public class ProductAdminCateDTO {
    private Product product;
    private Category category;
    private SubCategory subCategory;

    // Constructor
    public ProductAdminCateDTO(Product product, Category category, SubCategory subCategory) {
        this.product = product;
        this.category = category;
        this.subCategory = subCategory;
    }
    public ProductAdminCateDTO(){

    }

    // Getters and Setters
    public Product getProduct() {
        return product;
    }

    public void setProduct(Product product) {
        this.product = product;
    }

    public Category getCategory() {
        return category;
    }

    public void setCategory(Category category) {
        this.category = category;
    }

    public SubCategory getSubCategory() {
        return subCategory;
    }

    public void setSubCategory(SubCategory subCategory) {
        this.subCategory = subCategory;
    }

    @Override
    public String toString() {
        return "ProductWithCategory{" +
                "product=" + product +
                ", category=" + category +
                ", subCategory=" + subCategory +
                '}';
    }

}
