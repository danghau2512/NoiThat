package com.baya.baya_project.service;

import com.baya.baya_project.Dao.OrderDao;
import com.baya.baya_project.Model.Cart;
import com.baya.baya_project.Model.Order;
import com.baya.baya_project.Model.OrderDetail;
import com.baya.baya_project.Model.User;
import com.google.gson.Gson;
import org.json.JSONObject;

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
        order.setOrderStatusName("Đang xử lí");
        order.setPaymentName(method);
        order.setPaymentID(method.equals("cod")?1:2);

        order.setDeliveredDate(null);
        order.setTotalPrice(cart.totalPriceCartItemInCart());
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

    public List<Order> getOrderByUserID(int userID) {
        return orderDao.selectByUserId(userID);
    }

    public Order getOrderByID(int orderID) {
        return orderDao.selectById(orderID);
    }

    public List<OrderDetail> getAllOrderDetailsByUser(int userID) {
        List<Order> orderList = getOrderByUserID(userID);
        List<OrderDetail> allOrderDetails = new ArrayList<>();

        for (Order order : orderList) {
            allOrderDetails.addAll(order.getItems());
        }

        return allOrderDetails;
    }



    public int removeOrderById(String id) {
        return orderDao.delete(id);
    }

    public List<Order> getOrderByUserIDAndStatus(int userID, String status) {
        int statusID = 0;
        if(status.equals("Đang xử lí")){
            statusID = 1;
        }else if(status.equals("Đang vận chuyển")){
            statusID = 2;
        }else if(status.equals("Hoàn Thành")){
            statusID = 3;
        }else{
            statusID = 4;
        }
        return orderDao.selectByUserIdAndStatus(userID,statusID);
    }

    public static void main(String[] args) {
//        OrderService orderService = new OrderService();
//        List<Order> rs = orderService.getOrderByUserIDAndStatus(1,"Đang xử lí");
//        JSONObject jsonResponse = new JSONObject();
//
//        if(rs.size() != 0 && rs!=null) {
//            Gson gson = new Gson();
//            jsonResponse.put("data", gson.toJson(rs));
//            System.out.println(jsonResponse.get("data"));
//        }
        System.out.println(new OrderService().getAllOrder().size());;
    }

    public List<Order> getAllOrder() {
        return orderDao.selectAll();
    }


}
