package com.baya.baya_project.Model;

import java.math.BigDecimal;

public class StockReceiptDetail {
    private int receiptID;
    private int productID;
    private int quantity;
    private double unit_price;

    public StockReceiptDetail() {}

    public StockReceiptDetail(int receipt_id, int product_id, int quantity, double unit_price) {
        this.receiptID = receipt_id;
        this.productID = product_id;
        this.quantity = quantity;
        this.unit_price = unit_price;
    }

    public int getReceipt_id() {
        return receiptID;
    }

    public void setReceipt_id(int receipt_id) {
        this.receiptID = receipt_id;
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

    public double getUnit_price() {
        return unit_price;
    }

    public void setUnit_price(double unit_price) {
        this.unit_price = unit_price;
    }
}
