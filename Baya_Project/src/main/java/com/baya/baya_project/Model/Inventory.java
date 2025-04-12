package com.baya.baya_project.Model;

public class Inventory {
    private int productID;
    private int quantity;

    public Inventory() {}

    public Inventory(int product_id, int quantity) {
        this.productID = product_id;
        this.quantity = quantity;
    }

    public int getProduct_id() {
        return productID;
    }

    public void setProduct_id(int product_id) {
        this.productID = product_id;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
}
