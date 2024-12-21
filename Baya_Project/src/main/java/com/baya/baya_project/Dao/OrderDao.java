package com.baya.baya_project.Dao;

import com.baya.baya_project.Dao.mapper.OrderRowMapper;
import com.baya.baya_project.Model.Order;
import com.baya.baya_project.Model.OrderDetail;
import org.jdbi.v3.core.Jdbi;

import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;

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
    public int insert(Order order) {
        AtomicInteger orderID= new AtomicInteger();
        jdbi.useTransaction(handle -> {
            orderID.set(handle.createUpdate(
                            "INSERT INTO orders (userID,fullname, email, phoneNumber, address,paymentID, orderStatusID, totalPrice, createAt, deliveredDate,note) " +
                                    "VALUES (:userID,:fullname, :email, :phoneNumber, :address, :paymentID, :orderStatusID, :totalPrice, :createAt, :deliveredDate,:note)")
                    .bind("userID", order.getUserId())
                    .bind("fullname", order.getFullname())
                    .bind("email", order.getEmail())
                    .bind("phoneNumber", order.getPhoneNumber())
                    .bind("address", order.getAddress())
                    .bind("paymentID", order.getPaymentID())
                    .bind("orderStatusID", order.getOrderStatusID())
                    .bind("totalPrice", order.getTotalPrice())
                    .bind("createAt", order.getCreateAt())
                    .bind("deliveredDate", order.getDeliveredDate())
                    .bind("note", order.getNote())

                    .executeAndReturnGeneratedKeys("orderID")
                    .mapTo(Integer.class)
                    .one());

            for (OrderDetail detail : order.getItems()) {
                detail.setOrderID(orderID.get()); // Gán orderID cho từng chi tiết đơn hàng
                handle.createUpdate(
                                "INSERT INTO order_detail (orderID, productID,  quantity, totalPrice) " +
                                        "VALUES (:orderID, :productID, :quantity, :totalPrice)")
                        .bind("orderID", detail.getOrderID())
                        .bind("productID", detail.getProductID())
                        .bind("quantity", detail.getQuantity())
                        .bind("totalPrice", detail.getTotalPrice())
                        .execute();
            }
        });

        return orderID.get();
    }

    @Override
    public int update(Order orderDao) {
        return 0;
    }

    @Override
    public int delete(String id) {
        return 0;
    }

    public static void main(String[] args) {

//        Order order = new Order();
//        order.setUserId(1);
//        order.setFullname("Nguyen Van A");
//        order.setEmail("nguyenvana@example.com");
//        order.setPhoneNumber(Integer.parseInt("0123456789"));
//        order.setAddress("123, Đường ABC, Thành phố XYZ");
//        order.setPaymentID(1); // Giả sử 1 là "COD"
//        order.setOrderStatusID(1); // Giả sử 1 là "Đang xử lý"
//        order.setTotalPrice(500000);
//        Date date = Date.from(LocalDate.now().atStartOfDay(ZoneId.systemDefault()).toInstant());
//
//        order.setCreateAt(date);
//        order.setDeliveredDate(null); // Chưa giao hàng
//        order.setNote("Giao hàng vào buổi tối");
//
//        System.out.println(new OrderDao().insert(order));

    }
}


