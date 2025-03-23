package com.baya.baya_project.service;

import com.baya.baya_project.Dao.LogDao;
import com.baya.baya_project.Model.Log;

import java.sql.Date;
import java.time.LocalDate;

public class LogService {
    LogDao logDao;

    public LogService() {
        logDao = new LogDao();
    }


    public void alert(Integer userID,String location,String beforeData,String afterData) {
        Log log = new Log("alert", userID, Date.valueOf(LocalDate.now()), location, beforeData, afterData);
        logDao.insert(log);
    }


    public void infor(Integer userID,String location,String beforeData,String afterData) {
        Log log = new Log("infor", userID, Date.valueOf(LocalDate.now()), location, beforeData, afterData);
        logDao.insert(log);
    }

    public void warning(Integer userID,String location,String beforeData,String afterData) {
        Log log = new Log("warning", userID, Date.valueOf(LocalDate.now()), location, beforeData, afterData);
        logDao.insert(log);
    }

    public void danger(Integer userID,String location,String beforeData,String afterData) {
        Log log = new Log("danger", userID, Date.valueOf(LocalDate.now()), location, beforeData, afterData);
        logDao.insert(log);
    }


}
