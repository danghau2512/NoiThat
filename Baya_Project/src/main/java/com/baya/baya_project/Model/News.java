package com.baya.baya_project.Model;

import java.time.LocalDateTime;

public class News {
    private int newsID;
    private String title;
    private String content;
    private LocalDateTime createdAt;
    private String thumbnail;
    private int newsTypeID;

    public News(int newsID, String title, String content, LocalDateTime createdAt, String thumbnail, int newsTypeID) {
        this.newsID = newsID;
        this.title = title;
        this.content = content;
        this.createdAt = createdAt;
        this.thumbnail = thumbnail;
        this.newsTypeID = newsTypeID;
    }
    public News() {

    }

    public int getNewsID() {
        return newsID;
    }

    public void setNewsID(int newsID) {
        this.newsID = newsID;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }

    public String getThumbnail() {
        return thumbnail;
    }

    public void setThumbnail(String thumbnail) {
        this.thumbnail = thumbnail;
    }

    public int getNewsTypeID() {
        return newsTypeID;
    }

    public void setNewsTypeID(int newsTypeID) {
        this.newsTypeID = newsTypeID;
    }

    @Override
    public String toString() {
        return "News{" +
                "newsID=" + newsID +
                ", title='" + title + '\'' +
                ", content='" + content + '\'' +
                ", createdAt=" + createdAt +
                ", thumbnail='" + thumbnail + '\'' +
                ", newsTypeID=" + newsTypeID +
                '}';
    }
}
