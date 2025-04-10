package com.baya.baya_project.Dao;

import com.baya.baya_project.Model.Category;
import com.baya.baya_project.Model.StockReceipt;
import org.jdbi.v3.core.Jdbi;

import java.time.LocalDateTime;
import java.util.List;

public class StockReceiptDao implements  DaoInterface<StockReceipt>{

    private Jdbi jdbi;
    public StockReceiptDao() {
        jdbi = JDBIConnector.getJdbi();
    }

    @Override
    public List<StockReceipt> selectAll() {
        return jdbi.withHandle(ha ->{
            return ha.createQuery("SELECT * FROM stock_receipts"
            ).mapToBean(StockReceipt.class).list();
        });
    }

    @Override
    public StockReceipt selectById(String id) {
      return null;
    }

    @Override
    public StockReceipt selectById(int id) {
        return jdbi.withHandle(ha -> {
            return ha.createQuery("SELECT * FROM stock_receipts WHERE id = :id"
                    )
                    .bind("id", id).mapToBean(StockReceipt.class).findFirst().orElse(null);
        });
    }

    @Override
    public int insert(StockReceipt stockReceipt) {
        return jdbi.withHandle(handle ->
                handle.createUpdate(
                        "INSERT INTO stock_receipts (userID,note) VALUES (:userID, :note)"
                        )
                        .bind("userID", stockReceipt.getAdmin_id())
                        .bind("note", stockReceipt.getNote())
                        .execute()
        );
    }

    @Override
    public int update(StockReceipt stockReceipt) {
        System.out.println(stockReceipt);

        return jdbi.withHandle(handle ->
                handle.createUpdate(
                        "UPDATE stock_receipts SET " +
                                "userID = :userID, " +
                                "receipt_date = :receiptDate, " +
                                "note = :note " +
                                "WHERE id = :id")
                        .bind("userID", stockReceipt.getAdmin_id())
                        .bind("receiptDate", stockReceipt.getReceipt_date())
                        .bind("note", stockReceipt.getNote())
                        .bind("id", stockReceipt.getId())
                        .execute()
        );
    }

    @Override
    public int delete(String id) {
        return 0;
    }


    public int delete(int id) {
        return jdbi.withHandle(ha -> {
            return ha.createUpdate("DELETE FROM stock_receipts WHERE id = :id")
                    .bind("id", id).execute();
        });
    }

    public static void main(String[] args) {
        StockReceiptDao dao = new StockReceiptDao();
        System.out.println(dao.update(new StockReceipt(2,3, LocalDateTime.now(),"đơn hàng cập nhật ")));

    }
}
