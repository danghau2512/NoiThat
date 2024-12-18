package com.baya.baya_project.Dao;

import com.baya.baya_project.Dao.mapper.OrderRowMapper;
import com.baya.baya_project.Model.Order;
import org.jdbi.v3.core.Jdbi;

import java.util.List;

public class OrderDao implements DaoInterface<Order> {
    public Jdbi jdbi;

    public OrderDao() {
        jdbi = JDBIConnector.getJdbi();
    }

    @Override
    public List<Order> selectAll() {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT * FROM orders")
                        .map(new OrderRowMapper()) // Ánh xạ kết quả từ truy vấn vào đối tượng Order
                        .list());
    }

    @Override
    public Order selectById(String id) {
        return null;
    }

    @Override
    public Order selectById(int id) {
        return jdbi.withHandle(handle ->
                handle.createQuery("SELECT * FROM orders WHERE orderID = ?")
                        .bind(0, id)
                        .map(new OrderRowMapper()) // Ánh xạ kết quả từ truy vấn vào đối tượng Order
                        .findOne().orElse(null));
    }

    @Override
    public int insert(Order orderDao) {
        return 0;
    }

    @Override
    public int update(Order orderDao) {
        return 0;
    }

    @Override
    public int delete(String id) {
        return 0;
    }
}
