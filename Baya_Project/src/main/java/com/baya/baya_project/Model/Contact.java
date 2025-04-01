package com.baya.baya_project.Model;

public class Contact {
    private int contactID;
    private String fullname;
    private long phoneNumber;
    private String email;
    private String message;
    private int userID;


    public Contact() {}

    public Contact(String fullname, long phoneNumber, String email, String message, int userID) {
        this.fullname = fullname;
        this.phoneNumber = phoneNumber;
        this.email = email;
        this.message = message;
        this.userID = userID;
    }

    public int getContactID() {
        return contactID;
    }

    public void setContactID(int contactID) {
        this.contactID = contactID;
    }

    public String getFullname() {
        return fullname;
    }

    public void setFullname(String fullname) {
        this.fullname = fullname;
    }

    public long getPhoneNumber() {
        return phoneNumber;
    }

    public void setPhoneNumber(long phoneNumber) {
        this.phoneNumber = phoneNumber;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public int getUserID() {
        return userID;
    }

    public void setUserID(int userID) {
        this.userID = userID;
    }
}
