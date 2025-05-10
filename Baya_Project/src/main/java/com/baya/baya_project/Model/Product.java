package com.baya.baya_project.Model;

import com.baya.baya_project.Dao.ProductDao;

import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;
import java.time.LocalDateTime;

public class Product {
    private String productID;
    private String name;
    private int price;
    private int discountDefault;
    private String description;
    private String subCategoryID;
    private int quanlityStock;
    private int quanlitySell;
    private String thumbnail;
    private double rating;
    private LocalDateTime createAt;

    private int quantity;


    public Product(String productID, String name, int price, int discountDefault, String description, String subCategoryID, int quanlityStock, int quanlitySell, String thumbnail, double rating, LocalDateTime createAt) {
        this.productID = productID;
        this.name = name;
        this.price = price;
        this.discountDefault = discountDefault;
        this.description = description;
        this.subCategoryID = subCategoryID;
        this.quanlityStock = quanlityStock;
        this.quanlitySell = quanlitySell;
        this.thumbnail = thumbnail;
        this.rating = rating;
        this.createAt = createAt;
    }

    public Product() {

    }

    public String getProductID() {
        return productID;
    }

    public String getName() {
        return name;
    }

    public double getRating() {
        return rating;
    }

    public void setRating(double rating) {
        this.rating = rating;
    }

    public int getPrice() {
        return price;
    }

    public int getDiscountDefault() {
        return discountDefault;
    }

    public String getDescription() {
        return description;
    }

    public String getSubCategoryID() {
        return subCategoryID;
    }

    public int getQuanlityStock() {
        return quanlityStock;
    }

    public int getQuanlitySell() {
        return quanlitySell;
    }

    public String getThumbnail() {
        return thumbnail;
    }

    public LocalDateTime getCreateAt() {
        return createAt;
    }

    public void setProductID(String productID) {
        this.productID = productID;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setPrice(int price) {
        this.price = price;
    }

    public void setDiscountDefault(int discountDefault) {
        this.discountDefault = discountDefault;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public void setSubCategoryID(String subCategoryID) {
        this.subCategoryID = subCategoryID;
    }

    public void setQuanlityStock(int quanlityStock) {
        this.quanlityStock = quanlityStock;
    }

    public void setQuanlitySell(int quanlitySell) {
        this.quanlitySell = quanlitySell;
    }

    public void setThumbnail(String thumbnail) {
        this.thumbnail = thumbnail;
    }

    public void setCreateAt(LocalDateTime createAt) {
        this.createAt = createAt;
    }

    public int getPriceAfterDiscount() {
        return (int) (price - (price * discountDefault / 100.0f));
    }

    public  String formatPrice(int price) {
        DecimalFormatSymbols symbols = new DecimalFormatSymbols();
        symbols.setGroupingSeparator('.'); // Dấu phân cách phần nghìn là "."

        DecimalFormat decimalFormat = new DecimalFormat("#,###", symbols);
        return decimalFormat.format(price);
    }
    public double getFinalPrice() {
        return price - (discountDefault / 100.0) * price;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    @Override
    public String toString() {
        return "Product{" +
                "productID='" + productID + '\'' +
                ", name='" + name + '\'' +
                ", price=" + price +
                ", discountDefault=" + discountDefault +
                ", description='" + description + '\'' +
                ", subCategoryID='" + subCategoryID + '\'' +
                ", quanlityStock=" + quanlityStock +
                ", quanlitySell=" + quanlitySell +
                ", thumbnail='" + thumbnail + '\'' +
                ", createAt=" + createAt +
                '}';
    }
}
