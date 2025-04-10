package com.baya.baya_project.Dao;

import com.baya.baya_project.Model.StockIssue;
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
        return jdbi.withHandle(handle ->
                handle.createUpdate("INSERT INTO stock_issues (userID, orderID, issue_date, note,issue_type) " +
                                "VALUES (:userID, :orderID, :issueDate, :note,:issue_type)")
                        .bind("userID", stockIssue.getAdmin_id())
                        .bind("orderID", stockIssue.getOrder_id())
                        .bind("issueDate", stockIssue.getIssue_date() == null ? LocalDateTime.now() : stockIssue.getIssue_date())
                        .bind("note", stockIssue.getNote())
                        .bind("issue_type",stockIssue.getIssue_type())
                        .execute()
        );    }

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
