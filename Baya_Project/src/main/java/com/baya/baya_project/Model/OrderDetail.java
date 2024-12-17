package com.baya.baya_project.Model;

public class OrderDetail {

    private int orderId;
    private String productId;
    String name;
    int price;
    int discountDefault;
    String thumbnail;
    private int quantity;
    private int totalPrice;

    public OrderDetail(int orderId, String productId, String name, int price, int discountDefault, String thumbnail, int quantity, int totalPrice) {
        this.orderId = orderId;
        this.productId = productId;
        this.name = name;
        this.price = price;
        this.discountDefault = discountDefault;
        this.thumbnail = thumbnail;
        this.quantity = quantity;
        this.totalPrice = totalPrice;
    }

    public OrderDetail() {

    }

    public int getOrderId() {
        return orderId;
    }

    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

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

    public int getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(int totalPrice) {
        this.totalPrice = totalPrice;
    }
}
