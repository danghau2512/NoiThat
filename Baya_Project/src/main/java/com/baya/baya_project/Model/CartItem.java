package com.baya.baya_project.Model;

public class CartItem {

    private String productId;
    private String name;
    private int price;
    private int discountDefault;
    private String thumbnail;
    private int quantity;

    public CartItem(String productId, String name, int price, int discountDefault, String thumbnail, int quantity) {
        this.productId = productId;
        this.name = name;
        this.price = price;
        this.discountDefault = discountDefault;
        this.thumbnail = thumbnail;
        this.quantity = quantity;
    }

    public int totalPriceCartItem() {
        int discountedPrice = (int) (price * (1 - discountDefault / 100.0));
        return discountedPrice * quantity;
    }

    // Getters and Setters
    public String getProductId() {
        return productId;
    }

    public void setProductId(String productId) {
        this.productId = productId;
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

    public String getThumbnail() {
        return thumbnail;
    }

    public void setThumbnail(String thumbnail) {
        this.thumbnail = thumbnail;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
}