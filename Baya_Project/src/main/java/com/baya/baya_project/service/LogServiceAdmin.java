package com.baya.baya_project.service;

import com.baya.baya_project.Dao.LogDao;
import com.baya.baya_project.Model.Log;

import java.sql.Date;
import java.time.LocalDate;

public class LogServiceAdmin {
    LogDao logDao;

    public LogServiceAdmin() {
        logDao = new LogDao();
    }


    public void alert(Integer userID, String location,String beforeData,String afterData) {
        Log log = new Log("alert", null, Date.valueOf(LocalDate.now()), location, beforeData, afterData);
        logDao.insertAdmin(log);
    }


    public void infor(Integer userID,String location,String beforeData,String afterData) {
        Log log = new Log("infor", userID, Date.valueOf(LocalDate.now()), location, beforeData, afterData);
        logDao.insertAdmin(log);
    }

    public void warning(Integer userID,String location,String beforeData,String afterData) {
        Log log = new Log("warning", userID, Date.valueOf(LocalDate.now()), location, beforeData, afterData);
        logDao.insertAdmin(log);
    }

    public void danger(Integer userID,String location,String beforeData,String afterData) {
        Log log = new Log("danger", userID, Date.valueOf(LocalDate.now()), location, beforeData, afterData);
        logDao.insertAdmin(log);
    }


}