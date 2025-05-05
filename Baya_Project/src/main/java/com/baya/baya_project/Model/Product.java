package com.baya.baya_project.Model;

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

    private int quantityToImport;
    private int quantityToExport;

    public Product() {
    }

    // Constructor đầy đủ
    public Product(String productID, String name, int price, int discountDefault, String description, String subCategoryID,
                   int quanlityStock, int quanlitySell, String thumbnail, double rating, LocalDateTime createAt) {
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

    // Getter & Setter
    public String getProductID() {
        return productID;
    }

    public void setProductID(String productID) {
        this.productID = productID;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getPrice() {
        return price;
    }

    public void setPrice(int price) {
        this.price = price;
    }

    public int getDiscountDefault() {
        return discountDefault;
    }

    public void setDiscountDefault(int discountDefault) {
        this.discountDefault = discountDefault;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getSubCategoryID() {
        return subCategoryID;
    }

    public void setSubCategoryID(String subCategoryID) {
        this.subCategoryID = subCategoryID;
    }

    public int getQuanlityStock() {
        return quanlityStock;
    }

    public void setQuanlityStock(int quanlityStock) {
        this.quanlityStock = quanlityStock;
    }

    public int getQuanlitySell() {
        return quanlitySell;
    }

    public void setQuanlitySell(int quanlitySell) {
        this.quanlitySell = quanlitySell;
    }

    public String getThumbnail() {
        return thumbnail;
    }

    public void setThumbnail(String thumbnail) {
        this.thumbnail = thumbnail;
    }

    public double getRating() {
        return rating;
    }

    public void setRating(double rating) {
        this.rating = rating;
    }

    public LocalDateTime getCreateAt() {
        return createAt;
    }

    public void setCreateAt(LocalDateTime createAt) {
        this.createAt = createAt;
    }

    // Getter & Setter cho quantityToImport và quantityToExport
    public int getQuantityToImport() {
        return quantityToImport;
    }

    public void setQuantityToImport(int quantityToImport) {
        this.quantityToImport = quantityToImport;
    }

    public int getQuantityToExport() {
        return quantityToExport;
    }

    public void setQuantityToExport(int quantityToExport) {
        this.quantityToExport = quantityToExport;
    }

    // Tính giá sau giảm
    public int getPriceAfterDiscount() {
        return (int) (price - (price * discountDefault / 100.0f));
    }

    // Định dạng tiền
    public String formatPrice(int price) {
        DecimalFormatSymbols symbols = new DecimalFormatSymbols();
        symbols.setGroupingSeparator('.');
        DecimalFormat decimalFormat = new DecimalFormat("#,###", symbols);
        return decimalFormat.format(price);
    }

    public double getFinalPrice() {
        return price - (discountDefault / 100.0) * price;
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
                ", rating=" + rating +
                ", createAt=" + createAt +
                ", quantityToImport=" + quantityToImport +
                ", quantityToExport=" + quantityToExport +
                '}';
    }
}
