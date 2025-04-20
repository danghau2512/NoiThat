package com.baya.baya_project.service;

import com.baya.baya_project.Dao.ReviewProductDao;
import com.baya.baya_project.Dao.StockReceiptDao;
import com.baya.baya_project.Model.ReviewProduct;
import com.baya.baya_project.Model.StockReceipt;

import java.util.ArrayList;
import java.util.List;

public class StockReceiptService {

    StockReceiptDao dao;
    public StockReceiptService() {
        dao = new StockReceiptDao();
    }

    public boolean addStockReceipt(StockReceipt stockReceipt) {
            return dao.insert(stockReceipt) != 0;
    }

    public List<StockReceipt> getAll() {
        return dao.selectAll();
    }

    public StockReceipt getById(int id) {
        return dao.selectById(id);
    }
}
