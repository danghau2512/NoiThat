package com.baya.baya_project.service;

import com.baya.baya_project.Dao.VoucherDao;
import com.baya.baya_project.Model.Voucher;

import java.util.List;

public class VoucherService {

    VoucherDao voucherDao;

    public VoucherService() {
        voucherDao = new VoucherDao();
    }


    public List<Voucher> getAllVouchers(){
        return voucherDao.selectAll();
    }

    public static void main(String[] args) {
        System.out.println(new VoucherService().getAllVouchers());
    }

}
