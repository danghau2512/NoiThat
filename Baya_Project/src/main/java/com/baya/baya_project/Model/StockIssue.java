package com.baya.baya_project.Model;

import java.time.LocalDateTime;

public class StockIssue {
    private int id;
    private int userID;
    private Integer orderID;
    private LocalDateTime issue_date;
    private String note;

    public StockIssue() {}

    public StockIssue(int id, int admin_id, Integer order_id, String note) {
        this.id = id;
        this.userID = admin_id;
        this.orderID = order_id;
        this.issue_date = LocalDateTime.now();
        this.note = note;
    }


    public StockIssue(int admin_id, Integer order_id, String note) {
        this.userID = admin_id;
        this.orderID = order_id;
        this.note = note;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getAdmin_id() {
        return userID;
    }

    public void setAdmin_id(int admin_id) {
        this.userID = admin_id;
    }

    public Integer getOrder_id() {
        return orderID;
    }

    public void setOrder_id(Integer order_id) {
        this.orderID = order_id;
    }

    public LocalDateTime getIssue_date() {
        return issue_date;
    }

    public void setIssue_date(LocalDateTime issue_date) {
        this.issue_date = issue_date;
    }

    public String getNote() {
        return note;
    }

    public void setNote(String note) {
        this.note = note;
    }
}
