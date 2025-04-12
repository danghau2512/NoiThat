package com.baya.baya_project.Model;

import java.time.LocalDateTime;

public class StockReceipt {
    private int id;
    private int userID;
    private LocalDateTime receipt_date;
    private String note;

    public StockReceipt() {}

    public StockReceipt(int id, int admin_id, LocalDateTime receipt_date, String note) {
        this.id = id;
        this.userID = admin_id;
        this.receipt_date = receipt_date;
        this.note = note;
    }

    public StockReceipt(int admin_id, String note) {
        this.userID = admin_id;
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

    public LocalDateTime getReceipt_date() {
        return receipt_date;
    }

    public void setReceipt_date(LocalDateTime receipt_date) {
        this.receipt_date = receipt_date;
    }

    public String getNote() {
        return note;
    }

    public void setNote(String note) {
        this.note = note;
    }

    @Override
    public String toString() {
        return "StockReceipt{" +
                "id=" + id +
                ", userID=" + userID +
                ", receipt_date=" + receipt_date +
                ", note='" + note + '\'' +
                '}';
    }
}

