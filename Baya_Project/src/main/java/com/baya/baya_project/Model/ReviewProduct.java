package com.baya.baya_project.Model;

import java.util.Date;

public class ReviewProduct {
    int reviewID;
    String productID;
    int userID;
    String fullName;
    int rating;
    String comment;
    Date createAt;


    public ReviewProduct(int reviewID, String productID, int userID, String fullName, int rating, String comment, Date createAt) {
        this.reviewID = reviewID;
        this.productID = productID;
        this.userID = userID;
        this.fullName = fullName;
        this.rating = rating;
        this.comment = comment;
        this.createAt = createAt;
    }

    public ReviewProduct() {

    }

    public int getReviewID() {
        return reviewID;
    }

    public void setReviewID(int reviewID) {
        this.reviewID = reviewID;
    }

    public String getProductID() {
        return productID;
    }

    public void setProductID(String productID) {
        this.productID = productID;
    }

    public int getUserID() {
        return userID;
    }

    public void setUserID(int userID) {
        this.userID = userID;
    }

    public int getRating() {
        return rating;
    }

    public void setRating(int rating) {
        this.rating = rating;
    }

    public String getComment() {
        return comment;
    }

    public void setComment(String comment) {
        this.comment = comment;
    }

    public Date getCreateAt() {
        return createAt;
    }

    public void setCreateAt(Date createAt) {
        this.createAt = createAt;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }
}
