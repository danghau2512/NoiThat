package com.baya.baya_project.Model;

public class StockIssueDetail {
    private int issueID;
    private int productID;
    private int quantity;

    public StockIssueDetail() {}

    public StockIssueDetail(int issue_id, int product_id, int quantity) {
        this.issueID = issue_id;
        this.productID = product_id;
        this.quantity = quantity;
    }

    public int getIssue_id() {
        return issueID;
    }

    public void setIssue_id(int issue_id) {
        this.issueID = issue_id;
    }

    public int getProduct_id() {
        return productID;
    }

    public void setProduct_id(int product_id) {
        this.productID   = product_id;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
}
