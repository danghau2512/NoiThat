package com.baya.baya_project.Dao;

import com.baya.baya_project.Model.Inventory;
import com.baya.baya_project.Model.StockIssue;
import com.baya.baya_project.Model.StockIssueDetail;
import com.baya.baya_project.Model.StockReceiptDetail;
import org.jdbi.v3.core.Jdbi;

import java.time.LocalDateTime;
import java.util.List;

public class StockIssueDao implements DaoInterface<StockIssue>
{

    private Jdbi jdbi;
    public StockIssueDao () {

        jdbi = JDBIConnector.getJdbi();
    }

    @Override
    public List<StockIssue> selectAll() {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT * FROM stock_issues")
                        .mapToBean(StockIssue.class)
                        .list()
        );    }

    @Override
    public StockIssue selectById(String id) {
        return selectById(Integer.parseInt(id));

    }

    @Override
    public StockIssue selectById(int id) {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT * FROM stock_issues WHERE id = :id")
                        .bind("id", id)
                        .mapToBean(StockIssue.class)
                        .findOne()
                        .orElse(null)
        );    }

    @Override
    public int insert(StockIssue stockIssue) {

        return jdbi.inTransaction(handle -> {
            try{
                int Id = handle.createUpdate(
                                "INSERT INTO stock_issues (userID, note, issue_type) VALUES (:userID, :note, :type)"
                        )
                        .bind("userID", stockIssue.getAdmin_id())
                        .bind("note", stockIssue.getNote())
                        .bind("type", stockIssue.getIssue_type())
                        .executeAndReturnGeneratedKeys("id")
                        .mapTo(int.class)
                        .one();

                stockIssue.setId(Id);

                for (StockIssueDetail detail : stockIssue.getItems()) {
                    detail.setIssue_id(Id);

                    handle.createUpdate("INSERT INTO stock_issue_details (issueID, productID, quantity, unit_price)VALUES (:issueID, :productID, :quantity, :unit_price)")
                            .bind("issueID", detail.getIssue_id())
                            .bind("productID", detail.getProduct_id())
                            .bind("quantity", detail.getQuantity())
                            .bind("unit_price", detail.getUnit_price())
                            .execute();


                }

                return Id;

            }catch(Exception e){
                handle.rollback();               throw e;
            }
        });

    }

    @Override
    public int update(StockIssue stockIssue) {
        return jdbi.withHandle(handle ->
                handle.createUpdate("UPDATE stock_issues SET userID = :userID, orderID = :orderID, " +
                                "issue_date = :issueDate, note = :note , issue_type= :issue_type" +
                                " WHERE id = :id")
                        .bind("userID", stockIssue.getAdmin_id())
                        .bind("orderID", stockIssue.getOrder_id())
                        .bind("issueDate", stockIssue.getIssue_date() == null ? LocalDateTime.now() : stockIssue.getIssue_date())
                        .bind("note", stockIssue.getNote())
                        .bind("issue_type",stockIssue.getIssue_type())
                        .bind("id", stockIssue.getId())
                        .execute()
        );
    }

    @Override
    public int delete(String id) {
        return jdbi.withHandle(handle ->
                handle.createUpdate("DELETE FROM stock_issues WHERE id = :id")
                        .bind("id", Integer.parseInt(id))
                        .execute()
        );
    }

    public static void main(String[] args) {
        StockIssueDao dao = new StockIssueDao();
        System.out.println(dao.selectAll());
    }
}
