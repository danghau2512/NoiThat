package com.baya.baya_project.service;

import com.baya.baya_project.Dao.OrderDao;
import com.baya.baya_project.Model.Cart;
import com.baya.baya_project.Model.Order;
import com.baya.baya_project.Model.OrderDetail;
import com.baya.baya_project.Model.User;

import java.time.LocalDate;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class OrderService {
    OrderDao orderDao;

    public OrderService(){
        orderDao = new OrderDao();
    }

    public Order insertOrder(User user, Cart cart, String name, String email, String phone, String address, String note, String method) {
        Order order = new Order();
        order.setUserId(user.getUserID());
        order.setFullname(name);
        order.setEmail(email);
        order.setPhoneNumber(Integer.valueOf(phone));
        order.setAddress(address);
        order.setNote(note);
        Date date = Date.from(LocalDate.now().atStartOfDay(ZoneId.systemDefault()).toInstant());
        order.setCreateAt(date);
        order.setOrderStatusID(1);
        order.setOrderStatusName("Đang xác nhận");
        order.setPaymentName(method);
        order.setPaymentID(method.equals("cod")?1:2);

        order.setDeliveredDate(null);
        order.setTotalPrice(cart.totalPriceCart());
        order.setFee(cart.getFee());
        order.setDiscount(cart.getDiscount());
        List<OrderDetail> details = new ArrayList<>();

        cart.getAllCartItems().forEach(item ->{
            details.add(new OrderDetail(0,item.getProductId(),item.getName(), item.getPrice(), item.getDiscountDefault(), item.getThumbnail(), item.getQuantity(),item.totalPriceCartItem()));
                });
        order.setItems(details);
        int rs = orderDao.insert(order);
        return rs>0?order:null;
    }

    public List<Order> getOrderByID(int userID) {
        return orderDao.selectByUserId(userID);
    }

    public List<OrderDetail> getAllOrderDetailsByUser(int userID) {
        List<Order> orderList = getOrderByID(userID);
        List<OrderDetail> allOrderDetails = new ArrayList<>();

        for (Order order : orderList) {
            allOrderDetails.addAll(order.getItems());
        }

        return allOrderDetails;
    }

    public static void main(String[] args) {
        System.out.println(new OrderService().getOrderByID(1));
    }
}
